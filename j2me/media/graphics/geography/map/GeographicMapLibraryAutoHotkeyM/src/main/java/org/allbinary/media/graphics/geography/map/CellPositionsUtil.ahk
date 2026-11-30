; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class CellPositionsUtil extends JObject {
    f_reusableSingleThreadedSurroundingList := JNull
    f_surroundArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CellPositionsUtil")
            return
        CellPositionsUtil.f_instance := CellPositionsUtil().jinit_CellPositionsUtil_0()
    }

    initFields_CellPositionsUtil() {
        this.f_reusableSingleThreadedSurroundingList := BasicArrayListS().jinit_BasicArrayListS_1(8)
        this.f_surroundArray := [[JR.i32(-(1)), JR.i32(-(1))], [0, JR.i32(-(1))], [1, JR.i32(-(1))], [JR.i32(-(1)), 1], [0, 1], [1, 1], [1, 0], [JR.i32(-(1)), 0]]
    }

    jinit_CellPositionsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CellPositionsUtil()
        return this
    }
    static getInstance_0() {
        return CellPositionsUtil.f_instance
    }
    getAll_5(l_geographicMapInterface, l_topRightGeographicMapCellPosition, l_columns, l_rows, l_reusableList) {
        l_reusableList.clear_0()
        l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_lastColumn := JR.i32(l_topRightGeographicMapCellPosition.getColumn_0() + l_columns)
        l_lastRow := JR.i32(l_topRightGeographicMapCellPosition.getRow_0() + l_rows)
        if (((((l_columns > 1) && (l_lastColumn > l_geographicMapInterface.getAllBinaryTiledLayer_0().getColumns_0()))) || (((l_rows > 1) && (l_lastRow > l_geographicMapInterface.getAllBinaryTiledLayer_0().getRows_0()))))) {
            return l_reusableList
        }
        l_rowIndex := 0
        jforN69422 := true
        while ((jforN69422 ? (jforN69422 := false, true) : (l_rowIndex++, true)) && ((l_rowIndex < l_rows))) {
            l_columnIndex := 0
            jforN69430 := true
            while ((jforN69430 ? (jforN69430 := false, true) : (l_columnIndex++, true)) && ((l_columnIndex < l_columns))) {
                l_geographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_topRightGeographicMapCellPosition.getColumn_0() + l_columnIndex), JR.i32(l_topRightGeographicMapCellPosition.getRow_0() + l_rowIndex))
                l_reusableList.add_1(l_geographicMapCellPosition)
            }
        }
        return l_reusableList
    }
    getAllSurrounding_3(l_geographicMapInterface, l_occupyList, l_reusableList) {
        l_reusableList.clear_0()
        l_index := JR.i32(l_occupyList.size_0() - 1)
        jforN69963 := true
        while ((jforN69963 ? (jforN69963 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_layerGeographicMapCellPosition := l_occupyList.get_1(l_index)
            l_surroundingGeographicMapCellPositionList := this.getAllSurroundingAt_3(l_geographicMapInterface, l_layerGeographicMapCellPosition, this.f_reusableSingleThreadedSurroundingList)
            l_index2 := JR.i32(l_surroundingGeographicMapCellPositionList.size_0() - 1)
            jforN70119 := true
            while ((jforN70119 ? (jforN70119 := false, true) : (l_index2--, true)) && ((l_index2 >= 0))) {
                l_geographicMapCellPosition := l_surroundingGeographicMapCellPositionList.get_1(l_index2)
                if (((!l_reusableList.contains_1(l_geographicMapCellPosition)) && (!l_occupyList.contains_1(l_geographicMapCellPosition)))) {
                    l_reusableList.add_1(l_geographicMapCellPosition)
                }
            }
        }
        return l_reusableList
    }
    getAllSurroundingAt_3(l_geographicMapInterface, l_layerGeographicMapCellPosition, l_reusableSurroundingList) {
        l_reusableSurroundingList.clear_0()
        l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_row := 0
        l_column := 0
        l_index := 0
        jforN70974 := true
        while ((jforN70974 ? (jforN70974 := false, true) : (l_index++, true)) && ((l_index < 8))) {
            l_column := (l_layerGeographicMapCellPosition.getColumn_0() + this.f_surroundArray[l_index + 1][1])
            l_row := (l_layerGeographicMapCellPosition.getRow_0() + this.f_surroundArray[l_index + 1][2])
            if (l_tiledLayer.isOnTileLayer_2(l_column, l_row)) {
                l_geographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_column, l_row)
                l_reusableSurroundingList.add_1(l_geographicMapCellPosition)
            }
        }
        return l_reusableSurroundingList
    }
}


