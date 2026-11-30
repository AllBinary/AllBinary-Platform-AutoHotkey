; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategoryValidationView extends StoreThemeCategoryView {
    static jinterfaces := " ValidationInterface "

    initFields_StoreThemeCategoryValidationView() {
    }
    jinit_StoreThemeCategoryValidationView_1(l_categoryInterface) {
        this.jinit_StoreThemeCategoryView_1(l_categoryInterface)
        this.initFields_StoreThemeCategoryValidationView()
        return this
    }
    isValid_0() {
        return true
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        return "Error"
    }
}


