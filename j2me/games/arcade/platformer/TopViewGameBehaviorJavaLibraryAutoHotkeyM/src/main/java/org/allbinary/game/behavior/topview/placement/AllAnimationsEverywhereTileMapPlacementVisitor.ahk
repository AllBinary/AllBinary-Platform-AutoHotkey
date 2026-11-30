; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview.placement

class AllAnimationsEverywhereTileMapPlacementVisitor extends TileMapPlacementVisitor {

    initFields_AllAnimationsEverywhereTileMapPlacementVisitor() {
    }

    jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0() {
        this.jinit_TileMapPlacementVisitor_0()
        this.initFields_AllAnimationsEverywhereTileMapPlacementVisitor()
        return this
    }
    visit_2(l_lastMap, l_mapData) {
        l_size := l_mapData.Length
        l_size2 := JR.i32(l_mapData[1].Length - 7)
        l_index := 0
        jforN67625 := true
        while ((jforN67625 ? (jforN67625 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_index2 := 0
            jforN67633 := true
            while ((jforN67633 ? (jforN67633 := false, true) : (l_index2 := JR.i32(l_index2 + 7), true)) && ((l_index2 < l_size2))) {
                l_mapData[l_index + 1][l_index2 + 1] := 1
                l_mapData[l_index + 1][JR.i32(l_index2 + 1) + 1] := 17
                l_mapData[l_index + 1][JR.i32(l_index2 + 2) + 1] := 33
                l_mapData[l_index + 1][JR.i32(l_index2 + 3) + 1] := 49
                l_mapData[l_index + 1][JR.i32(l_index2 + 4) + 1] := 65
                l_mapData[l_index + 1][JR.i32(l_index2 + 5) + 1] := 81
                l_mapData[l_index + 1][JR.i32(l_index2 + 6) + 1] := 97
            }
        }
    }
}


