; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class CustomItemUtil extends JObject {
    f_CUSTOM_ITEM_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CustomItemUtil")
            return
        CustomItemUtil.f_instance := CustomItemUtil().jinit_CustomItemUtil_0()
    }

    initFields_CustomItemUtil() {
        this.f_CUSTOM_ITEM_ARRAY := JR.newArray(0, JNull)
    }

    jinit_CustomItemUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CustomItemUtil()
        return this
    }
    static getInstance_0() {
        return CustomItemUtil.f_instance
    }
}


