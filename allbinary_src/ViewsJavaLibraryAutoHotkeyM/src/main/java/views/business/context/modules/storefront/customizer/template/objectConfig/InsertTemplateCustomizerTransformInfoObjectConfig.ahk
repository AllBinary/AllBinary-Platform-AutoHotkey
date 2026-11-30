; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.template.objectConfig

class InsertTemplateCustomizerTransformInfoObjectConfig extends NoTemplateTransformInfoObjectConfig {
    f_logUtil := JNull

    initFields_InsertTemplateCustomizerTransformInfoObjectConfig() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1(l_transformInfoInterface) {
        this.jinit_NoTemplateTransformInfoObjectConfig_1(l_transformInfoInterface)
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        return this
    }
    jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(l_transformInfoInterface, l_document) {
        this.jinit_NoTemplateTransformInfoObjectConfig_2(l_transformInfoInterface, l_document)
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type) {
        this.jinit_NoTemplateTransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type)
        this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    set_1(l_aParentViewName) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Setting: " . l_aParentViewName), this, "set()")
        }
        l_document := this.toXmlDoc_0()
        l_parentComponentsNodeList := l_document.getElementsByTagName_1(TransformInfosData.getInstance_0().f_NAME)
        if (((l_parentComponentsNodeList != JNull) && (l_parentComponentsNodeList.getLength_0() > 0))) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Replacing", this, "set()")
            }
            l_componentNode := l_parentComponentsNodeList.item_1(0).getChildNodes_0().item_1(0)
            if ((l_componentNode != JNull)) {
                l_document.removeChild_1(l_componentNode)
            }
            l_parentComponentsNodeList.item_1(0).appendChild_1(TransformInfoDomNodeView().jinit_TransformInfoDomNodeView_1(l_aParentViewName).toXmlNode_1(l_document))
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Setting", this, "set()")
            }
            l_objectConfigNode := l_document.getElementsByTagName_1(TransformInfoObjectConfigData.getInstance_0().f_NAME).item_1(0)
            l_parentComponentsNode := l_document.createElement_1(TransformInfosData.getInstance_0().f_NAME)
            l_objectConfigNode.appendChild_1(l_parentComponentsNode)
            l_transformInfoDomNodeView := TransformInfoDomNodeView().jinit_TransformInfoDomNodeView_1(l_aParentViewName)
            l_parentComponentsNode.appendChild_1(l_transformInfoDomNodeView.toXmlNode_1(l_document))
        }
    }
}


