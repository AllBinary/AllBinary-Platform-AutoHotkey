; Generated Code Do Not Modify
; package org.allbinary.math

class PositionStrings extends JObject {
    f_X := JNull
    f_Y := JNull
    f_X_LABEL := JNull
    f_Y_LABEL := JNull
    f_Z_LABEL := JNull
    f_DX_LABEL := JNull
    f_DY_LABEL := JNull
    f_DZ_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PositionStrings")
            return
        PositionStrings.f_instance := PositionStrings().jinit_PositionStrings_0()
    }

    initFields_PositionStrings() {
        this.f_X := "x"
        this.f_Y := "y"
        this.f_X_LABEL := "x: "
        this.f_Y_LABEL := "y: "
        this.f_Z_LABEL := "z: "
        this.f_DX_LABEL := "dx: "
        this.f_DY_LABEL := "dy: "
        this.f_DZ_LABEL := "dz: "
    }

    jinit_PositionStrings_0() {
        this.jinit_JObject_0()
        this.initFields_PositionStrings()
        return this
    }
    static getInstance_0() {
        return PositionStrings.f_instance
    }
}


