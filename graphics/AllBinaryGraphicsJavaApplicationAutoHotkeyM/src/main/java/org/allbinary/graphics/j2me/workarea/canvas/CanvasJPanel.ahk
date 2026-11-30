; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas

class CanvasJPanel extends JPanel {
    static jinterfaces := " MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener "
    f_logUtil := JNull
    f_guiLog := JNull
    f_gameInputStrings := JNull
    f_selectedTool := JNull
    f_graphicItemHashMap := JNull
    f_canvasDimension := JNull
    f_angle := 0.0
    f_canvasTreeNode := JNull
    f_frameLabel := JNull
    f_workAreaJTreeJPanel := JNull
    f_grid := JNull
    static f_frame := 0
    static f_gridColor := JNull
    static f_backgroundColor := JNull

    static __New() {
        if (this.Prototype.__Class != "CanvasJPanel")
            return
        CanvasJPanel.f_gridColor := Color().jinit_Color_1(BasicColorFactory.getInstance_0().f_WHITE.intValue_0())
        CanvasJPanel.f_backgroundColor := Color().jinit_Color_1(BasicColorFactory.getInstance_0().f_CLEAR_COLOR.intValue_0())
    }

    initFields_CanvasJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_guiLog := GuiLog.getInstance_0()
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_selectedTool := JNull
        this.f_angle := 0.0
    }
    jinit_CanvasJPanel_4(l_workAreaJTreeJPanel, l_dimension, l_x, l_y) {
        this.jinit_JPanel_0()
        this.initFields_CanvasJPanel()
        this.f_grid := Grid().jinit_Grid_0()
        try {
            this.f_workAreaJTreeJPanel := l_workAreaJTreeJPanel
            this.initComponents_0()
            this.initMyComponents_0()
            this.setSize_1(l_dimension)
            this.setCanvasSize_2(l_x, l_y)
        } catch Any as jcaughtN79478e {
            jcaughtN79478 := JR.caught(jcaughtN79478e)
            if (JR.instanceOf(jcaughtN79478, "Exception")) {
                l_e := jcaughtN79478
            if (LOGGING.contains_1(LOGGING.f_GRAPHICSCREATION)) {
                this.f_guiLog.put_4("Constructor Error", this, "contructor", l_e)
            }
            } else {
                throw jcaughtN79478
            }
        }
        return this
    }
    jinit_CanvasJPanel_3(l_workAreaJTreeJPanel, l_dimension, l_canvasDom) {
        this.jinit_JPanel_0()
        this.initFields_CanvasJPanel()
        this.f_grid := Grid().jinit_Grid_1(l_canvasDom.getGrid_0())
        try {
            this.f_workAreaJTreeJPanel := l_workAreaJTreeJPanel
            this.initComponents_0()
            this.initMyComponents_0()
            this.setSize_1(l_dimension)
            this.setCanvasSize_2(l_canvasDom.getDimension_0().getWidth_0(), l_canvasDom.getDimension_0().getHeight_0())
            this.f_graphicItemHashMap := l_canvasDom.getGraphicItemHashMap_0()
            l_graphicItemArray := this.f_graphicItemHashMap.keySet_0().toArray_0()
            l_size := l_graphicItemArray.Length
            l_index := 0
            jforN80172 := true
            while ((jforN80172 ? (jforN80172 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_graphicItemTreeNode := l_graphicItemArray[l_index + 1]
                this.f_canvasTreeNode.add_1(l_graphicItemTreeNode)
            }
            this.repaint_0()
            this.setAngle_1(l_canvasDom.getAngle_0())
            this.f_workAreaJTreeJPanel.updateTree_0()
            this.f_workAreaJTreeJPanel.expand_0()
            this.f_workAreaJTreeJPanel.repaint_0()
        } catch Any as jcaughtN79866e {
            jcaughtN79866 := JR.caught(jcaughtN79866e)
            if (JR.instanceOf(jcaughtN79866, "Exception")) {
                l_e := jcaughtN79866
            if (LOGGING.contains_1(LOGGING.f_GRAPHICSCREATION)) {
                this.f_guiLog.put_4("Constructor Error", this, "contructor", l_e)
            }
            } else {
                throw jcaughtN79866
            }
        }
        return this
    }
    initMyComponents_0() {
        this.f_frameLabel := CanvasTreeLabel().jinit_CanvasTreeLabel_1(("FrameLabel" . CanvasJPanel.f_frame.toString_0()))
        this.f_canvasTreeNode := DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(this.f_frameLabel)
        CanvasJPanel.f_frame++
        this.f_workAreaJTreeJPanel.add_1(this.getTreeNode_0())
        this.f_graphicItemHashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_grid.f_grid := PointFactory.getInstance_0().createXY_2(0, 0)
        this.setCanvasDimension_1(IntegerDimension().jinit_IntegerDimension_2(0, 0))
        this.f_selectedTool := JNull
        this.addKeyListener_1(this)
        this.addMouseListener_1(this)
        this.addMouseMotionListener_1(this)
        MyGraphicItemEventService.addListener_1(this)
    }
    getTreeNode_0() {
        return this.f_canvasTreeNode
    }
    initComponents_0() {
        this.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
    }
    setCanvasSize_2(l_x, l_y) {
        this.f_grid.f_isGridPossible := true
        if ((l_x <= 0)) {
            this.f_grid.f_isGridPossible := false
            throw JR.throwable(GraphicsException().jinit_GraphicsException_3(("X Size Error: " . JR.str(l_x)), this, "setWorkAreaSize"))
        }
        if ((l_y <= 0)) {
            this.f_grid.f_isGridPossible := false
            throw JR.throwable(GraphicsException().jinit_GraphicsException_3(("Y Size Error: " . JR.str(l_y)), this, "setWorkAreaSize"))
        }
        if ((l_x > this.getWidth_0())) {
            this.f_grid.f_isGridPossible := false
        }
        if ((l_y > this.getHeight_0())) {
            this.f_grid.f_isGridPossible := false
        }
        this.setCanvasDimension_1(IntegerDimension().jinit_IntegerDimension_2(l_x, l_y))
        this.f_grid.f_isChanged := true
    }
    setGrid_1(l_point) {
        this.setGrid_2(l_point.getX_0(), l_point.getY_0())
    }
    setGrid_2(l_xSize, l_ySize) {
        try {
            if (((l_xSize >= JR.idiv(this.getCanvasDimension_0().getWidth_0(), 2)) || (l_xSize < 1))) {
                throw JR.throwable(GraphicsException().jinit_GraphicsException_3(((("X Size Error: " . JR.str(l_xSize)) . " WorkArea X: ") . JR.str(this.getCanvasDimension_0().getWidth_0())), this, "setGrid"))
            }
            if (((l_ySize >= JR.idiv(this.getCanvasDimension_0().getHeight_0(), 2)) || (l_ySize < 1))) {
                throw JR.throwable(GraphicsException().jinit_GraphicsException_3(((("Y Size Error" . JR.str(l_ySize)) . " WorkArea Y: ") . JR.str(this.getCanvasDimension_0().getHeight_0())), this, "setGrid"))
            }
            this.f_grid.f_grid := PointFactory.getInstance_0().createXY_2(l_xSize, l_ySize)
            this.f_grid.f_isChanged := true
        } catch Any as jcaughtN81886e {
            jcaughtN81886 := JR.caught(jcaughtN81886e)
            if (JR.instanceOf(jcaughtN81886, "Exception")) {
                l_e := jcaughtN81886
            } else {
                throw jcaughtN81886
            }
        }
    }
    setDefaultGrid_0() {
        l_xPixelsPerWorkAreaPixel := JR.div(this.getWidth_0(), this.getCanvasDimension_0().getWidth_0())
        l_yPixelsPerWorkAreaPixel := JR.div(this.getHeight_0(), this.getCanvasDimension_0().getHeight_0())
        this.setGrid_2(1, 1)
        this.f_grid.f_isChanged := true
    }
    getAngle_0() {
        return this.f_angle
    }
    setAngle_1(l_angle) {
        this.f_angle := l_angle
    }
    addAngle_1(l_angle) {
        this.setAngle_1((this.f_angle + l_angle))
    }
    explodeAll_0() {
        l_newPoints := BasicArrayListD().jinit_BasicArrayListD_0()
        l_graphicItemArray := this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN82940 := true
        while ((jforN82940 ? (jforN82940 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphicItemNode := l_graphicItemArray[l_index + 1]
            l_graphicItem := this.getGraphicItemHashMap_0().get_1(l_graphicItemNode)
            if ((JR.eq(l_graphicItem.getName_0(), LinesGraphicItem.getStaticName_0()))) {
                while ((l_graphicItem.getPointsInterface_0().getSize_0() > 2)) {
                    l_newGraphicItem := GraphicItemFactory.getInstance_0().getInstance_1(l_graphicItem.getName_0()).getInstance_1(this)
                    l_pointOne := GPoint.getInstance_1(l_graphicItem.removePoint_0())
                    l_pointTwo := GPoint.getInstance_1(l_graphicItem.removePoint_0())
                    if (((l_pointOne != JNull) && (l_pointTwo != JNull))) {
                        l_newGraphicItem.addPoint_1(l_pointOne)
                        l_newGraphicItem.addPoint_1(l_pointTwo)
                    }
                    l_newPoints.add_1(l_newGraphicItem)
                }
            }
        }
        l_size2 := l_newPoints.size_0()
        l_index := 0
        jforN83633 := true
        while ((jforN83633 ? (jforN83633 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_newGraphicItem := l_newPoints.get_1(l_index)
            this.f_canvasTreeNode.add_1(l_newGraphicItem.getTreeNode_0())
            this.getGraphicItemHashMap_0().put_2(l_newGraphicItem.getTreeNode_0(), l_newGraphicItem)
        }
        this.f_workAreaJTreeJPanel.updateTree_0()
        this.f_workAreaJTreeJPanel.expand_0()
        this.f_workAreaJTreeJPanel.repaint_0()
    }
    explode_2(l_howMuch, l_explosionType) {
        l_graphicItemArray := this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN84080 := true
        while ((jforN84080 ? (jforN84080 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.getGraphicItemHashMap_0().get_1(l_graphicItemArray[l_index + 1])
            l_basicArrayList := VectorExplosionGenerator.getInstance_0().createList_3(l_item.getPointsInterface_0().getPoints_0(), l_howMuch, VectorExplosionGenerator.getInstance_0().f_RANDOM)
            l_newPoints := Points().jinit_Points_0()
            l_newPoints.addPoints_1(l_basicArrayList)
            l_item.setPointsInterface_1(l_newPoints)
            l_angleDelta := RandomRotationFactory.getInstance_0().getNextRandomAngle_1(l_howMuch)
            l_item.setAngle_1(l_angleDelta)
        }
        this.repaint_0()
    }
    mirror_0() {
        l_width := this.getCanvasDimension_0().getWidth_0()
        l_graphicItemArray := this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN84778 := true
        while ((jforN84778 ? (jforN84778 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.getGraphicItemHashMap_0().get_1(l_graphicItemArray[l_index + 1])
            l_basicArrayList := VectorMirrorGenerator.getInstance_0().getInstance_2(l_item.getPointsInterface_0().getPoints_0(), l_width)
            l_newPoints := Points().jinit_Points_0()
            l_newPoints.addPoints_1(l_basicArrayList)
            l_item.setPointsInterface_1(l_newPoints)
        }
        this.repaint_0()
    }
    center_0() {
        VectorCenterGenerator().jinit_VectorCenterGenerator_0().transform_1(this.getGraphicItemHashMap_0())
        this.repaint_0()
    }
    setNewTool_0() {
        try {
            StatusFactory.getInstance_0().setStatus_1("Tool Selected")
            this.f_selectedTool := ToolFactory.getInstance_0().getSelectedToolFactory_0().getInstance_1(this)
            l_newNode := this.f_selectedTool.getTreeNode_0()
            this.getGraphicItemHashMap_0().put_2(l_newNode, this.f_selectedTool)
            this.f_canvasTreeNode.add_1(l_newNode)
            if ((this.getSelectedTool_0() == JNull)) {
                throw JR.throwable(GraphicsException().jinit_GraphicsException_3("No Tool Selected", this, "setSelectedTool"))
            }
        } catch Any as jcaughtN85262e {
            jcaughtN85262 := JR.caught(jcaughtN85262e)
            if (JR.instanceOf(jcaughtN85262, "Exception")) {
                l_e := jcaughtN85262
            } else {
                throw jcaughtN85262
            }
        }
    }
    duplicateGraphicItem_1(l_graphicItem) {
        l_graphicItemClone := l_graphicItem.duplicate_0()
        this.getGraphicItemHashMap_0().put_2(l_graphicItemClone.getTreeNode_0(), l_graphicItemClone)
        this.f_canvasTreeNode.add_1(l_graphicItemClone.getTreeNode_0())
    }
    duplicateGraphicItemHashMap_1(l_hashMap) {
        l_mutableTreeNodeArray := l_hashMap.keySet_0().toArray_0()
        l_size := l_mutableTreeNodeArray.Length
        l_index := 0
        jforN85921 := true
        while ((jforN85921 ? (jforN85921 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_treeNode := l_mutableTreeNodeArray[l_index + 1]
            l_graphicItem := l_hashMap.get_1(l_treeNode)
            this.duplicateGraphicItem_1(l_graphicItem)
        }
    }
    getGraphicItemHashMap_0() {
        return this.f_graphicItemHashMap
    }
    getXPixelsPerWorkAreaPixel_0() {
        l_x := JR.div((this.getGrid_0().f_grid.getX_0() * ((this.getWidth_0() - 10))), this.getCanvasDimension_0().getWidth_0())
        if ((this.getGrid_0().getZoom_0() == 1)) {
            return 1
        } else {
            return l_x
        }
    }
    getYPixelsPerWorkAreaPixel_0() {
        l_y := JR.div((this.getGrid_0().f_grid.getY_0() * ((this.getHeight_0() - 10))), this.getCanvasDimension_0().getHeight_0())
        if ((this.getGrid_0().getZoom_0() == 1)) {
            return 1
        } else {
            return l_y
        }
    }
    getSelectedTool_0() {
        return this.f_selectedTool
    }
    drawItems_1(l_graphics) {
        l_angleDouble := this.f_angle
        l_graphicItemArray := this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN86860 := true
        while ((jforN86860 ? (jforN86860 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.getGraphicItemHashMap_0().get_1(l_graphicItemArray[l_index + 1])
            l_item.paint_5(l_graphics, l_angleDouble, this.getCanvasDimension_0(), this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        }
    }
    drawGrid_1(l_graphics) {
        l_xAdjust := JR.div((JR.rem(this.getWidth_0(), this.getXPixelsPerWorkAreaPixel_0())), 2)
        l_yAdjust := JR.div((JR.rem(this.getHeight_0(), this.getYPixelsPerWorkAreaPixel_0())), 2)
        l_xLeft := l_xAdjust
        l_yUpper := l_yAdjust
        l_xRight := (this.getWidth_0() - l_xAdjust)
        l_yLower := (this.getHeight_0() - l_yAdjust)
        l_graphics.setColor_1(CanvasJPanel.f_gridColor)
        l_value := l_yAdjust
        jforN87454 := true
        while ((jforN87454 ? (jforN87454 := false, true) : (l_value := JR.i32(l_value + this.getYPixelsPerWorkAreaPixel_0()), true)) && ((l_value <= (this.getHeight_0() - l_yAdjust)))) {
            l_graphics.drawLine_4(l_xLeft, l_value, l_xRight, l_value)
        }
        l_value := l_xAdjust
        jforN87614 := true
        while ((jforN87614 ? (jforN87614 := false, true) : (l_value := JR.i32(l_value + this.getYPixelsPerWorkAreaPixel_0()), true)) && ((l_value <= (this.getWidth_0() - l_xAdjust)))) {
            l_graphics.drawLine_4(l_value, l_yUpper, l_value, l_yLower)
        }
    }
    paint_1(l_graphics) {
        try {
            if (this.getGrid_0().f_isChanged) {
                l_graphics.setColor_1(CanvasJPanel.f_backgroundColor)
                l_graphics.fillRect_4(0, 0, this.getWidth_0(), this.getHeight_0())
                if ((((this.getGrid_0().getZoom_0() > 2) && this.getGrid_0().f_isGridOn) && this.getGrid_0().f_isGridPossible)) {
                    this.setDefaultGrid_0()
                    this.drawGrid_1(l_graphics)
                }
                this.drawItems_1(l_graphics)
                l_graphics.drawString_3(this.getAngle_0().toString_0(), (this.getWidth_0() - 75), (this.getHeight_0() - 15))
                this.f_grid.f_isChanged := false
            }
        } catch Any as jcaughtN87820e {
            jcaughtN87820 := JR.caught(jcaughtN87820e)
            if (JR.instanceOf(jcaughtN87820, "Exception")) {
                l_e := jcaughtN87820
            } else {
                throw jcaughtN87820
            }
        }
    }
    repaint_0() {
        if ((this.f_grid != JNull)) {
            this.f_grid.f_isChanged := true
        }
        super.repaint_0()
    }
    toDom_0() {
        return CanvasDom().jinit_CanvasDom_1(this).toDom_0()
    }
    changed_0() {
        this.f_grid.f_isChanged := true
    }
    mouseClicked_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().f_MOUSE_CLICKED_LABEL . JR.str(this.logMouseEvent_1(l_mouseEvent))))
        if (((this.getSelectedTool_0() != JNull) && this.getSelectedTool_0().isActive_0())) {
            l_graphicItem := this.getSelectedTool_0()
            l_graphicItem.mouseClicked_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        } else {
            this.setNewTool_0()
            l_graphicItem := this.getSelectedTool_0()
            if ((l_graphicItem != JNull)) {
                l_graphicItem.mouseClicked_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
            }
        }
        this.f_grid.f_isChanged := true
        this.repaint_0()
        this.f_workAreaJTreeJPanel.updateTree_0()
        this.f_workAreaJTreeJPanel.expand_0()
        this.f_workAreaJTreeJPanel.repaint_0()
    }
    mouseEntered_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1(this.logMouseEvent_1(l_mouseEvent))
    }
    mouseExited_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1(this.logMouseEvent_1(l_mouseEvent))
    }
    mousePressed_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().f_MOUSE_PRESSED_LABEL . JR.str(this.logMouseEvent_1(l_mouseEvent))))
        if ((this.getSelectedTool_0() != JNull)) {
            l_graphicItem := this.getSelectedTool_0()
            l_graphicItem.mousePressed_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        }
        this.requestFocus_0()
        this.f_grid.f_isChanged := true
        this.repaint_0()
    }
    mouseReleased_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().f_MOUSE_RELEASED_LABEL . JR.str(this.logMouseEvent_1(l_mouseEvent))))
        l_graphicItem := this.getSelectedTool_0()
        if ((l_graphicItem != JNull)) {
            l_graphicItem.mouseReleased_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        }
        this.requestFocus_0()
        this.f_grid.f_isChanged := true
        this.repaint_0()
    }
    mouseDragged_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().f_MOUSE_DRAGGED_LABEL . JR.str(this.logMouseEvent_1(l_mouseEvent))))
        l_graphicItem := this.getSelectedTool_0()
        if ((l_graphicItem != JNull)) {
            l_graphicItem.mouseDragged_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        }
        this.requestFocus_0()
        this.f_grid.f_isChanged := true
        this.repaint_0()
    }
    mouseMoved_1(l_mouseEvent) {
        StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().f_MOUSE_MOVED_LABEL . JR.str(this.logMouseEvent_1(l_mouseEvent))))
        if (((this.getSelectedTool_0() != JNull) && this.getSelectedTool_0().isActive_0())) {
            l_graphicItem := this.getSelectedTool_0()
            l_graphicItem.mouseMoved_3(l_mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0())
        }
        this.requestFocus_0()
        this.f_grid.f_isChanged := true
        this.repaint_0()
    }
    logMouseEvent_1(l_mouseEvent) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(PositionStrings.getInstance_0().f_X_LABEL)
        l_stringBuffer.appendint_1(JR.idiv(l_mouseEvent.getX_0(), this.getXPixelsPerWorkAreaPixel_0()))
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(PositionStrings.getInstance_0().f_Y_LABEL)
        l_stringBuffer.appendint_1(JR.idiv(l_mouseEvent.getY_0(), this.getYPixelsPerWorkAreaPixel_0()))
        return l_stringBuffer.toString_0()
    }
    keyPressed_1(l_keyEvent) {
        StatusFactory.getInstance_0().setStatus_1("Key Pressed")
        try {
            l_graphicItemArray := this.f_graphicItemHashMap.keySet_0().toArray_0()
            l_size := l_graphicItemArray.Length
            l_index := 0
            jforN91083 := true
            while ((jforN91083 ? (jforN91083 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_graphicItemInterface := this.f_graphicItemHashMap.get_1(l_graphicItemArray[l_index + 1])
                l_keyCode := l_keyEvent.getKeyCode_0()
                if (l_graphicItemInterface.isActive_0()) {
                    if ((JR.eq(l_keyCode, l_keyEvent.f_VK_UP))) {
                        l_graphicItemInterface.translate_2(0, JR.i32(-(1)))
                    } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_DOWN))) {
                        l_graphicItemInterface.translate_2(0, 1)
                    } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_LEFT))) {
                        l_graphicItemInterface.translate_2(JR.i32(-(1)), 0)
                    } else if ((JR.eq(l_keyCode, l_keyEvent.f_VK_RIGHT))) {
                        l_graphicItemInterface.translate_2(1, 0)
                    }
                }
            }
        } catch Any as jcaughtN90963e {
            jcaughtN90963 := JR.caught(jcaughtN90963e)
            if (JR.instanceOf(jcaughtN90963, "Exception")) {
                l_e := jcaughtN90963
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_KEY_PRESSED, l_e)
            } else {
                throw jcaughtN90963
            }
        }
        if (((this.getSelectedTool_0() != JNull) && this.getSelectedTool_0().isActive_0())) {
            StatusFactory.getInstance_0().setStatus_1("Key Pressed for Tool")
            l_graphicItem := this.getSelectedTool_0()
            l_graphicItem.keyPressed_1(l_keyEvent)
        } else {
            this.setNewTool_0()
        }
        this.f_grid.f_isChanged := true
        this.repaint_0()
    }
    keyReleased_1(l_keyEvent) {
    }
    keyTyped_1(l_keyEvent) {
    }
    delete_1(l_evt) {
        this.getGraphicItemHashMap_0().remove_1(l_evt.getTreeNode_0())
        this.f_workAreaJTreeJPanel.updateTree_0()
        this.f_workAreaJTreeJPanel.expand_0()
        this.f_workAreaJTreeJPanel.repaint_0()
    }
    deselect_1(l_evt) {
        l_graphicItemInterface := this.getGraphicItemHashMap_0().get_1(l_evt.getTreeNode_0())
        if ((l_graphicItemInterface != JNull)) {
            l_graphicItemInterface.setColor_1(Color.f_WHITE)
            l_graphicItemInterface.deactivate_0()
            this.f_workAreaJTreeJPanel.repaint_0()
        }
    }
    highlight_1(l_evt) {
        l_graphicItemInterface := this.getGraphicItemHashMap_0().get_1(l_evt.getTreeNode_0())
        if ((l_graphicItemInterface != JNull)) {
            l_graphicItemInterface.setColor_1(Color.f_YELLOW)
            l_graphicItemInterface.activate_0()
            this.f_workAreaJTreeJPanel.repaint_0()
        }
    }
    duplicate_0() {
        l_newCanvasJPanel := CanvasJPanel().jinit_CanvasJPanel_4(this.f_workAreaJTreeJPanel, this.getSize_0(), this.getCanvasDimension_0().getWidth_0(), this.getCanvasDimension_0().getHeight_0())
        l_newCanvasJPanel.setGrid_1(this.getGrid_0().getGrid_0())
        l_newCanvasJPanel.setAngle_1(this.getAngle_0())
        l_newCanvasJPanel.duplicateGraphicItemHashMap_1(this.getGraphicItemHashMap_0())
        this.f_workAreaJTreeJPanel.updateTree_0()
        this.f_workAreaJTreeJPanel.expand_0()
        this.f_workAreaJTreeJPanel.repaint_0()
        return l_newCanvasJPanel
    }
    duplicate_1(l_event) {
        l_treeNode := l_event.getTreeNode_0()
        l_graphicItem := this.getGraphicItemHashMap_0().get_1(l_treeNode)
        if ((l_graphicItem != JNull)) {
            this.duplicateGraphicItem_1(l_graphicItem)
            this.f_workAreaJTreeJPanel.updateTree_0()
            this.f_workAreaJTreeJPanel.expand_0()
            this.f_workAreaJTreeJPanel.repaint_0()
        }
    }
    rotate_1(l_event) {
        l_treeNode := l_event.getTreeNode_0()
        l_graphicItem := this.getGraphicItemHashMap_0().get_1(l_treeNode)
        if ((l_graphicItem != JNull)) {
            l_graphicItem.addAngle_1(l_event.getAngle_0())
        }
    }
    getCanvasDimension_0() {
        return this.f_canvasDimension
    }
    setCanvasDimension_1(l_canvasDimension) {
        this.f_canvasDimension := l_canvasDimension
    }
    getGrid_0() {
        return this.f_grid
    }
}


