; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLOptions extends JObject {

    initFields_OpenGLOptions() {
    }

    jinit_OpenGLOptions_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLOptions()
        return this
    }
    init_0() {
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        if (Features.getInstance_0().isFeature_1(l_openGLFeatureFactory.f_OPENGL_OPTIONS)) {
            l_openGLMultipleList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_openGLMultipleList.add_1(l_openGLFeatureFactory.f_OPENGL)
            GameFeatureChoiceGroups.getMultipleInstance_0().add_2("OpenGL (Complete Restart)", l_openGLMultipleList)
            l_openGLVersionSelectorMultipleList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_openGLVersionSelectorMultipleList.add_1(l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT)
            l_openGLVersionSelectorMultipleList.add_1(l_openGLFeatureFactory.f_OPENGL_MINIMUM)
            GameFeatureChoiceGroups.getExclusiveInstance_0().add_2("OpenGL Version Selector", l_openGLVersionSelectorMultipleList)
            l_openGLImageColorMultipleList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_openGLImageColorMultipleList.add_1(l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444)
            l_openGLImageColorMultipleList.add_1(l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_8888)
            GameFeatureChoiceGroups.getExclusiveInstance_0().add_2("OpenGL Image Color RGBA", l_openGLImageColorMultipleList)
        }
    }
}


