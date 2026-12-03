; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactoryInterface extends JObject {
    static jinterfaces := " PathFindingNodeCostInfoFactoryBaseInterface "

    jinit_PathFindingNodeCostInfoFactoryInterface_0() {
        return this
    }
    getInstance_4(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) {
        throw JR.abstractMethod("getInstance")
    }
    getInstance_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        throw JR.abstractMethod("getInstance")
    }
    getTotalCost_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        throw JR.abstractMethod("getTotalCost")
    }
}


