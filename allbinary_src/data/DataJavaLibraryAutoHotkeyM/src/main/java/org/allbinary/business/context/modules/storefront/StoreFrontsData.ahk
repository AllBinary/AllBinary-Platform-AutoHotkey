; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFrontsData extends JObject {
    f_TYPE := JNull
    f_RETAIL := JNull
    f_SUBSCRIPTION := JNull
    f_AUCTION := JNull
    f_NEWS := JNull
    f_BLOG := JNull
    f_FORUM := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontsData")
            return
        StoreFrontsData.f_instance := StoreFrontsData().jinit_StoreFrontsData_0()
    }

    initFields_StoreFrontsData() {
        this.f_TYPE := "STOREFRONTS_TYPE"
        this.f_RETAIL := "STOREFRONTS_RETAIL"
        this.f_SUBSCRIPTION := "STOREFRONTS_SUBSCRIPTION"
        this.f_AUCTION := "STOREFRONTS_AUCTION"
        this.f_NEWS := "STOREFRONTS_NEWS"
        this.f_BLOG := "STOREFRONTS_BLOG"
        this.f_FORUM := "STOREFRONTS_FORUM"
    }

    jinit_StoreFrontsData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontsData()
        return this
    }
    static getInstance_0() {
        return StoreFrontsData.f_instance
    }
}


