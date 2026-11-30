; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class TopViewCharacterBehavior extends JObject {

    initFields_TopViewCharacterBehavior() {
    }

    jinit_TopViewCharacterBehavior_0() {
        this.jinit_JObject_0()
        this.initFields_TopViewCharacterBehavior()
        return this
    }
    terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition) {
    }
    terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) {
    }
    hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) {
        l_size := l_geographicMapInterfaceArray.Length
        l_basicTopViewGeographicMapCellTypeFactory := JNull
        l_index := 0
        jforN70381 := true
        while ((jforN70381 ? (jforN70381 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[l_index + 1].getGeographicMapCellTypeFactory_0()
            if (l_basicTopViewGeographicMapCellTypeFactory.f_BLOCK_CELL_TYPE.isType_1(l_geographicMapCellTypeArray[l_index + 1])) {
                return true
            }
        }
        return false
    }
}


