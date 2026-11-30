; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class GraphicItemBuilder extends JObject {

    initFields_GraphicItemBuilder() {
    }
    jinit_GraphicItemBuilder_0() {
        this.jinit_JObject_0()
        this.initFields_GraphicItemBuilder()
        return this
    }
    static getInstance_1(l_node) {
        l_graphicItemName := l_node.getNodeName_0()
        if ((l_graphicItemName.compareTo_1(PointsDomUtil.getInstance_0().f_LINES) == 0)) {
            return LinesGraphicItem().jinit_LinesGraphicItem_1(l_node)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("Graphic Item Does Not Exist: " . l_graphicItemName)))
        }
    }
}


