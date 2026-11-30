; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class ItemFactoryUnused extends JObject {

    initFields_ItemFactoryUnused() {
    }
    jinit_ItemFactoryUnused_0() {
        this.jinit_JObject_0()
        this.initFields_ItemFactoryUnused()
        return this
    }
    static getInstance_1_HashMap(l_hashMap) {
        return Item().jinit_Item_1(l_hashMap)
    }
    static getInstance_1_HttpServletRequest(l_request) {
        return Item().jinit_Item_1(RequestParams().jinit_RequestParams_1(l_request).toHashMap_0())
    }
    static getInstance_1(a1) {
        if (JR.isA(a1, "HashMap"))
            return this.getInstance_1_HashMap(a1)
        if (JR.isA(a1, "HttpServletRequest"))
            return this.getInstance_1_HttpServletRequest(a1)
        return this.getInstance_1_HashMap(a1)
    }
}


