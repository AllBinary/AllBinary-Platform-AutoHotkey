; Generated Code Do Not Modify
; package org.allbinary.image

class ChoiceGroupImageUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ChoiceGroupImageUtil")
            return
        ChoiceGroupImageUtil.f_instance := ChoiceGroupImageUtil().jinit_ChoiceGroupImageUtil_0()
    }

    initFields_ChoiceGroupImageUtil() {
    }

    jinit_ChoiceGroupImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ChoiceGroupImageUtil()
        return this
    }
    static getInstance_0() {
        return ChoiceGroupImageUtil.f_instance
    }
    init_0() {
        l_features := Features.getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory.getInstance_0()
        l_imageArray := l_choiceGroupFactory.getImageArray_0()
        if (l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            l_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
            l_size := l_imageArray.Length
            l_index := 0
            jforN71881 := true
            while ((jforN71881 ? (jforN71881 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_imageArray[l_index + 1] := l_preResourceImageUtil.encapsulate_1(l_imageArray[l_index + 1])
            }
            l_choiceGroupFactory.init_1(l_imageArray)
        }
    }
    update_1_GL(l_gl) {
        l_features := Features.getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory.getInstance_0()
        l_imageArray := l_choiceGroupFactory.getImageArray_0()
        if (l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            l_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
            l_size := l_imageArray.Length
            l_index := 0
            jforN72385 := true
            while ((jforN72385 ? (jforN72385 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_preResourceImageUtil.updateGL_2(l_gl, l_imageArray[l_index + 1])
            }
        }
        l_choiceGroupFactory.init_1(l_imageArray)
    }
    update_1_Graphics(l_graphics) {
        l_features := Features.getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory.getInstance_0()
        l_imageArray := l_choiceGroupFactory.getImageArray_0()
        if (l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            l_preResourceImageUtil := PreResourceImageUtil.getInstance_0()
            l_size := l_imageArray.Length
            l_index := 0
            jforN72892 := true
            while ((jforN72892 ? (jforN72892 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_preResourceImageUtil.update_2(l_graphics, l_imageArray[l_index + 1])
            }
        }
        l_choiceGroupFactory.init_1(l_imageArray)
    }
    update_1(a1) {
        if (JR.isA(a1, "Graphics"))
            return this.update_1_Graphics(a1)
        return this.update_1_GL(a1)
    }
}


