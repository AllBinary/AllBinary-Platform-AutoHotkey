; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoPropertiesFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoPropertiesFactory")
            return
        TransformInfoPropertiesFactory.f_instance := TransformInfoPropertiesFactory().jinit_TransformInfoPropertiesFactory_0()
    }

    initFields_TransformInfoPropertiesFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformInfoPropertiesFactory.f_instance
    }
    jinit_TransformInfoPropertiesFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoPropertiesFactory()
        return this
    }
    getInstance_1(l_node) {
        l_transformInfoChildNodeList := l_node.getChildNodes_0()
        l_transformInfoData := TransformInfoData.getInstance_0()
        l_attributes := l_node.getAttributes_0()
        l_attrNode := l_attributes.getNamedItem_1(l_transformInfoData.f_NAME)
        l_name := l_attrNode.getValue_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(((CommonLabels.getInstance_0().f_NEXT . " View Name: ") . l_name), this, "toTransformInfoPropertiesHashMap()")
        }
        l_labelNode := DomSearchHelper.getNodeNoThrow_2(l_transformInfoData.f_LABEL, l_transformInfoChildNodeList)
        l_label := DomNodeHelper.getTextNodesValue_1(l_labelNode)
        if ((l_label == JNull)) {
            l_label := l_name
        }
        l_descriptionNode := DomSearchHelper.getNode_2(l_transformInfoData.f_DESCRIPTION, l_transformInfoChildNodeList)
        l_description := DomNodeHelper.getTextNodesValue_1(l_descriptionNode)
        l_objectFileNode := DomSearchHelper.getNode_2(l_transformInfoData.f_OBJECTFILENAME, l_transformInfoChildNodeList)
        l_objectFileName := DomNodeHelper.getTextNodeValue_1(l_objectFileNode)
        l_objectConfigFileNode := DomSearchHelper.getNode_2(l_transformInfoData.f_OBJECTCONFIGFILENAME, l_transformInfoChildNodeList)
        l_objectConfigFileName := DomNodeHelper.getTextNodeValue_1(l_objectConfigFileNode)
        l_templateFileNode := DomSearchHelper.getNode_2(l_transformInfoData.f_TEMPLATEFILENAME, l_transformInfoChildNodeList)
        l_templateFileName := DomNodeHelper.getTextNodeValue_1(l_templateFileNode)
        l_transformInfoProperties := TransformInfoProperties().jinit_TransformInfoProperties_6(l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName)
        return l_transformInfoProperties
    }
}


