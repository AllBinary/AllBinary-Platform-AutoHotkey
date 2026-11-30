; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.canvas

class CanvasDom extends JObject {
    f_graphicsStrings := JNull
    f_graphicItemHashMap := JNull
    f_angle := 0.0
    f_dimension := JNull
    f_grid_0 := JNull
    static f_FRAME := "frame"
    static f_ROTATE := "rotate"
    static f_SIZE := "size"
    static f_X := "X"
    static f_Y := "Y"
    static f_ZOOM := "zoom"
    static f_GRID_4 := "grid"
    static f_ENABLED := "enabled"
    static f_POSSIBLE := "possible"
    static f_GRAPHICITEMS := "graphicItems"
    static f_REAL_SIZE := "realSize"

    initFields_CanvasDom() {
        this.f_graphicsStrings := GraphicsStrings.getInstance_0()
    }
    jinit_CanvasDom_1_Node(l_canvasNode) {
        this.jinit_JObject_0()
        this.initFields_CanvasDom()
        this.f_grid_0 := Grid().jinit_Grid_0()
        this.f_grid_0.f_grid := PointFactory.getInstance_0().createXY_2(0, 0)
        this.f_dimension := IntegerDimension().jinit_IntegerDimension_2(0, 0)
        l_name := l_canvasNode.getNodeName_0()
        if ((l_name.compareTo_1(CanvasDom.f_FRAME) == 0)) {
            this.f_graphicItemHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_angleNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_ROTATE, l_canvasNode.getChildNodes_0())
            l_angleTextNode := l_angleNode.getFirstChild_0()
            l_angle := l_angleTextNode.getNodeValue_0().doubleValue_0()
            this.setAngle_1(l_angle)
            l_sizeNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_SIZE, l_canvasNode.getChildNodes_0())
            l_xNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_X, l_sizeNode.getChildNodes_0())
            l_xTextNode := l_xNode.getFirstChild_0()
            l_x := l_xTextNode.getNodeValue_0().intValue_0()
            l_yNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_Y, l_sizeNode.getChildNodes_0())
            l_yTextNode := l_yNode.getFirstChild_0()
            l_y := l_yTextNode.getNodeValue_0().intValue_0()
            this.setWorkArea_2(l_x, l_y)
            l_zoomNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_ZOOM, l_canvasNode.getChildNodes_0())
            l_zoomTextNode := l_zoomNode.getFirstChild_0()
            this.f_grid_0.setZoom_1(l_zoomTextNode.getNodeValue_0().intValue_0())
            l_gridNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_GRID_4, l_canvasNode.getChildNodes_0())
            l_gridSizeNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_SIZE, l_gridNode.getChildNodes_0())
            l_gridXNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_X, l_gridSizeNode.getChildNodes_0())
            l_gridXTextNode := l_gridXNode.getFirstChild_0()
            l_gridX := l_gridXTextNode.getNodeValue_0().intValue_0()
            l_gridYNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_Y, l_gridSizeNode.getChildNodes_0())
            l_gridYTextNode := l_gridYNode.getFirstChild_0()
            l_gridY := l_gridYTextNode.getNodeValue_0().intValue_0()
            this.setGrid_2(l_gridX, l_gridY)
            l_enableNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_ENABLED, l_gridNode.getChildNodes_0())
            l_enableTextNode := l_enableNode.getFirstChild_0()
            this.f_grid_0.showGrid_1(l_enableTextNode.getNodeValue_0().booleanValue_0())
            l_possibleNode := DomHelper.getInstance_0().searchNodeList_2(CanvasDom.f_POSSIBLE, l_gridNode.getChildNodes_0())
            l_possibleTextNode := l_possibleNode.getFirstChild_0()
            this.f_grid_0.f_isGridPossible := l_possibleTextNode.getNodeValue_0().booleanValue_0()
            l_graphicItemNodeList := DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(CanvasDom.f_GRAPHICITEMS, l_canvasNode.getChildNodes_0())
            if ((l_graphicItemNodeList != JNull)) {
                this.f_graphicItemHashMap := GraphicItemFactory.getInstance_0().getInstance_1(l_graphicItemNodeList)
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("Frame Element Not Found but Found: " . l_name)))
        }
        return this
    }
    jinit_CanvasDom_1_CanvasJPanel(l_canvasJPanel) {
        this.jinit_JObject_0()
        this.initFields_CanvasDom()
        this.f_angle := l_canvasJPanel.getAngle_0()
        this.f_graphicItemHashMap := l_canvasJPanel.getGraphicItemHashMap_0()
        this.f_dimension := l_canvasJPanel.getCanvasDimension_0()
        this.f_grid_0 := Grid().jinit_Grid_1(l_canvasJPanel.getGrid_0())
        this.f_angle := l_canvasJPanel.getAngle_0()
        return this
    }
    getAngle_0() {
        return this.f_angle
    }
    getGraphicItemHashMap_0() {
        return this.f_graphicItemHashMap
    }
    setAngle_1(l_angle) {
        this.f_angle := l_angle
    }
    setWorkArea_2(l_x, l_y) {
        this.setDimension_1(IntegerDimension().jinit_IntegerDimension_2(l_x, l_y))
    }
    setGrid_2(l_gridX, l_gridY) {
        this.f_grid_0.f_grid := PointFactory.getInstance_0().createXY_2(l_gridX, l_gridY)
    }
    getPointNode_2(l_point, l_pointName) {
        l_document := WorkAreaJPanel.getDocument_0()
        l_pointNode := l_document.createElement_1(l_pointName)
        l_xNode := l_document.createElement_1(CanvasDom.f_X)
        l_xTextNode := l_document.createTextNode_1(JInteger.toString_1(l_point.getX_0()))
        l_xNode.appendChild_1(l_xTextNode)
        l_yNode := l_document.createElement_1(CanvasDom.f_Y)
        l_yTextNode := l_document.createTextNode_1(JInteger.toString_1(l_point.getY_0()))
        l_yNode.appendChild_1(l_yTextNode)
        l_pointNode.appendChild_1(l_xNode)
        l_pointNode.appendChild_1(l_yNode)
        return l_pointNode
    }
    toDom_0() {
        l_document := WorkAreaJPanel.getDocument_0()
        l_frameNode := l_document.createElement_1(CanvasDom.f_FRAME)
        l_angleNode := l_document.createElement_1(CanvasDom.f_ROTATE)
        l_angleTextNode := l_document.createTextNode_1(this.getAngle_0().toString_0())
        l_angleNode.appendChild_1(l_angleTextNode)
        l_sizeNode := this.getPointNode_2(PointFactory.getInstance_0().createXY_2(this.getDimension_0().getWidth_0(), this.getDimension_0().getHeight_0()), CanvasDom.f_SIZE)
        l_zoomNode := l_document.createElement_1(CanvasDom.f_ZOOM)
        l_zoomTextNode := l_document.createTextNode_1(this.getGrid_0().getZoom_0().toString_0())
        l_zoomNode.appendChild_1(l_zoomTextNode)
        l_gridNode := l_document.createElement_1(CanvasDom.f_GRID_4)
        l_gridSizeNode := this.getPointNode_2(this.getGrid_0().f_grid, CanvasDom.f_SIZE)
        l_gridNode.appendChild_1(l_gridSizeNode)
        l_enableNode := l_document.createElement_1(CanvasDom.f_ENABLED)
        l_enableTextNode := l_document.createTextNode_1(this.getGrid_0().isGridOn_0().toString_0())
        l_enableNode.appendChild_1(l_enableTextNode)
        l_gridNode.appendChild_1(l_enableNode)
        l_possibleNode := l_document.createElement_1(CanvasDom.f_POSSIBLE)
        l_possibleTextNode := l_document.createTextNode_1(this.getGrid_0().isGridPossible_0().toString_0())
        l_possibleNode.appendChild_1(l_possibleTextNode)
        l_gridNode.appendChild_1(l_possibleNode)
        l_realSizeNode := l_document.createElement_1(CanvasDom.f_REAL_SIZE)
        l_vectorCenterGenerator := VectorCenterGenerator().jinit_VectorCenterGenerator_0()
        l_vectorCenterGenerator.calculate_1(this.getGraphicItemHashMap_0())
        l_widthNode := l_document.createElement_1(this.f_graphicsStrings.f_WIDTH)
        l_widthTextNode := l_document.createTextNode_1(JInteger.toString_1(l_vectorCenterGenerator.getWidth_0()))
        l_widthNode.appendChild_1(l_widthTextNode)
        l_realSizeNode.appendChild_1(l_widthNode)
        l_heightNode := l_document.createElement_1(this.f_graphicsStrings.f_HEIGHT)
        l_heightTextNode := l_document.createTextNode_1(JInteger.toString_1(l_vectorCenterGenerator.getHeight_0()))
        l_heightNode.appendChild_1(l_heightTextNode)
        l_realSizeNode.appendChild_1(l_heightNode)
        l_frameNode.appendChild_1(l_angleNode)
        l_frameNode.appendChild_1(l_sizeNode)
        l_frameNode.appendChild_1(l_zoomNode)
        l_frameNode.appendChild_1(l_gridNode)
        l_frameNode.appendChild_1(l_realSizeNode)
        l_graphicItemNode := l_document.createElement_1(CanvasDom.f_GRAPHICITEMS)
        l_graphicItemArray := this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN78442 := true
        while ((jforN78442 ? (jforN78442 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.f_graphicItemHashMap.get_1(l_graphicItemArray[l_index + 1])
            if ((JR.eq(l_item.getName_0(), LinesGraphicItem.getStaticName_0()))) {
                if (l_item.isValid_0()) {
                    l_graphicItemNode.appendChild_1(l_item.toDom_1(this))
                }
            }
        }
        l_frameNode.appendChild_1(l_graphicItemNode)
        return l_frameNode
    }
    getDimension_0() {
        return this.f_dimension
    }
    setDimension_1(l_dimension) {
        this.f_dimension := l_dimension
    }
    getGrid_0() {
        return this.f_grid_0
    }
    jinit_CanvasDom_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_CanvasDom_1_Node(a1)
        if (JR.isA(a1, "CanvasJPanel"))
            return this.jinit_CanvasDom_1_CanvasJPanel(a1)
        return this.jinit_CanvasDom_1_Node(a1)
    }
}


