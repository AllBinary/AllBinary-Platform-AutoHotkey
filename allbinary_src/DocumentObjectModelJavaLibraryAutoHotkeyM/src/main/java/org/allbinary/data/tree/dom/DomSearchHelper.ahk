; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class DomSearchHelper extends JObject {

    initFields_DomSearchHelper() {
    }
    jinit_DomSearchHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomSearchHelper()
        return this
    }
    static getNodeNoThrow_2(l_nodeName, l_nodeList) {
        l_numberOfNodes := l_nodeList.getLength_0()
        l_index := 0
        jforN67139 := true
        while ((jforN67139 ? (jforN67139 := false, true) : (l_index++, true)) && ((l_index < l_numberOfNodes))) {
            l_node := l_nodeList.item_1(l_index)
            if ((l_node.getNodeName_0().compareTo_1(l_nodeName) == 0)) {
                return l_node
            }
        }
        return JNull
    }
    static getNode_2(l_nodeName, l_nodeList) {
        l_node := DomSearchHelper.getNodeNoThrow_2(l_nodeName, l_nodeList)
        if ((l_node != JNull)) {
            return l_node
        } else {
            throw JR.throwable(Exception().jinit_Exception_1((l_nodeName . " Node Not Found in search")))
        }
    }
    static getChildNodeList_2(l_nodeName, l_nodeList) {
        l_node := DomSearchHelper.getNode_2(l_nodeName, l_nodeList)
        return l_node.getChildNodes_0()
    }
    static getAllNodes_2(l_nodeName, l_nodeList) {
        l_vector := DomSearchHelper.getAllNodesNoThrow_2(l_nodeName, l_nodeList)
        if ((l_vector == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1((l_nodeName . " Node Not Found in search")))
        } else {
            return l_vector
        }
    }
    static getAllNodesNoThrow_2(l_nodeName, l_nodeList) {
        l_nodeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_numberOfNodes := l_nodeList.getLength_0()
        l_index := 0
        jforN68129 := true
        while ((jforN68129 ? (jforN68129 := false, true) : (l_index++, true)) && ((l_index < l_numberOfNodes))) {
            l_node := l_nodeList.item_1(l_index)
            if ((l_node.getNodeName_0().compareTo_1(l_nodeName) == 0)) {
                l_nodeVector.add_1(l_node)
            }
        }
        return l_nodeVector
    }
}


