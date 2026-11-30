; Generated Code Do Not Modify
; package org.allbinary.game.layer.geographic.map

class LayerPartialCellPositionsUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerPartialCellPositionsUtil")
            return
        LayerPartialCellPositionsUtil.f_instance := LayerPartialCellPositionsUtil().jinit_LayerPartialCellPositionsUtil_0()
    }

    initFields_LayerPartialCellPositionsUtil() {
    }

    jinit_LayerPartialCellPositionsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LayerPartialCellPositionsUtil()
        return this
    }
    getAll_3(l_geographicMapInterface, l_layerInterface, l_reusableList) {
        l_reusableList.clear_0()
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(l_layerInterface.getXP_0(), l_layerInterface.getYP_0())
        l_topRightGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getWidth_0()), l_layerInterface.getYP_0())
        l_bottomLeftGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(l_layerInterface.getXP_0(), JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHeight_0()))
        l_bottomRightGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getWidth_0()), JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHeight_0()))
        if ((!JR.eq(l_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_reusableList.add_1(l_topLeftGeographicMapCellPosition)
        }
        if (((!JR.eq(l_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.eq(l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_topRightGeographicMapCellPosition)
        }
        if (((!JR.eq(l_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!l_reusableList.contains_1(l_bottomLeftGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_bottomLeftGeographicMapCellPosition)
        }
        if (((!JR.eq(l_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!l_reusableList.contains_1(l_bottomRightGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_bottomRightGeographicMapCellPosition)
        }
        return l_reusableList
    }
    getAllDXY_5(l_geographicMapInterface, l_layerInterface, l_dx, l_dy, l_reusableList) {
        l_reusableList.clear_0()
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(l_layerInterface.getXP_0() + l_dx), JR.i32(l_layerInterface.getYP_0() + l_dy))
        l_topRightGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getWidth_0()) + l_dx), JR.i32(l_layerInterface.getYP_0() + l_dy))
        l_bottomLeftGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(l_layerInterface.getXP_0() + l_dx), JR.i32(JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHeight_0()) + l_dy))
        l_bottomRightGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(JR.i32(JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getWidth_0()) + l_dx), JR.i32(JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHeight_0()) + l_dy))
        if ((!JR.eq(l_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_reusableList.add_1(l_topLeftGeographicMapCellPosition)
        }
        if (((!JR.eq(l_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.eq(l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_topRightGeographicMapCellPosition)
        }
        if (((!JR.eq(l_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!l_reusableList.contains_1(l_bottomLeftGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_bottomLeftGeographicMapCellPosition)
        }
        if (((!JR.eq(l_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!l_reusableList.contains_1(l_bottomRightGeographicMapCellPosition)))) {
            l_reusableList.add_1(l_bottomRightGeographicMapCellPosition)
        }
        return l_reusableList
    }
    static getInstance_0() {
        return LayerPartialCellPositionsUtil.f_instance
    }
}


