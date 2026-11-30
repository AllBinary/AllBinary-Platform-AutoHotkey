; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class PrimaryWaypointHelper extends JObject {
    f_waypointLayer := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PrimaryWaypointHelper")
            return
        PrimaryWaypointHelper.f_instance := PrimaryWaypointHelper().jinit_PrimaryWaypointHelper_0()
    }

    initFields_PrimaryWaypointHelper() {
        this.f_waypointLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
    }
    static getInstance_0() {
        return PrimaryWaypointHelper.f_instance
    }
    jinit_PrimaryWaypointHelper_0() {
        this.jinit_JObject_0()
        this.initFields_PrimaryWaypointHelper()
        return this
    }
    getWaypointLayer_0() {
        return this.f_waypointLayer
    }
    setWaypointLayer_1(l_waypointLayer) {
        this.f_waypointLayer := l_waypointLayer
    }
}


