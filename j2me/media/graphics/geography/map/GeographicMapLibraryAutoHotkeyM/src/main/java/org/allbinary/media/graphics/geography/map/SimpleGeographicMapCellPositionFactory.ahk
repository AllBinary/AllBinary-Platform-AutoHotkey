; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class SimpleGeographicMapCellPositionFactory extends JObject {
    static jinterfaces := " GeographicMapCellPositionFactoryInterface "
    static f_NULL_GEOGRAPHIC_MAP_CELL_POSITION := JNull

    static __New() {
        if (this.Prototype.__Class != "SimpleGeographicMapCellPositionFactory")
            return
        SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION := GeographicMapCellPosition().jinit_GeographicMapCellPosition_6(JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)), JR.i32(-(1)))
    }

    initFields_SimpleGeographicMapCellPositionFactory() {
    }

    jinit_SimpleGeographicMapCellPositionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SimpleGeographicMapCellPositionFactory()
        return this
    }
    getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height) {
        return GeographicMapCellPosition().jinit_GeographicMapCellPosition_6(l_i_column, l_i_row, l_columns, l_rows, l_width, l_height)
    }
}


