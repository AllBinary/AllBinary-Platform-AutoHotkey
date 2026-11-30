; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfo extends JObject {
    static jinterfaces := " Comparable "
    f_pathFindingNodeCostInfoData := JNull
    f_costFromStartP := 0
    f_costToEndP := 0
    f_totalCostP := 0

    initFields_PathFindingNodeCostInfo() {
        this.f_pathFindingNodeCostInfoData := PathFindingNodeCostInfoData.getInstance_0()
    }
    jinit_PathFindingNodeCostInfo_2(l_costFromStart, l_costToGoal) {
        this.jinit_JObject_0()
        this.initFields_PathFindingNodeCostInfo()
        this.f_costFromStartP := l_costFromStart
        this.f_costToEndP := l_costToGoal
        this.setCalculatedTotalCost_0()
        return this
    }
    setCostToEnd_1(l_costToEnd) {
        this.f_costToEndP := l_costToEnd
    }
    setTotalCost_1(l_totalCost) {
        this.f_totalCostP := l_totalCost
    }
    setCalculatedTotalCost_0() {
        this.f_totalCostP := (this.f_costFromStartP + this.f_costToEndP)
        if ((this.f_totalCostP > this.f_pathFindingNodeCostInfoData.f_MAX_NODE_COST)) {
            throw JR.throwable(Exception().jinit_Exception_1("Max Cost Exceeded"))
        }
    }
    setCostFromStart_1(l_cost) {
        this.f_costFromStartP := l_cost
    }
    addCostFromStart_1(l_cost) {
        this.f_costFromStartP := (this.f_costFromStartP + l_cost)
    }
    compareTo_1(l_pathFindingNodeCostInfo) {
        if ((this.f_totalCostP < l_pathFindingNodeCostInfo.f_totalCostP)) {
            return JR.i32(-(1))
        } else if ((this.f_totalCostP > l_pathFindingNodeCostInfo.f_totalCostP)) {
            return 1
        }
        return 0
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_COLON_SEP)
        l_stringBuffer.append_1("CostFromStart: ")
        l_stringBuffer.appendlong_1(this.f_costFromStartP)
        l_stringBuffer.append_1(" CostToEnd: ")
        l_stringBuffer.appendlong_1(this.f_costToEndP)
        l_stringBuffer.append_1(" TotalCost: ")
        l_stringBuffer.appendlong_1(this.f_totalCostP)
        return l_stringBuffer.toString_0()
    }
}


