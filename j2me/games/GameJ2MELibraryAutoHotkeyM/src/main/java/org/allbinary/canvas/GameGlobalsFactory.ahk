; Generated Code Do Not Modify
; package org.allbinary.canvas

class GameGlobalsFactory extends JObject {
    f_newCanvas := false
    f_newDisplaybleTime := 0
    f_point := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameGlobalsFactory")
            return
        GameGlobalsFactory.f_instance := GameGlobalsFactory().jinit_GameGlobalsFactory_0()
    }

    initFields_GameGlobalsFactory() {
        this.f_newCanvas := true
        this.f_newDisplaybleTime := JInteger.f_MIN_VALUE
        this.f_point := PointFactory.getInstance_0().f_ZERO_ZERO
    }

    jinit_GameGlobalsFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameGlobalsFactory()
        return this
    }
    static getInstance_0() {
        return GameGlobalsFactory.f_instance
    }
}


