; Generated Code Do Not Modify
; package views.compound.objectConfig

class CompoundContextTransformInfoObjectConfig extends GenericStoreTransformInfoObjectConfig {
    f_logUtil := JNull

    initFields_CompoundContextTransformInfoObjectConfig() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CompoundContextTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface) {
        this.jinit_GenericStoreTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface)
        this.initFields_CompoundContextTransformInfoObjectConfig()
        return this
    }
    jinit_CompoundContextTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document) {
        this.jinit_GenericStoreTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document)
        this.initFields_CompoundContextTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    jinit_CompoundContextTransformInfoObjectConfig_4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type) {
        this.jinit_GenericStoreTransformInfoObjectConfig_4(l_abeClientInformation, l_transformInfoInterface, l_name, l_type)
        this.initFields_CompoundContextTransformInfoObjectConfig()
        this.setDocument_1(this.generate_1(this.toXmlDoc_0()))
        return this
    }
    get_0() {
        l_storeName := this.getTransformInfoInterface_0().getStoreName_0()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        l_templateNameOverride := StringUtil.getInstance_0().getNonNull_1(l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(TransformInfoData.getInstance_0().f_PARTIAL))
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_storeName)
        l_stringBuffer.append_1(l_templateNameOverride)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(RootTransformInfoData.f_NAME)
        l_rootComponentInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_stringBuffer.toString_0(), this.getTransformInfoInterface_0())
        l_viewVector := this.getTransformDomNodes_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Root View Called with: " . JR.str(l_viewVector.size_0())), this, "get(transformInfoInterface)")
        }
        l_rootView := l_rootComponentInterface.view_0()
        l_startXMLHeader := "<xsl:text disable-output-escaping=`"yes`" ><![CDATA["
        l_endXMLHeader := "]]></xsl:text>"
        l_size := l_viewVector.size_0()
        l_index := 0
        jforN73980 := true
        while ((jforN73980 ? (jforN73980 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_objectConfigTransformInfoDomNode := l_viewVector.get_1(l_index)
            l_templateKey := l_objectConfigTransformInfoDomNode.getReplaceKey_0()
            l_componentInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_objectConfigTransformInfoDomNode.getTransformInfoInterface_0().getName_0(), this.getTransformInfoInterface_0())
            l_replacementViewString := l_componentInterface.view_0()
            l_replacementViewString := DocumentToNode.convertDocumentToNodeString_1(l_replacementViewString)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_startXMLHeader)
            l_stringBuffer.append_1(l_replacementViewString)
            l_stringBuffer.append_1(l_endXMLHeader)
            l_templateValue := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Replacing: ")
                l_stringBuffer.append_1(l_templateKey)
                l_stringBuffer.append_1(" with ")
                l_stringBuffer.append_1(l_templateValue)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "get()")
            }
            l_replace := Replace().jinit_Replace_2(l_templateKey, l_templateValue)
            l_rootView := l_replace.all_1(l_rootView)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("End: Result of a compound view: " . l_rootView), this, "get()")
        }
        return l_rootView
    }
    createInputStream_0() {
        l_completeTemplateViewBytes := this.get_0().getBytes_0()
        l_bais := ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_completeTemplateViewBytes)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Template: " . JString.newString_1(l_completeTemplateViewBytes).toString_0()), this, "createInputStream()")
        }
        return l_bais
    }
}


