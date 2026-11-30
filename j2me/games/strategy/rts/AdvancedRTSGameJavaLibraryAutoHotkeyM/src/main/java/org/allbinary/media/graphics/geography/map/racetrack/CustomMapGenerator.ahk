; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class CustomMapGenerator extends CustomMapGeneratorBase {
    f_customMapArray := JNull
    f_raceTrackGeographicMap := JNull
    f_geographicMapCellTypeFactory := JNull
    f_dropCellPositionHistory := JNull

    initFields_CustomMapGenerator() {
        this.f_dropCellPositionHistory := DropCellPositionHistory.getInstance_0()
    }
    jinit_CustomMapGenerator_1(l_raceTrackGeographicMap) {
        this.jinit_CustomMapGeneratorBase_0()
        this.initFields_CustomMapGenerator()
        this.f_raceTrackGeographicMap := l_raceTrackGeographicMap
        this.f_geographicMapCellTypeFactory := this.f_raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        l_mapArray := l_raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
        l_size2 := l_mapArray[1].Length
        this.f_customMapArray := JR.newArray2(l_mapArray.Length, l_size2, 0)
        if (((l_mapArray.Length != this.f_customMapArray.Length) || (l_mapArray[1].Length != this.f_customMapArray[1].Length))) {
            throw JR.throwable(Exception().jinit_Exception_1("Array Incorrect"))
        }
        return this
    }
    copyMapIntoCustomMap_0() {
        l_mapArray := this.f_raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0()
        l_startIndex2 := JR.i32(l_mapArray[1].Length - 1)
        l_index := JR.i32(l_mapArray.Length - 1)
        jforN77443 := true
        while ((jforN77443 ? (jforN77443 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_index2 := l_startIndex2
            jforN77451 := true
            while ((jforN77451 ? (jforN77451 := false, true) : (l_index2--, true)) && ((l_index2 >= 0))) {
                this.f_customMapArray[l_index + 1][l_index2 + 1] := this.getCustomType_3(l_index2, l_index, l_mapArray[l_index + 1][l_index2 + 1])
            }
        }
    }
    getCustomType_3(l_column, l_row, l_currentType) {
        l_emptyType := this.f_geographicMapCellTypeFactory.getEmptyType_0()
        l_geographicMapCellPositionFactory := this.f_raceTrackGeographicMap.getGeographicMapCellPositionFactory_0()
        l_cellPosition := l_geographicMapCellPositionFactory.getAt_2(l_column, l_row)
        if (this.f_dropCellPositionHistory.isCellPositionWithDrop_1(l_cellPosition)) {
            l_layer := this.f_dropCellPositionHistory.getLayerInterface_1(l_cellPosition)
            if ((JR.eq(l_layer, AllBinaryLayer.f_NULL_ALLBINARY_LAYER))) {
                return l_emptyType
            }
            l_rtsLayer := l_layer
            if ((!((l_rtsLayer.getType_0() == WaypointLayer.getStaticType_0())))) {
                return l_emptyType
            }
        }
        return l_currentType
    }
    getCustomMapArray_0() {
        return this.f_customMapArray
    }
}


