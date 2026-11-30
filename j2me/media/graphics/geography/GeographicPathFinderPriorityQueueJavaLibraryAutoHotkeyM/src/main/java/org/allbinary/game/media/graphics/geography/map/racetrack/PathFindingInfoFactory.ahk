; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory extends BasePathFindingInfoFactory {
    f_pathFindingInfo := JNull
    f_pathFinder := JNull
    static f_instance := JNull
    static f_MAX := 32768

    static __New() {
        if (this.Prototype.__Class != "PathFindingInfoFactory")
            return
        PathFindingInfoFactory.f_instance := PathFindingInfoFactory().jinit_PathFindingInfoFactory_0()
    }

    initFields_PathFindingInfoFactory() {
    }
    static getInstance_0() {
        return PathFindingInfoFactory.f_instance
    }
    static initMax_1(l_max) {
        PathFindingInfoFactory.f_MAX := l_max
    }
    jinit_PathFindingInfoFactory_0() {
        this.jinit_BasePathFindingInfoFactory_0()
        this.initFields_PathFindingInfoFactory()
        this.f_pathFindingInfo := PathFindingInfo().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory_1(PathFindingInfoFactory.f_MAX), BasicArrayListS().jinit_BasicArrayListS_1(1), BasicArrayListS().jinit_BasicArrayListS_1(1))
        this.f_pathFinder := PathFinder().jinit_PathFinder_0()
        return this
    }
    getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray) {
        l_pathFindingInfo := PathFindingInfo().jinit_PathFindingInfo_3(this.f_pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS().jinit_BasicArrayListS_1(1), BasicArrayListS().jinit_BasicArrayListS_1(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
        this.init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
        this.f_pathFinder.init_1(l_geographicMapInterface)
        l_pathFindingInfo.setPathFinder_1(this.f_pathFinder)
        return l_pathFindingInfo
    }
    init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
        super.init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
        this.buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
    }
    buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition) {
    }
    buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
        l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_totalColumns := l_allBinaryTiledLayer.getColumns_0()
        l_totalRows := l_allBinaryTiledLayer.getRows_0()
        l_column := 0
        jforN71936 := true
        while ((jforN71936 ? (jforN71936 := false, true) : (l_column++, true)) && ((l_column < l_totalColumns))) {
            l_row := 0
            jforN71944 := true
            while ((jforN71944 ? (jforN71944 := false, true) : (l_row++, true)) && ((l_row < l_totalRows))) {
                this.buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_geographicMapCellPositionFactory.getAt_2(l_column, l_row))
            }
        }
    }
}


