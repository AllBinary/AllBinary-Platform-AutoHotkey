; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class CachingGeographicMapCellPositionFactory extends BasicGeographicMapCellPositionFactory {

    initFields_CachingGeographicMapCellPositionFactory() {
    }
    jinit_CachingGeographicMapCellPositionFactory_1(l_geographicMapInterface) {
        this.jinit_BasicGeographicMapCellPositionFactory_1(l_geographicMapInterface)
        this.initFields_CachingGeographicMapCellPositionFactory()
        return this
    }
    createInstance_4(l_i_column, l_i_row, l_width, l_height) {
        l_hashtable := GeographicMapCellPositionFactory.getHashtable_0()
        l_cellPositionKey := CellPosition.toStringColRow_2(l_i_column, l_i_row)
        l_cellPositionCanBeNull := l_hashtable.get_1(l_cellPositionKey)
        if ((l_cellPositionCanBeNull == JNull)) {
            l_cellPositionCanBeNull := this.f_geographicMapCellPositionFactoryInterface.getInstance_7(this.f_geographicMapInterface, l_i_column, l_i_row, this.getColumns_0(), this.getRows_0(), l_width, l_height)
            this.f_geographicMapCellPositionArray[l_i_row + 1][l_i_column + 1] := l_cellPositionCanBeNull
            l_hashtable.put_2(l_cellPositionKey, l_cellPositionCanBeNull)
        }
        return l_cellPositionCanBeNull
    }
}


