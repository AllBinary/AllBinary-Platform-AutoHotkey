; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoData extends JObject {
    f_MAX_TOTAL_COST := 0
    f_MAX_NODE_COST := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PathFindingNodeCostInfoData")
            return
        PathFindingNodeCostInfoData.f_instance := PathFindingNodeCostInfoData().jinit_PathFindingNodeCostInfoData_0()
    }

    initFields_PathFindingNodeCostInfoData() {
        this.f_MAX_TOTAL_COST := JInteger.f_MAX_VALUE
        this.f_MAX_NODE_COST := JR.idiv(JInteger.f_MAX_VALUE, 10000)
    }
    static getInstance_0() {
        return PathFindingNodeCostInfoData.f_instance
    }
    jinit_PathFindingNodeCostInfoData_0() {
        this.jinit_JObject_0()
        this.initFields_PathFindingNodeCostInfoData()
        return this
    }
}


