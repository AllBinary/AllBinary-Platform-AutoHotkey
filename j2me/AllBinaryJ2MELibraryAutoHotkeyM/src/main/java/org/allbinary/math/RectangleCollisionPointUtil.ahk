; Generated Code Do Not Modify
; package org.allbinary.math

class RectangleCollisionPointUtil extends JObject {

    initFields_RectangleCollisionPointUtil() {
    }
    jinit_RectangleCollisionPointUtil_0() {
        this.jinit_JObject_0()
        this.initFields_RectangleCollisionPointUtil()
        return this
    }
    static allPointsInside_5(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list) {
        l_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        l_point := JNull
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_point := l_list.f_objectArray[l_index + 1]
            if ((!l_rectangleCollisionUtil.isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_point.getX_0(), l_point.getY_0()))) {
                return false
            }
        }
        return true
    }
    static allPointsInsideCell_7(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_list, l_xCellSize, l_yCellSize) {
        l_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        l_point := JNull
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_point := l_list.f_objectArray[l_index + 1]
            if ((!l_rectangleCollisionUtil.isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, JR.i32(l_point.getX_0() * l_xCellSize), JR.i32(l_point.getY_0() * l_yCellSize)))) {
                return false
            }
        }
        return true
    }
}


