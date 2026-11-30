; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackDropCellPositionGenerator extends BaseDropCellPositionGenerator {
    f_list := JNull
    f_timeDelayHelper := JNull
    f_STRAIGHTAWAY := 0
    f_raceTrackGeographicMap := JNull
    f_raceTrackGeographicMapCellTypeFactory := JNull
    f_basicArrayListUtil := JNull

    initFields_RaceTrackDropCellPositionGenerator() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_STRAIGHTAWAY := 4
        this.f_raceTrackGeographicMap := NullRaceTrackGeographicMap.f_NULL_RACE_TRACK_GEOGRAPHIC_MAP
        this.f_raceTrackGeographicMapCellTypeFactory := GeographicMapCellTypeFactory.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_RaceTrackDropCellPositionGenerator_0() {
        this.jinit_BaseDropCellPositionGenerator_0()
        this.initFields_RaceTrackDropCellPositionGenerator()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(10000)
        return this
    }
    init_0() {
        this.f_list.clear_0()
    }
    isDropAllowedAt_1(l_geographicMapCellPosition) {
        l_raceTrackGeographicMapCellType := this.f_raceTrackGeographicMap.getCellTypeAt_1(l_geographicMapCellPosition)
        l_raceTrackGeographicMapCellTypeFactory := this.f_raceTrackGeographicMapCellTypeFactory
        if (((JR.eq(l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellTypeFactory.f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (JR.eq(l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellTypeFactory.f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))) {
            return true
        }
        return false
    }
    update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) {
        this.init_0()
        l_baseRaceTrackGeographicMap := l_geographicMapInterface
        this.f_raceTrackGeographicMap := l_baseRaceTrackGeographicMap
        this.f_raceTrackGeographicMapCellTypeFactory := l_baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        l_roadGeographicMapCellHistory := RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0()
        l_trackedList := l_roadGeographicMapCellHistory.getTracked_0()
        l_geographicMapCellPosition := JNull
        l_lastIndex := JR.i32(l_trackedList.size_0() - 1)
        l_total := 0
        l_ahead := 0
        l_index := l_lastIndex
        jforN72925 := true
        while ((jforN72925 ? (jforN72925 := false, true) : (l_index--, true)) && ((l_index > 0))) {
            l_geographicMapCellPosition := l_trackedList.get_1(l_index)
            l_total := 0
            l_ahead := l_index
            while (this.isDropAllowedAt_1(l_trackedList.get_1(l_ahead))) {
                l_total++
                if ((l_total > this.f_STRAIGHTAWAY)) {
                    this.f_list.add_1(l_geographicMapCellPosition)
                    break
                }
                l_ahead++
                if ((l_ahead > l_lastIndex)) {
                    break
                }
            }
        }
        l_size := this.f_list.size_0()
        l_index := JR.i32(l_size - 1)
        jforN73360 := true
        while ((jforN73360 ? (jforN73360 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.drop_2(l_allBinaryGameLayerManager, l_index)
        }
    }
    processTick_1(l_allBinaryLayerManager) {
        if (this.f_timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            l_index := this.f_basicArrayListUtil.getRandomIndex_1(this.f_list)
            this.drop_2(l_allBinaryLayerManager, l_index)
        }
    }
    drop_2(l_allBinaryLayerManager, l_index) {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
}


