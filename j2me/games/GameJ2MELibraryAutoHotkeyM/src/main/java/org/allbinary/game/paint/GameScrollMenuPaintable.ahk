; Generated Code Do Not Modify
; package org.allbinary.game.paint

class GameScrollMenuPaintable extends BasicGameDemoPaintable {
    static jinterfaces := " ColorChangeListener "

    initFields_GameScrollMenuPaintable() {
    }
    jinit_GameScrollMenuPaintable_4(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface, l_basicColor) {
        this.jinit_BasicGameDemoPaintable_3(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface)
        this.initFields_GameScrollMenuPaintable()
        this.setColor_1(l_basicColor)
        ColorChangeEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    setState_1(l_state) {
        this.setCurrentStatePaintable_1(this.getMainDemoStatePaintable_0())
    }
    onEvent_1(l_eventObject) {
    }
    setColor_1(l_basicColor) {
        l_mainGameDemoStatePaintable := this.getMainDemoStatePaintable_0()
        l_formPaintable := l_mainGameDemoStatePaintable.getMenuPaintableInterface_0()
        l_scrollSelectionForm := l_formPaintable.getForm_0()
        l_mainGameDemoStatePaintable.getOwnershipPaintableInterface_0().setBasicColorP_1(l_basicColor)
        l_scrollSelectionForm.setButtonBasicColor_1(l_basicColor)
        l_item := JNull
        l_stringComponent := JNull
        l_index := JR.i32(l_scrollSelectionForm.size_0() - 1)
        jforN74567 := true
        while ((jforN74567 ? (jforN74567 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_item := l_scrollSelectionForm.get_1(l_index)
            l_stringComponent := l_item.getLabelStringComponent_0()
            if ((l_stringComponent != JNull)) {
                l_stringComponent.setForegroundBasicColor_1(l_basicColor)
            }
        }
    }
}


