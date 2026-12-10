// SPDX-License-Identifier: GPL-3.0-or-later
#include <QApplication>
#include <QBrush>
#include <QPixmap>
#include <QGraphicsView>
#include <QGraphicsScene>
#include <QPalette>
#include <QIcon>
#include <QStringList>
#include <QStyle>
#include <QTimer>
#include <QVBoxLayout>
#include <QDebug>
class DolphinView : public QWidget { Q_OBJECT public: using QWidget::QWidget; };
class KItemListContainerViewport : public QGraphicsView { Q_OBJECT public: using QGraphicsView::QGraphicsView; };
int main(int argc, char **argv) {
    QApplication app(argc, argv);
    if (app.style()->objectName().compare("darkfantasy", Qt::CaseInsensitive) != 0) return 2;
    const QString originalTheme = QIcon::themeName();
    const QString originalFallback = QIcon::fallbackThemeName();
    const QStringList originalPaths = QIcon::themeSearchPaths();
    QWidget window;
    auto *layout = new QVBoxLayout(&window);
    auto *files = new DolphinView(&window);
    auto *fileLayout = new QVBoxLayout(files);
    auto *view = new KItemListContainerViewport(files);
    auto *other = new KItemListContainerViewport(&window);
    view->setScene(new QGraphicsScene(view)); other->setScene(new QGraphicsScene(other));
    fileLayout->addWidget(view); layout->addWidget(files); layout->addWidget(other);
    window.resize(700, 600); window.show();
    QTimer::singleShot(200, &app, [&] {
        if (QIcon::themeName() != originalTheme || QIcon::fallbackThemeName() != originalFallback || QIcon::themeSearchPaths() != originalPaths) {
            qCritical() << "Icon theme or lookup paths changed"; app.exit(6); return;
        }
        if (view->backgroundBrush().texture().isNull() || !other->backgroundBrush().texture().isNull()) { app.exit(3); return; }
        if (app.palette().color(QPalette::Window) != QColor("#100d17")) { app.exit(4); return; }
        window.resize(850, 650);
        QTimer::singleShot(150, &app, [&] {
            if (view->backgroundBrush().texture().size() != view->viewport()->size()) { app.exit(5); return; }
            qInfo() << "PASS: plugin, palette, file-only artwork, resize, original icon theme"; app.exit(0);
        });
    });
    return app.exec();
}
#include "smoke.moc"
