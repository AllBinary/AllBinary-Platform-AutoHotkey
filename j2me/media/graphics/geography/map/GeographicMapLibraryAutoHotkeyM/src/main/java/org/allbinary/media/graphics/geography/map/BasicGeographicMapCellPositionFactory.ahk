; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class BasicGeographicMapCellPositionFactory extends JObject {
    f_logUtil := JNull
    f_geographicMapCellPositionArray := JNull
    f_geographicMapInterface := JNull
    f_geographicMapCellPositionFactoryInterface := JNull
    f_columns := 0
    f_rows := 0
    f_tiledLayer := JNull

    initFields_BasicGeographicMapCellPositionFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicGeographicMapCellPositionFactory_1(l_geographicMapInterface) {
        this.jinit_JObject_0()
        this.initFields_BasicGeographicMapCellPositionFactory()
        this.f_geographicMapInterface := l_geographicMapInterface
        this.f_geographicMapCellPositionFactoryInterface := this.f_geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0()
        this.f_tiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        this.f_columns := this.f_tiledLayer.getColumns_0()
        this.f_rows := this.f_tiledLayer.getRows_0()
        this.f_geographicMapCellPositionArray := JR.newArray2(this.f_rows, this.f_columns, JNull)
        this.init_0()
        return this
    }
    init_0() {
        l_tiledLayer := this.f_tiledLayer
        l_columns := this.getColumns_0()
        l_rows := this.getRows_0()
        l_width := l_tiledLayer.getCellWidth_0()
        l_height := l_tiledLayer.getCellHeight_0()
        l_column := 0
        jforN70571 := true
        while ((jforN70571 ? (jforN70571 := false, true) : (l_column++, true)) && ((l_column < l_columns))) {
            l_row := 0
            jforN70579 := true
            while ((jforN70579 ? (jforN70579 := false, true) : (l_row++, true)) && ((l_row < l_rows))) {
                this.createInstance_4(l_column, l_row, l_width, l_height)
            }
        }
    }
    visit_1(l_geographicMapCelPositionFactoryInitVisitorInterface) {
        l_tiledLayer := this.f_tiledLayer
        l_columns := this.getColumns_0()
        l_rows := this.getRows_0()
        try {
            l_cellPosition := JNull
            l_column := 0
            jforN70976 := true
            while ((jforN70976 ? (jforN70976 := false, true) : (l_column++, true)) && ((l_column < l_columns))) {
                l_row := 0
                jforN70984 := true
                while ((jforN70984 ? (jforN70984 := false, true) : (l_row++, true)) && ((l_row < l_rows))) {
                    l_cellPosition := this.getAt_2(l_column, l_row)
                    l_geographicMapCelPositionFactoryInitVisitorInterface.visit_2(l_tiledLayer, l_cellPosition)
                }
            }
        } catch Any as jcaughtN70941e {
            jcaughtN70941 := JR.caught(jcaughtN70941e)
            if (JR.instanceOf(jcaughtN70941, "Exception")) {
                l_e := jcaughtN70941
            l_commonSeps := CommonSeps.getInstance_0()
            this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(l_commonSeps.f_BRACKET_OPEN).appendint_1(l_rows).append_1(l_commonSeps.f_BRACKET_CLOSE).append_1(l_commonSeps.f_BRACKET_OPEN).appendint_1(l_columns).append_1(l_commonSeps.f_BRACKET_CLOSE).toString_0(), this, "visit", l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70941
            }
        }
    }
    getAt_2(l_i_column, l_i_row) {
        return this.f_geographicMapCellPositionArray[l_i_row + 1][l_i_column + 1]
    }
    getInstance_1(l_anotherMapGeographicMapCellPosition) {
        return this.getAt_2(l_anotherMapGeographicMapCellPosition.getColumn_0(), l_anotherMapGeographicMapCellPosition.getRow_0())
    }
    createInstance_4(l_i_column, l_i_row, l_width, l_height) {
        l_cellPositionCanBeNull := this.f_geographicMapCellPositionArray[l_i_row + 1][l_i_column + 1]
        if ((l_cellPositionCanBeNull == JNull)) {
            l_cellPositionCanBeNull := this.f_geographicMapCellPositionFactoryInterface.getInstance_7(this.f_geographicMapInterface, l_i_column, l_i_row, this.f_columns, this.f_rows, l_width, l_height)
            this.f_geographicMapCellPositionArray[l_i_row + 1][l_i_column + 1] := l_cellPositionCanBeNull
        }
        return l_cellPositionCanBeNull
    }
    getColumns_0() {
        return this.f_columns
    }
    getRows_0() {
        return this.f_rows
    }
}


