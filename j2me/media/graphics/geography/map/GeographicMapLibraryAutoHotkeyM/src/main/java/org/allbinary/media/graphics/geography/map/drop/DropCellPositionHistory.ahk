; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.drop

class DropCellPositionHistory extends JObject {
    f_cellPositionFactory := JNull
    f_positionList := JNull
    f_layerList := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "DropCellPositionHistory")
            return
        DropCellPositionHistory.f_SINGLETON := DropCellPositionHistory().jinit_DropCellPositionHistory_0()
    }

    initFields_DropCellPositionHistory() {
        this.f_cellPositionFactory := CellPositionFactory.getInstance_0()
        this.f_positionList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_layerList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_DropCellPositionHistory_0() {
        this.jinit_JObject_0()
        this.initFields_DropCellPositionHistory()
        return this
    }
    static getInstance_0() {
        return DropCellPositionHistory.f_SINGLETON
    }
    add_2(l_cellPosition, l_layerInterface) {
        this.f_positionList.add_1(l_cellPosition)
        this.f_layerList.add_1(l_layerInterface)
    }
    addAll_2(l_list, l_layerInterface) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN69154 := true
        while ((jforN69154 ? (jforN69154 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.add_2(l_list.get_1(l_index), l_layerInterface)
        }
    }
    remove_1(l_cellPosition) {
        l_index := this.f_positionList.indexOf_1(l_cellPosition)
        if ((l_index >= 0)) {
            this.f_positionList.removeAt_1(l_index)
            this.f_layerList.removeAt_1(l_index)
        }
    }
    removeAll_1(l_layerInterface) {
        l_index := 0
        while ((l_index != JR.i32(-(1)))) {
            l_index := this.f_layerList.indexOf_1(l_layerInterface)
            if ((l_index >= 0)) {
                this.f_positionList.removeAt_1(l_index)
                this.f_layerList.removeAt_1(l_index)
            }
        }
    }
    clear_0() {
        this.f_positionList.clear_0()
        this.f_layerList.clear_0()
    }
    isCellPositionWithDrop_1(l_cellPosition) {
        return this.f_positionList.contains_1(l_cellPosition)
    }
    anyCellPositionWithDrop_1(l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN70005 := true
        while ((jforN70005 ? (jforN70005 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if (this.isCellPositionWithDrop_1(l_list.get_1(l_index))) {
                return true
            }
        }
        return false
    }
    getCellPositionWithDrop_1(l_list) {
        l_cellPosition := JNull
        l_index := JR.i32(l_list.size_0() - 1)
        jforN70257 := true
        while ((jforN70257 ? (jforN70257 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_cellPosition := l_list.get_1(l_index)
            if (this.isCellPositionWithDrop_1(l_cellPosition)) {
                return l_cellPosition
            }
        }
        return this.f_cellPositionFactory.f_NONE
    }
    getLayerInterface_1(l_cellPosition) {
        l_index := this.f_positionList.indexOf_1(l_cellPosition)
        if ((l_index >= 0)) {
            return this.f_layerList.get_1(l_index)
        } else {
            return AllBinaryLayer.f_NULL_ALLBINARY_LAYER
        }
    }
}


