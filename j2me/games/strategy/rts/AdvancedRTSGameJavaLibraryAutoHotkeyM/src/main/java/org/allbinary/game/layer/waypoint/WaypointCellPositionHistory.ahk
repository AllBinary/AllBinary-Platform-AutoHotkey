; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointCellPositionHistory extends JObject {
    f_positionList := JNull
    f_layerList := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointCellPositionHistory")
            return
        WaypointCellPositionHistory.f_SINGLETON := WaypointCellPositionHistory().jinit_WaypointCellPositionHistory_0()
    }

    initFields_WaypointCellPositionHistory() {
        this.f_positionList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_layerList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_WaypointCellPositionHistory_0() {
        this.jinit_JObject_0()
        this.initFields_WaypointCellPositionHistory()
        return this
    }
    static getInstance_0() {
        return WaypointCellPositionHistory.f_SINGLETON
    }
    add_2(l_cellPosition, l_layerInterface) {
        this.f_positionList.add_1(l_cellPosition)
        this.f_layerList.add_1(l_layerInterface)
    }
    addList_2(l_list, l_layerInterface) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN68967 := true
        while ((jforN68967 ? (jforN68967 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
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
    removeLayer_1(l_layerInterface) {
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
        jforN69783 := true
        while ((jforN69783 ? (jforN69783 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            if (this.isCellPositionWithDrop_1(l_list.get_1(l_index))) {
                return true
            }
        }
        return false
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


