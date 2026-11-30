; Generated Code Do Not Modify
; package org.allbinary.logic.visual.theme

class ThemeValidation extends JObject {
    static jinterfaces := " ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_transformInfoInterface := JNull
    f_styleValidationInterface := JNull
    f_themeName := JNull
    f_themePreviewImageName := JNull
    f_webAppAbPath := JNull
    f_categoryAbPath := JNull
    f_fileAbPath := JNull

    initFields_ThemeValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ThemeValidation_3(l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath) {
        this.jinit_JObject_0()
        this.initFields_ThemeValidation()
        this.f_transformInfoInterface := l_transformInfoInterface
        l_pathData := AbPathData.getInstance_0()
        l_pathUtil := PathUtil.getInstance_0()
        this.f_categoryAbPath := l_pathUtil.removeNameFromPath_1(l_categoryThemePath)
        this.f_themeName := l_pathData.getNameFromPath_1(l_categoryThemePath)
        this.f_styleValidationInterface := l_cssStyleValidation
        this.init_0()
        return this
    }
    jinit_ThemeValidation_2_TransformInfoInterface_HashMap(l_transformInfoInterface, l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_ThemeValidation()
        this.f_transformInfoInterface := l_transformInfoInterface
        l_categoryThemeAbPath := AbPath().jinit_AbPath_2(l_hashMap.get_1(ThemeData.getInstance_0().f_PATH), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_pathData := AbPathData.getInstance_0()
        l_pathUtil := PathUtil.getInstance_0()
        this.f_categoryAbPath := l_pathUtil.removeNameFromPath_1(l_categoryThemeAbPath.toString_0())
        this.f_themeName := l_pathData.getNameFromPath_1(l_categoryThemeAbPath.toString_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("CategoryThemePath: ")
            l_stringBuffer.append_1(l_categoryThemeAbPath.toString_0())
            l_stringBuffer.append_1(" & CategoryPath: ")
            l_stringBuffer.append_1(this.f_categoryAbPath.toString_0())
            l_stringBuffer.append_1(" & ThemeName: ")
            l_stringBuffer.append_1(this.f_themeName)
            this.f_logUtil.putF_3("Http Request Constructor", this, l_stringBuffer.toString_0())
        }
        this.init_0()
        return this
    }
    jinit_ThemeValidation_2_StoreThemeCategoryInterface_Node(l_storeThemeCategoryInterface, l_node) {
        this.jinit_JObject_0()
        this.initFields_ThemeValidation()
        this.f_transformInfoInterface := l_storeThemeCategoryInterface.getTransformInfoInterface_0()
        this.f_categoryAbPath := l_storeThemeCategoryInterface.getPath_0()
        l_themeNameNode := DomSearchHelper.getNode_2(ThemeData.getInstance_0().f_NAME, l_node.getChildNodes_0())
        l_valueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_themeNameNode.getChildNodes_0())
        this.f_themeName := DomNodeHelper.getTextNodeValue_1(l_valueNode)
        l_previewImageNameNode := DomSearchHelper.getNode_2(ThemeData.getInstance_0().f_PREVIEW_IMAGE_NAME, l_node.getChildNodes_0())
        l_previewImageNameValueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_previewImageNameNode.getChildNodes_0())
        this.f_themePreviewImageName := DomNodeHelper.getTextNodeValue_1(l_previewImageNameValueNode)
        this.f_webAppAbPath := l_storeThemeCategoryInterface.getWebAppPath_0()
        this.init_1(l_storeThemeCategoryInterface)
        return this
    }
    init_0() {
        l_categoryFactoryInterface := StoreThemeCategoryFactory().jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface_0())
        l_categoryLoaderInterface := CategoryLoaderFactory.getInstance_1(l_categoryFactoryInterface)
        l_rootStoreThemeCategoryInterface := l_categoryFactoryInterface.getRootInstance_0()
        this.init_1(l_rootStoreThemeCategoryInterface)
    }
    init_1(l_storeThemeCategoryInterface) {
        this.f_fileAbPath := AbPath().jinit_AbPath_2((l_storeThemeCategoryInterface.getRootFilePath_0().toString_0() . this.f_categoryAbPath.toString_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_webAppAbPath := l_storeThemeCategoryInterface.getWebAppPath_0()
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    getName_0() {
        return this.f_themeName
    }
    getPreviewImageName_0() {
        return this.f_themePreviewImageName
    }
    getPreviewImagePath_0() {
        return (this.f_webAppAbPath.toString_0() . this.f_categoryAbPath.toString_0())
    }
    getPath_0() {
        return this.f_categoryAbPath.toString_0()
    }
    getCssStyleValidation_0() {
        if ((this.f_styleValidationInterface == JNull)) {
            l_cssStyleFileAbPath := AbPath().jinit_AbPath_2(this.f_fileAbPath.toString_0(), ((this.f_themeName . AbPathData.getInstance_0().f_EXTENSION_SEP) . CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION))
            l_cryptFileReader := CryptFileReader().jinit_CryptFileReader_2(CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION, CategoryData.getInstance_0().f_ENCRYPTED_EXTENSION)
            l_document := DomDocumentHelper.create_1(l_cryptFileReader.get_1(l_cssStyleFileAbPath))
            this.f_styleValidationInterface := CssStyleValidation().jinit_CssStyleValidation_1(l_document)
        }
        return this.f_styleValidationInterface
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_categoryAbPath.toString_0(), AbSqlData.f_MINSTRING, AbSqlData.f_MAXSTRING))) {
                l_isValid := false
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_themeName, AbSqlData.f_MINSTRING, AbSqlData.f_MAXSTRING))) {
                l_isValid := false
            }
            if ((!this.getCssStyleValidation_0().isValid_0().booleanValue_0())) {
                l_isValid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("End: " . JR.str(l_isValid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN76458e {
            jcaughtN76458 := JR.caught(jcaughtN76458e)
            if (JR.instanceOf(jcaughtN76458, "Exception")) {
                l_e := jcaughtN76458
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN76458
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Theme Validation Error")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN77306e {
            jcaughtN77306 := JR.caught(jcaughtN77306e)
            if (JR.instanceOf(jcaughtN77306, "Exception")) {
                l_e := jcaughtN77306
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN77306
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getKey_0() {
        return this.getName_0()
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.getName_0())
        l_vector.add_1(this.getPath_0())
        l_vector.add_1(this.getPreviewImageName_0())
        l_vector.add_1(this.getPreviewImagePath_0())
        return l_vector
    }
    toHashMap_0() {
        l_themeData := ThemeData.getInstance_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(l_themeData.f_NAME, this.getName_0())
        l_hashMap.put_2(l_themeData.f_PATH, this.getPath_0())
        l_hashMap.put_2(l_themeData.f_PREVIEW_IMAGE_NAME, this.getPreviewImageName_0())
        l_hashMap.put_2(l_themeData.f_PREVIEW_IMAGE_PATH, this.getPreviewImagePath_0())
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNameValueNodes_3(l_document, ThemeData.getInstance_0().f_NAME, this.toHashMap_0())
        l_domNodeInterface := this.getCssStyleValidation_0()
        l_node.appendChild_1(l_domNodeInterface.toXmlNode_1(l_document))
        return l_node
    }
    jinit_ThemeValidation_2(a1, a2) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_ThemeValidation_2_TransformInfoInterface_HashMap(a1, a2)
        if (JR.isA(a1, "StoreThemeCategoryInterface") && JR.isA(a2, "Node"))
            return this.jinit_ThemeValidation_2_StoreThemeCategoryInterface_Node(a1, a2)
        return this.jinit_ThemeValidation_2_TransformInfoInterface_HashMap(a1, a2)
    }
}


