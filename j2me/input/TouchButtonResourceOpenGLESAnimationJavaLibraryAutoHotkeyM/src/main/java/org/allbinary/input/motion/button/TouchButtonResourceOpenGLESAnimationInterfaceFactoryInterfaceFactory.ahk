; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory extends TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory {

    initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory() {
    }
    jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0() {
        this.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1("OpenGL TouchButton Animations")
        this.initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory()
        return this
    }
    init_1(l_level) {
        super.initImageCache_2(OpenGLImageCacheFactory.getInstance_0(), l_level)
    }
    isFeature_0() {
        if (Features.getInstance_0().isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            return true
        } else {
            return false
        }
    }
}


