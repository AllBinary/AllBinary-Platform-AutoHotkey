; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class InApplicationPurchaseFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InApplicationPurchaseFactory")
            return
        InApplicationPurchaseFactory.f_instance := InApplicationPurchaseFactory().jinit_InApplicationPurchaseFactory_0()
    }

    initFields_InApplicationPurchaseFactory() {
    }
    static getInstance_0() {
        return InApplicationPurchaseFactory.f_instance
    }
    jinit_InApplicationPurchaseFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InApplicationPurchaseFactory()
        return this
    }
    init_2(l_anyType, l_stateObject) {
    }
    onCreate_2(l_anyType, l_stateObject) {
    }
    onStart_0() {
    }
    onResult_3(l_requestCode, l_resultCode, l_data) {
    }
    onSaveState_1(l_anyType) {
    }
    onStop_0() {
    }
    onDestroy_0() {
    }
    purchase_1(l_lockableFeature) {
    }
    isPurchased_1(l_lockableFeature) {
        return false
    }
    add_1(l_lockableFeature) {
    }
    getUserName_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    isEnabled_0() {
        return false
    }
}


