; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPosition extends GeographicMapCellPosition {
    f_geologicalResource := JNull

    initFields_GeologicalGeographicMapCellPosition() {
    }
    jinit_GeologicalGeographicMapCellPosition_7(l_column, l_row, l_columns, l_rows, l_width, l_height, l_geologicalResource) {
        this.jinit_GeographicMapCellPosition_6(l_column, l_row, l_columns, l_rows, l_width, l_height)
        this.initFields_GeologicalGeographicMapCellPosition()
        this.f_geologicalResource := l_geologicalResource
        return this
    }
    getGeologicalResource_0() {
        return this.f_geologicalResource
    }
}


