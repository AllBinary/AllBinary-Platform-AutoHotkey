; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactory extends PathFindingNodeCostInfoFactoryBase {
    f_pathFindingNodeCostInfoAdjacencyList := JNull

    initFields_PathFindingNodeCostInfoFactory() {
    }
    jinit_PathFindingNodeCostInfoFactory_1(l_max) {
        this.jinit_PathFindingNodeCostInfoFactoryBase_0()
        this.initFields_PathFindingNodeCostInfoFactory()
        this.f_pathFindingNodeCostInfoAdjacencyList := JR.newArray2(l_max, l_max, JNull)
        return this
    }
    create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) {
        this.getInstance_4(l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
    }
    getInstance_4(l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) {
        l_pathFindingNodeCostInfo := this.getInstance_2(l_goingToGeographicMapCellPosition, l_geographicMapCellPosition)
        if ((l_pathFindingNodeCostInfo == JNull)) {
            l_pathFindingNodeCostInfo := PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo_2(l_costFromStart, l_costToEnd)
            l_pathFindingNodeCostInfo.setCalculatedTotalCost_0()
            this.f_pathFindingNodeCostInfoAdjacencyList[l_geographicMapCellPosition.getId_0() + 1][l_goingToGeographicMapCellPosition.getId_0() + 1] := l_pathFindingNodeCostInfo
        } else {
            l_pathFindingNodeCostInfo.setCostFromStart_1(l_costFromStart)
            l_pathFindingNodeCostInfo.setCostToEnd_1(l_costToEnd)
            l_pathFindingNodeCostInfo.setCalculatedTotalCost_0()
        }
        return l_pathFindingNodeCostInfo
    }
    getInstance_2(l_goingToFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        return this.f_pathFindingNodeCostInfoAdjacencyList[l_geographicMapCellPosition.getId_0() + 1][l_goingToFromGeographicMapCellPosition.getId_0() + 1]
    }
    getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        return this.getInstance_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition).f_totalCostP
    }
}


