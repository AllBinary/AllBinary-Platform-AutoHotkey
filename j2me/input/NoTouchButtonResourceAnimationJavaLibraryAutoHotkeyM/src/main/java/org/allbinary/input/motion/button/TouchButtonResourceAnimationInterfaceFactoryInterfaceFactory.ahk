; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory() {
    }
    static createFactory_0() {
        return TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory().jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1("TouchButton Animations")
    }
    jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(l_name) {
        this.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(l_name, StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0())
        this.initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory()
        return this
    }
    init_1(l_level) {
        this.initImageCache_2(ImageCacheFactory.getInstance_0(), l_level)
    }
    initImageCache_2(l_imageCache, l_level) {
        if (this.isInitialized_0()) {
            return
        }
        super.init_1(l_level)
    }
    isLoadingLevel_1(l_level) {
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if ((l_level == l_resourceLoadingLevelFactory.f_LOAD_TOUCH.getLevel_0())) {
            return true
        } else {
            return super.isLoadingLevel_1(l_level)
        }
    }
    isFeature_0() {
        if ((!Features.getInstance_0().isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL))) {
            return true
        } else {
            return false
        }
    }
}


