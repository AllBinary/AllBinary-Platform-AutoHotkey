; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellPosition extends CellPosition {
    f_point := JNull
    f_midPoint := JNull

    initFields_GeographicMapCellPosition() {
    }
    jinit_GeographicMapCellPosition_6(l_column, l_row, l_columns, l_rows, l_width, l_height) {
        this.jinit_CellPosition_4(l_column, l_row, l_columns, l_rows)
        this.initFields_GeographicMapCellPosition()
        l_x := JR.i32(this.getColumn_0() * l_width)
        l_y := JR.i32(this.getRow_0() * l_height)
        l_pointFactory := PointFactory.getInstance_0()
        this.f_point := l_pointFactory.createXY_2(l_x, l_y)
        this.f_midPoint := l_pointFactory.createXY_2(JR.i32(l_x + ((l_width >> ((1) & 31)))), JR.i32(l_y + ((l_height >> ((1) & 31)))))
        return this
    }
    getPoint_0() {
        return this.f_point
    }
    getMidPoint_0() {
        return this.f_midPoint
    }
    setMidPoint_1(l_midPoint) {
        this.f_midPoint := l_midPoint
    }
}


