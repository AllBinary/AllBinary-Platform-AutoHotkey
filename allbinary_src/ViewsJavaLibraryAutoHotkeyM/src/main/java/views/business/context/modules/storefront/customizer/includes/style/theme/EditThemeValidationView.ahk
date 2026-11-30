; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.theme

class EditThemeValidationView extends ThemeCustomizerView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditThemeValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditThemeValidationView_1(l_transformInfoInterface) {
        this.jinit_ThemeCustomizerView_1(l_transformInfoInterface)
        this.initFields_EditThemeValidationView()
        return this
    }
    isValid_0() {
        try {
            l_isValid := true
            l_categoryFactoryInterface := StoreThemeCategoryFactory().jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface_0())
            l_categoryLoaderInterface := CategoryLoaderFactory.getInstance_1(l_categoryFactoryInterface)
            l_rootStoreThemeCategoryInterface := l_categoryFactoryInterface.getRootInstance_0()
            l_storeThemeCategoryInterface := l_categoryLoaderInterface.getAll_1(l_rootStoreThemeCategoryInterface)
            this.f_validationInterface := StoreThemeCategoryPathValidationView().jinit_StoreThemeCategoryPathValidationView_1(l_storeThemeCategoryInterface)
            l_isValid := this.f_validationInterface.isValid_0()
            l_domNodeInterface := this.f_validationInterface
            l_document := DomDocumentHelper.create_0()
            l_document.appendChild_1(l_domNodeInterface.toXmlNode_1(l_document))
            l_documentString := XmlDocumentHelper.toString_1(l_document)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.putF_3(("Setting Data: " . l_documentString), this, this.f_commonStrings.f_CONSTRUCTOR)
            }
            this.getTransformInfoInterface_0().setData_1(l_documentString)
            return l_isValid
        } catch Any as jcaughtN71128e {
            jcaughtN71128 := JR.caught(jcaughtN71128e)
            if (JR.instanceOf(jcaughtN71128, "Exception")) {
                l_e := jcaughtN71128
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71128
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_validationInterface.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72095e {
            jcaughtN72095 := JR.caught(jcaughtN72095e)
            if (JR.instanceOf(jcaughtN72095, "Exception")) {
                l_e := jcaughtN72095
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN72095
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


