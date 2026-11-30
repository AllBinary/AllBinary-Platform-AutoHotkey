; Generated Code Do Not Modify
; package org.allbinary.game.layer.geographic.map

class LayerCoveringCellPositionsUtil extends JObject {
    f_cellPositionsUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerCoveringCellPositionsUtil")
            return
        LayerCoveringCellPositionsUtil.f_instance := LayerCoveringCellPositionsUtil().jinit_LayerCoveringCellPositionsUtil_0()
    }

    initFields_LayerCoveringCellPositionsUtil() {
        this.f_cellPositionsUtil := CellPositionsUtil.getInstance_0()
    }

    jinit_LayerCoveringCellPositionsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LayerCoveringCellPositionsUtil()
        return this
    }
    static getInstance_0() {
        return LayerCoveringCellPositionsUtil.f_instance
    }
    getAllXY_5(l_geographicMapInterface, l_layerInterface, l_x, l_y, l_reusableList) {
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2(l_x, l_y)
        return this.getAll_4(l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList)
    }
    getAll_4(l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList) {
        l_reusableList.clear_0()
        l_columns := JR.idiv(l_layerInterface.getWidth_0(), l_geographicMapInterface.getAllBinaryTiledLayer_0().getCellWidth_0())
        l_rows := JR.idiv(l_layerInterface.getHeight_0(), l_geographicMapInterface.getAllBinaryTiledLayer_0().getCellHeight_0())
        if ((l_columns == 0)) {
            l_columns := 1
        }
        if ((l_rows == 0)) {
            l_rows := 1
        }
        return this.f_cellPositionsUtil.getAll_5(l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_columns, l_rows, l_reusableList)
    }
}


