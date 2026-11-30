; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistoryProgress extends GeographicMapCellHistoryProgressBase {
    f_totalVisitedArray := JNull
    f_geographicMapCellHistoryArray := JNull

    initFields_GeographicMapCellHistoryProgress() {
        this.f_totalVisitedArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY
        this.f_geographicMapCellHistoryArray := GeographicMapCellHistory.f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
    }
    jinit_GeographicMapCellHistoryProgress_1(l_geographicMapCellHistoryArray) {
        this.jinit_GeographicMapCellHistoryProgressBase_0()
        this.initFields_GeographicMapCellHistoryProgress()
        this.f_geographicMapCellHistoryArray := l_geographicMapCellHistoryArray
        this.init_0()
        return this
    }
    init_0() {
        this.f_totalVisitedArray := JR.newArray(this.f_geographicMapCellHistoryArray.Length, 0)
    }
    isAnyProgress_0() {
        l_isProgressing := false
        l_size := this.f_geographicMapCellHistoryArray.Length
        l_currentTotalVisited := 0
        l_totalVisited := 0
        l_index := 0
        jforN67502 := true
        while ((jforN67502 ? (jforN67502 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_totalVisited := this.f_geographicMapCellHistoryArray[l_index + 1].getTotalVisited_0()
            l_currentTotalVisited := this.f_totalVisitedArray[l_index + 1]
            if ((l_currentTotalVisited < l_totalVisited)) {
                l_isProgressing := true
                this.f_totalVisitedArray[l_index + 1] := l_totalVisited
            }
        }
        return l_isProgressing
    }
}


