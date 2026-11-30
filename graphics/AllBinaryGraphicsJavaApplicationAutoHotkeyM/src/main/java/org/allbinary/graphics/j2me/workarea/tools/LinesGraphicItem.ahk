; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class LinesGraphicItem extends JObject {
    static jinterfaces := " GraphicItemInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameInputStrings := JNull
    f_treeNode := JNull
    f_pointTreeNodeVector := JNull
    f_currentMousePoint := JNull
    f_fulcrumPoint := JNull
    f_active := false
    f_theta := 0.0
    f_color := JNull
    f_points := JNull
    static f_RECT := "rect"
    static f_ARC := "arc"
    static f_STRING := "string"
    static f_CHAR := "char"
    static f_IMAGE := "image"
    static f_item := 0
    static f_NAME := "Line Tool"

    initFields_LinesGraphicItem() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_active := false
        this.f_theta := 0.0
        this.f_color := Color().jinit_Color_1(BasicColorFactory.getInstance_0().f_WHITE.intValue_0())
    }
    jinit_LinesGraphicItem_0() {
        this.jinit_JObject_0()
        this.initFields_LinesGraphicItem()
        this.f_points := Points().jinit_Points_0()
        try {
            this.init_0()
            this.f_active := true
        } catch Any as jcaughtN77277e {
            jcaughtN77277 := JR.caught(jcaughtN77277e)
            if (JR.instanceOf(jcaughtN77277, "Exception")) {
                l_e := jcaughtN77277
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN77277
            }
        }
        return this
    }
    jinit_LinesGraphicItem_1(l_linesNode) {
        this.jinit_JObject_0()
        this.initFields_LinesGraphicItem()
        this.f_points := Points().jinit_Points_0()
        this.init_0()
        this.f_active := false
        l_lineNodes := DomHelper.getInstance_0().getWithoutTextNodes_1(l_linesNode.getChildNodes_0())
        l_numberOfLines := l_lineNodes.size_0()
        l_index := 0
        jforN77641 := true
        while ((jforN77641 ? (jforN77641 := false, true) : (l_index++, true)) && ((l_index < l_numberOfLines))) {
            l_lineNode := l_lineNodes.get_1(l_index)
            l_pointNodes := DomHelper.getInstance_0().getWithoutTextNodes_1(l_lineNode.getChildNodes_0())
            l_pointOneNode := DomHelper.getInstance_0().searchNodeList_2(PointsDomUtil.getInstance_0().f_POINTONE, l_pointNodes)
            this.addPoint_1(l_pointOneNode.getChildNodes_0())
            if ((l_index == JR.i32(l_numberOfLines - 1))) {
                l_pointTwoNode := DomHelper.getInstance_0().searchNodeList_2(PointsDomUtil.getInstance_0().f_POINTTWO, l_pointNodes)
                this.addPoint_1(l_pointTwoNode.getChildNodes_0())
            }
        }
        if ((l_numberOfLines == 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("Lines node does not contain a line"))
        }
        return this
    }
    init_0() {
        this.f_treeNode := DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1((PointsDomUtil.getInstance_0().f_LINES . JR.str(LinesGraphicItem.f_item)))
        LinesGraphicItem.f_item++
        this.f_points.init_0()
        this.f_pointTreeNodeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_fulcrumPoint := PointFactory.getInstance_0().createXY_2(0, 0)
    }
    translate_2(l_x, l_y) {
        StatusFactory.getInstance_0().setStatus_1(("Translating: " . JR.str(this.f_points.getPoints_0())))
        l_basicGraphicsPipeline := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(this.f_points.getPoints_0())
        l_basicGraphicsPipeline.translate_2(l_x, l_y)
        this.f_points := Points().jinit_Points_0()
        this.f_points.addPoints_1(l_basicGraphicsPipeline.getMatrix_0())
    }
    setRotate_1(l_theta) {
        while ((l_theta > (2.0 * Math.f_PI))) {
            l_theta := (l_theta - (2.0 * Math.f_PI))
        }
        while ((l_theta < 0.0)) {
            l_theta := (l_theta + (2.0 * Math.f_PI))
        }
        this.f_theta := l_theta
    }
    addRotate_1(l_theta) {
        this.setRotate_1((this.f_theta + l_theta))
    }
    setAngle_1(l_angle) {
        this.setRotate_1(Math.toRadians_1(l_angle))
    }
    addAngle_1(l_angle) {
        this.setRotate_1((this.f_theta + Math.toRadians_1(l_angle)))
    }
    getTreeNode_0() {
        return this.f_treeNode
    }
    getName_0() {
        return LinesGraphicItem.f_NAME
    }
    static getStaticName_0() {
        return LinesGraphicItem.f_NAME
    }
    addPoint_1_NodeList(l_pointNodes) {
        l_list := DomHelper.getInstance_0().getWithoutTextNodes_1(l_pointNodes)
        l_xNode := DomHelper.getInstance_0().searchNodeList_2(PositionStrings.getInstance_0().f_X, l_list)
        l_xTextNode := l_xNode.getFirstChild_0()
        l_xInteger := l_xTextNode.getNodeValue_0()
        l_yNode := DomHelper.getInstance_0().searchNodeList_2(PositionStrings.getInstance_0().f_Y, l_list)
        l_yTextNode := l_yNode.getFirstChild_0()
        l_yInteger := l_yTextNode.getNodeValue_0()
        l_point := PointFactory.getInstance_0().createXY_2(l_xInteger.intValue_0(), l_yInteger.intValue_0())
        this.addPoint_1(l_point)
    }
    addPoint_1_GPoint(l_point) {
        this.f_points.getPoints_0().add_1(l_point)
        this.f_logUtil.putF_3(l_point.toString_0(), this, "addPoint")
        this.f_pointTreeNodeVector.add_1(DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(l_point.toString_0()))
        this.f_treeNode.add_1(this.f_pointTreeNodeVector.get_1(JR.i32(this.f_pointTreeNodeVector.size_0() - 1)))
    }
    removePoint_0() {
        l_point := JNull
        if ((this.f_points.getSize_0() > 0)) {
            l_lastPoint := JR.i32(this.f_points.getSize_0() - 1)
            l_point := this.f_points.getPoints_0().removeAt_1(l_lastPoint)
            l_index := JR.i32(this.f_pointTreeNodeVector.size_0() - 1)
            if ((l_index > 0)) {
                this.f_treeNode.remove_1(this.f_pointTreeNodeVector.get_1(l_index))
                this.f_pointTreeNodeVector.remove_1(l_index)
            }
        }
        return l_point
    }
    isActive_0() {
        return this.f_active
    }
    deactivate_0() {
        this.f_active := false
    }
    activate_0() {
        this.f_active := true
    }
    duplicatePoints_1(l_list) {
        l_size := l_list.size_0()
        l_index := 0
        jforN80990 := true
        while ((jforN80990 ? (jforN80990 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_point := l_list.get_1(l_index)
            if ((l_point != JNull)) {
                this.f_points.getPoints_0().add_1(PointFactory.getInstance_0().createXY_2(l_point.getX_0(), l_point.getY_0()))
                this.f_pointTreeNodeVector.add_1(DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(l_point.toString_0()))
                this.f_treeNode.add_1(this.f_pointTreeNodeVector.get_1(JR.i32(this.f_pointTreeNodeVector.size_0() - 1)))
            }
        }
    }
    duplicate_0() {
        l_linesGraphicItem := LinesGraphicItem().jinit_LinesGraphicItem_0()
        l_linesGraphicItem.duplicatePoints_1(this.f_points.getPoints_0())
        l_linesGraphicItem.deactivate_0()
        return l_linesGraphicItem
    }
    getAngle_0() {
        return Math.toDegrees_1(this.f_theta)
    }
    setFulcrumPoint_1(l_point) {
        this.f_fulcrumPoint := l_point
    }
    paint_5(l_g, l_canvasAngle, l_dimension, l_x, l_y) {
        try {
            l_graphics := l_g
            l_graphics.setColor_1(this.getColor_0())
            l_graphics.setStroke_1(BasicStroke().jinit_BasicStroke_1(l_x))
            if ((this.isActive_0() && (this.f_currentMousePoint != JNull))) {
                this.f_points.getPoints_0().add_1(this.f_currentMousePoint)
            }
            l_tempPointVector := PointsUtil.getInstance_0().doTransforms_3(this.f_points.getPoints_0(), l_canvasAngle, PointFactory.getInstance_0().createXY_2(l_dimension.getWidth_0(), l_dimension.getHeight_0()))
            if ((this.isActive_0() && (this.f_currentMousePoint != JNull))) {
                this.f_currentMousePoint := this.f_points.getPoints_0().removeAt_1(JR.i32(this.f_points.getSize_0() - 1))
            }
            l_size := l_tempPointVector.size_0()
            l_firstPoint := JNull
            if ((l_size > 0)) {
                l_firstPoint := l_tempPointVector.get_1(0)
            }
            l_index := 1
            jforN82390 := true
            while ((jforN82390 ? (jforN82390 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_secondPoint := l_tempPointVector.get_1(l_index)
                l_graphics.drawLine_4(JR.i32((JR.i32(l_firstPoint.getX_0() * l_x)) - (JR.idiv(l_x, 4))), JR.i32((JR.i32(l_firstPoint.getY_0() * l_y)) - (JR.idiv(l_y, 4))), JR.i32((JR.i32(l_secondPoint.getX_0() * l_x)) - (JR.idiv(l_x, 4))), JR.i32((JR.i32(l_secondPoint.getY_0() * l_y)) - (JR.idiv(l_y, 4))))
                l_firstPoint := l_secondPoint
            }
        } catch Any as jcaughtN81742e {
            jcaughtN81742 := JR.caught(jcaughtN81742e)
            if (JR.instanceOf(jcaughtN81742, "Exception")) {
                l_e := jcaughtN81742
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "mouseMoved", l_e)
            } else {
                throw jcaughtN81742
            }
        }
    }
    toDom_1(l_canvasDom) {
        return PointsDomUtil.getInstance_0().toDom_2(l_canvasDom, this.f_points.getPoints_0())
    }
    isValid_0() {
        return this.f_points.isValid_0()
    }
    getPointsInterface_0() {
        return this.f_points
    }
    setPointsInterface_1(l_points) {
        this.f_points := l_points
    }
    getColor_0() {
        return this.f_color
    }
    setColor_1(l_color) {
        this.f_color := l_color
    }
    mouseClicked_3(l_mouseEvent, l_x, l_y) {
        try {
            l_mousePoint := PointFactory.getInstance_0().createXY_2(l_mouseEvent.getPoint_0().f_x, l_mouseEvent.getPoint_0().f_y)
            if ((JR.eq(((l_mouseEvent.getModifiers_0() & l_mouseEvent.f_BUTTON1_MASK)), l_mouseEvent.f_BUTTON1_MASK))) {
                l_point := PointFactory.getInstance_0().createXY_2(JR.idiv(l_mousePoint.getX_0(), l_x), JR.idiv(l_mousePoint.getY_0(), l_y))
                StatusFactory.getInstance_0().setStatus_1(("Line Point Added: " . l_point.toString_0()))
                this.addPoint_1(l_point)
            } else if ((JR.eq(((l_mouseEvent.getModifiers_0() & l_mouseEvent.f_BUTTON3_MASK)), l_mouseEvent.f_BUTTON3_MASK))) {
                StatusFactory.getInstance_0().setStatus_1("Line Point Removed")
                this.removePoint_0()
            }
            this.f_currentMousePoint := l_mousePoint
        } catch Any as jcaughtN83424e {
            jcaughtN83424 := JR.caught(jcaughtN83424e)
            if (JR.instanceOf(jcaughtN83424, "Exception")) {
                l_e := jcaughtN83424
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "mouseMoved", l_e)
            } else {
                throw jcaughtN83424
            }
        }
    }
    mouseEntered_1(l_mouseEvent) {
    }
    mouseExited_1(l_mouseEvent) {
    }
    mousePressed_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
    }
    mouseReleased_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
    }
    mouseDragged_3(l_mouseEvent, l_xPixelsPerCell, l_yPixelsPerCell) {
    }
    mouseMoved_3(l_mouseEvent, l_x, l_y) {
        try {
            l_mousePoint := PointFactory.getInstance_0().createXY_2(l_mouseEvent.getPoint_0().f_x, l_mouseEvent.getPoint_0().f_y)
            l_point := PointFactory.getInstance_0().createXY_2(JR.idiv(l_mousePoint.getX_0(), l_x), JR.idiv(l_mousePoint.getY_0(), l_y))
            this.f_currentMousePoint := l_point
        } catch Any as jcaughtN84410e {
            jcaughtN84410 := JR.caught(jcaughtN84410e)
            if (JR.instanceOf(jcaughtN84410, "Exception")) {
                l_e := jcaughtN84410
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "mouseMoved", l_e)
            } else {
                throw jcaughtN84410
            }
        }
    }
    keyPressed_1(l_keyEvent) {
        try {
            l_keyCode := l_keyEvent.getKeyCode_0()
            if ((JR.eq(l_keyCode, l_keyEvent.f_VK_ESCAPE))) {
                StatusFactory.getInstance_0().setStatus_1("Deactivated")
                this.deactivate_0()
            } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_UP))) {
                this.translate_2(0, JR.i32(-(1)))
            } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_DOWN))) {
                this.translate_2(0, 1)
            } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_LEFT))) {
                this.translate_2(JR.i32(-(1)), 0)
            } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_RIGHT))) {
                this.translate_2(1, 0)
            }
        } catch Any as jcaughtN84826e {
            jcaughtN84826 := JR.caught(jcaughtN84826e)
            if (JR.instanceOf(jcaughtN84826, "Exception")) {
                l_e := jcaughtN84826
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_KEY_PRESSED, l_e)
            } else {
                throw jcaughtN84826
            }
        }
    }
    keyReleased_1(l_keyEvent) {
    }
    keyTyped_1(l_keyEvent) {
    }
    addPoint_1(a1) {
        if (JR.isA(a1, "NodeList"))
            return this.addPoint_1_NodeList(a1)
        if (JR.isA(a1, "GPoint"))
            return this.addPoint_1_GPoint(a1)
        return this.addPoint_1_NodeList(a1)
    }
}


