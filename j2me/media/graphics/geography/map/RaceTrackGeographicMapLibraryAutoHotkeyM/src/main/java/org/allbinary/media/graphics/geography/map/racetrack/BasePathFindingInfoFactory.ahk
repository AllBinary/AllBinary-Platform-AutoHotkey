; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class BasePathFindingInfoFactory extends JObject {
    f_logUtil := JNull

    initFields_BasePathFindingInfoFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BasePathFindingInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasePathFindingInfoFactory()
        return this
    }
    init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
        
        l_geographicMapInterface.getGeographicMapCellPositionFactory_0().visit_1(BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor().jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(this, l_geographicMapInterface, l_pathFindingInfo, l_mapArray))
    }
    addStartPathFindingNode_2(l_pathFindingInfo, l_startGeographicMapCellPosition) {
        l_pathFindingInfo.addStartPathFindingNode_1(PathFindingNode().jinit_PathFindingNode_2(NullUtil.getInstance_0().f_NULL_OBJECT, l_startGeographicMapCellPosition))
    }
    addEndPathFindingNode_2(l_pathFindingInfo, l_endGeographicMapCellPosition) {
        l_pathFindingInfo.addEndPathFindingNode_1(PathFindingNode().jinit_PathFindingNode_2(NullUtil.getInstance_0().f_NULL_OBJECT, l_endGeographicMapCellPosition))
    }
    getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}

class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor extends JObject {
    static jinterfaces := " GeographicMapCellPositionFactoryInitVisitorInterface "
    f_startLineId := 0
    f_finishLineId := 0
    f_pathFindingInfoFactory := JNull
    f_geographicMapInterface := JNull
    f_pathFindingInfo := JNull
    f_mapArray := JNull

    initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor() {
    }
            jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray) {
                this.jinit_JObject_0()
                this.initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor()
                this.f_pathFindingInfoFactory := l_pathFindingInfoFactory
                this.f_geographicMapInterface := l_geographicMapInterface
                this.f_pathFindingInfo := l_pathFindingInfo
                this.f_mapArray := l_mapArray
                l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface.getGeographicMapCellTypeFactory_0()
                this.f_startLineId := l_raceTrackGeographicMapCellTypeFactory.getStartType_0()
                this.f_finishLineId := l_raceTrackGeographicMapCellTypeFactory.getEndType_0()
                return this
            }
            visit_2(l_tiledLayer, l_cellPosition) {
                l_row := l_cellPosition.getRow_0()
                l_column := l_cellPosition.getColumn_0()
                try {
                    l_cellTypeId := this.f_mapArray[l_row + 1][l_column + 1]
                    l_geographicCellType := this.f_geographicMapInterface.getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
                    if ((l_geographicCellType == this.f_startLineId)) {
                        this.f_pathFindingInfoFactory.addStartPathFindingNode_2(this.f_pathFindingInfo, l_cellPosition)
                    }
                    if ((l_geographicCellType == this.f_finishLineId)) {
                        if ((l_geographicCellType == this.f_startLineId)) {
                            this.f_pathFindingInfoFactory.addEndPathFindingNode_2(this.f_pathFindingInfo, this.f_geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0().getInstance_7(this.f_geographicMapInterface, l_cellPosition.getColumn_0(), l_cellPosition.getRow_0(), l_tiledLayer.getColumns_0(), l_tiledLayer.getRows_0(), l_tiledLayer.getCellWidth_0(), l_tiledLayer.getCellHeight_0()))
                        } else {
                            this.f_pathFindingInfoFactory.addEndPathFindingNode_2(this.f_pathFindingInfo, l_cellPosition)
                        }
                    }
                    l_raceTrackGeographicMapCellTypeFactory := this.f_geographicMapInterface.getGeographicMapCellTypeFactory_0()
                    l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory.getInstance_0()
                    if (l_raceTrackGeographicMapCellTypeFactory.isPath_1(l_geographicMapCellTypeFactory.get_1(l_geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().track_1(l_cellPosition)
                    } else {
                    }
                } catch Any as jcaughtN71391e {
                    jcaughtN71391 := JR.caught(jcaughtN71391e)
                    if (JR.instanceOf(jcaughtN71391, "Exception")) {
                        l_e := jcaughtN71391
                    l_commonSeps := CommonSeps.getInstance_0()
                    this.f_pathFindingInfoFactory.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(l_commonSeps.f_BRACKET_OPEN).appendint_1(l_row).append_1(l_commonSeps.f_BRACKET_CLOSE).append_1(l_commonSeps.f_BRACKET_OPEN).appendint_1(l_column).append_1("] in [").appendint_1(this.f_mapArray.Length).append_1(l_commonSeps.f_BRACKET_CLOSE).append_1(l_commonSeps.f_BRACKET_OPEN).appendint_1(this.f_mapArray[1].Length).append_1(l_commonSeps.f_BRACKET_CLOSE).toString_0(), this, "visit", l_e)
                    throw JR.throwable(l_e)
                    } else {
                        throw jcaughtN71391
                    }
                }
            }
}


