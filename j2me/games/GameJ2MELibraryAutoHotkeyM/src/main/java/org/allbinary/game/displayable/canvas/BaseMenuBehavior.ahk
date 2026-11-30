; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BaseMenuBehavior extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BaseMenuBehavior")
            return
        BaseMenuBehavior.f_instance := BaseMenuBehavior().jinit_BaseMenuBehavior_0()
    }

    initFields_BaseMenuBehavior() {
    }

    jinit_BaseMenuBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_BaseMenuBehavior()
        return this
    }
    static getInstance_0() {
        return BaseMenuBehavior.f_instance
    }
    onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent) {
    }
    initSpecialPaint_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.setNonBotPaintableP_1(NullPaintable.getInstance_0())
    }
    initMenu_1(l_allBinaryGameCanvas) {
    }
    updateMenu_1(l_allBinaryGameCanvas) {
    }
    popupMenu_1(l_allBinaryGameCanvas) {
    }
    closeMenu_1(l_allBinaryGameCanvas) {
    }
}


