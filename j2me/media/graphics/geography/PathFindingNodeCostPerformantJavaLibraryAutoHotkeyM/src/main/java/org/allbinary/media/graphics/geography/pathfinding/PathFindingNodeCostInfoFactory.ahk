; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNodeCostInfoFactory extends PathFindingNodeCostInfoFactoryBase {

    initFields_PathFindingNodeCostInfoFactory() {
    }
    jinit_PathFindingNodeCostInfoFactory_1(l_max) {
        this.jinit_PathFindingNodeCostInfoFactoryBase_0()
        this.initFields_PathFindingNodeCostInfoFactory()
        return this
    }
    create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) {
    }
    getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) {
        l_geographicMapCellType := l_geographicMapInterface.getCellTypeAt_1(l_comingFromGeographicMapCellPosition)
        l_geographicMapCellType2 := l_geographicMapInterface.getCellTypeAt_1(l_geographicMapCellPosition)
        l_raceTrackGeographicMapCellType := l_geographicMapCellType
        l_raceTrackGeographicMapCellType2 := l_geographicMapCellType2
        return (l_raceTrackGeographicMapCellType.getTravelCost_0() + l_raceTrackGeographicMapCellType2.getTravelCost_0())
    }
}


