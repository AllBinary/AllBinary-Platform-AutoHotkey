; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSGameStrings extends JObject {
    f_DRAG_TO_SPOT := JNull
    f_NOT_YOURS := JNull
    f_NEW_UNIT := JNull
    f_NEW_WAYPOINT := JNull
    f_BUILDING := JNull
    f_UPGRADE := JNull
    f_DOWNGRADE := JNull
    f_NO_MONEY := JNull
    f_SPOT_TAKEN := JNull
    f_BUILDING_COLLISION := JNull
    f_STRUCTURE_TO_CLOSE := JNull
    f_MAP_EDGE := JNull
    f_ROAD_COLLISION := JNull
    f_SELECT_BUILD_SPOT := JNull
    f_BUILD_ON_PATH := JNull
    f_DRAGGABLE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSGameStrings")
            return
        RTSGameStrings.f_instance := RTSGameStrings().jinit_RTSGameStrings_0()
    }

    initFields_RTSGameStrings() {
        this.f_DRAG_TO_SPOT := "Please Drag"
        this.f_NOT_YOURS := "Not Yours"
        this.f_NEW_UNIT := "New Unit"
        this.f_NEW_WAYPOINT := "New Waypoint"
        this.f_BUILDING := "Building"
        this.f_UPGRADE := "Upgrading"
        this.f_DOWNGRADE := "Downgrading"
        this.f_NO_MONEY := "Not Enough Money"
        this.f_SPOT_TAKEN := "Spot Taken"
        this.f_BUILDING_COLLISION := "Building Collision"
        this.f_STRUCTURE_TO_CLOSE := "Building To Close"
        this.f_MAP_EDGE := "Map Edge"
        this.f_ROAD_COLLISION := "Road Collision"
        this.f_SELECT_BUILD_SPOT := "Select Build Spot"
        this.f_BUILD_ON_PATH := "Not On Path"
        this.f_DRAGGABLE := "Draggable"
    }

    jinit_RTSGameStrings_0() {
        this.jinit_JObject_0()
        this.initFields_RTSGameStrings()
        return this
    }
    static getInstance_0() {
        return RTSGameStrings.f_instance
    }
}


