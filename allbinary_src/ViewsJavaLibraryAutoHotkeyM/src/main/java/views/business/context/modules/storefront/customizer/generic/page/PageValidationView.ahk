; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.generic.page

class PageValidationView extends PageView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_PageValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PageValidationView_1(l_transformInfoInterface) {
        this.jinit_PageView_1(l_transformInfoInterface)
        this.initFields_PageValidationView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "PageViewValidation()")
        }
        return this
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
            l_pageObjectConfigInterface := this.getTransformInfoInterface_0().getObjectConfigInterface_0()
            l_allViewsToBeModifiedVector := l_pageObjectConfigInterface.getGroupTransforms_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Views To Be Modified: " . JR.str(l_allViewsToBeModifiedVector.size_0())), this, "get(transformInfoInterface)")
            }
            l_size := l_allViewsToBeModifiedVector.size_0()
            l_index := 0
            jforN75769 := true
            while ((jforN75769 ? (jforN75769 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_transformInfoInterface := l_allViewsToBeModifiedVector.get_1(l_index)
                l_viewNameOfViewToBeModified := l_transformInfoInterface.getName_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(this.getTransformInfoInterface_0().getName_0())
                    l_stringBuffer.append_1(" is modifying view: ")
                    l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
                }
                l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
                l_specifiedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewNameOfViewToBeModified, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1(this.getTransformInfoInterface_0().getName_0())
                    l_stringBuffer.append_1(" is adding data to view: ")
                    l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
                }
                l_hashMap := StdUtil.getInstance_0().createHashMap_0()
                l_title := l_specifiedTransformInfoInterface.getName_0().substring_1(this.getTransformInfoInterface_0().getStoreName_0().length_0())
                if ((l_title.compareTo_1("index") == 0)) {
                    l_hashMap.put_2(TitleData.getInstance_0().f_TEXT, (this.getTransformInfoInterface_0().getStoreName_0() . " - Home Page"))
                } else {
                    l_hashMap.put_2(TitleData.getInstance_0().f_TEXT, ((this.getTransformInfoInterface_0().getStoreName_0() . " -") . l_title))
                }
                l_pageValidation := PageValidation().jinit_PageValidation_1(l_hashMap)
                if ((JR.eq(l_pageValidation.isValid_0(), false))) {
                    l_isValid := false
                }
                if ((JR.eq(l_isValid, true))) {
                    l_document := DomDocumentHelper.create_0()
                    l_document.appendChild_1(l_pageValidation.toXmlNode_1(l_document))
                    l_documentString := XmlDocumentHelper.toString_1(l_document)
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                        l_stringBuffer.append_1(" is changing data in ")
                        l_stringBuffer.append_1(l_specifiedTransformInfoInterface.getDataFilePath_0().toString_0())
                        l_stringBuffer.append_1(" to the following data:`n")
                        l_stringBuffer.append_1(l_documentString)
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                    }
                    CustomizerUtil.getInstance_0().write_2(l_specifiedTransformInfoInterface, l_documentString)
                }
            }
            return l_isValid
        } catch Any as jcaughtN75279e {
            jcaughtN75279 := JR.caught(jcaughtN75279e)
            if (JR.instanceOf(jcaughtN75279, "Exception")) {
                l_e := jcaughtN75279
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN75279
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
            l_objectConfig := this.getTransformInfoInterface_0().getObjectConfigInterface_0()
            l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
            l_allViewsToBeModifiedVector := l_objectConfig.getGroupTransforms_0()
            l_size := l_allViewsToBeModifiedVector.size_0()
            l_index := 0
            jforN78128 := true
            while ((jforN78128 ? (jforN78128 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_transformInfoInterface := l_allViewsToBeModifiedVector.get_1(l_index)
                l_viewNameOfViewToBeModified := l_transformInfoInterface.getName_0()
                l_specifiedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewNameOfViewToBeModified, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
                l_hashMap := StdUtil.getInstance_0().createHashMap_0()
                l_title := l_specifiedTransformInfoInterface.getName_0().substring_1(this.getTransformInfoInterface_0().getStoreName_0().length_0())
                if ((l_title.compareTo_1("index") == 0)) {
                    l_hashMap.put_2(TitleData.getInstance_0().f_TEXT, (this.getTransformInfoInterface_0().getStoreName_0() . " - Home Page"))
                } else {
                    l_hashMap.put_2(TitleData.getInstance_0().f_TEXT, ((this.getTransformInfoInterface_0().getStoreName_0() . " -") . l_title))
                }
                l_pageValidation := PageValidation().jinit_PageValidation_1(l_hashMap)
                if ((JR.eq(l_pageValidation.isValid_0(), false))) {
                    l_stringBuffer.append_1(("TransformInfo Name for PageValidation:" . l_specifiedTransformInfoInterface.getName_0()))
                    l_stringBuffer.append_1(("PageValidation:" . JR.str(l_hashMap)))
                    l_stringBuffer.append_1(("PageValidation Info:" . JR.str(l_pageValidation.validationInfo_0())))
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN77853e {
            jcaughtN77853 := JR.caught(jcaughtN77853e)
            if (JR.instanceOf(jcaughtN77853, "Exception")) {
                l_e := jcaughtN77853
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "An auto generated page name was invalid."
            } else {
                throw jcaughtN77853
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


