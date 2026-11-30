; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class ModDomHelper extends JObject {

    initFields_ModDomHelper() {
    }
    jinit_ModDomHelper_0() {
        this.jinit_JObject_0()
        this.initFields_ModDomHelper()
        return this
    }
    static createTextNode_3(l_document, l_name, l_text) {
        l_newValueNode := l_document.createElement_1(l_name)
        l_newValueTextNode := l_document.createTextNode_1(l_text)
        l_newValueNode.appendChild_1(l_newValueTextNode)
        return l_newValueNode
    }
    static createValueNode_2(l_document, l_text) {
        return ModDomHelper.createTextNode_3(l_document, DomData.f_VALUE, l_text)
    }
    static createNameNode_2(l_document, l_text) {
        return ModDomHelper.createTextNode_3(l_document, DomData.f_NAME, l_text)
    }
    static createIndexNode_2(l_document, l_index) {
        return ModDomHelper.createTextNode_3(l_document, DomData.f_INDEX, l_index.toString_0())
    }
    static createNameValueNodes_4_Document_String_String_String(l_document, l_elementName, l_nameText, l_valueText) {
        l_newNode := l_document.createElement_1(l_elementName)
        l_newNode.appendChild_1(ModDomHelper.createNameNode_2(l_document, l_nameText))
        l_newNode.appendChild_1(ModDomHelper.createValueNode_2(l_document, l_valueText))
        return l_newNode
    }
    static createNameValueNodes_3_Document_String_String(l_document, l_elementNameAndNameText, l_valueText) {
        l_newNode := ModDomHelper.createNameValueNodes_4(l_document, l_elementNameAndNameText, l_elementNameAndNameText, l_valueText)
        return l_newNode
    }
    static createNameValueIndexNodes_4_Document_String_int_String(l_document, l_elementNameAndNameText, l_index, l_valueText) {
        l_newNode := ModDomHelper.createNameValueNodes_3(l_document, l_elementNameAndNameText, l_valueText)
        l_newNode.appendChild_1(ModDomHelper.createIndexNode_2(l_document, l_index))
        return l_newNode
    }
    static createNameValueNodes_3_Document_String_HashMap(l_document, l_rootNode, l_hashMap) {
        l_node := l_document.createElement_1(l_rootNode)
        return ModDomHelper.createNameValueNodes_3(l_document, l_node, l_hashMap)
    }
    static createNameValueNodes_3_Document_Node_HashMap(l_document, l_node, l_hashMap) {
        l_stringUtil := StringUtil.getInstance_0()
        l_keySet := l_hashMap.keySet_0()
        l_keyArray := l_keySet.toArray_0()
        l_size := l_keyArray.Length
        l_i := 0
        jforN69613 := true
        while ((jforN69613 ? (jforN69613 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_objectKey := l_keyArray[l_i + 1]
            l_name := l_objectKey
            l_anyType := l_hashMap.get_1(l_objectKey)
            if ((l_anyType == JNull)) {
                l_value := l_stringUtil.f_EMPTY_STRING
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
            } else if (JR.instanceOf(l_anyType, "JString")) {
                l_value := l_stringUtil.getNonNull_1(l_anyType)
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
            } else if (JR.instanceOf(l_anyType, "HashMap")) {
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_hashMap))
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("HashMap value is the wrong instance and is: " . ClassUtil.viewAll_2(l_anyType, CommonSeps.getInstance_0().f_NEW_LINE))))
            }
        }
        return l_node
    }
    static createNameValueNodes_4_Document_String_String_BasicArrayList(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector) {
        l_stringUtil := StringUtil.getInstance_0()
        l_node := l_document.createElement_1(l_rootNodeName)
        l_size := l_valueVector.size_0()
        l_i := 0
        jforN70593 := true
        while ((jforN70593 ? (jforN70593 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_value := l_stringUtil.getNonNull_1(l_valueVector.get_1(l_i))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_duplicateNodeName, l_value))
        }
        return l_node
    }
    static createNameValueIndexNodes_4_Document_String_String_BasicArrayList(l_document, l_rootNodeName, l_duplicateNodeName, l_valueVector) {
        l_stringUtil := StringUtil.getInstance_0()
        l_node := l_document.createElement_1(l_rootNodeName)
        l_size := l_valueVector.size_0()
        l_index := 0
        jforN71087 := true
        while ((jforN71087 ? (jforN71087 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_value := l_stringUtil.getNonNull_1(l_valueVector.get_1(l_index))
            l_node.appendChild_1(ModDomHelper.createNameValueIndexNodes_4(l_document, l_duplicateNodeName, l_index, l_value))
        }
        return l_node
    }
    static createNodeWithValueNodes_3_Document_String_HashMap(l_document, l_rootNode, l_hashMap) {
        l_node := l_document.createElement_1(l_rootNode)
        return ModDomHelper.createNodeWithValueNodes_3(l_document, l_node, l_hashMap)
    }
    static createNodeWithValueNodes_3_Document_Node_HashMap(l_document, l_node, l_hashMap) {
        l_stringUtil := StringUtil.getInstance_0()
        l_keySet := l_hashMap.keySet_0()
        l_keyArray := l_keySet.toArray_0()
        l_size := l_keyArray.Length
        l_i := 0
        jforN71827 := true
        while ((jforN71827 ? (jforN71827 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_name := l_keyArray[l_i + 1]
            l_anyType := l_hashMap.get_1(l_name)
            l_value := l_stringUtil.getNonNull_1(l_anyType)
            l_node.appendChild_1(ModDomHelper.createTextNode_3(l_document, l_name, l_value))
        }
        return l_node
    }
    static createNameValueNodes_4(a1, a2, a3, a4) {
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isStr(a3) && JR.isStr(a4))
            return this.createNameValueNodes_4_Document_String_String_String(a1, a2, a3, a4)
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "BasicArrayList"))
            return this.createNameValueNodes_4_Document_String_String_BasicArrayList(a1, a2, a3, a4)
        return this.createNameValueNodes_4_Document_String_String_String(a1, a2, a3, a4)
    }
    static createNameValueNodes_3(a1, a2, a3) {
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isStr(a3))
            return this.createNameValueNodes_3_Document_String_String(a1, a2, a3)
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isA(a3, "HashMap"))
            return this.createNameValueNodes_3_Document_String_HashMap(a1, a2, a3)
        if (JR.isA(a1, "Document") && JR.isA(a2, "Node") && JR.isA(a3, "HashMap"))
            return this.createNameValueNodes_3_Document_Node_HashMap(a1, a2, a3)
        return this.createNameValueNodes_3_Document_String_String(a1, a2, a3)
    }
    static createNameValueIndexNodes_4(a1, a2, a3, a4) {
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isInt(a3) && JR.isStr(a4))
            return this.createNameValueIndexNodes_4_Document_String_int_String(a1, a2, a3, a4)
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "BasicArrayList"))
            return this.createNameValueIndexNodes_4_Document_String_String_BasicArrayList(a1, a2, a3, a4)
        return this.createNameValueIndexNodes_4_Document_String_int_String(a1, a2, a3, a4)
    }
    static createNodeWithValueNodes_3(a1, a2, a3) {
        if (JR.isA(a1, "Document") && JR.isStr(a2) && JR.isA(a3, "HashMap"))
            return this.createNodeWithValueNodes_3_Document_String_HashMap(a1, a2, a3)
        if (JR.isA(a1, "Document") && JR.isA(a2, "Node") && JR.isA(a3, "HashMap"))
            return this.createNodeWithValueNodes_3_Document_Node_HashMap(a1, a2, a3)
        return this.createNodeWithValueNodes_3_Document_String_HashMap(a1, a2, a3)
    }
}


