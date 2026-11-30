; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class AssignWaypointsUtil extends JObject {
    f_logUtil := JNull
    f_WAYPOINT_EVENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AssignWaypointsUtil")
            return
        AssignWaypointsUtil.f_instance := AssignWaypointsUtil().jinit_AssignWaypointsUtil_0()
    }

    initFields_AssignWaypointsUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_WAYPOINT_EVENT := RTSLayerEvent().jinit_RTSLayerEvent_1(NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER)
    }

    jinit_AssignWaypointsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AssignWaypointsUtil()
        return this
    }
    static getInstance_0() {
        return AssignWaypointsUtil.f_instance
    }
    set_2(l_unitLayer, l_ownerAdvancedRTSGameLayer) {
        try {
            l_list := l_ownerAdvancedRTSGameLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
            l_unitWaypointBehavior := l_unitLayer.getWaypointBehavior_0()
            l_index := JR.i32(l_list.size_0() - 1)
            jforN79148 := true
            while ((jforN79148 ? (jforN79148 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_ownedWaypointLayer := l_list.get_1(l_index)
                this.f_WAYPOINT_EVENT.setRtsLayer_1(l_ownedWaypointLayer)
                l_unitWaypointBehavior.onWaypointEvent_1(this.f_WAYPOINT_EVENT)
            }
            l_waypointLayer := PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0()
            if ((!JR.eq(l_waypointLayer, NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER))) {
                this.f_WAYPOINT_EVENT.setRtsLayer_1(l_waypointLayer)
                l_unitWaypointBehavior.onWaypointEvent_1(this.f_WAYPOINT_EVENT)
            }
        } catch Any as jcaughtN79034e {
            jcaughtN79034 := JR.caught(jcaughtN79034e)
            if (JR.instanceOf(jcaughtN79034, "Exception")) {
                l_e := jcaughtN79034
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "set", l_e)
            } else {
                throw jcaughtN79034
            }
        }
    }
}


