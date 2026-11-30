; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackRandomDropCellPositionGenerator extends RaceTrackDropCellPositionGenerator {
    f_myRandomFactory := JNull
    f_cellsPerRowOrColumn := 0
    f_totalCells := 0
    f_rowArray := JNull
    f_columnArray := JNull
    f_cellWidth := 0
    f_cellHeight := 0
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackRandomDropCellPositionGenerator")
            return
        RaceTrackRandomDropCellPositionGenerator.f_SINGLETON := RaceTrackRandomDropCellPositionGenerator().jinit_RaceTrackRandomDropCellPositionGenerator_0()
    }

    initFields_RaceTrackRandomDropCellPositionGenerator() {
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
        this.f_cellsPerRowOrColumn := 3
        this.f_totalCells := JR.i32(this.f_cellsPerRowOrColumn * this.f_cellsPerRowOrColumn)
        this.f_rowArray := [0, 1, 2, 0, 1, 2, 0, 1, 2]
        this.f_columnArray := [0, 0, 0, 1, 1, 1, 2, 2, 2]
    }
    static getInstance_0() {
        return RaceTrackRandomDropCellPositionGenerator.f_SINGLETON
    }
    jinit_RaceTrackRandomDropCellPositionGenerator_0() {
        this.jinit_RaceTrackDropCellPositionGenerator_0()
        this.initFields_RaceTrackRandomDropCellPositionGenerator()
        return this
    }
    update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) {
        super.update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        this.f_cellWidth := JR.idiv(l_tiledLayer.getCellWidth_0(), this.f_cellsPerRowOrColumn)
        this.f_cellHeight := JR.idiv(l_tiledLayer.getCellHeight_0(), this.f_cellsPerRowOrColumn)
    }
    drop_2(l_allBinaryLayerManager, l_index) {
        l_geographicMapCellPosition := this.f_list.get_1(l_index)
        l_point := l_geographicMapCellPosition.getPoint_0()
        l_randomCell := this.f_myRandomFactory.getAbsoluteNextInt_1(this.f_totalCells)
        l_row := this.f_rowArray[l_randomCell + 1]
        l_column := this.f_columnArray[l_randomCell + 1]
        l_x := JR.i32(l_point.getX_0() + (JR.i32(l_row * this.f_cellWidth)))
        l_y := JR.i32(l_point.getY_0() + (JR.i32(l_column * this.f_cellHeight)))
        l_pickedUpLayerInterfaceFactory := DropLayerFactory.getInstance_0().getRandomInstance_0()
        l_tiledLayer := this.f_raceTrackGeographicMap.getAllBinaryTiledLayer_0()
        l_pickupLayer := PickupLayerCircularStaticPool.getInstance_0().getInstanceXYZ_4(l_pickedUpLayerInterfaceFactory, l_x, l_y, JR.i32(l_tiledLayer.getZP_0() + 3))
        l_pickupLayer.setTiledLayer_1(l_tiledLayer)
        l_allBinaryLayerManager.append_1(l_pickupLayer)
    }
}


