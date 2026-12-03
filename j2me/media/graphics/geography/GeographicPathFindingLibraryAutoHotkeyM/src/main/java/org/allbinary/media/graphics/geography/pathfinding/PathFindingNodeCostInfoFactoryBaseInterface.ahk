; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactoryBaseInterface extends JObject {

    jinit_PathFindingNodeCostInfoFactoryBaseInterface_0() {
        return this
    }
    create_5(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) {
        throw JR.abstractMethod("create")
    }
    getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        throw JR.abstractMethod("getTotalCost")
    }
}


