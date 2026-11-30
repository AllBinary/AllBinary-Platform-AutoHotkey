; Generated Code Do Not Modify
; package org.allbinary.game.terrain

class BasicTerrainInfo extends JObject {
    f_angle := JNull
    static f_NULL_BASIC_TERRAIN_INFO := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicTerrainInfo")
            return
        BasicTerrainInfo.f_NULL_BASIC_TERRAIN_INFO := BasicTerrainInfo().jinit_BasicTerrainInfo_1(AngleFactory.getInstance_0().f_NOT_ANGLE)
    }

    initFields_BasicTerrainInfo() {
    }
    jinit_BasicTerrainInfo_1(l_angle) {
        this.jinit_JObject_0()
        this.initFields_BasicTerrainInfo()
        this.f_angle := l_angle
        return this
    }
    getAngle_0() {
        return this.f_angle
    }
    setAngle_1(l_angle) {
        this.f_angle := l_angle
    }
}


