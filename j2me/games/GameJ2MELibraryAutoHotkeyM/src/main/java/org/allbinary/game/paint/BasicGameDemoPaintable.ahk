; Generated Code Do Not Modify
; package org.allbinary.game.paint

class BasicGameDemoPaintable extends StatePaintable {
    f_mainDemoStatePaintable := JNull
    f_ownershipPaintable := JNull
    f_helpPaintableInterface := JNull
    f_currentStatePaintable := JNull

    initFields_BasicGameDemoPaintable() {
        this.f_currentStatePaintable := NullPaintable.getInstance_0()
    }
    jinit_BasicGameDemoPaintable_3(l_mainDemoStatePaintable, l_ownershipPaintable, l_helpPaintableInterface) {
        this.jinit_StatePaintable_0()
        this.initFields_BasicGameDemoPaintable()
        this.f_mainDemoStatePaintable := l_mainDemoStatePaintable
        this.setCurrentStatePaintable_1(NullPaintable.getInstance_0())
        this.f_ownershipPaintable := l_ownershipPaintable
        this.f_helpPaintableInterface := l_helpPaintableInterface
        return this
    }
    setState_1(l_state) {
        if ((l_state == 0)) {
            this.setCurrentStatePaintable_1(this.getMainDemoStatePaintable_0())
        } else if ((l_state == 1)) {
            this.setCurrentStatePaintable_1(this.f_helpPaintableInterface)
        } else {
            this.setCurrentStatePaintable_1(this.f_ownershipPaintable)
        }
    }
    paint_1(l_graphics) {
        this.getCurrentStatePaintable_0().paint_1(l_graphics)
    }
    getHelpPaintableInterface_0() {
        return this.f_helpPaintableInterface
    }
    setCurrentStatePaintable_1(l_currentStatePaintable) {
        this.f_currentStatePaintable := l_currentStatePaintable
    }
    getCurrentStatePaintable_0() {
        return this.f_currentStatePaintable
    }
    getMainDemoStatePaintable_0() {
        return this.f_mainDemoStatePaintable
    }
}


