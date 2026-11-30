; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LayerPlacer extends JObject {
    f_enumerationUtil := JNull
    f_layerInterfaceVisitor := JNull
    f_dimension := JNull

    initFields_LayerPlacer() {
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
    }
    jinit_LayerPlacer_2(l_layerInterfaceVisitor, l_dimension) {
        this.jinit_JObject_0()
        this.initFields_LayerPlacer()
        this.f_layerInterfaceVisitor := l_layerInterfaceVisitor
        this.f_dimension := l_dimension
        return this
    }
    processList_1(l_list) {
        l_size := l_list.size_0()
        l_layerPlacementInterface := JNull
        l_index := 0
        jforN70013 := true
        while ((jforN70013 ? (jforN70013 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerPlacementInterface := l_list.f_objectArray[l_index + 1]
            this.process_1(l_layerPlacementInterface)
        }
    }
    process_1(l_layerPlacementInterface) {
        l_relativePoint := this.getPoint_1(l_layerPlacementInterface)
        l_layerInterfaceFactory := LayerInterfaceFactory.getInstance_0()
        l_hashtable := l_layerPlacementInterface.getInstance_0()
        l_enumeration := l_hashtable.keys_0()
        l_point := JNull
        l_layerHashtable := JNull
        l_x := 0
        l_y := 0
        l_z := 0
        l_layerInterface := JNull
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_point := this.f_enumerationUtil.nextElement_1(l_enumeration)
            l_layerHashtable := l_hashtable.get_1(l_point)
            l_x := JR.i32(l_point.getX_0() + l_relativePoint.getX_0())
            l_y := JR.i32(l_point.getY_0() + l_relativePoint.getY_0())
            l_z := JR.i32(l_point.getZ_0() + l_relativePoint.getZ_0())
            l_layerInterface := l_layerInterfaceFactory.getNexInstance_4(l_layerHashtable, l_x, l_y, l_z)
            this.f_layerInterfaceVisitor.visit_1(l_layerInterface)
        }
    }
    getPoint_1(l_layerPlacementInterface) {
        l_pointFactory := PointFactory.getInstance_0()
        l_layerPlacementType := l_layerPlacementInterface.getLayerType_0()
        if ((JR.eq(l_layerPlacementType, LayerPlacementTypeFactory.getInstance_0().f_MAP))) {
            l_width := l_layerPlacementInterface.getWidth_0()
            l_height := l_layerPlacementInterface.getHeight_0()
            l_x := (JR.idiv((JR.i32(this.f_dimension.getX_0() - l_width)), 2))
            l_y := (JR.idiv((JR.i32(this.f_dimension.getY_0() - l_height)), 2))
            return l_pointFactory.createXY_2(l_x, l_y)
        } else if ((JR.eq(l_layerPlacementType, LayerPlacementTypeFactory.getInstance_0().f_UP))) {
            l_width := l_layerPlacementInterface.getWidth_0()
            l_height := l_layerPlacementInterface.getHeight_0()
            l_x := (JR.idiv((JR.i32(this.f_dimension.getX_0() - l_width)), 2))
            l_y := JR.i32(-(l_height))
            return l_pointFactory.createXY_2(l_x, l_y)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("PlacementType Not Recognized"))
        }
    }
}


