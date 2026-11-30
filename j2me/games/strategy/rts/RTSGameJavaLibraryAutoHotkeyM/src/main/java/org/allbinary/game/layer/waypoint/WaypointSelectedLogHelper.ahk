; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointSelectedLogHelper extends WaypointLogHelper {
    f_logUtil := JNull
    f_commonSeps := JNull
    f_stringUtil := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointSelectedLogHelper")
            return
        WaypointSelectedLogHelper.f_instanceC := WaypointSelectedLogHelper().jinit_WaypointSelectedLogHelper_0()
    }

    initFields_WaypointSelectedLogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
    }

    jinit_WaypointSelectedLogHelper_0() {
        this.jinit_WaypointLogHelper_0()
        this.initFields_WaypointSelectedLogHelper()
        return this
    }
    static getInstance_0() {
        return WaypointSelectedLogHelper.f_instanceC
    }
    onWaypointEvent_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" onWaypointEvent: ")
        l_stringBuffer.append_1(l_advancedRTSGameLayer.getName_0())
        if ((l_advancedRTSGameLayer.getParentLayer_0() != JNull)) {
            l_stringBuffer.append_1(" With Parent: ")
            l_stringBuffer.append_1(l_advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "onWaypointEvent")
    }
    addWaypointFromBuilding_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Adding Waypoint: ")
        l_stringBuffer.append_1(l_advancedRTSGameLayer.getName_0())
        if ((l_advancedRTSGameLayer.getParentLayer_0() != JNull)) {
            l_stringBuffer.append_1(" With Parent: ")
            l_stringBuffer.append_1(l_advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: onWaypointEvent")
    }
    addWaypointFromBuildingList_3(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Waypoints: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_list))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: onWaypointEvent")
    }
    insertWaypoint_4(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_waypointName)
        l_stringBuffer.append_1(" Insert: ")
        l_stringBuffer.append_1(l_rtsLayer.getName_0())
        l_stringBuffer.append_1(" for Waypoint: ")
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: insertWaypoint")
    }
    insertWaypointList_5(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_waypointName)
        l_stringBuffer.append_1(" Insert: ")
        l_stringBuffer.append_1(l_rtsLayer.getName_0())
        l_stringBuffer.append_1(" Waypoints: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_list))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: insertWaypoint")
    }
    setRandomGeographicMapCellHistoryList_2(l_associatedAdvancedRTSGameLayer, l_pathsList) {
        l_size := l_pathsList.size_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_START)
        l_stringBuffer.appendint_1(l_size)
        l_stringBuffer.append_1(" -> ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_pathsList))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: setRandomGeographicMapCellHistory")
    }
    moveAwayFromBuilding_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" Trying to move away from building").toString_0(), this, "selected: moveAwayFromBuilding")
    }
    needToMove_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(l_unitWaypointBehavior.getMovementLogicAsString_0()).toString_0(), this, "needToMove")
    }
    setRandomGeographicMapCellHistory_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" pathsList is null").toString_0(), this, "setRandomGeographicMapCellHistory")
    }
    setCurrentPathGeographicMapCellPosition_3(l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicMapCellPosition, l_currentPathGeographicMapCellPosition) {
        if ((l_existingCurrentPathGeographicMapCellPosition == JNull)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" currentPathGeographicMapCellPosition: ").append_1(this.f_stringUtil.toString_1(l_currentPathGeographicMapCellPosition)).toString_0(), this, "setCurrentPathGeographicMapCellPosition")
        }
    }
    setNextUnvisitedPathGeographicMapCellPosition_3(l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition) {
        if ((!JR.eq(l_existingNextUnvisitedPathGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition))) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" nextUnvisitedPathGeographicMapCellPosition: ").append_1(this.f_stringUtil.toString_1(l_nextUnvisitedPathGeographicMapCellPosition)).toString_0(), this, "setNextUnvisitedPathGeographicMapCellPosition")
        }
    }
}


