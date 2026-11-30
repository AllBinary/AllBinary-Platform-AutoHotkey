; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property

class CssProperty extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_propertyName := JNull
    f_cssPropertyValues := JNull

    initFields_CssProperty() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CssProperty_1_String(l_name) {
        this.jinit_JObject_0()
        this.initFields_CssProperty()
        this.f_propertyName := l_name
        this.f_cssPropertyValues := CssPropertyValues().jinit_CssPropertyValues_0()
        return this
    }
    jinit_CssProperty_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_CssProperty()
        l_propertyNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_node.getChildNodes_0())
        this.f_propertyName := DomNodeHelper.getTextNodeValue_1(l_propertyNode)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STYLE)) {
            this.f_logUtil.putF_3(("Name: " . this.getName_0()), this, "CssProperty()")
        }
        l_propertyValuesNode := DomSearchHelper.getNode_2(CssPropertyData.getInstance_0().f_VALUES, l_node.getChildNodes_0())
        this.f_cssPropertyValues := CssPropertyValues().jinit_CssPropertyValues_1(l_propertyValuesNode)
        return this
    }
    getName_0() {
        return this.f_propertyName
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(CssPropertyData.getInstance_0().f_NAME, this.f_propertyName)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("CssView HashMap: " . l_hashMap.toString_0()), this, "toXmlNode()")
        }
        l_node := ModDomHelper.createNameValueNodes_3(l_document, CssPropertyData.getInstance_0().f_NAME, this.f_propertyName)
        l_node.appendChild_1(this.f_cssPropertyValues.toXmlNode_1(l_document))
        return l_node
    }
    jinit_CssProperty_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_CssProperty_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_CssProperty_1_Node(a1)
        return this.jinit_CssProperty_1_String(a1)
    }
}


