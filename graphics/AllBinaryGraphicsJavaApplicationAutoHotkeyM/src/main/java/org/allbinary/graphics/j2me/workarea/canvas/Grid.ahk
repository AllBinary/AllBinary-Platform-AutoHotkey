; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas

class Grid extends JObject {
    f_grid := JNull
    f_isGridOn := false
    f_isGridPossible := false
    f_zoom := 0
    f_isChanged := false

    initFields_Grid() {
        this.f_isGridOn := true
        this.f_isGridPossible := false
        this.f_zoom := 3
        this.f_isChanged := true
    }
    jinit_Grid_0() {
        this.jinit_JObject_0()
        this.initFields_Grid()
        return this
    }
    jinit_Grid_1(l_grid) {
        this.jinit_JObject_0()
        this.initFields_Grid()
        this.f_grid := l_grid.f_grid
        this.showGrid_1(l_grid.f_isGridOn)
        this.f_isGridPossible := l_grid.f_isGridPossible
        this.setZoom_1(l_grid.getZoom_0())
        return this
    }
    isGridOn_0() {
        return this.f_isGridOn
    }
    isGridPossible_0() {
        return this.f_isGridPossible
    }
    getGrid_0() {
        return this.f_grid
    }
    getZoom_0() {
        return this.f_zoom
    }
    showGrid_1(l_value) {
        this.f_isGridOn := l_value
    }
    setZoom_1(l_zoom) {
        this.f_zoom := l_zoom
        if ((this.f_zoom < 1)) {
            l_zoom := 1
        }
        this.f_isChanged := true
    }
}


