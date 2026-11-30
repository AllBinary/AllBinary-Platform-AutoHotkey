; Generated Code Do Not Modify
; package org.allbinary.game.layer.resources

class OnDemandLoader extends JObject {
    f_onDemandResourcesFactory := JNull
    f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory := JNull
    f_resourceAnimationInterfaceFactoryInterfaceFactory := JNull

    initFields_OnDemandLoader() {
    }
    jinit_OnDemandLoader_3(l_onDemandResourcesFactory, l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, l_resourceAnimationInterfaceFactoryInterfaceFactory) {
        this.jinit_JObject_0()
        this.initFields_OnDemandLoader()
        this.f_onDemandResourcesFactory := l_onDemandResourcesFactory
        this.f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory := l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
        this.f_resourceAnimationInterfaceFactoryInterfaceFactory := l_resourceAnimationInterfaceFactoryInterfaceFactory
        return this
    }
    init_3(l_imageCache, l_level, l_loadingString) {
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if (Features.getInstance_0().isFeature_1(MainFeatureFactory.getInstance_0().f_LOAD_ALL)) {
            if (this.f_resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized_0()) {
                return
            }
            this.initAll_2(l_imageCache, l_loadingString)
        } else if ((l_level != l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0())) {
            l_layerPlacementInterfaceBasicArrayListFactoryInterface := this.f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance_1(l_level)
            this.initLevel_4(l_layerPlacementInterfaceBasicArrayListFactoryInterface, l_imageCache, l_level, l_loadingString)
        }
    }
    initAll_2(l_imageCache, l_loadingString) {
        l_index := 0
        l_portion := 120
        l_onDemandResources := JNull
        l_onDemandIndex := this.f_onDemandResourcesFactory.size_0()
        while ((((--l_onDemandIndex) >= 0))) {
            l_onDemandResources := this.f_onDemandResourcesFactory.remove_1(l_onDemandIndex)
            if ((!JR.eq(l_onDemandResources, OnDemandResources.f_NULL_ON_DEMAND_RESOURCES))) {
                l_index := l_onDemandResources.initAt_5(l_imageCache, this.f_resourceAnimationInterfaceFactoryInterfaceFactory, l_portion, l_loadingString, l_index)
            }
        }
    }
    initLevel_4(l_layerPlacementInterfaceBasicArrayListFactoryInterface, l_imageCache, l_level, l_loadingString) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_portion := 120
        l_index := 0
        l_onDemandArray := l_layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources_0()
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_commonStrings.f_START).appendint_1(l_onDemandArray.Length).toString_0(), this, "initLevel")
        l_onDemandResources := JNull
        l_onDemandIndex := l_onDemandArray.Length
        while ((((--l_onDemandIndex) >= 0))) {
            l_onDemandResources := this.f_onDemandResourcesFactory.remove_1(l_onDemandArray[l_onDemandIndex + 1])
            if ((!JR.eq(l_onDemandResources, OnDemandResources.f_NULL_ON_DEMAND_RESOURCES))) {
                l_index := l_onDemandResources.initAt_5(l_imageCache, this.f_resourceAnimationInterfaceFactoryInterfaceFactory, l_portion, l_loadingString, l_index)
            }
        }
    }
}


