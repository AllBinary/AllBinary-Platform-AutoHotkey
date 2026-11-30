; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNode extends JObject {
    f_parent := JNull
    f_geographicMapCellPosition := JNull

    initFields_PathFindingNode() {
        this.f_parent := NullUtil.getInstance_0().f_NULL_OBJECT
        this.f_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    jinit_PathFindingNode_2(l_parent, l_geographicMapCellPosition) {
        this.jinit_JObject_0()
        this.initFields_PathFindingNode()
        this.f_parent := l_parent
        this.setGeographicMapCellPositionP_1(l_geographicMapCellPosition)
        if ((JR.eq(this.f_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            throw JR.throwable(Exception().jinit_Exception_1("No GeographicMapCellPosition"))
        }
        return this
    }
    getParentP_0() {
        return this.f_parent
    }
    setGeographicMapCellPositionP_1(l_geographicMapCellPosition) {
        this.f_geographicMapCellPosition := l_geographicMapCellPosition
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JR.getClass(this).getName_0())
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_COLON_SEP)
        l_stringBuffer.append_1(" Path: ")
        l_stringBuffer.append_1(this.f_geographicMapCellPosition.toString_0())
        l_pathFindingNode := this.getParentP_0()
        while ((l_pathFindingNode != JNull)) {
            l_stringBuffer.append_1(l_pathFindingNode.f_geographicMapCellPosition.toString_0())
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_pathFindingNode := l_pathFindingNode.getParentP_0()
        }
        return l_stringBuffer.toString_0()
    }
}


