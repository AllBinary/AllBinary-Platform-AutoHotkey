; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackAdjacentDropCellPositionGenerator extends RaceTrackDropCellPositionGenerator {
    f_layerCoveringCellPositionsUtil := JNull
    f_groupCommonFactory := JNull
    f_surroundingCellPositions := JNull
    f_hashtable := JNull
    f_geographicMapDirectionUtil := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackAdjacentDropCellPositionGenerator")
            return
        RaceTrackAdjacentDropCellPositionGenerator.f_SINGLETON := RaceTrackAdjacentDropCellPositionGenerator().jinit_RaceTrackAdjacentDropCellPositionGenerator_0()
    }

    initFields_RaceTrackAdjacentDropCellPositionGenerator() {
        this.f_layerCoveringCellPositionsUtil := LayerCoveringCellPositionsUtil.getInstance_0()
        this.f_groupCommonFactory := GroupCommonFactory.getInstance_0()
        this.f_surroundingCellPositions := JR.newArray(4, JNull)
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        this.f_geographicMapDirectionUtil := GeographicMapDirectionUtil.getInstance_0()
    }
    static getInstance_0() {
        return RaceTrackAdjacentDropCellPositionGenerator.f_SINGLETON
    }
    jinit_RaceTrackAdjacentDropCellPositionGenerator_0() {
        this.jinit_RaceTrackDropCellPositionGenerator_0()
        this.initFields_RaceTrackAdjacentDropCellPositionGenerator()
        return this
    }
    getFirstNonRoadAdjacentCellPosition_2(l_column, l_row) {
        l_nonRoadGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        l_geographicMapCellPositionFactory := this.f_raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
        this.f_surroundingCellPositions[1] := l_geographicMapCellPositionFactory.getAt_2(l_column, JR.i32(l_row - 1))
        this.f_surroundingCellPositions[2] := l_geographicMapCellPositionFactory.getAt_2(l_column, JR.i32(l_row + 1))
        this.f_surroundingCellPositions[3] := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_column - 1), l_row)
        this.f_surroundingCellPositions[4] := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_column + 1), l_row)
        l_baseRaceTrackGeographicMap := this.f_raceTrackGeographicMap
        l_raceTrackGeographicMapCellTypeFactory := l_baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        l_geographicMapCellPosition := JNull
        l_raceTrackGeographicMapCellType := JNull
        l_index := this.f_surroundingCellPositions.Length
        while ((((--l_index) >= 0))) {
            l_geographicMapCellPosition := this.f_surroundingCellPositions[l_index + 1]
            l_raceTrackGeographicMapCellType := this.f_raceTrackGeographicMap.getCellTypeAt_1(l_geographicMapCellPosition)
            if ((!l_raceTrackGeographicMapCellTypeFactory.isPath_1(l_raceTrackGeographicMapCellType))) {
                l_nonRoadGeographicMapCellPosition := l_geographicMapCellPosition
                break
            }
        }
        return l_nonRoadGeographicMapCellPosition
    }
    update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) {
        this.f_hashtable.put_2(AllBinaryGameLayerManager.f_ID, l_allBinaryGameLayerManager)
        super.update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
    }
    drop_2(l_allBinaryLayerManager, l_index) {
        l_geographicMapCellPosition := this.f_list.get_1(l_index)
        l_randomGeographicMapCellPosition := this.getFirstNonRoadAdjacentCellPosition_2(l_geographicMapCellPosition.getColumn_0(), l_geographicMapCellPosition.getRow_0())
        if ((l_randomGeographicMapCellPosition == JNull)) {
            return
        }
        l_dropCellPositionHistory := DropCellPositionHistory.getInstance_0()
        if ((!l_dropCellPositionHistory.isCellPositionWithDrop_1(l_geographicMapCellPosition))) {
            l_direction := this.f_geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(l_randomGeographicMapCellPosition, l_geographicMapCellPosition)
            l_objectCanBeNull := this.f_hashtable.get_1(this.f_groupCommonFactory.f_ID)
            if ((l_objectCanBeNull != JNull)) {
            } else {
                this.f_hashtable.put_2(this.f_groupCommonFactory.f_ID, BasicGroupFactory.getInstance_0().f_NONE_ARRAY)
            }
            this.f_hashtable.put_2(DirectionFactory.getInstance_0().f_NAME, l_direction)
            l_point := l_randomGeographicMapCellPosition.getPoint_0()
            l_x := l_point.getX_0()
            l_y := l_point.getY_0()
            l_z := l_point.getZ_0()
            l_layerInterface := RaceTrackAdjacentDropLayerFactory.getInstance_0().getRandomInstance_0().getNextInstance_4(this.f_hashtable, l_x, l_y, l_z)
            l_baseRaceTrackGeographicMap := this.f_raceTrackGeographicMap
            l_list := this.f_layerCoveringCellPositionsUtil.getAll_4(l_baseRaceTrackGeographicMap, l_randomGeographicMapCellPosition, l_layerInterface, BasicArrayListD().jinit_BasicArrayListD_0())
            if (l_dropCellPositionHistory.anyCellPositionWithDrop_1(l_list)) {
                return
            }
            l_geographicMapCellType := JNull
            l_index2 := l_list.size_0()
            while ((((--l_index2) >= 0))) {
                l_geographicMapCellType := this.f_raceTrackGeographicMap.getCellTypeAt_1(l_list.get_1(l_index2))
                if (this.f_raceTrackGeographicMapCellTypeFactory.isPath_1(l_geographicMapCellType)) {
                    return
                }
            }
            l_dropCellPositionHistory.addAll_2(l_list, l_layerInterface)
            l_allBinaryLayerManager.append_1(l_layerInterface)
        }
    }
}


