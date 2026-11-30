; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoBasic extends AbContext {
    static jinterfaces := " TransformInfoHttpInterface "
    f_storeFrontInterface := JNull

    initFields_TransformInfoBasic() {
    }
    jinit_TransformInfoBasic_3(l_storeFrontInterface, l_propertiesHashMap, l_pageContext) {
        this.jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
        this.initFields_TransformInfoBasic()
        this.f_storeFrontInterface := l_storeFrontInterface
        return this
    }
    getStoreName_0() {
        return this.f_storeFrontInterface.getName_0()
    }
    log_0() {
        return this.f_commonStrings.f_NOT_IMPLEMENTED
    }
    override_1(l_hashMap) {
    }
    getName_0() {
        return JNull
    }
    getObjectFile_0() {
        return JNull
    }
    getObject_0() {
        return JNull
    }
    getObjectConfigInterface_0() {
        return JNull
    }
    setObjectConfigInterface_1(l_transformInfoObjectConfigInterface) {
    }
    getTemplateFilePath_0() {
        return JNull
    }
    getTemplateFile_0() {
        return JNull
    }
    getTemplate_0() {
        return JNull
    }
    getDataFilePath_0() {
        return JNull
    }
    getDataFile_0() {
        return JNull
    }
    getDataDocument_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    setName_1(l_value) {
    }
    setStoreName_1(l_value) {
    }
    setObjectFile_1(l_value) {
    }
    setObject_1(l_anyType) {
    }
    setObjectConfigFile_1(l_value) {
    }
    setTemplateFile_1(l_value) {
    }
    setTemplate_1(l_value) {
    }
    setDataFile_1(l_value) {
    }
    setData_1(l_value) {
    }
    setChild_0() {
    }
    isChild_0() {
        return true
    }
    getImportUriPath_0() {
        return JNull
    }
    setImportUriPath_1(l_importUriPath) {
    }
    getKey_0() {
        return JNull
    }
    toVector_0() {
        return JNull
    }
    toHashMap_0() {
        return JNull
    }
    getWeblisketSession_0() {
        return super.getWeblisketSession_0()
    }
    getPageContext_0() {
        return super.getPageContext_0()
    }
    getPropertiesHashMap_0() {
        return super.getPropertiesHashMap_0()
    }
}


