; Generated Code Do Not Modify
; package org.allbinary

class DisposalUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DisposalUtil")
            return
        DisposalUtil.f_instance := DisposalUtil().jinit_DisposalUtil_0()
    }

    initFields_DisposalUtil() {
    }

    jinit_DisposalUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DisposalUtil()
        return this
    }
    static getInstance_0() {
        return DisposalUtil.f_instance
    }
    disposeImage_1(l_image) {
    }
    disposeResource_1(l_resource) {
        if ((!l_resource.isDisposed_0())) {
            l_resource.dispose_0()
        }
    }
}


