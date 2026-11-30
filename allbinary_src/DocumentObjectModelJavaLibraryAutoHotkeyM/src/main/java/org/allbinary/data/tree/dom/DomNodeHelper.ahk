; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class DomNodeHelper extends JObject {

    initFields_DomNodeHelper() {
    }
    jinit_DomNodeHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomNodeHelper()
        return this
    }
    static getFirstChildElement_1(l_parentNode) {
        l_node := l_parentNode.getFirstChild_0()
        if (((l_node != JNull) && (!JR.eq(l_node.getNodeType_0(), Node.f_ELEMENT_NODE)))) {
            l_nodeList := l_parentNode.getChildNodes_0()
            l_index := 0
            jforN67248 := true
            while ((jforN67248 ? (jforN67248 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_node := l_nodeList.item_1(l_index)
                if ((JR.eq(l_node.getNodeType_0(), 1))) {
                    break
                }
            }
        }
        return l_node
    }
    static getTextNodeValue_1(l_node) {
        l_nodeTextNode := l_node.getFirstChild_0()
        if ((l_nodeTextNode != JNull)) {
            return l_nodeTextNode.getNodeValue_0()
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
    static getTextNodeValue_2(l_nodeName, l_nodeList) {
        l_node := DomSearchHelper.getNode_2(l_nodeName, l_nodeList)
        return DomNodeHelper.getTextNodeValue_1(l_node)
    }
    static getTextNodesValue_1(l_node) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_nodeList := l_node.getChildNodes_0()
        l_index := 0
        jforN67925 := true
        while ((jforN67925 ? (jforN67925 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_nodeTextNode := l_nodeList.item_1(l_index)
            if ((JR.eq(l_nodeTextNode.getNodeType_0(), Node.f_TEXT_NODE))) {
                if ((l_nodeTextNode != JNull)) {
                    l_stringBuffer.append_1(l_nodeTextNode.getNodeValue_0())
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
}


