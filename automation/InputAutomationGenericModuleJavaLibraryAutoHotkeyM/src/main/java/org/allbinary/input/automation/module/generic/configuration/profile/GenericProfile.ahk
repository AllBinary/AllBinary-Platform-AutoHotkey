; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfile extends JObject {
    f_logUtil := JNull
    f_name := JNull
    f_vector := JNull
    f_genericProfileActions := JNull

    initFields_GenericProfile() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericProfile_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_GenericProfile()
        this.setName_1(DomNodeHelper.getTextNodeValue_1(l_node))
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_nodeList := l_node.getChildNodes_0()
        this.f_logUtil.putF_3(((("Name: " . this.getName_0()) . " Child Nodes: ") . JR.str(l_nodeList.getLength_0())), this, "Contructor")
        l_index := 0
        jforN71123 := true
        while ((jforN71123 ? (jforN71123 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_profileNode := l_nodeList.item_1(l_index)
            if ((l_profileNode.getNodeName_0().compareTo_1(GenericProfileDataWorkerData.f_NAME) == 0)) {
                l_genericProfileDataWorkerType := GenericProfileDataWorkerType.getInstance_1(l_profileNode)
                this.f_logUtil.putF_3(("Adding GenericProfileDataWorkerType: " . l_genericProfileDataWorkerType.toString_0()), this, "Contructor")
                this.f_vector.add_1(l_genericProfileDataWorkerType)
            }
        }
        return this
    }
    jinit_GenericProfile_1_String(l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfile()
        this.setName_1(l_name)
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    getGenericProfileDataWorkerTypeVector_0() {
        return this.f_vector
    }
    add_1(l_genericProfileDataWorkerType) {
        if ((!this.f_vector.contains_1(l_genericProfileDataWorkerType))) {
            this.f_vector.add_1(l_genericProfileDataWorkerType)
        }
    }
    remove_1(l_genericProfileDataWorkerType) {
        this.f_vector.remove_1(l_genericProfileDataWorkerType)
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createTextNode_3(l_document, GenericProfileData.f_NAME, this.f_name)
        l_size := this.f_vector.size_0()
        l_index := 0
        jforN71987 := true
        while ((jforN71987 ? (jforN71987 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_genericProfileDataWorkerType := this.f_vector.get_1(l_index)
            l_node.appendChild_1(l_genericProfileDataWorkerType.toXmlNode_1(l_document))
        }
        return l_node
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getGenericProfileActions_0() {
        return this.f_genericProfileActions
    }
    setGenericProfileActions_1(l_genericProfileActions) {
        this.f_genericProfileActions := l_genericProfileActions
    }
    jinit_GenericProfile_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_GenericProfile_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_GenericProfile_1_Node(a1)
        return this.jinit_GenericProfile_1_String(a1)
    }
}


