; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class NonPlayerTopViewCharacterBehavior extends TopViewCharacterBehavior {
    f_geographicMapBehavior := JNull
    f_CLIFF := JNull

    initFields_NonPlayerTopViewCharacterBehavior() {
        this.f_geographicMapBehavior := MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0()
        this.f_CLIFF := BasicTerrainInfo().jinit_BasicTerrainInfo_1(AngleFactory.getInstance_0().f_DOWN)
    }

    jinit_NonPlayerTopViewCharacterBehavior_0() {
        this.jinit_TopViewCharacterBehavior_0()
        this.initFields_NonPlayerTopViewCharacterBehavior()
        return this
    }
    terrainEvent_7(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) {
        l_maxColumns := l_geographicMapInterfaceArray[1].getAllBinaryTiledLayer_0().getColumns_0()
        if (((l_geographicMapCellPosition.getColumn_0() > 0) && (l_geographicMapCellPosition.getColumn_0() < l_maxColumns))) {
            l_nextTerrainGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
            l_geographicMapCellPositionFactory := l_geographicMapInterfaceArray[1].getGeographicMapCellPositionFactory_0()
            if ((JR.eq(l_direction, DirectionFactory.getInstance_0().f_LEFT))) {
                l_nextTerrainGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_geographicMapCellPosition.getColumn_0() - 1), l_geographicMapCellPosition.getRow_0())
            } else if ((JR.eq(l_direction, DirectionFactory.getInstance_0().f_RIGHT))) {
                l_nextTerrainGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_geographicMapCellPosition.getColumn_0() + 1), l_geographicMapCellPosition.getRow_0())
            }
            this.f_geographicMapBehavior.getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_nextTerrainGeographicMapCellPosition)
            l_hasSolidBlock := this.hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
            if ((!l_hasSolidBlock)) {
                l_terrainEvent := TerrainEventCircularStaticPool.getInstance_0().getNext_1(this.f_CLIFF)
                TerrainEventHandler.getInstance_1(l_layer).fireEvent_1(l_terrainEvent)
            }
        }
    }
    terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) {
        l_layer.moveDXY_2(l_x, l_y)
    }
}


