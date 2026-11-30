; Generated Code Do Not Modify
; package org.allbinary.game.paint

class MainGameDemoStatePaintable extends Paintable {
    f_ownershipPaintableInterface := JNull
    f_menuPaintableInterface := JNull

    initFields_MainGameDemoStatePaintable() {
    }
    jinit_MainGameDemoStatePaintable_2(l_ownershipPaintableInterface, l_menuPaintableInterface) {
        this.jinit_Paintable_0()
        this.initFields_MainGameDemoStatePaintable()
        this.f_ownershipPaintableInterface := l_ownershipPaintableInterface
        this.f_menuPaintableInterface := l_menuPaintableInterface
        return this
    }
    paint_1(l_graphics) {
        this.f_menuPaintableInterface.paint_1(l_graphics)
        this.f_ownershipPaintableInterface.paint_1(l_graphics)
    }
    getOwnershipPaintableInterface_0() {
        return this.f_ownershipPaintableInterface
    }
    getMenuPaintableInterface_0() {
        return this.f_menuPaintableInterface
    }
}


