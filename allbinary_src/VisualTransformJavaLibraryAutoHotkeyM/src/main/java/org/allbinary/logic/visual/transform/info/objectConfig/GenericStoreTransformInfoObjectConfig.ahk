; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class GenericStoreTransformInfoObjectConfig extends TransformInfoObjectConfig {
    f_logUtil := JNull
    f_abeClientInformation := JNull

    initFields_GenericStoreTransformInfoObjectConfig() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericStoreTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_TransformInfoObjectConfig_1(l_transformInfoInterface)
        this.initFields_GenericStoreTransformInfoObjectConfig()
        this.f_abeClientInformation := l_abeClientInformation
        return this
    }
    jinit_GenericStoreTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document) {
        this.jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document)
        this.initFields_GenericStoreTransformInfoObjectConfig()
        this.f_abeClientInformation := l_abeClientInformation
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    jinit_GenericStoreTransformInfoObjectConfig_4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) {
        this.jinit_TransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type)
        this.initFields_GenericStoreTransformInfoObjectConfig()
        this.f_abeClientInformation := l_abeClientInformation
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    generate_1(l_objectConfigDocument) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("TransformInfo: ")
            if ((this.getTransformInfoInterface_0() != JNull)) {
                l_stringBuffer.append_1(this.getTransformInfoInterface_0().getName_0())
            } else {
                l_stringBuffer.append_1("No Owner!?#@")
            }
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "generate()")
        }
        l_transformInfoHttpStoreInterface := this.getTransformInfoInterface_0()
        l_objectConfigDocumentString := XmlDocumentHelper.toString_1(l_objectConfigDocument)
        l_replaceHashMap := this.createReplaceHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString)
        return this.generate_2(l_objectConfigDocumentString, l_replaceHashMap)
    }
    createReplaceHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString) {
        l_storeName := l_transformInfoHttpStoreInterface.getStoreName_0()
        l_hashMap := this.createHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString)
        l_transformInfoObjectConfigData := TransformInfoObjectConfigData.getInstance_0()
        l_hashMap.put_2((l_transformInfoObjectConfigData.f_VARKEY . StoreFrontData.getInstance_0().f_NAME), l_storeName)
        l_pageName := TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(this.getTransformInfoInterface_0().getName_0(), l_storeName)
        l_hashMap.put_2((l_transformInfoObjectConfigData.f_VARKEY . TransformInfoData.getInstance_0().f_PARTIAL), l_pageName)
        return l_hashMap
    }
    createHashMap_2(l_transformInfoHttpStoreInterface, l_objectConfigDocumentString) {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_storeName := l_transformInfoHttpStoreInterface.getStoreName_0()
        l_propertiesHashMap := l_transformInfoHttpStoreInterface.getPropertiesHashMap_0()
        l_templateNameOverride := StringUtil.getInstance_0().getNonNull_1(l_propertiesHashMap.get_1(TransformInfoData.getInstance_0().f_PARTIAL))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("TemplateNameOverride: " . l_templateNameOverride), this, "generate()")
        }
        l_templateNameStringBuffer := StringMaker().jinit_StringMaker_0()
        l_templateNameStringBuffer.append_1(l_storeName)
        l_templateNameStringBuffer.append_1(l_templateNameOverride)
        l_templateNameStringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_templateNameStringBuffer.append_1(RootTransformInfoData.f_NAME)
        l_templateNameKey := (TransformInfoObjectConfigData.getInstance_0().f_VARKEY . TransformInfoData.getInstance_0().f_OWNER)
        if ((l_objectConfigDocumentString.indexOf_1(l_templateNameKey) != JR.i32(-(1)))) {
            l_templateInterface := TransformTemplateFactory.getInstance_0().getInstance_4(this.f_abeClientInformation, l_templateNameStringBuffer.toString_0(), l_transformInfoHttpStoreInterface.getPropertiesHashMap_0(), l_transformInfoHttpStoreInterface.getPageContext_0())
            l_selectedTemplate := l_templateInterface.getName_0()
            l_hashMap.put_2(l_templateNameKey, l_selectedTemplate)
        }
        return l_hashMap
    }
    generate_2(l_objectConfigDocumentString, l_hashMap) {
        l_replace := Replace().jinit_Replace_1(l_hashMap)
        l_newObjectConfigDocument := DomDocumentHelper.create_1(l_replace.all_1(l_objectConfigDocumentString))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Final ObjectConfig: " . XmlDocumentHelper.toString_1(l_newObjectConfigDocument)), this, "generate()")
        }
        return l_newObjectConfigDocument
    }
}


