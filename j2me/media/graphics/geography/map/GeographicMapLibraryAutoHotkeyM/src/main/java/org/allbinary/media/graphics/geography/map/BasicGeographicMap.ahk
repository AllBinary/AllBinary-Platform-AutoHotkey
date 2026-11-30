; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class BasicGeographicMap extends SimpleGeographicMap {
    static jinterfaces := " GeographicMapInterface "
    f_mathUtil := JNull
    f_geographicMapCellPositionFactory := JNull
    f_geographicMapCellPositionFactoryInterface := JNull
    f_geographicMapCellTypeFactory := JNull
    static f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGeographicMap")
            return
        BasicGeographicMap.f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY := JR.newArray(0, JNull)
    }

    initFields_BasicGeographicMap() {
        this.f_mathUtil := MathUtil.getInstance_0()
    }
    jinit_BasicGeographicMap_9(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory) {
        this.jinit_SimpleGeographicMap_6(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor)
        this.initFields_BasicGeographicMap()
        this.f_geographicMapCellPositionFactoryInterface := l_geographicMapCellPositionFactoryInterface
        this.f_geographicMapCellPositionFactory := l_geographicMapCellPositionBaseFactory.getInstance_1(this)
        this.f_geographicMapCellTypeFactory := l_geographicMapCellTypeFactory
        return this
    }
    getCellPosition_2(l_direction, l_oldGeographicMapCellPosition) {
        jswN69618 := l_direction
        jsfN69618 := false
        jsdN69618 := !((jswN69618 == 0) || (jswN69618 == 1) || (jswN69618 == 2) || (jswN69618 == 3))
        Loop 1 {
        if (jsfN69618 || (jswN69618 == 0)) {
            jsfN69618 := true
                return this.f_geographicMapCellPositionFactory.getAt_2(JR.i32(l_oldGeographicMapCellPosition.getColumn_0() - 1), l_oldGeographicMapCellPosition.getRow_0())
        }
        if (jsfN69618 || (jswN69618 == 1)) {
            jsfN69618 := true
                return this.f_geographicMapCellPositionFactory.getAt_2(JR.i32(l_oldGeographicMapCellPosition.getColumn_0() + 1), l_oldGeographicMapCellPosition.getRow_0())
        }
        if (jsfN69618 || (jswN69618 == 2)) {
            jsfN69618 := true
                return this.f_geographicMapCellPositionFactory.getAt_2(l_oldGeographicMapCellPosition.getColumn_0(), JR.i32(l_oldGeographicMapCellPosition.getRow_0() - 1))
        }
        if (jsfN69618 || (jswN69618 == 3)) {
            jsfN69618 := true
                return this.f_geographicMapCellPositionFactory.getAt_2(l_oldGeographicMapCellPosition.getColumn_0(), JR.i32(l_oldGeographicMapCellPosition.getRow_0() + 1))
        }
        if (jsfN69618 || jsdN69618) {
            jsfN69618 := true
                throw JR.throwable(Exception().jinit_Exception_1("Only Four Directions"))
        }
        }
    }
    getCellPositionNoThrow_2(l_direction, l_oldGeographicMapCellPosition) {
        jswN70090 := l_direction
        jsfN70090 := false
        jsdN70090 := !((jswN70090 == 0) || (jswN70090 == 1) || (jswN70090 == 2) || (jswN70090 == 3))
        Loop 1 {
        if (jsfN70090 || (jswN70090 == 0)) {
            jsfN70090 := true
                if ((JR.i32(l_oldGeographicMapCellPosition.getColumn_0() - 1) >= 0)) {
                    return this.f_geographicMapCellPositionFactory.getAt_2(JR.i32(l_oldGeographicMapCellPosition.getColumn_0() - 1), l_oldGeographicMapCellPosition.getRow_0())
                } else {
                    return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if (jsfN70090 || (jswN70090 == 1)) {
            jsfN70090 := true
                if ((JR.i32(l_oldGeographicMapCellPosition.getColumn_0() + 1) < this.getAllBinaryTiledLayer_0().getColumns_0())) {
                    return this.f_geographicMapCellPositionFactory.getAt_2(JR.i32(l_oldGeographicMapCellPosition.getColumn_0() + 1), l_oldGeographicMapCellPosition.getRow_0())
                } else {
                    return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if (jsfN70090 || (jswN70090 == 2)) {
            jsfN70090 := true
                if ((JR.i32(l_oldGeographicMapCellPosition.getRow_0() - 1) >= 0)) {
                    return this.f_geographicMapCellPositionFactory.getAt_2(l_oldGeographicMapCellPosition.getColumn_0(), JR.i32(l_oldGeographicMapCellPosition.getRow_0() - 1))
                } else {
                    return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if (jsfN70090 || (jswN70090 == 3)) {
            jsfN70090 := true
                if ((JR.i32(l_oldGeographicMapCellPosition.getRow_0() + 1) < this.getAllBinaryTiledLayer_0().getRows_0())) {
                    return this.f_geographicMapCellPositionFactory.getAt_2(l_oldGeographicMapCellPosition.getColumn_0(), JR.i32(l_oldGeographicMapCellPosition.getRow_0() + 1))
                } else {
                    return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        }
        if (jsfN70090 || jsdN70090) {
            jsfN70090 := true
                return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        }
    }
    isOfFourDirections_2(l_oldGeographicMapCellPosition, l_newGeographicMapCellPosition) {
        l_index := 0
        jforN70873 := true
        while ((jforN70873 ? (jforN70873 := false, true) : (l_index++, true)) && ((l_index < 4))) {
            if ((JR.eq(l_newGeographicMapCellPosition, this.getCellPositionNoThrow_2(l_index, l_oldGeographicMapCellPosition)))) {
                return true
            }
        }
        return false
    }
    getCellPositionAtXY_2(l_x, l_y) {
        l_allBinaryTiledLayer := this.getAllBinaryTiledLayer_0()
        l_i_column := this.f_mathUtil.abs_1(JR.idiv(l_x, l_allBinaryTiledLayer.getCellHeight_0()))
        l_i_row := this.f_mathUtil.abs_1(JR.idiv(l_y, l_allBinaryTiledLayer.getCellWidth_0()))
        return this.f_geographicMapCellPositionFactory.getAt_2(l_i_column, l_i_row)
    }
    getCellPositionAtXYNoThrow_2(l_x, l_y) {
        l_allBinaryTiledLayer := this.getAllBinaryTiledLayer_0()
        l_i_column := this.f_mathUtil.abs_1(JR.idiv(l_x, l_allBinaryTiledLayer.getCellHeight_0()))
        l_i_row := this.f_mathUtil.abs_1(JR.idiv(l_y, l_allBinaryTiledLayer.getCellWidth_0()))
        if (((l_allBinaryTiledLayer.getColumns_0() > l_i_column) && (l_allBinaryTiledLayer.getRows_0() > l_i_row))) {
            try {
                return this.f_geographicMapCellPositionFactory.getAt_2(l_i_column, l_i_row)
            } catch Any as jcaughtN71752e {
                jcaughtN71752 := JR.caught(jcaughtN71752e)
                if (JR.instanceOf(jcaughtN71752, "Exception")) {
                    l_e := jcaughtN71752
                return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                } else {
                    throw jcaughtN71752
                }
            }
        } else {
            return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }
    isOnMap_1(l_geographicMapCellPosition) {
        l_allBinaryTiledLayer := this.getAllBinaryTiledLayer_0()
        l_i_column := l_geographicMapCellPosition.getColumn_0()
        l_i_row := l_geographicMapCellPosition.getRow_0()
        if (((l_allBinaryTiledLayer.getColumns_0() > l_i_column) && (l_allBinaryTiledLayer.getRows_0() > l_i_row))) {
            return true
        } else {
            return false
        }
    }
    getCellPositionAtNoThrow_5(l_x, l_y, l_x2, l_y2, l_geographicMapCellPositionList) {
        l_geographicMapCellPositionList.clear_0()
        l_allBinaryTiledLayer := this.getAllBinaryTiledLayer_0()
        l_i_columnMin := this.f_mathUtil.abs_1(JR.idiv(l_x, l_allBinaryTiledLayer.getCellHeight_0()))
        l_i_rowMin := this.f_mathUtil.abs_1(JR.idiv(l_y, l_allBinaryTiledLayer.getCellWidth_0()))
        l_i_columnMax := JR.i32(this.f_mathUtil.abs_1(JR.idiv(l_x2, l_allBinaryTiledLayer.getCellHeight_0())) + 1)
        l_i_rowMax := JR.i32(this.f_mathUtil.abs_1(JR.idiv(l_y2, l_allBinaryTiledLayer.getCellWidth_0())) + 1)
        l_columnIndex := l_i_columnMin
        jforN72650 := true
        while ((jforN72650 ? (jforN72650 := false, true) : (l_columnIndex++, true)) && ((l_columnIndex < l_i_columnMax))) {
            l_rowIndex := l_i_rowMin
            jforN72658 := true
            while ((jforN72658 ? (jforN72658 := false, true) : (l_rowIndex++, true)) && ((l_rowIndex < l_i_rowMax))) {
                if (((l_allBinaryTiledLayer.getColumns_0() > l_columnIndex) && (l_allBinaryTiledLayer.getRows_0() > l_rowIndex))) {
                    l_geographicMapCellPositionList.add_1(this.f_geographicMapCellPositionFactory.getAt_2(l_columnIndex, l_rowIndex))
                }
            }
        }
        return l_geographicMapCellPositionList
    }
    getCellPositionsAt_3(l_layer, l_currentCellPositionArray, l_cellPositionArray) {
        l_hasChanged := false
        l_size := l_cellPositionArray.Length
        l_size2 := l_cellPositionArray[1].Length
        l_xPortion := JR.idiv(l_layer.getXP_0(), (JR.i32(l_size - 1)))
        l_yPortion := JR.idiv(l_layer.getYP_0(), (JR.i32(l_size - 1)))
        l_index := 0
        jforN73373 := true
        while ((jforN73373 ? (jforN73373 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_index2 := 0
            jforN73381 := true
            while ((jforN73381 ? (jforN73381 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_x := JR.i32(l_xPortion * l_index)
                l_y := JR.i32(l_yPortion * l_index)
                l_cellPositionArray[l_index + 1][l_index2 + 1] := this.getCellPositionAtXY_2(l_x, l_y)
                if ((!JR.eq(l_currentCellPositionArray[l_index + 1][l_index2 + 1], l_cellPositionArray[l_index + 1][l_index2 + 1]))) {
                    l_hasChanged := true
                }
            }
        }
        return l_hasChanged
    }
    getCellTypeAtXY_2(l_x, l_y) {
        l_cellPosition := this.getCellPositionAtXY_2(l_x, l_y)
        return this.getCellTypeAt_1(l_cellPosition)
    }
    getGeographicMapCellPositionFactory_0() {
        return this.f_geographicMapCellPositionFactory
    }
    getGeographicMapCellPositionFactoryInterface_0() {
        return this.f_geographicMapCellPositionFactoryInterface
    }
    getGeographicMapCellTypeFactory_0() {
        return this.f_geographicMapCellTypeFactory
    }
    getId_0() {
        return super.getId_0()
    }
    getName_0() {
        return super.getName_0()
    }
    reset_0() {
        super.reset_0()
    }
    getAllBinaryTiledLayer_0() {
        return super.getAllBinaryTiledLayer_0()
    }
    getCellTypeFromMapCellTypeInt_1(l_cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
    }
    getCellTypeAt_1(l_cellPosition) {
        return super.getCellTypeAt_1(l_cellPosition)
    }
    getForegroundBasicColor_0() {
        return super.getForegroundBasicColor_0()
    }
    getBackgroundBasicColor_0() {
        return super.getBackgroundBasicColor_0()
    }
}


