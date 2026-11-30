; Generated Code Do Not Modify
; package org.allbinary.business.category.properties.root.store

class RootStoreCategoryProperties extends JObject {
    static jinterfaces := " RootCategoryPropertiesInterface CategoryPropertiesInterface "
    f_logUtil := JNull
    f_pathData := JNull
    f_fileAbPath := JNull
    f_abPath := JNull
    f_category := JNull
    f_isRealRoot := false
    f_webAppAbPath := JNull
    f_transformInfoInterface := JNull

    initFields_RootStoreCategoryProperties() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_pathData := AbPathData.getInstance_0()
    }
    jinit_RootStoreCategoryProperties_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryProperties()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_abPath := AbPath.createAbPath_0()
        this.f_category := CategoryData.getInstance_0().f_ROOTCATEGORY
        this.f_isRealRoot := true
        this.initPath_0()
        this.log_0()
        return this
    }
    jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath(l_transformInfoInterface, l_categoryAbPath) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryProperties()
        this.f_transformInfoInterface := l_transformInfoInterface
        this.f_abPath := l_categoryAbPath
        this.f_category := this.f_pathData.getNameFromPath_1(l_categoryAbPath.toString_0())
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_category)) {
            this.f_isRealRoot := true
            this.f_category := CategoryData.getInstance_0().f_ROOTCATEGORY
        }
        this.initPath_0()
        this.log_0()
        return this
    }
    jinit_RootStoreCategoryProperties_2_TransformInfoInterface_Node(l_transformInfoInterface, l_node) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryProperties()
        this.f_transformInfoInterface := l_transformInfoInterface
        l_categoryPath := CategoryUtil.getNameFromNode_1(l_node)
        this.f_abPath := AbPath().jinit_AbPath_2(l_categoryPath, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_category := this.f_pathData.getNameFromPath_1(l_categoryPath)
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_category)) {
            this.f_isRealRoot := true
            this.f_category := CategoryData.getInstance_0().f_ROOTCATEGORY
        }
        this.initPath_0()
        this.log_0()
        return this
    }
    jinit_RootStoreCategoryProperties_2_TransformInfoInterface_HashMap(l_transformInfoInterface, l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryProperties()
        this.f_transformInfoInterface := l_transformInfoInterface
        l_categoryPath := JString.newString_1(l_categoryPropertiesHashMap.get_1(CategoryData.getInstance_0().f_NAME))
        this.f_abPath := AbPath().jinit_AbPath_2(l_categoryPath, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_category := this.f_pathData.getNameFromPath_1(l_categoryPath)
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_category)) {
            this.f_isRealRoot := true
            this.f_category := CategoryData.getInstance_0().f_ROOTCATEGORY
        }
        this.initPath_0()
        this.log_0()
        return this
    }
    initPath_0() {
        l_transformInfoHttpStoreInterface := this.f_transformInfoInterface
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_transformInfoHttpStoreInterface.getStoreName_0())
        l_postPath := (l_storeFrontInterface.getCurrentHostNamePath_0() . l_storeFrontInterface.getCategoryPath_0())
        l_httpServletRequest := l_transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
        this.f_webAppAbPath := AbPath().jinit_AbPath_2((JR.str(l_httpServletRequest.getContextPath_0()) . l_postPath), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.setRootFilePath_1(AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . l_postPath), StringUtil.getInstance_0().f_EMPTY_STRING))
    }
    isRealRoot_0() {
        return this.f_isRealRoot
    }
    isRoot_0() {
        return true
    }
    getKey_0() {
        return this.getValue_0()
    }
    setPath_1(l_path) {
        this.f_abPath := l_path
    }
    setRootFilePath_1(l_value) {
        this.f_fileAbPath := l_value
    }
    getRootFilePath_0() {
        return this.f_fileAbPath
    }
    getValue_0() {
        return this.f_category
    }
    getWebAppPath_0() {
        return this.f_webAppAbPath
    }
    getPath_1(l_categoryHierarchyInterface) {
        return this.f_abPath
    }
    getFileName_0() {
        return ((JR.str(this.getValue_0()) . AbPathData.getInstance_0().f_EXTENSION_SEP) . CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION)
    }
    setValue_1(l_value) {
        this.f_category := l_value
    }
    isValid_0() {
        return true
    }
    toHashMap_0() {
        l_categoryHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_categoryHashMap.put_2(CategoryData.getInstance_0().f_NAME, this.getValue_0())
        return l_categoryHashMap
    }
    toVector_0() {
        l_categoryVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_categoryVector.add_1(this.getValue_0())
        return l_categoryVector
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        return JNull
    }
    log_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("filePath = ").append_1(this.f_fileAbPath.toString_0()).append_1("`npath = ").append_1(this.f_abPath.toString_0()).append_1("`ncategory = ").append_1(this.f_category).toString_0(), this, "log()")
        }
    }
    jinit_RootStoreCategoryProperties_2(a1, a2) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "AbPath"))
            return this.jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "Node"))
            return this.jinit_RootStoreCategoryProperties_2_TransformInfoInterface_Node(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_RootStoreCategoryProperties_2_TransformInfoInterface_HashMap(a1, a2)
        return this.jinit_RootStoreCategoryProperties_2_TransformInfoInterface_AbPath(a1, a2)
    }
}


