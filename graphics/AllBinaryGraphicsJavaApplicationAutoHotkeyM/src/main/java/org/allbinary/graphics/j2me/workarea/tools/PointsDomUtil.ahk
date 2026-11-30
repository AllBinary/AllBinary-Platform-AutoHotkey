; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class PointsDomUtil extends JObject {
    f_LINES := JNull
    f_POINTONE := JNull
    f_POINTTWO := JNull
    f_ROTATEDPOINTONE := JNull
    f_ROTATEDPOINTTWO := JNull
    f_LINE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PointsDomUtil")
            return
        PointsDomUtil.f_instance := PointsDomUtil().jinit_PointsDomUtil_0()
    }

    initFields_PointsDomUtil() {
        this.f_LINES := "lines"
        this.f_POINTONE := "pointOne"
        this.f_POINTTWO := "pointTwo"
        this.f_ROTATEDPOINTONE := "rotatedPointOne"
        this.f_ROTATEDPOINTTWO := "rotatedPointTwo"
        this.f_LINE := "line"
    }

    jinit_PointsDomUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PointsDomUtil()
        return this
    }
    static getInstance_0() {
        return PointsDomUtil.f_instance
    }
    toDom_2(l_canvasDom, l_pointVector) {
        l_tempPointVector := PointsUtil.getInstance_0().doTransforms_3(l_pointVector, l_canvasDom.getAngle_0(), PointFactory.getInstance_0().createXY_2(l_canvasDom.getDimension_0().getWidth_0(), l_canvasDom.getDimension_0().getHeight_0()))
        l_document := WorkAreaJPanel.getDocument_0()
        l_linesNode := l_document.createElement_1(this.f_LINES)
        l_size2 := l_tempPointVector.size_0()
        l_size := l_pointVector.size_0()
        l_firstPoint := JNull
        l_rotatedFirstPoint := JNull
        l_index := 0
        if (((l_index < l_size) && (l_index < l_size2))) {
            l_rotatedFirstPoint := l_tempPointVector.get_1(l_index)
            l_firstPoint := l_pointVector.get_1(l_index)
            l_index++
        }
        while (((l_index < l_size) && (l_index < l_size2))) {
            l_lineNode := l_document.createElement_1(this.f_LINE)
            l_rotatedSecondPoint := l_tempPointVector.get_1(l_index)
            l_secondPoint := l_pointVector.get_1(l_index)
            l_pointOneNode := this.getPointNode_2(l_firstPoint, this.f_POINTONE)
            l_pointTwoNode := this.getPointNode_2(l_secondPoint, this.f_POINTTWO)
            l_rotatedPointOneNode := this.getPointNode_2(l_rotatedFirstPoint, this.f_ROTATEDPOINTONE)
            l_rotatedPointTwoNode := this.getPointNode_2(l_rotatedSecondPoint, this.f_ROTATEDPOINTTWO)
            l_lineNode.appendChild_1(l_pointOneNode)
            l_lineNode.appendChild_1(l_pointTwoNode)
            l_lineNode.appendChild_1(l_rotatedPointOneNode)
            l_lineNode.appendChild_1(l_rotatedPointTwoNode)
            l_firstPoint := l_secondPoint
            l_rotatedFirstPoint := l_rotatedSecondPoint
            l_linesNode.appendChild_1(l_lineNode)
            l_index++
        }
        return l_linesNode
    }
    getPointNode_2(l_point, l_pointName) {
        l_document := WorkAreaJPanel.getDocument_0()
        l_pointNode := l_document.createElement_1(l_pointName)
        l_xNode := l_document.createElement_1(PositionStrings.getInstance_0().f_X)
        l_xTextNode := l_document.createTextNode_1(JInteger.toString_1(l_point.getX_0()))
        l_xNode.appendChild_1(l_xTextNode)
        l_yNode := l_document.createElement_1(PositionStrings.getInstance_0().f_Y)
        l_yTextNode := l_document.createTextNode_1(JInteger.toString_1(l_point.getY_0()))
        l_yNode.appendChild_1(l_yTextNode)
        l_pointNode.appendChild_1(l_xNode)
        l_pointNode.appendChild_1(l_yNode)
        return l_pointNode
    }
}


