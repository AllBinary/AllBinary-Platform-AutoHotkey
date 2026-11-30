; Generated Code Do Not Modify
; package org.allbinary.collision

class RectangleCollisionUtil extends JObject {

    initFields_RectangleCollisionUtil() {
    }
    jinit_RectangleCollisionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_RectangleCollisionUtil()
        return this
    }
    static isCollision_2_Rectangle_GPoint(l_rectangle, l_point) {
        if (((((l_point.getX_0() > (JR.i32(l_rectangle.f_x + l_rectangle.getWidth_0()))) || (l_point.getY_0() > (JR.i32(l_rectangle.f_y + l_rectangle.getHeight_0())))) || (l_point.getX_0() < l_rectangle.f_x)) || (l_point.getY_0() < l_rectangle.f_y))) {
            return false
        } else {
            return true
        }
    }
    static isCollision_2_Rectangle_Rectangle(l_rectangle1, l_rectangle2) {
        return RectangleCollisionUtil.isCollision_8(l_rectangle1.f_x, l_rectangle1.f_y, JR.i32(l_rectangle1.f_x + l_rectangle1.f_width), JR.i32(l_rectangle1.f_y + l_rectangle1.f_height), l_rectangle2.f_x, l_rectangle2.f_y, JR.i32(l_rectangle2.f_x + l_rectangle2.f_width), JR.i32(l_rectangle2.f_y + l_rectangle2.f_height))
    }
    static isCollision_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) {
        if (((((l_rect2X1 >= l_rectX2) || (l_rect2Y1 >= l_rectY2)) || (l_rect2X2 <= l_rectX1)) || (l_rect2Y2 <= l_rectY1))) {
            return false
        } else {
            return true
        }
    }
    static isCollision_2(a1, a2) {
        if (JR.isA(a1, "Rectangle") && JR.isA(a2, "GPoint"))
            return this.isCollision_2_Rectangle_GPoint(a1, a2)
        if (JR.isA(a1, "Rectangle") && JR.isA(a2, "Rectangle"))
            return this.isCollision_2_Rectangle_Rectangle(a1, a2)
        return this.isCollision_2_Rectangle_GPoint(a1, a2)
    }
}


