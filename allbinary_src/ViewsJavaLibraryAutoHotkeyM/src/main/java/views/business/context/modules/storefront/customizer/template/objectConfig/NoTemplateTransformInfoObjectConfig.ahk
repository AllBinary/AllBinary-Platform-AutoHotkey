; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.template.objectConfig

class NoTemplateTransformInfoObjectConfig extends TransformInfoObjectConfig {
    f_logUtil := JNull

    initFields_NoTemplateTransformInfoObjectConfig() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NoTemplateTransformInfoObjectConfig_1(l_transformInfoInterface) {
        this.jinit_TransformInfoObjectConfig_1(l_transformInfoInterface)
        this.initFields_NoTemplateTransformInfoObjectConfig()
        return this
    }
    jinit_NoTemplateTransformInfoObjectConfig_2(l_transformInfoInterface, l_document) {
        this.jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document)
        this.initFields_NoTemplateTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    jinit_NoTemplateTransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type) {
        this.jinit_TransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type)
        this.initFields_NoTemplateTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    generate_1(l_objectConfigDocument) {
        l_docString := XmlDocumentHelper.toString_1(l_objectConfigDocument)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Initial ObjectConfig: " . l_docString), this, "generate()")
        }
        l_storeName := this.getTransformInfoInterface_0().getStoreName_0()
        l_viewName := this.getTransformInfoInterface_0().getName_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_VARKEY := TransformInfoObjectConfigData.getInstance_0().f_VARKEY
        l_hashMap.put_2((l_VARKEY . StoreFrontData.getInstance_0().f_NAME), l_storeName)
        l_hashMap.put_2((l_VARKEY . TransformInfoData.getInstance_0().f_OWNER), l_viewName)
        l_pageName := TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(this.getTransformInfoInterface_0().getName_0(), this.getTransformInfoInterface_0().getStoreName_0())
        l_hashMap.put_2((l_VARKEY . TransformInfoData.getInstance_0().f_PARTIAL), l_pageName)
        l_replace := Replace().jinit_Replace_1(l_hashMap)
        l_newObjectConfigDocument := DomDocumentHelper.create_1(l_replace.all_1(l_docString))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Final ObjectConfig: " . XmlDocumentHelper.toString_1(l_newObjectConfigDocument)), this, "generate()")
        }
        return l_newObjectConfigDocument
    }
}


