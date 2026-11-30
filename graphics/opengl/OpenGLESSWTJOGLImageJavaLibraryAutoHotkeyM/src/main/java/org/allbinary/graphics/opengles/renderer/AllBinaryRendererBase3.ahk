; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.renderer

class AllBinaryRendererBase3 extends JObject {
    f_list := JNull

    initFields_AllBinaryRendererBase3() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_AllBinaryRendererBase3_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryRendererBase3()
        return this
    }
    update_1(l_gl) {
        while ((this.f_list.size_0() > 0)) {
            l_openGLESImage := this.f_list.removeAt_1(0)
            if ((l_openGLESImage != JNull)) {
                l_openGLESImage.set_1(l_gl)
            }
        }
    }
    add_1(l_image) {
        this.f_list.add_1(l_image)
    }
}


