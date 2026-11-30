; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapStrings extends JObject {
    f_DEFAULT := JNull
    f_OTHER := JNull
    f_WALL := JNull
    f_OFF_MAP := JNull
    f_FLOOR := JNull
    f_DOOR := JNull
    f_STAIRS_UP := JNull
    f_STAIRS_DOWN := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicTopViewGeographicMapStrings")
            return
        BasicTopViewGeographicMapStrings.f_instance := BasicTopViewGeographicMapStrings().jinit_BasicTopViewGeographicMapStrings_0()
    }

    initFields_BasicTopViewGeographicMapStrings() {
        this.f_DEFAULT := "Default"
        this.f_OTHER := "Other"
        this.f_WALL := "Wall"
        this.f_OFF_MAP := "OffMap"
        this.f_FLOOR := "Floor"
        this.f_DOOR := "Door"
        this.f_STAIRS_UP := "StairsUp"
        this.f_STAIRS_DOWN := "StairsDown"
    }

    jinit_BasicTopViewGeographicMapStrings_0() {
        this.jinit_JObject_0()
        this.initFields_BasicTopViewGeographicMapStrings()
        return this
    }
    static getInstance_0() {
        return BasicTopViewGeographicMapStrings.f_instance
    }
}


