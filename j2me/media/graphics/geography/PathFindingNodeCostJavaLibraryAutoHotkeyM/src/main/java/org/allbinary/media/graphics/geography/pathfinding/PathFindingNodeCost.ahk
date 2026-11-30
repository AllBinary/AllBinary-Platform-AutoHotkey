; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCost extends PathFindingNode {
    static jinterfaces := " Comparable "
    f_commonSeps := JNull
    f_pathFindingNodeCostInfoP := JNull
    static f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY := JNull

    static __New() {
        if (this.Prototype.__Class != "PathFindingNodeCost")
            return
        PathFindingNodeCost.f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY := JR.newArray2(0, 0, JNull)
    }

    initFields_PathFindingNodeCost() {
        this.f_commonSeps := CommonSeps.getInstance_0()
    }
    jinit_PathFindingNodeCost_3(l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo) {
        this.jinit_PathFindingNode_2(l_parent, l_geographicMapCellPosition)
        this.initFields_PathFindingNodeCost()
        this.f_pathFindingNodeCostInfoP := l_pathFindingNodeCostInfo
        if ((this.f_geographicMapCellPosition == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No GeographicMapCellPosition"))
        }
        if ((this.getPathFindingNodeCostInfo_0() == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No PathFindingNodeCostInfo"))
        }
        return this
    }
    getPathFindingNodeCostInfo_0() {
        return this.f_pathFindingNodeCostInfoP
    }
    setPathFindingNodeCostInfo_1(l_pathFindingNodeCostInfo) {
        this.f_pathFindingNodeCostInfoP := l_pathFindingNodeCostInfo
    }
    compareTo_1(l_pathFindingNodeCost) {
        return this.f_pathFindingNodeCostInfoP.compareTo_1(l_pathFindingNodeCost.f_pathFindingNodeCostInfoP)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_COLON_SEP)
        l_stringBuffer.append_1(this.getPathFindingNodeCostInfo_0().toString_0())
        l_stringBuffer.append_1(" Path: ")
        l_stringBuffer.append_1(this.f_geographicMapCellPosition.toString_0())
        l_pathFindingNode := this.f_parent
        while ((l_pathFindingNode != JNull)) {
            l_stringBuffer.append_1(l_pathFindingNode.f_geographicMapCellPosition.toString_0())
            l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
            l_pathFindingNode := l_pathFindingNode.f_parent
        }
        return l_stringBuffer.toString_0()
    }
}


