; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class MultiGeographicMapBehavior extends JObject {

    initFields_MultiGeographicMapBehavior() {
    }

    jinit_MultiGeographicMapBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_MultiGeographicMapBehavior()
        return this
    }
    getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) {
        l_size := l_geographicMapInterfaceArray.Length
        l_cellType := GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_cellType := l_geographicMapInterfaceArray[l_index + 1].getCellTypeAt_1(l_geographicMapCellPosition)
            l_geographicMapCellTypeArray[l_index + 1] := l_cellType
        }
        return l_geographicMapCellTypeArray
    }
}


