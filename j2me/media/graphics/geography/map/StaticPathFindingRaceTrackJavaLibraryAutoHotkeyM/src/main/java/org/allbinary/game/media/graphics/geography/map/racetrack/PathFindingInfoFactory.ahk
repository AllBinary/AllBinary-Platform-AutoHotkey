; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory extends BasePathFindingInfoFactory {
    static f_instance := JNull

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
    jinit_PathFindingInfoFactory_0() {
        this.jinit_BasePathFindingInfoFactory_0()
        this.initFields_PathFindingInfoFactory()
        return this
    }
    getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray) {
        l_commonStrings := CommonStrings.getInstance_0()
        PreLogUtil.put_3(l_commonStrings.f_START, this, l_commonStrings.f_GET_INSTANCE)
        l_pathFindingInfo := PathFindingInfo().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactoryBase().jinit_PathFindingNodeCostInfoFactoryBase_0(), BasicArrayListS().jinit_BasicArrayListS_1(1), BasicArrayListS().jinit_BasicArrayListS_1(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0()
        this.init_3(l_geographicMapInterface, l_pathFindingInfo, l_graphArray)
        return l_pathFindingInfo
    }
}


