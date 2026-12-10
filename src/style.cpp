// SPDX-License-Identifier: GPL-3.0-or-later
#include <QApplication>
#include <QBrush>
#include <QColor>
#include <QDebug>
#include <QDir>
#include <QEvent>
#include <QGraphicsView>
#include <QPainter>
#include <QPalette>
#include <QPointer>
#include <QPixmap>
#include <QTransform>
#include <QProxyStyle>
#include <QStyleFactory>
#include <QStylePlugin>
#include <QTimer>
#include <QVariant>

class DarkFantasyStyle final : public QProxyStyle {
public:
    DarkFantasyStyle() : QProxyStyle(QStyleFactory::create(QStringLiteral("Fusion"))) {
        setObjectName(QStringLiteral("darkfantasy"));
    }
    QPalette standardPalette() const override {
        QPalette p = QProxyStyle::standardPalette();
        p.setColor(QPalette::Window, QColor("#100d17"));
        p.setColor(QPalette::Base, QColor("#0b0911"));
        p.setColor(QPalette::AlternateBase, QColor("#171222"));
        p.setColor(QPalette::Button, QColor("#21182e"));
        p.setColor(QPalette::WindowText, QColor("#eee7f5"));
        p.setColor(QPalette::Text, QColor("#eee7f5"));
        p.setColor(QPalette::ButtonText, QColor("#eee7f5"));
        p.setColor(QPalette::Highlight, QColor("#62338e"));
        p.setColor(QPalette::HighlightedText, QColor("#ffffff"));
        p.setColor(QPalette::ToolTipBase, QColor("#21162d"));
        p.setColor(QPalette::ToolTipText, QColor("#f3e9ff"));
        p.setColor(QPalette::Link, QColor("#c28aff"));
        p.setColor(QPalette::Disabled, QPalette::Text, QColor("#93889f"));
        p.setColor(QPalette::Disabled, QPalette::WindowText, QColor("#93889f"));
        p.setColor(QPalette::Disabled, QPalette::ButtonText, QColor("#93889f"));
        return p;
    }
    void polish(QApplication *app) override {
        QProxyStyle::polish(app);
        app->installEventFilter(this);
        QTimer::singleShot(0, this, [this, app] {
            if (m_initialized) return;
            m_initialized = true;
            app->setPalette(standardPalette());
            const QString root = qEnvironmentVariable("DFE_ROOT");
            if (!root.isEmpty()) {
                // Preserve the icon theme and lookup paths supplied by KDE/Qt.
                if (!qEnvironmentVariableIsSet("DFE_NO_ART")) {
                    m_art.load(root + QStringLiteral("/assets/background.jpg"));
                }
            }
            qInfo() << "[DFE] style initialized; art:" << !m_art.isNull();
            for (auto *widget : QApplication::allWidgets()) {
                if (auto *view = qobject_cast<QGraphicsView *>(widget); isFileView(view)) schedule(view);
            }
        });
    }
    void unpolish(QApplication *app) override {
        app->removeEventFilter(this);
        QProxyStyle::unpolish(app);
    }
protected:
    bool eventFilter(QObject *object, QEvent *event) override {
        if (event->type() == QEvent::Show || event->type() == QEvent::Resize) {
            if (auto *view = qobject_cast<QGraphicsView *>(object); isFileView(view)) schedule(view);
        }
        return false; // Never consume file input, keyboard, drag/drop, or paint events.
    }
private:
    bool m_initialized = false;
    QPixmap m_art;
    static bool isFileView(const QGraphicsView *view) {
        if (!view || !view->inherits("KItemListContainerViewport")) return false;
        for (const QWidget *p = view->parentWidget(); p; p = p->parentWidget()) {
            if (p->inherits("DolphinView")) return true;
        }
        return false;
    }
    void schedule(QGraphicsView *view) {
        if (view->property("dfePending").toBool()) return;
        view->setProperty("dfePending", true);
        const QPointer<QGraphicsView> guard(view);
        QTimer::singleShot(0, this, [this, guard] {
            if (!guard) return;
            guard->setProperty("dfePending", false);
            if (m_art.isNull() || !isFileView(guard.data())) return;
            const QSize size = guard->viewport()->size();
            if (size.isEmpty() || size.width() > 8192 || size.height() > 8192) return;
            if (guard->property("dfeSize").toSize() == size && guard->backgroundBrush().style() == Qt::TexturePattern) return;
            // Fit without distorting the image; anchor in scene coordinates.
            const QPixmap scaled = m_art.scaled(size, Qt::KeepAspectRatioByExpanding, Qt::SmoothTransformation);
            QPixmap background(size);
            background.fill(QColor("#0b0911"));
            QPainter painter(&background);
            painter.drawPixmap((size.width()-scaled.width())/2, (size.height()-scaled.height())/2, scaled);
            painter.end();
            QBrush brush(background);
            const QPointF origin = guard->mapToScene(QPoint(0, 0));
            QTransform transform;
            transform.translate(origin.x(), origin.y());
            brush.setTransform(transform);
            guard->setBackgroundBrush(brush);
            guard->setProperty("dfeSize", size);
            if (!guard->property("dfeLogged").toBool()) {
                guard->setProperty("dfeLogged", true);
                qInfo() << "[DFE] file-view artwork active";
            }
        });
    }
};
class DarkFantasyPlugin final : public QStylePlugin {
    Q_OBJECT
    Q_PLUGIN_METADATA(IID "org.qt-project.Qt.QStyleFactoryInterface" FILE "darkfantasy.json")
public:
    QStyle *create(const QString &key) override {
        if (key.compare(QStringLiteral("darkfantasy"), Qt::CaseInsensitive) == 0) return new DarkFantasyStyle;
        return nullptr;
    }
};
#include "style.moc"
