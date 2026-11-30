; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.template

class InsertCustomizerValidationView extends HttpStoreComponentView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_viewName := JNull

    initFields_InsertCustomizerValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InsertCustomizerValidationView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_InsertCustomizerValidationView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        l_requestHashMap := RequestParams().jinit_RequestParams_1(this.getPageContext_0()).toHashMap_0()
        this.f_viewName := l_requestHashMap.get_1(TransformInfoData.getInstance_0().f_NAME)
        return this
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Started Validation", this, this.f_commonStrings.f_IS_VALID)
            }
            l_isValid := true
            if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_viewName)) {
                l_isValid := false
            } else {
                l_objectConfig := NoTemplateTransformInfoObjectConfig().jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
                l_componentVector := l_objectConfig.getGroupTransforms_0()
                l_size := l_componentVector.size_0()
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Pointing ")
                    l_stringBuffer.appendint_1(l_componentVector.size_0())
                    l_stringBuffer.append_1(" Components")
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                }
                l_index := 0
                jforN73672 := true
                while ((jforN73672 ? (jforN73672 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_transformInfo := l_componentVector.get_1(l_index)
                    l_transformInfoName := l_transformInfo.getName_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        this.f_logUtil.putF_3(("Setting Template Component with ViewName: " . l_transformInfoName), this, this.f_commonStrings.f_IS_VALID)
                    }
                    l_componentInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_transformInfoName, this.getTransformInfoInterface_0())
                    l_templateViewObjectConfig := InsertTemplateCustomizerTransformInfoObjectConfig().jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2(l_componentInterface.getTransformInfoInterface_0(), l_componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
                    l_storeName := this.getTransformInfoInterface_0().getStoreName_0()
                    l_endIndex := JR.i32(this.f_viewName.indexOf_1(l_storeName) + l_storeName.length_0())
                    l_storePrepend := this.f_viewName.substring_2(0, l_endIndex)
                    l_viewNamePostfix := this.f_viewName.substring_2(l_endIndex, this.f_viewName.length_0())
                    l_newViewNameStringBuffer := StringMaker().jinit_StringMaker_0()
                    l_newViewNameStringBuffer.append_1(l_storePrepend)
                    l_commonSeps := CommonSeps.getInstance_0()
                    l_transformInfosData := TransformInfosData.getInstance_0()
                    if ((l_transformInfoName.indexOf_1(l_transformInfosData.f_SMALL_PREVIEW) >= 0)) {
                        l_newViewNameStringBuffer.append_1(l_commonSeps.f_SPACE)
                        l_newViewNameStringBuffer.append_1(l_transformInfosData.f_SMALL_PREVIEW)
                    } else if ((l_transformInfoName.indexOf_1(l_transformInfosData.f_PREVIEW) >= 0)) {
                        l_newViewNameStringBuffer.append_1(l_commonSeps.f_SPACE)
                        l_newViewNameStringBuffer.append_1(l_transformInfosData.f_PREVIEW)
                    }
                    l_newViewNameStringBuffer.append_1(l_commonSeps.f_SPACE)
                    l_newViewNameStringBuffer.append_1(l_viewNamePostfix)
                    if ((l_transformInfoName.indexOf_1(GeneratorTransformInfoData.f_NAME) >= 0)) {
                        l_newViewNameStringBuffer.append_1(l_commonSeps.f_SPACE)
                        l_newViewNameStringBuffer.append_1(GeneratorTransformInfoData.f_NAME)
                    }
                    l_newViewName := l_newViewNameStringBuffer.toString_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Template Component: ")
                        l_stringBuffer.append_1(l_transformInfoName)
                        l_stringBuffer.append_1("`n Now Pointing To View Name: ")
                        l_stringBuffer.append_1(l_newViewName)
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                    }
                    l_templateViewObjectConfig.set_1(l_newViewName)
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Template Component: ")
                        l_stringBuffer.append_1(l_transformInfoName)
                        l_stringBuffer.append_1("`n with ObjectConfig: ")
                        l_stringBuffer.append_1(l_templateViewObjectConfig.toString_0())
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
                    }
                    l_componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(l_templateViewObjectConfig)
                    l_updatedTransformInfoHashMap := l_componentInterface.getTransformInfoInterface_0().toHashMap_0()
                    TransformInfoEntityBuilder.getInstance_0().update_1(l_updatedTransformInfoHashMap)
                }
            }
            return l_isValid
        } catch Any as jcaughtN73019e {
            jcaughtN73019 := JR.caught(jcaughtN73019e)
            if (JR.instanceOf(jcaughtN73019, "Exception")) {
                l_e := jcaughtN73019
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN73019
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Error: Template Name Is Empty.")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN76084e {
            jcaughtN76084 := JR.caught(jcaughtN76084e)
            if (JR.instanceOf(jcaughtN76084, "Exception")) {
                l_e := jcaughtN76084
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN76084
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    view_0() {
        return ValidationOnlyTempUtil.getInstance_0().view_1(this)
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


