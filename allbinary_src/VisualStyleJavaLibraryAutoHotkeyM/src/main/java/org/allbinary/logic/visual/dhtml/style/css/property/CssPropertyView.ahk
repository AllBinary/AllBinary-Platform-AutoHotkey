; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_commonStrings := JNull
    f_cssProperty := JNull

    initFields_CssPropertyView() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CssPropertyView_1_String(l_name) {
        this.jinit_JObject_0()
        this.initFields_CssPropertyView()
        this.f_cssProperty := CssProperty().jinit_CssProperty_1(l_name)
        return this
    }
    jinit_CssPropertyView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_CssPropertyView()
        this.f_cssProperty := CssProperty().jinit_CssProperty_1(l_node)
        return this
    }
    jinit_CssPropertyView_1_CssProperty(l_cssProperty) {
        this.jinit_JObject_0()
        this.initFields_CssPropertyView()
        this.f_cssProperty := l_cssProperty
        return this
    }
    getProperty_0() {
        return this.f_cssProperty
    }
    toXmlNode_1(l_document) {
        return this.f_cssProperty.toXmlNode_1(l_document)
    }
    jinit_CssPropertyView_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_CssPropertyView_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_CssPropertyView_1_Node(a1)
        if (JR.isA(a1, "CssProperty"))
            return this.jinit_CssPropertyView_1_CssProperty(a1)
        return this.jinit_CssPropertyView_1_String(a1)
    }
}


