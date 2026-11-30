; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImageExclusionUtil extends JObject {
    f_EXCLUSION := JNull
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESImageExclusionUtil")
            return
        OpenGLESImageExclusionUtil.f_instance := OpenGLESImageExclusionUtil().jinit_OpenGLESImageExclusionUtil_0()
    }

    initFields_OpenGLESImageExclusionUtil() {
        this.f_EXCLUSION := "font"
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return OpenGLESImageExclusionUtil.f_instance
    }
    jinit_OpenGLESImageExclusionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESImageExclusionUtil()
        return this
    }
    isCustomScaling_1(l_image) {
        l_imageName := l_image.getName_0()
        l_isNormalScaling := ((this.f_list.size_0() == 0) || l_imageName.startsWith_1(this.f_EXCLUSION))
        if (l_isNormalScaling) {
            return false
        } else {
            l_size := this.f_list.size_0()
            l_name := JNull
            l_index := 0
            jforN70741 := true
            while ((jforN70741 ? (jforN70741 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_name := this.f_list.get_1(l_index)
                if (l_imageName.startsWith_1(l_name)) {
                    l_isNormalScaling := true
                }
            }
        }
        if (l_isNormalScaling) {
            return false
        } else {
            return true
        }
    }
}


