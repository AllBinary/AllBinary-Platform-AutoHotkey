; Generated Code Do Not Modify
; package org.allbinary.math

class RectangleCollisionUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RectangleCollisionUtil")
            return
        RectangleCollisionUtil.f_instance := RectangleCollisionUtil().jinit_RectangleCollisionUtil_0()
    }

    initFields_RectangleCollisionUtil() {
    }
    static getInstance_0() {
        return RectangleCollisionUtil.f_instance
    }
    jinit_RectangleCollisionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_RectangleCollisionUtil()
        return this
    }
    isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) {
        if (((((l_rect2X1 >= l_rectX2) || (l_rect2Y1 >= l_rectY2)) || (l_rect2X2 <= l_rectX1)) || (l_rect2Y2 <= l_rectY1))) {
            return false
        } else {
            return true
        }
    }
    isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_x, l_y) {
        if (((((l_x >= l_rectX2) || (l_y >= l_rectY2)) || (l_x <= l_rectX1)) || (l_y <= l_rectY1))) {
            return false
        } else {
            return true
        }
    }
}


