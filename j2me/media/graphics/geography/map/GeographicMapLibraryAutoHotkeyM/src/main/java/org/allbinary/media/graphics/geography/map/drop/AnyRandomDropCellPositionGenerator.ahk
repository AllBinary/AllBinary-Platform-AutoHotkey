; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.drop

class AnyRandomDropCellPositionGenerator extends BaseDropCellPositionGenerator {
    f_list := JNull
    f_geographicMapInterface := JNull

    initFields_AnyRandomDropCellPositionGenerator() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_geographicMapInterface := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    jinit_AnyRandomDropCellPositionGenerator_0() {
        this.jinit_BaseDropCellPositionGenerator_0()
        this.initFields_AnyRandomDropCellPositionGenerator()
        return this
    }
    update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) {
        this.f_geographicMapInterface := l_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_randomFactory := MyRandomFactory.getInstance_0()
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_total := JR.i32(l_tiledLayer.getColumns_0() * l_tiledLayer.getRows_0())
        l_randomColumn := 0
        l_randomRow := 0
        l_geographicMapCellPosition := JNull
        l_index := l_total
        while ((((--l_index) >= 0))) {
            l_randomColumn := l_randomFactory.getAbsoluteNextInt_1(l_tiledLayer.getColumns_0())
            l_randomRow := l_randomFactory.getAbsoluteNextInt_1(l_tiledLayer.getRows_0())
            l_geographicMapCellPosition := l_basicGeographicMapCellPositionFactory.getAt_2(l_randomColumn, l_randomRow)
            if (this.isDropAllowedAt_1(l_geographicMapCellPosition)) {
                this.f_list.add_1(l_geographicMapCellPosition)
            }
        }
    }
    processTick_1(l_allBinaryLayerManager) {
    }
}


