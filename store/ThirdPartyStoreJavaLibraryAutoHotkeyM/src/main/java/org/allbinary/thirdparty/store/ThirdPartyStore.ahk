; Generated Code Do Not Modify
; package org.allbinary.thirdparty.store

class ThirdPartyStore extends JObject {
    f_authorized := false
    f_name := JNull

    initFields_ThirdPartyStore() {
    }
    jinit_ThirdPartyStore_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_ThirdPartyStore()
        this.f_name := l_name
        return this
    }
    authorize_1(l_clientInformationInterface) {
    }
    isAuthorized_0() {
        return this.f_authorized
    }
    setAuthorized_1(l_authorized) {
        this.f_authorized := l_authorized
    }
    getName_0() {
        return this.f_name
    }
}


