; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfig extends JObject {
    static jinterfaces := " TransformInfoObjectConfigInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_ownerTransformInfoInterface := JNull
    f_document := JNull
    f_outputTypeName := JNull

    initFields_TransformInfoObjectConfig() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TransformInfoObjectConfig_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfig()
        this.f_ownerTransformInfoInterface := l_transformInfoInterface
        this.createDocument_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("TransformInfo: ")
            if ((this.f_ownerTransformInfoInterface != JNull)) {
                l_stringBuffer.append_1(this.f_ownerTransformInfoInterface.getName_0())
            } else {
                l_stringBuffer.append_1("No Owner!?#@")
            }
            l_stringBuffer.append_1("`nConstructed with document: ")
            l_stringBuffer.append_1(this.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "Constructor(TransformInfoInterface)")
        }
        return this
    }
    jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfig()
        this.f_ownerTransformInfoInterface := l_transformInfoInterface
        this.f_document := l_document
        l_node := DomSearchHelper.getNodeNoThrow_2(OutputTypeData.getInstance_0().f_NAME, this.getRootNode_0().getChildNodes_0())
        if ((l_node != JNull)) {
            this.setOutputTypeName_1(DomNodeHelper.getTextNodeValue_1(l_node))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("TransformInfo: ")
            if ((this.f_ownerTransformInfoInterface != JNull)) {
                l_stringBuffer.append_1(this.f_ownerTransformInfoInterface.getName_0())
            } else {
                l_stringBuffer.append_1("No Owner!?#@")
            }
            l_stringBuffer.append_1("`nConstructed with document: ")
            l_stringBuffer.append_1(this.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "Constructor(TransformInfoInterface, Document)")
        }
        return this
    }
    jinit_TransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfig()
        this.f_ownerTransformInfoInterface := l_transformInfoInterface
        this.createDocument_0()
        l_configNameAttr := this.f_document.createAttribute_1(TransformInfoObjectConfigData.getInstance_0().f_NAME)
        l_configNameAttr.setValue_1(l_name)
        l_objectConfigNode := this.f_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
        l_objectConfigNode.appendChild_1(l_configNameAttr)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("TransformInfo: ")
            if ((this.f_ownerTransformInfoInterface != JNull)) {
                l_stringBuffer.append_1(this.f_ownerTransformInfoInterface.getName_0())
            } else {
                l_stringBuffer.append_1("No Owner!?#@")
            }
            l_stringBuffer.append_1("`nConstructed with document: ")
            l_stringBuffer.append_1(this.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "Constructor(TransformInfoInterface, name, type)")
        }
        return this
    }
    createDocument_0() {
        this.f_document := DomDocumentHelper.create_0()
        l_objectConfigNode := this.f_document.createElement_1(TransformInfoObjectConfigData.getInstance_0().f_NAME)
        this.f_document.appendChild_1(l_objectConfigNode)
    }
    getTransformInfoInterface_0() {
        return this.f_ownerTransformInfoInterface
    }
    toXmlDoc_0() {
        return this.f_document
    }
    setDocument_1(l_document) {
        this.f_document := l_document
    }
    containsView_1(l_transformInfoInterface) {
        l_objectConfigNode := this.f_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
        l_viewNodeList := l_objectConfigNode.getChildNodes_0()
        l_numberOfViews := l_viewNodeList.getLength_0()
        l_index := 0
        jforN73176 := true
        while ((jforN73176 ? (jforN73176 := false, true) : (l_index++, true)) && ((l_index < l_numberOfViews))) {
            l_viewNode := l_viewNodeList.item_1(l_index)
            l_viewAttributes := l_viewNode.getAttributes_0()
            l_attrNode := l_viewAttributes.getNamedItem_1(TransformInfoData.getInstance_0().f_NAME)
            if ((l_transformInfoInterface.getName_0().compareTo_1(l_attrNode.getValue_0()) == 0)) {
                return true
            }
        }
        return false
    }
    getTemplateAttributes_0() {
        l_componentNode := this.f_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
        return l_componentNode.getAttributes_0()
    }
    getName_0() {
        l_attrNode := this.getTemplateAttributes_0().getNamedItem_1(TransformInfoObjectConfigData.getInstance_0().f_NAME)
        return l_attrNode.getValue_0()
    }
    setName_1(l_name) {
        l_attrNode := this.getTemplateAttributes_0().getNamedItem_1(TransformInfoObjectConfigData.getInstance_0().f_NAME)
        l_attrNode.setValue_1(l_name)
    }
    getNodeVector_1(l_nodeName) {
        l_componentsNodeList := this.f_document.getElementsByTagName_1(l_nodeName)
        if (((l_componentsNodeList != JNull) && (l_componentsNodeList.getLength_0() > 0))) {
            l_viewNodeVector := DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().f_NAME, l_componentsNodeList.item_1(0).getChildNodes_0())
            l_numberOfViews := l_viewNodeVector.size_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Number Of ")
                l_stringBuffer.append_1(l_nodeName)
                l_stringBuffer.append_1(" Nodes: ")
                l_stringBuffer.appendint_1(l_numberOfViews)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "getNodeVector(nodename)")
            }
            return l_viewNodeVector
        }
        return BasicArrayListD().jinit_BasicArrayListD_0()
    }
    getTransformDomNodes_1(l_nodeName) {
        l_viewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_viewNodeVector := this.getNodeVector_1(l_nodeName)
        l_size := l_viewNodeVector.size_0()
        l_index := 0
        jforN74773 := true
        while ((jforN74773 ? (jforN74773 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_viewNode := l_viewNodeVector.get_1(l_index)
            l_viewVector.add_1(TransformInfoDomNode().jinit_TransformInfoDomNode_1(l_viewNode))
        }
        return l_viewVector
    }
    getTransforms_1(l_nodeName) {
        l_viewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_viewNodeVector := this.getNodeVector_1(l_nodeName)
        l_size := l_viewNodeVector.size_0()
        l_index := 0
        jforN75171 := true
        while ((jforN75171 ? (jforN75171 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_viewNode := l_viewNodeVector.get_1(l_index)
            l_viewVector.add_1(TransformInfoDomNode().jinit_TransformInfoDomNode_1(l_viewNode).getTransformInfoInterface_0())
        }
        return l_viewVector
    }
    getTransformsGroup_1(l_group) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Started: " . l_group), this, "getTransformsGroup()")
        }
        l_viewVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_GROUP := TransformInfosData.getInstance_0().f_GROUP
        l_componentsNodeList := this.f_document.getElementsByTagName_1(l_GROUP)
        if (((l_componentsNodeList != JNull) && (l_componentsNodeList.getLength_0() > 0))) {
            l_componentsNode := l_componentsNodeList.item_1(0)
            l_length := l_componentsNodeList.getLength_0()
            l_index := 0
            jforN76025 := true
            while ((jforN76025 ? (jforN76025 := false, true) : (l_index++, true)) && ((l_index < l_length))) {
                l_node := l_componentsNodeList.item_1(l_index)
                l_attributes := l_node.getAttributes_0()
                l_attrNode := l_attributes.getNamedItem_1(l_GROUP)
                l_value := l_attrNode.getValue_0()
                if ((l_value.compareTo_1(l_group) == 0)) {
                    l_componentsNode := l_node
                    break
                }
            }
            l_viewNodeVector := DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().f_NAME, l_componentsNode.getChildNodes_0())
            l_numberOfViews := l_viewNodeVector.size_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Number Of Nodes: " . JR.str(l_numberOfViews)), this, "getTransformsGroup()")
            }
            l_size := l_viewNodeVector.size_0()
            l_index := 0
            jforN76663 := true
            while ((jforN76663 ? (jforN76663 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_viewNode := l_viewNodeVector.get_1(l_index)
                l_viewVector.add_1(TransformInfoDomNode().jinit_TransformInfoDomNode_1(l_viewNode))
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                if ((l_componentsNodeList == JNull)) {
                    this.f_logUtil.putF_3("Number Of Nodes: NULL", this, "getTransformsGroup()")
                } else {
                    this.f_logUtil.putF_3("Number Of Nodes: 0", this, "getTransformsGroup()")
                }
            }
        }
        return l_viewVector
    }
    getTransformDomNodes_0() {
        return this.getTransformDomNodes_1(TransformInfosData.getInstance_0().f_GROUP)
    }
    getTransforms_0() {
        return this.getTransforms_1(TransformInfosData.getInstance_0().f_NAME)
    }
    getGroupTransforms_0() {
        return this.getTransforms_1(TransformInfosData.getInstance_0().f_GROUP)
    }
    getParentTransforms_0() {
        return this.getTransforms_1(TransformInfoData.getInstance_0().f_PARENT)
    }
    getRootNode_0() {
        return this.f_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
    }
    setOutputTypeName_1(l_outputTypeName) {
        this.f_outputTypeName := l_outputTypeName
    }
    getOutputTypeName_0() {
        return this.f_outputTypeName
    }
    getInputOutputTypeName_0() {
        l_node := DomSearchHelper.getNode_2(InputOutputTypeData.getInstance_0().f_NAME, this.getRootNode_0().getChildNodes_0())
        return DomNodeHelper.getTextNodeValue_1(l_node)
    }
    getInputOutputTypeFile_0() {
        l_node := DomSearchHelper.getNode_2(InputOutputTypeData.getInstance_0().f_FILE, this.getRootNode_0().getChildNodes_0())
        return DomNodeHelper.getTextNodeValue_1(l_node)
    }
    getImportUriPath_0() {
        l_node := DomSearchHelper.getNode_2(XslData.getInstance_0().f_ROOT_IMPORT_URI, this.getRootNode_0().getChildNodes_0())
        return DomNodeHelper.getTextNodeValue_1(l_node)
    }
    toString_0() {
        try {
            if ((this.f_document != JNull)) {
                return XmlDocumentHelper.toString_1(this.f_document)
            } else {
                return JNull
            }
        } catch Any as jcaughtN77975e {
            jcaughtN77975 := JR.caught(jcaughtN77975e)
            if (JR.instanceOf(jcaughtN77975, "Exception")) {
                l_e := jcaughtN77975
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.putF_3("DOM Document error", this, this.f_commonStrings.f_TOSTRING)
            }
            return JNull
            } else {
                throw jcaughtN77975
            }
        }
    }
}


