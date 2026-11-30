; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoDomNode extends JObject {
    f_logUtil := JNull
    f_transformInfoInterface := JNull
    f_mappedName := JNull

    initFields_TransformInfoDomNode() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TransformInfoDomNode_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoDomNode()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Constructing TransformInfo From TransformInfoDomNode: " . JR.str(l_node.getNodeName_0())), this, "TransformInfoDomNode(Node node)")
        }
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_attributes := l_node.getAttributes_0()
        l_attrNode := l_attributes.getNamedItem_1(l_transformInfoData.f_NAME)
        l_name := l_attrNode.getValue_0()
        l_nodeList := l_node.getChildNodes_0()
        if ((l_nodeList.getLength_0() > 1)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Constructing Complete TransformInfo Node For: ")
                l_stringBuffer.append_1(l_name)
                l_stringBuffer.append_1(" with ")
                l_stringBuffer.appendint_1(JR.d2i(l_nodeList.getLength_0()))
                l_stringBuffer.append_1(" children")
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "TransformInfoObjectConfigComponent(Node node)")
            }
            l_objectFileNameNode := DomSearchHelper.getNode_2(l_transformInfoData.f_OBJECTFILENAME, l_nodeList)
            l_objectFileName := DomNodeHelper.getTextNodeValue_1(l_objectFileNameNode)
            l_objectConfigFileNameNode := DomSearchHelper.getNode_2(l_transformInfoData.f_OBJECTCONFIGFILENAME, l_nodeList)
            l_objectConfigFileName := DomNodeHelper.getTextNodeValue_1(l_objectConfigFileNameNode)
            l_templateFileNameNode := DomSearchHelper.getNode_2(l_transformInfoData.f_TEMPLATEFILENAME, l_nodeList)
            l_templateFileName := DomNodeHelper.getTextNodeValue_1(l_templateFileNameNode)
            l_dataFileNameNode := DomSearchHelper.getNode_2(l_transformInfoData.f_DATAFILENAME, l_nodeList)
            l_dataFileName := DomNodeHelper.getTextNodeValue_1(l_dataFileNameNode)
            this.f_transformInfoInterface := TransformInfo().jinit_TransformInfo_5(l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName)
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Constructing Partial TransformInfo Node For: ")
                l_stringBuffer.append_1(l_name)
                l_stringBuffer.append_1(" with ")
                l_stringBuffer.appendint_1(JR.d2i(l_nodeList.getLength_0()))
                l_stringBuffer.append_1(" children")
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "TransformInfoObjectConfigComponent(Node node)")
            }
            this.f_transformInfoInterface := TransformInfo().jinit_TransformInfo_1(l_name)
        }
        l_templateAttrNode := l_attributes.getNamedItem_1(l_transformInfoData.f_MAPPED)
        if ((l_templateAttrNode != JNull)) {
            this.f_mappedName := l_templateAttrNode.getValue_0()
        } else {
            this.f_mappedName := this.getTransformInfoInterface_0().getName_0()
        }
        return this
    }
    jinit_TransformInfoDomNode_1_TransformInfoInterface(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoDomNode()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_mappedName := l_transformInfoInterface.getName_0()
        return this
    }
    jinit_TransformInfoDomNode_2_TransformInfoInterface_String(l_transformInfoInterface, l_mappedName) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoDomNode()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_mappedName := l_mappedName
        return this
    }
    jinit_TransformInfoDomNode_2_String_String(l_name, l_mappedName) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoDomNode()
        this.f_transformInfoInterface := TransformInfo().jinit_TransformInfo_1(l_name)
        this.f_mappedName := l_mappedName
        return this
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    getMappedName_0() {
        return this.f_mappedName
    }
    getReplaceKey_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("<transform:component name=`"")
        l_stringBuffer.append_1("body")
        l_stringBuffer.append_1("`"/>")
        l_key := l_stringBuffer.toString_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Component Key: " . l_key), this, "getReplaceKey()")
        }
        return l_key
    }
    jinit_TransformInfoDomNode_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_TransformInfoDomNode_1_Node(a1)
        if (JR.isA(a1, "TransformInfoInterface"))
            return this.jinit_TransformInfoDomNode_1_TransformInfoInterface(a1)
        return this.jinit_TransformInfoDomNode_1_Node(a1)
    }
    jinit_TransformInfoDomNode_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.jinit_TransformInfoDomNode_2_String_String(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isStr(a2))
            return this.jinit_TransformInfoDomNode_2_TransformInfoInterface_String(a1, a2)
        return this.jinit_TransformInfoDomNode_2_String_String(a1, a2)
    }
}


