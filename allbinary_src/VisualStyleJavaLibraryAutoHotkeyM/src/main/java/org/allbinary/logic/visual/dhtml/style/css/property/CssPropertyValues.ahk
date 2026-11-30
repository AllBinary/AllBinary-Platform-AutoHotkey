; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyValues extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_propertyValueVector := JNull

    initFields_CssPropertyValues() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CssPropertyValues_0() {
        this.jinit_JObject_0()
        this.initFields_CssPropertyValues()
        this.f_propertyValueVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    jinit_CssPropertyValues_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_CssPropertyValues()
        l_indexPropertyValueHashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_propertyValueVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_cssPropertyNodeVector := DomSearchHelper.getAllNodes_2(CssPropertyValueData.getInstance_0().f_NAME, l_node.getChildNodes_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STYLE)) {
            this.f_logUtil.putF_3(("Number Of Properties: " . JR.str(l_cssPropertyNodeVector.size_0())), this, "CssProperties()")
        }
        l_size := l_cssPropertyNodeVector.size_0()
        l_index := 0
        jforN70634 := true
        while ((jforN70634 ? (jforN70634 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_cssPropertyValueNode := l_cssPropertyNodeVector.get_1(l_index)
            l_valueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_cssPropertyValueNode.getChildNodes_0())
            l_propertyValue := DomNodeHelper.getTextNodeValue_1(l_valueNode)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_STYLE)) {
                this.f_logUtil.putF_3(("Property Value: " . l_propertyValue), this, "CssProperties()")
            }
            l_indexNode := DomSearchHelper.getNode_2(DomData.f_INDEX, l_cssPropertyValueNode.getChildNodes_0())
            l_indexValue := DomNodeHelper.getTextNodeValue_1(l_indexNode)
            l_indexPropertyValueHashMap.put_2(l_indexValue, l_propertyValue)
        }
        l_size2 := l_indexPropertyValueHashMap.keySet_0().size_0()
        l_index := 0
        jforN71243 := true
        while ((jforN71243 ? (jforN71243 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_indexInt := l_index
            l_propertyValue := l_indexPropertyValueHashMap.get_1(l_indexInt.toString_0())
            this.f_propertyValueVector.add_1(l_propertyValue)
        }
        return this
    }
    toHashMap_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_cssPropertyValueData := CssPropertyValueData.getInstance_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_size := this.f_propertyValueVector.size_0()
        l_index := 0
        jforN71782 := true
        while ((jforN71782 ? (jforN71782 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_value := this.f_propertyValueVector.get_1(l_index)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_cssPropertyValueData.f_NAME)
            l_stringBuffer.append_1(l_commonSeps.f_BRACKET_OPEN)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(l_commonSeps.f_BRACKET_CLOSE)
            l_hashMap.put_2(l_stringBuffer.toString_0(), l_value)
            l_index++
        }
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_hashMap := this.toHashMap_0()
            this.f_logUtil.putF_3(("CssPropertyValues HashMap: " . l_hashMap.toString_0()), this, "toXmlNode()")
        }
        return ModDomHelper.createNameValueIndexNodes_4(l_document, CssPropertyData.getInstance_0().f_VALUES, CssPropertyValueData.getInstance_0().f_NAME, this.f_propertyValueVector)
    }
}


