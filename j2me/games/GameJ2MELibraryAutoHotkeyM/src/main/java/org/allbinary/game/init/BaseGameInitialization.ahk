; Generated Code Do Not Modify
; package org.allbinary.game.init

class BaseGameInitialization extends JObject {
    static jinterfaces := " GameInitializationInterface "
    f_resourceInitializationArray := JNull
    f_portion := 0
    f_initialized := false
    f_EARLY_RESOURCES := 0
    f_GAME_RESOURCES := 0
    f_EARLY_CHANGABLE_RESOURCES := 0
    f_GAME_CHANGABLE_RESOURCES := 0
    f_gameInitialized := false
    f_allLoaded := false
    static f_NULL_BASE_GAME_INITIALIZATION := JNull

    static __New() {
        if (this.Prototype.__Class != "BaseGameInitialization")
            return
        BaseGameInitialization.f_NULL_BASE_GAME_INITIALIZATION := BaseGameInitialization().jinit_BaseGameInitialization_2(JR.newArray(0, JNull), 0)
    }

    initFields_BaseGameInitialization() {
        this.f_EARLY_RESOURCES := 0
        this.f_GAME_RESOURCES := 1
        this.f_EARLY_CHANGABLE_RESOURCES := 2
        this.f_GAME_CHANGABLE_RESOURCES := 3
    }
    jinit_BaseGameInitialization_2(l_resourceInitializationArray, l_portion) {
        this.jinit_JObject_0()
        this.initFields_BaseGameInitialization()
        this.f_resourceInitializationArray := l_resourceInitializationArray
        this.f_portion := l_portion
        return this
    }
    initKey_1(l_portion) {
    }
    initKeyMapping_2(l_abeClientInformation, l_portion) {
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(InputFeatureFactory.getInstance_0().f_INPUT_MAPPING)) {
            PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().init_1(l_abeClientInformation)
            ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Game Keys")
            ChangedGameFeatureListener.getInstance_0().remove_1(InputFeatureFactory.getInstance_0().f_INPUT_MAPPING)
        }
    }
    init_3(l_abeClientInformation, l_commandListener, l_level) {
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if (((!this.isInitialized_0()) && (((l_level == l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0()) || (l_level == l_resourceLoadingLevelFactory.f_LOAD_EARLY.getLevel_0()))))) {
            l_localPortion := 40
            if ((l_level == l_resourceLoadingLevelFactory.f_LOAD_EARLY.getLevel_0())) {
                l_localPortion := 8
            }
            this.setInitialized_1(true)
            this.initKey_1(this.getPortion_0())
            this.initKeyMapping_2(l_abeClientInformation, this.getPortion_0())
            GameKeyEventFactory.getInstance_0().init_0()
            l_progressCanvas := ProgressCanvasFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(l_localPortion, "Game Key Events")
            BasicTouchInputFactory.getInstance_0().init_1(PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
            CancelTouchButtonInputFactory.getInstance_0()
            l_progressCanvas.addNormalPortion_2(l_localPortion, "Touch Input")
            CompleteMotionGestureInputToGameMotionGestureInput.getInstance_0().init_0()
            l_progressCanvas.addNormalPortion_2(l_localPortion, "Motion Input")
            GameFeatureImageCacheFactory.init_0()
            l_progressCanvas.addNormalPortion_2(l_localPortion, "Image Cache")
            this.f_resourceInitializationArray[this.f_EARLY_RESOURCES + 1].init_0()
        }
    }
    resourceInitialization_1(l_level) {
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if ((this.resourceAnimationChange_0() && (l_level == l_resourceLoadingLevelFactory.f_LOAD_EARLY.getLevel_0()))) {
            this.clearResources_0()
            this.f_resourceInitializationArray[this.f_EARLY_CHANGABLE_RESOURCES + 1].init_0()
        }
        if ((this.resourceAnimationChange_0() && (l_level == l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0()))) {
            if (this.f_allLoaded) {
                this.clearResources_0()
            }
            if ((FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().getList_0().size_0() == 0)) {
                this.f_resourceInitializationArray[this.f_EARLY_CHANGABLE_RESOURCES + 1].init_0()
            }
            this.f_resourceInitializationArray[this.f_GAME_CHANGABLE_RESOURCES + 1].init_0()
            this.f_allLoaded := true
        }
    }
    resourceAnimationChange_0() {
        l_changedGameFeatureListener := ChangedGameFeatureListener.getInstance_0()
        l_gameConfigurationCentral := GameConfigurationCentral.getInstance_0()
        if (l_changedGameFeatureListener.isChangedGameConfiguration_1(l_gameConfigurationCentral.f_SCALE)) {
            return true
        }
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(MainFeatureFactory.getInstance_0().f_STATIC)) {
            return true
        }
        return false
    }
    clearResources_0() {
        this.f_allLoaded := false
        GameFeatureImageCacheFactory.releaseAll_0()
        l_featuredAnimationInterfaceFactoryInterfaceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
        l_featuredAnimationInterfaceFactoryInterfaceFactory.clear_0()
        FeaturedResourceRelativeRelationshipFactory.getInstance_0().clear_0()
    }
    setGameInitialized_1(l_gameInitialized) {
        this.f_gameInitialized := l_gameInitialized
    }
    isGameInitialized_0() {
        return this.f_gameInitialized
    }
    getPortion_0() {
        return this.f_portion
    }
    setInitialized_1(l_initialized) {
        this.f_initialized := l_initialized
    }
    isInitialized_0() {
        return this.f_initialized
    }
}


