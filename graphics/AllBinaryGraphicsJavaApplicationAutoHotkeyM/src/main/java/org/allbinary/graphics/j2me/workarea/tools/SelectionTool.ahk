; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class SelectionTool extends JObject {
    static jinterfaces := " GraphicItemInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_canvasJPanel := JNull
    f_active := false
    f_controlIdDown := false
    f_rectColor := JNull
    f_startPoint := JNull
    f_endPoint := JNull
    static f_NAME := "Selection Tool"

    initFields_SelectionTool() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_active := true
        this.f_rectColor := Color().jinit_Color_1(BasicColorFactory.getInstance_0().f_RED.intValue_0())
        this.f_startPoint := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_endPoint := this.f_startPoint
    }
    jinit_SelectionTool_1(l_canvasJPanel) {
        this.jinit_JObject_0()
        this.initFields_SelectionTool()
        this.f_canvasJPanel := l_canvasJPanel
        return this
    }
    setColor_1(l_color) {
    }
    getTreeNode_0() {
        return JNull
    }
    getPointsInterface_0() {
        return JNull
    }
    setPointsInterface_1(l_points) {
    }
    isValid_0() {
        return true
    }
    isActive_0() {
        return this.f_active
    }
    deactivate_0() {
    }
    activate_0() {
    }
    setFulcrumPoint_1(l_point) {
    }
    translate_2(l_x, l_y) {
    }
    setRotate_1(l_theta) {
    }
    addRotate_1(l_theta) {
    }
    setAngle_1(l_angle) {
    }
    addAngle_1(l_angle) {
    }
    getAngle_0() {
        return 0.0
    }
    makeSelection_0() {
        l_xRect := this.getXRect_0()
        l_xRect2 := (Math.abs_1(JR.i32(this.f_endPoint.getX_0() - this.f_startPoint.getX_0())) + l_xRect)
        l_yRect := this.getYRect_0()
        l_yRect2 := (Math.abs_1(JR.i32(this.f_endPoint.getY_0() - this.f_startPoint.getY_0())) + l_yRect)
        l_hashMap := this.f_canvasJPanel.getGraphicItemHashMap_0()
        l_graphicItemArray := l_hashMap.keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN77282 := true
        while ((jforN77282 ? (jforN77282 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_hashMap.get_1(l_graphicItemArray[l_index + 1])
            if ((JR.eq(l_item.getName_0(), LinesGraphicItem.getStaticName_0()))) {
                if (RectangleCollisionPointUtil.allPointsInsideCell_7(l_xRect, l_yRect, l_xRect2, l_yRect2, l_item.getPointsInterface_0().getPoints_0(), this.f_canvasJPanel.getXPixelsPerWorkAreaPixel_0(), this.f_canvasJPanel.getYPixelsPerWorkAreaPixel_0())) {
                    l_item.setColor_1(Color.f_YELLOW)
                    l_item.activate_0()
                } else if ((!this.f_controlIdDown)) {
                    l_item.setColor_1(Color.f_WHITE)
                    l_item.deactivate_0()
                }
            }
        }
    }
    getXRect_0() {
        l_xDiff := JR.i32(this.f_endPoint.getX_0() - this.f_startPoint.getX_0())
        l_xRect := this.f_startPoint.getX_0()
        if ((l_xDiff < 0)) {
            l_xRect := this.f_endPoint.getX_0()
        }
        return l_xRect
    }
    getYRect_0() {
        l_yDiff := JR.i32(this.f_endPoint.getY_0() - this.f_startPoint.getY_0())
        l_yRect := this.f_startPoint.getY_0()
        if ((l_yDiff < 0)) {
            l_yRect := this.f_endPoint.getY_0()
        }
        return l_yRect
    }
    paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y) {
        l_g.setColor_1(this.f_rectColor)
        l_xRect := this.getXRect_0()
        l_width := Math.abs_1(JR.i32(this.f_endPoint.getX_0() - this.f_startPoint.getX_0()))
        l_yRect := this.getYRect_0()
        l_height := Math.abs_1(JR.i32(this.f_endPoint.getY_0() - this.f_startPoint.getY_0()))
        l_g.drawRect_4(l_xRect, l_yRect, l_width, l_height)
    }
    toDom_1(l_canvasDom) {
        return JNull
    }
    removePoint_0() {
        return JNull
    }
    addPoint_1(l_point) {
    }
    getName_0() {
        return SelectionTool.f_NAME
    }
    static getStaticName_0() {
        return SelectionTool.f_NAME
    }
    mouseClicked_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
    }
    mouseMoved_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
    }
    mouseEntered_1(l_mouseEvent) {
    }
    mouseExited_1(l_mouseEvent) {
    }
    mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, MouseStrings.getInstance_0().f_MOUSE_PRESSED)
        this.f_startPoint := PointFactory.getInstance_0().createXY_2(l_mouseEvent.getX_0(), l_mouseEvent.getY_0())
        this.f_endPoint := this.f_startPoint
    }
    mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, MouseStrings.getInstance_0().f_MOUSE_RELEASED)
        this.f_endPoint := PointFactory.getInstance_0().createXY_2(l_mouseEvent.getX_0(), l_mouseEvent.getY_0())
        this.f_active := false
        this.makeSelection_0()
    }
    mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
        this.f_endPoint := PointFactory.getInstance_0().createXY_2(l_mouseEvent.getX_0(), l_mouseEvent.getY_0())
    }
    keyPressed_1(l_keyEvent) {
        if ((JR.eq(l_keyEvent.getKeyCode_0(), l_keyEvent.f_VK_CONTROL))) {
            this.f_controlIdDown := true
        }
    }
    keyReleased_1(l_keyEvent) {
        if ((JR.eq(l_keyEvent.getKeyCode_0(), l_keyEvent.f_VK_CONTROL))) {
            this.f_controlIdDown := false
        }
    }
    keyTyped_1(l_keyEvent) {
    }
    duplicate_0() {
        return JNull
    }
}


