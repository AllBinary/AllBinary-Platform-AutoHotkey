; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory extends BasePathFindingInfoFactory {
    f_MAX_DIRECTIONS := 0
    f_pathFindingInfo := JNull
    f_basicGeographicMapGraph := JNull
    f_basicGeographicMapPathFinder := JNull
    f_pathFinderGraphVisitorFactoryInterface := JNull
    static f_instance := JNull

    initFields_PathFindingInfoFactory() {
        this.f_MAX_DIRECTIONS := 4
    }
    static getInstance_0() {
        return PathFindingInfoFactory.f_instance
    }
    static initMax_1(l_max) {
        PathFindingInfoFactory.f_instance := PathFindingInfoFactory().jinit_PathFindingInfoFactory_2(SimplePathFinderGraphVisitorFactory().jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, JInteger.f_MAX_VALUE), l_max)
    }
    jinit_PathFindingInfoFactory_2(l_pathFinderGraphVisitorFactoryInterface, l_max) {
        this.jinit_BasePathFindingInfoFactory_0()
        this.initFields_PathFindingInfoFactory()
        l_commonStrings := CommonStrings.getInstance_0()
        PreLogUtil.put_3("Using Dynamic Path Finding", this, l_commonStrings.f_GET_INSTANCE)
        this.f_basicGeographicMapPathFinder := BasicGeographicMapPathFinder().jinit_BasicGeographicMapPathFinder_1(l_max)
        this.f_pathFindingInfo := PathFindingInfo().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory_1(l_max), BasicArrayListS().jinit_BasicArrayListS_1(1), BasicArrayListS().jinit_BasicArrayListS_1(1))
        this.f_basicGeographicMapGraph := BasicGeographicMapGraph().jinit_BasicGeographicMapGraph_1(this.f_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0())
        this.f_pathFinderGraphVisitorFactoryInterface := l_pathFinderGraphVisitorFactoryInterface
        return this
    }
    getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray) {
        l_pathFindingInfo := PathFindingInfo().jinit_PathFindingInfo_3(this.f_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS().jinit_BasicArrayListS_1(1), BasicArrayListS().jinit_BasicArrayListS_1(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
        this.init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
        this.f_basicGeographicMapPathFinder.init_3(l_geographicMapInterface, this.f_basicGeographicMapGraph, this.f_pathFinderGraphVisitorFactoryInterface.getInstance_1(l_geographicMapInterface))
        l_pathFindingInfo.setPathFinder_1(this.f_basicGeographicMapPathFinder)
        return l_pathFindingInfo
    }
    init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
        super.init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
        this.buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
    }
    buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition) {
        l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_cellTypeId := l_mapArray[l_cellPosition.getRow_0() + 1][l_cellPosition.getColumn_0() + 1]
        l_geographicMapCellType := GeographicMapCellTypeFactory.getInstance_0().get_1(l_geographicMapInterface.getCellTypeFromMapCellTypeInt_1(l_cellTypeId))
        l_raceTrackGeographicMapCellType := l_geographicMapCellType
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_pathFindingNodeCostInfoFactoryInterface := l_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0()
        l_basicGeographicMapUtil := BasicGeographicMapUtil.getInstance_0()
        l_row := 0
        l_column := 0
        l_goingToGeographicMapCellPosition := JNull
        l_costFromStart := 0
        l_costToEnd := 0
        l_index := 0
        jforN72847 := true
        while ((jforN72847 ? (jforN72847 := false, true) : (l_index++, true)) && ((l_index < this.f_MAX_DIRECTIONS))) {
            l_row := l_basicGeographicMapUtil.getBorderingRow_2(l_index, l_cellPosition)
            l_column := l_basicGeographicMapUtil.getBorderingColumn_2(l_index, l_cellPosition)
            if (((((l_row < l_allBinaryTiledLayer.getRows_0()) && (l_column < l_allBinaryTiledLayer.getColumns_0())) && (l_row >= 0)) && (l_column >= 0))) {
                l_goingToGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_column, l_row)
                l_costFromStart := l_raceTrackGeographicMapCellType.getTravelCost_0()
                l_costToEnd := l_costFromStart
                l_pathFindingNodeCostInfoFactoryInterface.create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_cellPosition, l_costFromStart, l_costToEnd)
            }
        }
    }
    buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
        l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_totalColumns := l_allBinaryTiledLayer.getColumns_0()
        l_totalRows := l_allBinaryTiledLayer.getRows_0()
        l_column := 0
        jforN73677 := true
        while ((jforN73677 ? (jforN73677 := false, true) : (l_column++, true)) && ((l_column < l_totalColumns))) {
            l_row := 0
            jforN73685 := true
            while ((jforN73685 ? (jforN73685 := false, true) : (l_row++, true)) && ((l_row < l_totalRows))) {
                this.buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_geographicMapCellPositionFactory.getAt_2(l_column, l_row))
            }
        }
    }
}


