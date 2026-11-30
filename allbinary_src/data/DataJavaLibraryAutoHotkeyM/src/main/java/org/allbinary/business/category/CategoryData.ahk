; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryData extends JObject {
    f_PARENT := JNull
    f_NAME := JNull
    f_PATH := JNull
    f_LABEL := JNull
    f_VIEW := JNull
    f_LEVEL := JNull
    f_REQUEST := JNull
    f_ROOTCATEGORY := JNull
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CategoryData")
            return
        CategoryData.f_instance := CategoryData().jinit_CategoryData_0()
    }

    initFields_CategoryData() {
        this.f_PARENT := "CATEGORY_PARENT"
        this.f_NAME := "CATEGORY_NAME"
        this.f_PATH := "CATEGORY_PATH"
        this.f_LABEL := "CATEGORY_LABEL"
        this.f_VIEW := "CATEGORY_VIEW_CATEGORY"
        this.f_LEVEL := "CATEGORY_LEVEL"
        this.f_REQUEST := "request"
        this.f_ROOTCATEGORY := "Category"
        this.f_UNCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_UNCRYPTED_EXTENSION
        this.f_ENCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_ENCRYPTED_EXTENSION
    }
    static getInstance_0() {
        return CategoryData.f_instance
    }
    jinit_CategoryData_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryData()
        return this
    }
}


