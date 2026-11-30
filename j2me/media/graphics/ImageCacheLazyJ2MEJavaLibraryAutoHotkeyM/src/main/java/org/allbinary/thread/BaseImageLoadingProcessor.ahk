; Generated Code Do Not Modify
; package org.allbinary.thread

class BaseImageLoadingProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BaseImageLoadingProcessor")
            return
        BaseImageLoadingProcessor.f_instance := BaseImageLoadingProcessor().jinit_BaseImageLoadingProcessor_0()
    }

    initFields_BaseImageLoadingProcessor() {
    }

    jinit_BaseImageLoadingProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_BaseImageLoadingProcessor()
        return this
    }
    static getInstance_0() {
        return BaseImageLoadingProcessor.f_instance
    }
    runTask_0() {
    }
}


