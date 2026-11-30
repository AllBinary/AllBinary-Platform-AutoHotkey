; Generated Code Do Not Modify
; package org.allbinary

class DisposalUtil extends JObject {
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DisposalUtil")
            return
        DisposalUtil.f_instance := DisposalUtil().jinit_DisposalUtil_0()
    }

    initFields_DisposalUtil() {
        this.f_commonStrings := CommonStrings.getInstance_0()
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
        if ((l_image == JNull)) {
            return
        }
        if (l_image.isMutable_0()) {
            l_mutableImage := l_image
            this.disposeResource_1(l_mutableImage.getImage_0())
        } else {
        }
    }
    disposeResource_1(l_resource) {
        if ((!l_resource.isDisposed_0())) {
            System.f_out.println_1(this.f_commonStrings.f_CLOSE)
            l_resource.dispose_0()
        }
    }
}


