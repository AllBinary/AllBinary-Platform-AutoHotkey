; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class GraphicItemFactory extends JObject {
    f_graphicItems := JNull
    f_DEFAULT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GraphicItemFactory")
            return
        GraphicItemFactory.f_instance := GraphicItemFactory().jinit_GraphicItemFactory_0()
    }

    initFields_GraphicItemFactory() {
        this.f_DEFAULT := SelectionToolFactory().jinit_SelectionToolFactory_0()
    }
    static getInstance_0() {
        return GraphicItemFactory.f_instance
    }
    jinit_GraphicItemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GraphicItemFactory()
        this.f_graphicItems := StdUtil.getInstance_0().createHashMap_0()
        this.f_graphicItems.put_2(LinesGraphicItem.getStaticName_0(), LinesGraphicItemFactory().jinit_LinesGraphicItemFactory_0())
        return this
    }
    getInstance_1_String(l_itemName) {
        l_graphicsItemInterfaceFactoryInterface := this.f_graphicItems.get_1(l_itemName)
        if ((l_graphicsItemInterfaceFactoryInterface == JNull)) {
            l_graphicsItemInterfaceFactoryInterface := this.f_DEFAULT
        }
        return l_graphicsItemInterfaceFactoryInterface
    }
    getInstance_1_BasicArrayList(l_graphicItemNodeList) {
        l_numberOfItems := l_graphicItemNodeList.size_0()
        l_graphicItemHashMap := StdUtil.getInstance_0().createHashMap_0()
        if (LOGGING.contains_1(LOGGING.f_MENUEVENT)) {
        }
        l_index := 0
        jforN69978 := true
        while ((jforN69978 ? (jforN69978 := false, true) : (l_index++, true)) && ((l_index < l_numberOfItems))) {
            l_graphicItem := GraphicItemBuilder.getInstance_1(l_graphicItemNodeList.get_1(l_index))
            l_graphicItemHashMap.put_2(l_graphicItem.getTreeNode_0(), l_graphicItem)
        }
        return l_graphicItemHashMap
    }
    getInstance_1(a1) {
        if (JR.isStr(a1))
            return this.getInstance_1_String(a1)
        if (JR.isA(a1, "BasicArrayList"))
            return this.getInstance_1_BasicArrayList(a1)
        return this.getInstance_1_String(a1)
    }
}


