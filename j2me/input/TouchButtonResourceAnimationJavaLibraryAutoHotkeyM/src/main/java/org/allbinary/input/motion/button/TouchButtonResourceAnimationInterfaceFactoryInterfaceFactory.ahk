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
        l_portion := 140
        l_loadingString := StringMaker().jinit_StringMaker_0().append_1(this.toString_0()).append_1(" Loading: ").toString_0()
        l_index := 0
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_touchButtonBlankResource := TouchButtonBlankResource.getInstance_0()
        l_touchButtonGenericActionResource := TouchButtonGenericActionResource.getInstance_0()
        l_touchButtonStartResource := TouchButtonStartResource.getInstance_0()
        l_touchButtonUpResource := TouchButtonUpResource.getInstance_0()
        l_touchButtonDownResource := TouchButtonDownResource.getInstance_0()
        l_touchButtonTurnLeftResource := TouchButtonTurnLeftResource.getInstance_0()
        l_touchButtonTurnRightResource := TouchButtonTurnRightResource.getInstance_0()
        l_touchButtonStrafeLeftResource := TouchButtonStrafeLeftResource.getInstance_0()
        l_touchButtonStrafeRightResource := TouchButtonStrafeRightResource.getInstance_0()
        l_touchButtonBlankResourceImage := l_imageCache.getWithKey_1(l_touchButtonBlankResource.f_RESOURCE)
        l_touchButtonGenericActionResourceImage := l_imageCache.getWithKey_1(l_touchButtonGenericActionResource.f_RESOURCE)
        l_touchButtonStartResourceImage := l_imageCache.getWithKey_1(l_touchButtonStartResource.f_RESOURCE)
        l_touchButtonUpResourceImage := l_imageCache.getWithKey_1(l_touchButtonUpResource.f_RESOURCE)
        l_touchButtonDownResourceImage := l_imageCache.getWithKey_1(l_touchButtonDownResource.f_RESOURCE)
        l_touchButtonTurnLeftResourceImage := l_imageCache.getWithKey_1(l_touchButtonTurnLeftResource.f_RESOURCE)
        l_touchButtonTurnRightResourceImage := l_imageCache.getWithKey_1(l_touchButtonTurnRightResource.f_RESOURCE)
        l_touchButtonStrafeLeftResourceImage := l_imageCache.getWithKey_1(l_touchButtonStrafeLeftResource.f_RESOURCE)
        l_touchButtonStrafeRightResourceImage := l_imageCache.getWithKey_1(l_touchButtonStrafeRightResource.f_RESOURCE)
        l_nullAnimationFactory := NullAnimationFactory.getFactoryInstance_0()
        if (OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            l_imageCache.getWithKey_1(TouchButtonStartResource.getInstance_0().f_HINT)
        }
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil := ImageCompleteUtil.getInstance_0()
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonBlankResourceImage, l_touchButtonBlankResource.f_RESOURCE)
        this.add_2(l_touchButtonBlankResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonBlankResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonBlankResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonGenericActionResourceImage, l_touchButtonGenericActionResource.f_RESOURCE)
        this.add_2(l_touchButtonGenericActionResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonGenericActionResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonGenericActionResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonStartResourceImage, l_touchButtonStartResource.f_RESOURCE)
        this.add_2(l_touchButtonStartResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonStartResourceImage, AnimationBehaviorFactory.getInstance_0()))
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonUpResourceImage, l_touchButtonUpResource.f_RESOURCE)
        this.add_2(l_touchButtonUpResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonUpResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonUpResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonDownResourceImage, l_touchButtonDownResource.f_RESOURCE)
        this.add_2(l_touchButtonDownResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonDownResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonDownResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonTurnLeftResourceImage, l_touchButtonTurnLeftResource.f_RESOURCE)
        this.add_2(l_touchButtonTurnLeftResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonTurnLeftResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonTurnRightResourceImage, l_touchButtonTurnRightResource.f_RESOURCE)
        this.add_2(l_touchButtonTurnRightResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonTurnRightResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonTurnRightResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonStrafeLeftResourceImage, l_touchButtonStrafeLeftResource.f_RESOURCE)
        this.add_2(l_touchButtonStrafeLeftResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonStrafeLeftResource.f_HINT, l_nullAnimationFactory)
        l_progressCanvas.addPortion_3(l_portion, l_loadingString, (l_index++))
        l_imageCompleteUtil.waitForImage_2(l_touchButtonStrafeRightResourceImage, l_touchButtonStrafeRightResource.f_RESOURCE)
        this.add_2(l_touchButtonStrafeRightResource.f_RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.getInstance_0()))
        this.add_2(l_touchButtonStrafeRightResource.f_HINT, l_nullAnimationFactory)
        if (OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            l_touchButtonStartHintResource := l_imageCache.getWithKey_1(TouchButtonStartResource.getInstance_0().f_HINT)
            this.add_2(l_touchButtonStartResource.f_HINT, OneRowSpriteIndexedAnimationFactory.createFactory_2(l_touchButtonStartHintResource, AnimationBehaviorFactory.getInstance_0()))
        } else {
            this.add_2(l_touchButtonStartResource.f_HINT, l_nullAnimationFactory)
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


