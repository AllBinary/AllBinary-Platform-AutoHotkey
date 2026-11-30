; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLFeatureUtil extends JObject {
    f_anyThreed := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLFeatureUtil")
            return
        OpenGLFeatureUtil.f_instance := OpenGLFeatureUtil().jinit_OpenGLFeatureUtil_0()
    }

    initFields_OpenGLFeatureUtil() {
    }
    static getInstance_0() {
        return OpenGLFeatureUtil.f_instance
    }
    jinit_OpenGLFeatureUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLFeatureUtil()
        l_openGLConfiguration := OpenGLConfiguration.getInstance_0()
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        this.f_anyThreed := (l_openGLConfiguration.isOpenGL_0() && ((l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL_2D_AND_3D) || l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL_3D))))
        return this
    }
    isAnyThreed_0() {
        return this.f_anyThreed
    }
}


