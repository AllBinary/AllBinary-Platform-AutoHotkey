; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPositionFactory extends JObject {
    static jinterfaces := " GeographicMapCellPositionFactoryInterface "
    f_resourcePerMapCellType := JNull

    initFields_GeologicalGeographicMapCellPositionFactory() {
    }
    jinit_GeologicalGeographicMapCellPositionFactory_1(l_resourcePerMapCellType) {
        this.jinit_JObject_0()
        this.initFields_GeologicalGeographicMapCellPositionFactory()
        this.f_resourcePerMapCellType := l_resourcePerMapCellType
        return this
    }
    getInstance_7(l_geographicMapInterface, l_i_column, l_i_row, l_columns, l_rows, l_width, l_height) {
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_resources := JR.i32(this.f_resourcePerMapCellType[l_tiledLayer.getCell_2(l_i_column, l_i_row) + 1] + MyRandomFactory.getInstance_0().getAbsoluteNextInt_1(1000))
        return GeologicalGeographicMapCellPosition().jinit_GeologicalGeographicMapCellPosition_7(l_i_column, l_i_row, l_columns, l_rows, l_width, l_height, GeologicalResource().jinit_GeologicalResource_1(l_resources))
    }
}


