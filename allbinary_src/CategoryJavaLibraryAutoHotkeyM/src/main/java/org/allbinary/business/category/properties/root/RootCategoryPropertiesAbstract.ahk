; Generated Code Do Not Modify
; package org.allbinary.business.category.properties.root

class RootCategoryPropertiesAbstract extends JObject {
    static jinterfaces := " RootCategoryPropertiesInterface "
    f_category := JNull
    f_fileName := JNull

    initFields_RootCategoryPropertiesAbstract() {
        this.f_category := CategoryData.getInstance_0().f_ROOTCATEGORY
        this.f_fileName := ((this.f_category . AbPathData.getInstance_0().f_EXTENSION_SEP) . CategoryData.getInstance_0().f_UNCRYPTED_EXTENSION)
    }
    jinit_RootCategoryPropertiesAbstract_0() {
        this.jinit_JObject_0()
        this.initFields_RootCategoryPropertiesAbstract()
        return this
    }
    getKey_0() {
        return this.getValue_0()
    }
    getValue_0() {
        return this.f_category
    }
    setValue_1(l_value) {
        throw JR.throwable(Exception().jinit_Exception_1("No Value Allowed"))
    }
    setRootFilePath_1_AbPath(l_value) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setRootFilePath_1_String(l_value) {
        throw JR.throwable(Exception().jinit_Exception_1("No Value Allowed"))
    }
    getRootFilePath_0() {
        throw JR.throwable(Exception().jinit_Exception_1("No Value Allowed"))
    }
    isRealRoot_0() {
        throw JR.throwable(Exception().jinit_Exception_1("No A Real Root"))
    }
    isRoot_0() {
        throw JR.throwable(Exception().jinit_Exception_1("Root but not implemented"))
    }
    getWebAppPath_1(l_categoryHierarchyInterface) {
        throw JR.throwable(Exception().jinit_Exception_1("Not Root"))
    }
    getPath_1(l_categoryHierarchyInterface) {
        return AbPath.createAbPath_0()
    }
    getFileName_0() {
        return this.f_fileName
    }
    isValid_0() {
        return true
    }
    toHashMap_0() {
        l_categoryHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_categoryHashMap.put_2(CategoryData.getInstance_0().f_NAME, this.f_category)
        return l_categoryHashMap
    }
    toVector_0() {
        l_categoryVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_categoryVector.add_1(this.f_category)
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
    setRootFilePath_1(a1) {
        if (JR.isStr(a1))
            return this.setRootFilePath_1_String(a1)
        if (JR.isA(a1, "AbPath"))
            return this.setRootFilePath_1_AbPath(a1)
        return this.setRootFilePath_1_String(a1)
    }
}


