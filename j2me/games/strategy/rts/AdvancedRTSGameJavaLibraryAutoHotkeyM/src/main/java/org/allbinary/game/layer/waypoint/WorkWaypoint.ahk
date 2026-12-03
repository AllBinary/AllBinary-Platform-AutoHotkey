; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WorkWaypoint extends Waypoint {
    static f_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "WorkWaypoint")
            return
        WorkWaypoint.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(25)
    }

    initFields_WorkWaypoint() {
    }
    jinit_WorkWaypoint_1(l_ownerLayer) {
        this.jinit_Waypoint_2(l_ownerLayer, WorkSound.getInstance_0())
        this.initFields_WorkWaypoint()
        return this
    }
    visit_1_UnitLayer(l_unitLayer) {
        if ((!JR.eq(l_unitLayer.getGroupInterface_0()[1], this.f_ownerLayer.getGroupInterface_0()[1]))) {
            return
        }
        l_size := this.getConnectedWaypointList_0().size_0()
        if ((l_size > 0)) {
            l_occupyList := this.f_ownerLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0()
            l_outOfResources := true
            l_geologicalGeographicMapCellPosition := JNull
            l_geologicalResource := JNull
            l_index := l_occupyList.size_0()
            while ((((--l_index) >= 0))) {
                l_geologicalGeographicMapCellPosition := l_occupyList.get_1(l_index)
                l_geologicalResource := l_geologicalGeographicMapCellPosition.getGeologicalResource_0()
                if ((l_geologicalResource.getTotal_0() >= 1)) {
                    l_outOfResources := false
                    l_maxResourceLoad := l_unitLayer.getMaxResourceLoad_0()
                    l_geologicalResource.remove_1(l_maxResourceLoad)
                    l_unitLayer.setLoad_1(l_maxResourceLoad)
                }
            }
            l_waypointInfoHudPaintable := this.f_ownerLayer.getHudPaintable_0()
            if ((JR.eq(this.f_ownerLayer, l_waypointInfoHudPaintable.getRtsLayer_0()))) {
                l_waypointInfoHudPaintable.updateSelectionInfo_0()
            }
            if ((!l_outOfResources)) {
                l_unitWaypointBehavior := l_unitLayer.getWaypointBehavior_0()
                l_rtsLayer := JNull
                while ((this.getConnectedWaypointList_0().size_0() > 0)) {
                    l_rtsLayer := this.getConnectedWaypointList_0().get_1(0)
                    if (l_rtsLayer.isDestroyed_0()) {
                        this.getConnectedWaypointList_0().remove_1(l_rtsLayer)
                    } else {
                        l_unitWaypointBehavior.insertWaypoint_2(0, l_rtsLayer)
                        break
                    }
                }
            }
        }
    }
    getType_0() {
        return 2
    }
    visit_1_PathFindingLayerInterface(a1) {
        return JR.superCall(Waypoint, this, "visit_1", "visit_1", a1)
    }
    visit_1(a1) {
        if (JR.isA(a1, "UnitLayer"))
            return this.visit_1_UnitLayer(a1)
        if (JR.isA(a1, "PathFindingLayerInterface"))
            return this.visit_1_PathFindingLayerInterface(a1)
        return this.visit_1_UnitLayer(a1)
    }
}


