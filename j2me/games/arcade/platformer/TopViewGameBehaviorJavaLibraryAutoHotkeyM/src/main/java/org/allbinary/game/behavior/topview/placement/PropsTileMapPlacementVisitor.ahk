; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview.placement

class PropsTileMapPlacementVisitor extends TileMapPlacementVisitor {
    f_logUtil := JNull
    f_randomFactory := JNull

    initFields_PropsTileMapPlacementVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_randomFactory := MyRandomFactory.getInstance_0()
    }

    jinit_PropsTileMapPlacementVisitor_0() {
        this.jinit_TileMapPlacementVisitor_0()
        this.initFields_PropsTileMapPlacementVisitor()
        return this
    }
    visit_2(l_lastMap, l_mapData) {
        l_layerIndex := 0
        l_tileLayer := (l_lastMap.getLayer_1(l_layerIndex))
        l_mapArray := l_tileLayer.getMapArray_0()
        l_size := l_mapData.Length
        l_size2 := l_mapData[1].Length
        l_index := 0
        jforN70344 := true
        while ((jforN70344 ? (jforN70344 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_index2 := 0
            jforN70352 := true
            while ((jforN70352 ? (jforN70352 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                if ((JR.eq(l_mapArray[l_index + 1][l_index2 + 1], 14))) {
                } else {
                    this.visit2_4(l_mapArray, l_mapData, l_index, l_index2)
                }
                if ((Mod(l_index, 7) == 0)) {
                    if ((JR.eq(l_mapArray[l_index + 1][l_index2 + 1], 19))) {
                        l_randomInt := this.f_randomFactory.getAbsoluteNextIntAllowZero_1(3)
                        if ((l_randomInt == 0)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 1
                        } else if ((l_randomInt == 1)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 81
                        } else if ((l_randomInt == 2)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 97
                        }
                    } else if ((JR.eq(l_mapArray[l_index + 1][l_index2 + 1], 17))) {
                        l_randomInt := this.f_randomFactory.getAbsoluteNextIntAllowZero_1(3)
                        if ((l_randomInt == 0)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 17
                        } else if ((l_randomInt == 1)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 81
                        } else if ((l_randomInt == 2)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 97
                        }
                    }
                }
                if ((Mod(l_index2, 7) == 0)) {
                    if ((JR.eq(l_mapArray[l_index + 1][l_index2 + 1], 34))) {
                        l_randomInt := this.f_randomFactory.getAbsoluteNextIntAllowZero_1(4)
                        if ((l_randomInt == 0)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 33
                        } else if ((l_randomInt == 1)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 65
                        } else if ((l_randomInt == 2)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 81
                        } else if ((l_randomInt == 3)) {
                            l_mapData[l_index + 1][l_index2 + 1] := 97
                        }
                    }
                }
            }
        }
    }
    visit2_4(l_mapArray, l_mapData, l_index, l_index2) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_countX := 0
        l_countY := 0
        l_index3 := JR.i32(l_index - 1)
        l_index4 := JR.i32(l_index2 - 1)
        jforN71967 := true
        while ((jforN71967 ? (jforN71967 := false, true) : (l_index4--, true)) && ((l_index4 > 0))) {
            l_index3--
            if (((l_index3 < 0) || (l_index4 < 0))) {
                return
            }
            if (((!JR.eq(l_mapArray[l_index3 + 1][l_index4 + 1], 14)) || (!JR.eq(l_mapData[l_index3 + 1][l_index4 + 1], 0)))) {
                if (((l_countX > 10) && (l_countY > 10))) {
                    l_index5 := JR.i32(l_index3 + 1)
                    jforN72187 := true
                    while ((jforN72187 ? (jforN72187 := false, true) : (l_index5++, true)) && ((l_index5 < JR.i32(l_index - 1)))) {
                        l_index6 := JR.i32(l_index4 + 1)
                        jforN72195 := true
                        while ((jforN72195 ? (jforN72195 := false, true) : (l_index6++, true)) && ((l_index6 < JR.i32(l_index2 - 1)))) {
                            if (((!JR.eq(l_mapArray[l_index5 + 1][l_index6 + 1], 14)) || (!JR.eq(l_mapData[l_index5 + 1][l_index6 + 1], 0)))) {
                                return
                            }
                        }
                    }
                    l_x := JR.i32(l_index - (JR.idiv(l_countX, 2)))
                    l_y := JR.i32(l_index2 - (JR.idiv(l_countY, 2)))
                    if (((((l_x >= 0) && (l_y >= 0)) && (l_x < l_mapData.Length)) && (l_y < l_mapData[1].Length))) {
                    }
                }
                return
            }
            l_countY++
            l_countX++
        }
    }
}


