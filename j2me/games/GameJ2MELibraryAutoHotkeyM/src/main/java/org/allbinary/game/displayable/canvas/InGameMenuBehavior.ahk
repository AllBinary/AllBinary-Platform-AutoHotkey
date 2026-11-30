; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class InGameMenuBehavior extends BaseMenuBehavior {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "InGameMenuBehavior")
            return
        InGameMenuBehavior.f_instanceC := InGameMenuBehavior().jinit_InGameMenuBehavior_0()
    }

    initFields_InGameMenuBehavior() {
    }

    jinit_InGameMenuBehavior_0() {
        this.jinit_BaseMenuBehavior_0()
        this.initFields_InGameMenuBehavior()
        return this
    }
    static getInstance_0() {
        return InGameMenuBehavior.f_instanceC
    }
    onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent) {
        l_allBinaryGameCanvas.updateMenuFromEvent_1(l_displayChangeEvent)
    }
    initSpecialPaint_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.setNonBotPaintableP_1(GameCanvasNonBotPaintable().jinit_GameCanvasNonBotPaintable_1(l_allBinaryGameCanvas))
    }
    initMenu_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.initMenu2_0()
    }
    updateMenu_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.initMenu2_0()
    }
    popupMenu_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.popupMenu2_0()
    }
    closeMenu_1(l_allBinaryGameCanvas) {
        l_allBinaryGameCanvas.closeMenu2_0()
    }
}


