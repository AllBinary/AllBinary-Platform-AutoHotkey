; Generated Code Do Not Modify
; package org.allbinary.dom

class DomHelper extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DomHelper")
            return
        DomHelper.f_instance := DomHelper().jinit_DomHelper_0()
    }

    initFields_DomHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return DomHelper.f_instance
    }
    jinit_DomHelper_0() {
        this.jinit_JObject_0()
        this.initFields_DomHelper()
        return this
    }
    createDocument_0() {
        try {
            l_factory := DocumentBuilderFactory.newInstance_0()
            l_builder := l_factory.newDocumentBuilder_0()
            l_document := l_builder.newDocument_0()
            return l_document
        } catch Any as jcaughtN68925e {
            jcaughtN68925 := JR.caught(jcaughtN68925e)
            if (JR.instanceOf(jcaughtN68925, "Exception")) {
                l_e := jcaughtN68925
            return JNull
            } else {
                throw jcaughtN68925
            }
        }
    }
    createDocument_1(l_xmlFile) {
        try {
            l_factory := DocumentBuilderFactory.newInstance_0()
            l_builder := l_factory.newDocumentBuilder_0()
            l_document := l_builder.parse_1(l_xmlFile)
            return l_document
        } catch Any as jcaughtN69146e {
            jcaughtN69146 := JR.caught(jcaughtN69146e)
            if (JR.instanceOf(jcaughtN69146, "Exception")) {
                l_e := jcaughtN69146
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69146
            }
        }
    }
    toString_1(l_document) {
        try {
            l_domSource := DOMSource().jinit_DOMSource_1(l_document)
            l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult().jinit_StreamResult_1(l_byteArrayOutputStream)
            l_copyTransformerFactory := TransformerFactory.newInstance_0()
            l_copyTransformer := l_copyTransformerFactory.newTransformer_0()
            l_copyTransformer.transform_2(l_domSource, l_streamResult)
            return l_byteArrayOutputStream.toString_0()
        } catch Any as jcaughtN69414e {
            jcaughtN69414 := JR.caught(jcaughtN69414e)
            if (JR.instanceOf(jcaughtN69414, "Exception")) {
                l_e := jcaughtN69414
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69414
            }
        }
    }
    save_2(l_file, l_document) {
        try {
            l_copyTransformerFactory := TransformerFactory.newInstance_0()
            l_copyTransformer := l_copyTransformerFactory.newTransformer_0()
            l_domSource := DOMSource().jinit_DOMSource_1(l_document)
            l_file.createNewFile_0()
            l_streamResult := StreamResult().jinit_StreamResult_1(l_file)
            l_copyTransformer.transform_2(l_domSource, l_streamResult)
        } catch Any as jcaughtN69814e {
            jcaughtN69814 := JR.caught(jcaughtN69814e)
            if (JR.instanceOf(jcaughtN69814, "Exception")) {
                l_e := jcaughtN69814
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69814
            }
        }
    }
    getChildNodeList_2(l_nodeName, l_nodeList) {
        l_numberOfNodes := l_nodeList.getLength_0()
        l_index := 0
        jforN70226 := true
        while ((jforN70226 ? (jforN70226 := false, true) : (l_index++, true)) && ((l_index < l_numberOfNodes))) {
            l_node := l_nodeList.item_1(l_index)
            if ((l_node.getNodeName_0().compareTo_1(l_nodeName) == 0)) {
                return l_node.getChildNodes_0()
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1((l_nodeName . " Node Not Found")))
    }
    getChildrenWithoutTextNodes_2(l_nodeName, l_nodeList) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_childNodeList := this.getChildNodeList_2(l_nodeName, l_nodeList)
        l_numberOfChildren := l_childNodeList.getLength_0()
        l_index := 0
        jforN70679 := true
        while ((jforN70679 ? (jforN70679 := false, true) : (l_index++, true)) && ((l_index < l_numberOfChildren))) {
            l_node := l_childNodeList.item_1(l_index)
            if ((!JR.eq(l_node.getNodeType_0(), Node.f_TEXT_NODE))) {
                l_list.add_1(l_node)
            }
        }
        return l_list
    }
    getWithoutTextNodes_1(l_nodeList) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_numberOfChildren := l_nodeList.getLength_0()
        l_index := 0
        jforN71055 := true
        while ((jforN71055 ? (jforN71055 := false, true) : (l_index++, true)) && ((l_index < l_numberOfChildren))) {
            l_node := l_nodeList.item_1(l_index)
            if ((!JR.eq(l_node.getNodeType_0(), Node.f_TEXT_NODE))) {
                l_list.add_1(l_node)
            }
        }
        return l_list
    }
    searchNodeList_2_String_NodeList(l_nodeName, l_nodeList) {
        l_numberOfNodes := l_nodeList.getLength_0()
        l_index := 0
        jforN71375 := true
        while ((jforN71375 ? (jforN71375 := false, true) : (l_index++, true)) && ((l_index < l_numberOfNodes))) {
            l_node := l_nodeList.item_1(l_index)
            this.f_logUtil.putF_3(("NodeName: " . JR.str(l_node.getNodeName_0())), this, "searchNodeList")
            if ((l_node.getNodeName_0().compareTo_1(l_nodeName) == 0)) {
                return l_node
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1((l_nodeName . " Node Not Found in search")))
    }
    searchNodeList_2_String_BasicArrayList(l_nodeName, l_nodeList) {
        l_numberOfNodes := l_nodeList.size_0()
        l_index := 0
        jforN71782 := true
        while ((jforN71782 ? (jforN71782 := false, true) : (l_index++, true)) && ((l_index < l_numberOfNodes))) {
            l_node := l_nodeList.get_1(l_index)
            this.f_logUtil.putF_3(("NodeName: " . JR.str(l_node.getNodeName_0())), this, "searchNodeList")
            if ((l_node.getNodeName_0().compareTo_1(l_nodeName) == 0)) {
                return l_node
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1((l_nodeName . " Node Not Found in search")))
    }
    searchNodeList_2(a1, a2) {
        if (JR.isStr(a1) && JR.isA(a2, "NodeList"))
            return this.searchNodeList_2_String_NodeList(a1, a2)
        if (JR.isStr(a1) && JR.isA(a2, "BasicArrayList"))
            return this.searchNodeList_2_String_BasicArrayList(a1, a2)
        return this.searchNodeList_2_String_NodeList(a1, a2)
    }
}


