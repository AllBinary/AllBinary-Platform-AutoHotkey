; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AllBinaryTiledLayer extends Layer {
    static jinterfaces := " NamedInterface PaintableInterface "
    f_cellWidth := 0
    f_cellHeight := 0
    f_halfWidth := 0
    f_halfHeight := 0
    f_halfCellWidth := 0
    f_halfCellHeight := 0
    f_dataId := JNull

    initFields_AllBinaryTiledLayer() {
    }
    jinit_AllBinaryTiledLayer_5(l_dataId, l_width, l_height, l_cellWidth, l_cellHeight) {
        this.jinit_Layer_2(0, 0)
        this.initFields_AllBinaryTiledLayer()
        this.f_dataId := l_dataId
        this.setLayerWidth_1(l_width)
        this.setLayerHeight_1(l_height)
        super.setPosition_3(0, 0, 0)
        this.f_cellWidth := l_cellWidth
        this.f_cellHeight := l_cellHeight
        this.f_halfWidth := ((this.getWidth_0() >> ((1) & 31)))
        this.f_halfHeight := ((this.getHeight_0() >> ((1) & 31)))
        this.f_halfCellWidth := ((l_cellWidth >> ((1) & 31)))
        this.f_halfCellHeight := ((l_cellHeight >> ((1) & 31)))
        return this
    }
    setCells_1(l_mapTwoDArray) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Start: r: ")
        l_stringBuffer.appendint_1(l_mapTwoDArray.Length)
        l_stringBuffer.append_1(" c: ")
        l_stringBuffer.appendint_1(l_mapTwoDArray[1].Length)
        l_stringBuffer.append_1(" rows: ")
        l_stringBuffer.appendint_1(this.getRows_0())
        l_stringBuffer.append_1(" columns: ")
        l_stringBuffer.appendint_1(this.getColumns_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "setCells")
        l_rows := this.getRows_0()
        l_columns := this.getColumns_0()
        l_col := 0
        jforN70279 := true
        while ((jforN70279 ? (jforN70279 := false, true) : (l_col++, true)) && ((l_col < l_columns))) {
            l_row := 0
            jforN70287 := true
            while ((jforN70287 ? (jforN70287 := false, true) : (l_row++, true)) && ((l_row < l_rows))) {
                this.setCell_3(l_col, l_row, l_mapTwoDArray[l_row + 1][l_col + 1])
            }
        }
    }
    updateCells_3(l_mapTwoDArray, l_fromTileId, l_toTileId) {
        l_rows := this.getRows_0()
        l_columns := this.getColumns_0()
        l_col := 0
        jforN70638 := true
        while ((jforN70638 ? (jforN70638 := false, true) : (l_col++, true)) && ((l_col < l_columns))) {
            l_row := 0
            jforN70646 := true
            while ((jforN70646 ? (jforN70646 := false, true) : (l_row++, true)) && ((l_row < l_rows))) {
                if ((JR.eq(l_fromTileId, l_mapTwoDArray[l_row + 1][l_col + 1]))) {
                    l_mapTwoDArray[l_row + 1][l_col + 1] := l_toTileId
                    this.setCell_3(l_col, l_row, l_mapTwoDArray[l_row + 1][l_col + 1])
                }
            }
        }
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    paint_1(l_graphics) {
    }
    paintThreed_1(l_graphics) {
    }
    getX2_0() {
        return (this.f_x + this.getWidth_0())
    }
    getY2_0() {
        return (this.f_y + this.getHeight_0())
    }
    getZ2_0() {
        return JR.d2i(((this.f_z + this.getDepth_0())))
    }
    getCellWidth_0() {
        return this.f_cellWidth
    }
    getCellHeight_0() {
        return this.f_cellHeight
    }
    getCell_2(l_col, l_row) {
        return JR.i32(-(1))
    }
    getColumns_0() {
        return JR.i32(-(1))
    }
    getRows_0() {
        return JR.i32(-(1))
    }
    setCell_3(l_col, l_row, l_tileIndex) {
    }
    getHalfWidth_0() {
        return this.f_halfWidth
    }
    getHalfHeight_0() {
        return this.f_halfHeight
    }
    getDataId_0() {
        return this.f_dataId
    }
    getHalfCellWidth_0() {
        return this.f_halfCellWidth
    }
    getHalfCellHeight_0() {
        return this.f_halfCellHeight
    }
    isOnTileLayer_2(l_column, l_row) {
        if (((((this.getColumns_0() > l_column) && (this.getRows_0() > l_row)) && (l_row >= 0)) && (l_column >= 0))) {
            return true
        } else {
            return false
        }
    }
    getAnimatedTile_1(l_animationTileIndex) {
        return l_animationTileIndex
    }
}


