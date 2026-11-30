; Generated Code Do Not Modify
; package org.allbinary.game.layer.geographic.map

class MiniMapLayer extends AllBinaryLayer {
    static jinterfaces := " GeographicMapCellPositionEventListenerInterface "
    f_allBinaryTiledLayer := JNull
    f_geographicMapCellPositionFactory := JNull
    f_list := JNull
    f_basicColorList := JNull
    f_positionList := JNull
    f_animationInterface := JNull

    initFields_MiniMapLayer() {
    }
    jinit_MiniMapLayer_2(l_geographicMapInterface, l_viewPosition) {
        this.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(0, l_viewPosition.getY_0()), l_geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), l_geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), l_viewPosition)
        this.initFields_MiniMapLayer()
        this.f_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        this.f_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        this.f_animationInterface := CircleFilledAnimation().jinit_CircleFilledAnimation_3(this.f_allBinaryTiledLayer.getCellWidth_0(), this.f_allBinaryTiledLayer.getCellHeight_0(), BasicColorFactory.getInstance_0().f_WHITE)
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_basicColorList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_positionList := BasicArrayListD().jinit_BasicArrayListD_0()
        GeographicMapCellPositionEventHandler.getInstance_0().addListener_1(this)
        this.init_0()
        return this
    }
    init_0() {
        this.f_allBinaryTiledLayer.setPosition_3(this.f_x, this.f_y, this.f_z)
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onRemoveGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent) {
        l_colorCompositeInterface := l_geographicMapCellPositionEvent.getSource_0()
        l_index := this.f_list.indexOf_1(l_colorCompositeInterface)
        if ((l_index >= 0)) {
            this.f_list.removeAt_1(l_index)
            this.f_basicColorList.removeAt_1(l_index)
            this.f_positionList.removeAt_1(l_index)
        }
    }
    onGeographicMapCellPositionEvent_1(l_geographicMapCellPositionEvent) {
        l_colorCompositeInterface := l_geographicMapCellPositionEvent.getSource_0()
        l_layerIndex := JR.i32(-(1))
        l_size := this.f_list.size_0()
        l_nextColorCompositeInterface := JNull
        l_index := 0
        jforN73847 := true
        while ((jforN73847 ? (jforN73847 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextColorCompositeInterface := this.f_list.get_1(l_index)
            if ((JR.eq(l_nextColorCompositeInterface, l_colorCompositeInterface))) {
                l_layerIndex := l_index
                break
            }
        }
        l_geographicMapCellPosition := this.f_geographicMapCellPositionFactory.getInstance_1(l_geographicMapCellPositionEvent.getGeographicMapCellPosition_0())
        l_point := l_geographicMapCellPosition.getPoint_0()
        if ((l_layerIndex == JR.i32(-(1)))) {
            this.f_list.add_1(l_colorCompositeInterface)
            l_basicColor := l_colorCompositeInterface.getBasicColorP_0()
            this.f_basicColorList.add_1(l_basicColor)
            this.f_positionList.add_1(l_point)
            l_layerIndex := JR.i32(this.f_basicColorList.size_0() - 1)
        } else {
            this.f_positionList.set_2(l_layerIndex, l_point)
        }
    }
    paintDots_1(l_graphics) {
        l_localPositionList := this.f_positionList
        l_localBasicColorList := this.f_basicColorList
        l_length := l_localPositionList.size_0()
        l_point := JNull
        l_basicColor := JNull
        l_index := l_length
        while ((((--l_index) >= 0))) {
            l_point := l_localPositionList.get_1(l_index)
            l_basicColor := l_localBasicColorList.get_1(l_index)
            l_graphics.setColor_1(l_basicColor.intValue_0())
            this.f_animationInterface.setBasicColorP_1(l_basicColor)
            this.f_animationInterface.paintXY_3(l_graphics, (l_point.getX_0() + this.f_x), (l_point.getY_0() + this.f_y))
        }
    }
    paint_1(l_graphics) {
        this.f_allBinaryTiledLayer.paint_1(l_graphics)
        this.paintDots_1(l_graphics)
    }
}


