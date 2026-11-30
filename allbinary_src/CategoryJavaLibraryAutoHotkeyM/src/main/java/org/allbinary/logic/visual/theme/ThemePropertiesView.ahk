; Generated Code Do Not Modify
; package org.allbinary.logic.visual.theme

class ThemePropertiesView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_themeInterface := JNull

    initFields_ThemePropertiesView() {
    }
    jinit_ThemePropertiesView_1(l_themeInterface) {
        this.jinit_JObject_0()
        this.initFields_ThemePropertiesView()
        this.f_themeInterface := l_themeInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNameValueNodes_3(l_document, ThemeData.getInstance_0().f_NAME, this.f_themeInterface.toHashMap_0())
        return l_node
    }
}


