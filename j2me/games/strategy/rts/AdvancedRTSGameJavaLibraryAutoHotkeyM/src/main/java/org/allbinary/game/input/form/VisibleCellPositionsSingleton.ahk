; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class VisibleCellPositionsSingleton extends JObject {
    static jinterfaces := " BuildingEventListenerInterface ScrollMapEventListenerInterface "
    f_stationaryVisibleCellPositions := JNull
    f_visibleCellPositions := JNull
    f_currentlyVisibleCellPositions := JNull
    f_ALL_VISIBLE_TILEDLAYER := JNull
    f_simpleTiledLayer := JNull
    f_paintSimpleTiledLayer := JNull
    f_currentIndex := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VisibleCellPositionsSingleton")
            return
        VisibleCellPositionsSingleton.f_instance := VisibleCellPositionsSingleton().jinit_VisibleCellPositionsSingleton_0()
    }

    initFields_VisibleCellPositionsSingleton() {
        this.f_stationaryVisibleCellPositions := NullUtil.getInstance_0().f_NULL_SHORT_ARRAY_ARRAY
        this.f_visibleCellPositions := NullUtil.getInstance_0().f_NULL_SHORT_ARRAY_ARRAY
        this.f_currentlyVisibleCellPositions := NullUtil.getInstance_0().f_NULL_SHORT_ARRAY_ARRAY
        this.f_ALL_VISIBLE_TILEDLAYER := SimpleTiledLayer().jinit_SimpleTiledLayer_4(0, 0, 0, 0)
        this.f_simpleTiledLayer := this.f_ALL_VISIBLE_TILEDLAYER
        this.f_paintSimpleTiledLayer := this.f_ALL_VISIBLE_TILEDLAYER
    }
    static getInstance_0() {
        return VisibleCellPositionsSingleton.f_instance
    }
    jinit_VisibleCellPositionsSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_VisibleCellPositionsSingleton()
        LocalPlayerBuildingEventHandler.getInstance_0().addListenerInterface_1(this)
        ScrollMapEventHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    init_1(l_simpleTiledLayer) {
        this.f_paintSimpleTiledLayer := this.f_ALL_VISIBLE_TILEDLAYER
        this.f_currentIndex := 0
        l_rows := l_simpleTiledLayer.getRows_0()
        l_columns := l_simpleTiledLayer.getColumns_0()
        this.f_stationaryVisibleCellPositions := JR.newArray2(l_rows, l_columns, 0)
        this.f_visibleCellPositions := JR.newArray2(l_rows, l_columns, 0)
        this.f_currentlyVisibleCellPositions := JR.newArray2(l_rows, l_columns, 0)
        this.setSimpleTiledLayer_1(l_simpleTiledLayer)
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onBuildingEvent_1(l_event) {
        this.f_paintSimpleTiledLayer := this.f_simpleTiledLayer
    }
    onMoveEvent_1(l_scrollMapEvent) {
        this.move_2(l_scrollMapEvent.getDx_0(), l_scrollMapEvent.getDy_0())
    }
    addStationaryCellPositions_1(l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN71102 := true
        while ((jforN71102 ? (jforN71102 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_cellPosition := l_list.get_1(l_index)
            this.f_stationaryVisibleCellPositions[l_cellPosition.getRow_0() + 1][l_cellPosition.getColumn_0() + 1]++
        }
    }
    removeStationaryCellPositions_1(l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN71365 := true
        while ((jforN71365 ? (jforN71365 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_cellPosition := l_list.get_1(l_index)
            this.f_stationaryVisibleCellPositions[l_cellPosition.getRow_0() + 1][l_cellPosition.getColumn_0() + 1]--
        }
    }
    update_0() {
        if ((this.f_currentIndex == 0)) {
            l_temp := this.f_currentlyVisibleCellPositions
            this.f_currentlyVisibleCellPositions := this.f_visibleCellPositions
            this.f_visibleCellPositions := l_temp
            l_index := JR.i32(this.f_visibleCellPositions.Length - 1)
            jforN71766 := true
            while ((jforN71766 ? (jforN71766 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_index2 := JR.i32(this.f_visibleCellPositions[1].Length - 1)
                jforN71774 := true
                while ((jforN71774 ? (jforN71774 := false, true) : (l_index2--, true)) && ((l_index2 >= 0))) {
                    this.f_visibleCellPositions[l_index + 1][l_index2 + 1] := this.f_stationaryVisibleCellPositions[l_index + 1][l_index2 + 1]
                }
            }
        }
        this.f_currentIndex++
        if ((this.f_currentIndex > 10)) {
            this.f_currentIndex := 0
        }
    }
    shouldProcess_0() {
        if ((this.f_currentIndex == 0)) {
            return true
        } else {
            return false
        }
    }
    addCellPositions_1(l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN72230 := true
        while ((jforN72230 ? (jforN72230 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_cellPosition := l_list.get_1(l_index)
            this.f_visibleCellPositions[l_cellPosition.getRow_0() + 1][l_cellPosition.getColumn_0() + 1]++
        }
    }
    isVisible_1(l_cellPosition) {
        if ((this.f_visibleCellPositions[l_cellPosition.getRow_0() + 1][l_cellPosition.getColumn_0() + 1] > 0)) {
            return true
        } else {
            return false
        }
    }
    move_2(l_dx, l_dy) {
        this.getSimpleTiledLayer_0().moveDXY_2(l_dx, l_dy)
    }
    paint_1(l_graphics) {
        this.f_paintSimpleTiledLayer.paint_2(l_graphics, this.f_currentlyVisibleCellPositions)
    }
    setSimpleTiledLayer_1(l_simpleTiledLayer) {
        this.f_simpleTiledLayer := l_simpleTiledLayer
    }
    getSimpleTiledLayer_0() {
        return this.f_simpleTiledLayer
    }
}


