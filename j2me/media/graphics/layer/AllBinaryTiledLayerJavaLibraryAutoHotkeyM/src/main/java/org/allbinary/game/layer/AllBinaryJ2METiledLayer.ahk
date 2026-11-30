; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AllBinaryJ2METiledLayer extends AllBinaryTiledLayer {
    f_tiledLayerP := JNull
    f_debugColor := 0
    f_font2 := JNull

    initFields_AllBinaryJ2METiledLayer() {
        this.f_font2 := Font.getFont_3(Font.f_FACE_SYSTEM, Font.f_STYLE_PLAIN, 4)
    }
    jinit_AllBinaryJ2METiledLayer_4(l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor) {
        this.jinit_AllBinaryTiledLayer_5(l_dataId, l_tiledLayer.getWidth_0(), l_tiledLayer.getHeight_0(), l_tiledLayer.getCellWidth_0(), l_tiledLayer.getCellHeight_0())
        this.initFields_AllBinaryJ2METiledLayer()
        this.f_tiledLayerP := l_tiledLayer
        this.f_debugColor := l_debugColor
        this.setCells_1(l_mapTwoDArray)
        return this
    }
    paint_1(l_graphics) {
        this.f_tiledLayerP.paint_1(l_graphics)
    }
    paintDebug_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_graphics.setFont_1(this.f_font2)
        l_graphics.setColor_1(this.f_debugColor)
        l_x := this.f_tiledLayerP.getX_0()
        l_y := this.f_tiledLayerP.getY_0()
        l_firstColumn := 0
        l_firstRow := 0
        l_totalColumns := this.f_tiledLayerP.getColumns_0()
        l_totalRows := this.f_tiledLayerP.getRows_0()
        l_x0 := l_x
        l_tile := 0
        l_tileHeight := this.f_tiledLayerP.getCellHeight_0()
        l_tileWidth := this.f_tiledLayerP.getCellWidth_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_rowIndex := l_firstRow
        jforN70559 := true
        while ((jforN70559 ? (jforN70559 := false, true) : (l_rowIndex++, l_y := JR.i32(l_y + l_tileHeight), true)) && ((l_rowIndex < l_totalRows))) {
            l_x := l_x0
            l_columnIndex := l_firstColumn
            jforN70592 := true
            while ((jforN70592 ? (jforN70592 := false, true) : (l_columnIndex++, l_x := JR.i32(l_x + l_tileWidth), true)) && ((l_columnIndex < l_totalColumns))) {
                l_tile := this.f_tiledLayerP.getCell_2(l_columnIndex, l_rowIndex)
                if ((l_tile < 0)) {
                    l_tile := this.f_tiledLayerP.getAnimatedTile_1(l_tile)
                }
                if ((l_tile == 0)) {
                    continue
                }
                l_tile--
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_graphics.drawString_4(l_stringMaker.appendint_1(l_columnIndex).append_1(l_commonSeps.f_COMMA).appendint_1(l_rowIndex).append_1(l_commonSeps.f_COLON).appendint_1(l_tile).toString_0(), JR.i32(l_x + 5), JR.i32(l_y + 10), 0)
            }
        }
        l_graphics.setFont_1(l_font)
    }
    moveDXY_2(l_dx, l_dy) {
        this.f_tiledLayerP.move_2(l_dx, l_dy)
        super.moveDXY_2(JR.i32(-(l_dx)), JR.i32(-(l_dy)))
    }
    setPosition_3(l_x, l_y, l_z) {
        this.f_tiledLayerP.setPosition_2(l_x, l_y)
        super.setPosition_3(JR.i32(-(l_x)), JR.i32(-(l_y)), l_z)
    }
    getTiledLayer_0() {
        return this.f_tiledLayerP
    }
    getCellWidth_0() {
        return this.f_tiledLayerP.getCellWidth_0()
    }
    getCellHeight_0() {
        return this.f_tiledLayerP.getCellHeight_0()
    }
    getCell_2(l_col, l_row) {
        return this.f_tiledLayerP.getCell_2(l_col, l_row)
    }
    getColumns_0() {
        return this.f_tiledLayerP.getColumns_0()
    }
    getRows_0() {
        return this.f_tiledLayerP.getRows_0()
    }
    setCell_3(l_col, l_row, l_index) {
        this.f_tiledLayerP.setCell_3(l_col, l_row, l_index)
    }
    getAnimatedTile_1(l_animationTileIndex) {
        return this.f_tiledLayerP.getAnimatedTile_1(l_animationTileIndex)
    }
}


