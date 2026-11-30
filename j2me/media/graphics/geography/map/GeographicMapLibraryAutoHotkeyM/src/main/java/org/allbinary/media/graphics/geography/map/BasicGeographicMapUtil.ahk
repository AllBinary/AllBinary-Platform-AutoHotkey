; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class BasicGeographicMapUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGeographicMapUtil")
            return
        BasicGeographicMapUtil.f_instance := BasicGeographicMapUtil().jinit_BasicGeographicMapUtil_0()
    }

    initFields_BasicGeographicMapUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BasicGeographicMapUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicGeographicMapUtil()
        return this
    }
    static getInstance_0() {
        return BasicGeographicMapUtil.f_instance
    }
    getBorderingRow_2(l_direction, l_oldGeographicMapCellPosition) {
        l_LOCATION_CHANGE := 1
        jswN69726 := l_direction
        jsfN69726 := false
        jsdN69726 := !((jswN69726 == 0) || (jswN69726 == 1) || (jswN69726 == 2) || (jswN69726 == 3))
        Loop 1 {
        if (jsfN69726 || (jswN69726 == 0)) {
            jsfN69726 := true
                return l_oldGeographicMapCellPosition.getRow_0()
        }
        if (jsfN69726 || (jswN69726 == 1)) {
            jsfN69726 := true
                return l_oldGeographicMapCellPosition.getRow_0()
        }
        if (jsfN69726 || (jswN69726 == 2)) {
            jsfN69726 := true
                return JR.i32(l_oldGeographicMapCellPosition.getRow_0() + l_LOCATION_CHANGE)
        }
        if (jsfN69726 || (jswN69726 == 3)) {
            jsfN69726 := true
                return JR.i32(l_oldGeographicMapCellPosition.getRow_0() - l_LOCATION_CHANGE)
        }
        if (jsfN69726 || jsdN69726) {
            jsfN69726 := true
                throw JR.throwable(Exception().jinit_Exception_1("Only Four Directions"))
        }
        }
    }
    getBorderingColumn_2(l_direction, l_oldGeographicMapCellPosition) {
        l_LOCATION_CHANGE := 1
        jswN70062 := l_direction
        jsfN70062 := false
        jsdN70062 := !((jswN70062 == 0) || (jswN70062 == 1) || (jswN70062 == 2) || (jswN70062 == 3))
        Loop 1 {
        if (jsfN70062 || (jswN70062 == 0)) {
            jsfN70062 := true
                return JR.i32(l_oldGeographicMapCellPosition.getColumn_0() - l_LOCATION_CHANGE)
        }
        if (jsfN70062 || (jswN70062 == 1)) {
            jsfN70062 := true
                return JR.i32(l_oldGeographicMapCellPosition.getColumn_0() + l_LOCATION_CHANGE)
        }
        if (jsfN70062 || (jswN70062 == 2)) {
            jsfN70062 := true
                return l_oldGeographicMapCellPosition.getColumn_0()
        }
        if (jsfN70062 || (jswN70062 == 3)) {
            jsfN70062 := true
                return l_oldGeographicMapCellPosition.getColumn_0()
        }
        if (jsfN70062 || jsdN70062) {
            jsfN70062 := true
                throw JR.throwable(Exception().jinit_Exception_1("Only Four Directions"))
        }
        }
    }
    isSameCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) {
        l_fromColumn := l_fromGeographicMapCellPosition.getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition.getRow_0()
        l_goColumn := l_toGeographicMapCellPosition.getColumn_0()
        l_goRow := l_toGeographicMapCellPosition.getRow_0()
        if (((l_fromColumn == l_goColumn) && (l_fromRow == l_goRow))) {
            return true
        } else {
            return false
        }
    }
    createAllBinaryTiledLayerArray_1(l_geographicMapInterfaceArray) {
        l_tiledLayerArray := JR.newArray(l_geographicMapInterfaceArray.Length, JNull)
        return this.getAllBinaryTiledLayerArray_3(l_geographicMapInterfaceArray, l_tiledLayerArray, 0)
    }
    getAllBinaryTiledLayerArray_3(l_geographicMapInterfaceArray, l_tiledLayerArray, l_startIndex) {
        l_geographicMapInterface := JNull
        l_size := l_geographicMapInterfaceArray.Length
        l_count := 0
        l_index := JR.i32(l_size + l_startIndex)
        while ((((--l_index) >= l_startIndex))) {
            l_geographicMapInterface := l_geographicMapInterfaceArray[l_index + 1]
            l_tiledLayerArray[(l_count++) + 1] := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        }
        return l_tiledLayerArray
    }
    move_3(l_geographicMapInterfaceArray, l_dx, l_dy) {
        l_geographicMapInterface := JNull
        l_size := l_geographicMapInterfaceArray.Length
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_geographicMapInterface := l_geographicMapInterfaceArray[l_index + 1]
            l_geographicMapInterface.getAllBinaryTiledLayer_0().moveDXY_2(l_dx, l_dy)
        }
    }
    setPosition_3(l_geographicMapInterfaceArray, l_x, l_y) {
        l_geographicMapInterface := JNull
        l_size := l_geographicMapInterfaceArray.Length
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_geographicMapInterface := l_geographicMapInterfaceArray[l_index + 1]
            l_geographicMapInterface.getAllBinaryTiledLayer_0().setPosition_3(l_x, l_y, l_geographicMapInterface.getAllBinaryTiledLayer_0().getZP_0())
        }
    }
}


