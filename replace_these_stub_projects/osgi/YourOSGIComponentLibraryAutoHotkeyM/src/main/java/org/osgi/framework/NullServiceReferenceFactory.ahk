; Generated Code Do Not Modify
; package org.osgi.framework

class NullServiceReferenceFactory extends JObject {
    f_NULL_SERVICE_REFERENCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullServiceReferenceFactory")
            return
        NullServiceReferenceFactory.f_instance := NullServiceReferenceFactory().jinit_NullServiceReferenceFactory_0()
    }

    initFields_NullServiceReferenceFactory() {
        this.f_NULL_SERVICE_REFERENCE := NullServiceReference().jinit_NullServiceReference_0()
    }

    jinit_NullServiceReferenceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullServiceReferenceFactory()
        return this
    }
    static getInstance_0() {
        return NullServiceReferenceFactory.f_instance
    }
}


