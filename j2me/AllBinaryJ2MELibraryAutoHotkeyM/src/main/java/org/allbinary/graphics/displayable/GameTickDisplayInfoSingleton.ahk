; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable

class GameTickDisplayInfoSingleton extends JObject {
    f_displayInfoSingleton := JNull
    f_lastWidth := 0
    f_lastHeight := 0
    f_lastHalfWidth := 0
    f_lastHalfHeight := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameTickDisplayInfoSingleton")
            return
        GameTickDisplayInfoSingleton.f_instance := GameTickDisplayInfoSingleton().jinit_GameTickDisplayInfoSingleton_0()
    }

    initFields_GameTickDisplayInfoSingleton() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_lastWidth := this.f_displayInfoSingleton.getLastWidth_0()
        this.f_lastHeight := this.f_displayInfoSingleton.getLastHeight_0()
        this.f_lastHalfWidth := this.f_displayInfoSingleton.getLastHalfWidth_0()
        this.f_lastHalfHeight := this.f_displayInfoSingleton.getLastHalfHeight_0()
    }

    jinit_GameTickDisplayInfoSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_GameTickDisplayInfoSingleton()
        return this
    }
    static getInstance_0() {
        return GameTickDisplayInfoSingleton.f_instance
    }
    update_0() {
        this.f_lastWidth := this.f_displayInfoSingleton.getLastWidth_0()
        this.f_lastHeight := this.f_displayInfoSingleton.getLastHeight_0()
        this.f_lastHalfWidth := this.f_displayInfoSingleton.getLastHalfWidth_0()
        this.f_lastHalfHeight := this.f_displayInfoSingleton.getLastHalfHeight_0()
    }
    getLastWidth_0() {
        return this.f_lastWidth
    }
    getLastHeight_0() {
        return this.f_lastHeight
    }
    getLastHalfWidth_0() {
        return this.f_lastHalfWidth
    }
    getLastHalfHeight_0() {
        return this.f_lastHalfHeight
    }
}


