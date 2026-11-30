; Generated Code Do Not Modify
; package org.allbinary.game.init

class GameInitializationUtil extends JObject {
    f_EVENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInitializationUtil")
            return
        GameInitializationUtil.f_instance := GameInitializationUtil().jinit_GameInitializationUtil_0()
    }

    initFields_GameInitializationUtil() {
        this.f_EVENT := GameInitializedEvent().jinit_GameInitializedEvent_1(this)
    }

    jinit_GameInitializationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameInitializationUtil()
        return this
    }
    initDemo_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface) {
        l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(l_mainFeatureFactory.f_STATIC)) {
            l_gameInitializationInterface := l_gameInitializationInterfaceFactoryInterface.getInstance_0()
            l_features := Features.getInstance_0()
            if (l_features.isFeature_1(l_mainFeatureFactory.f_LOAD_ALL)) {
                this.initGame_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface)
            } else if (l_features.isFeature_1(l_mainFeatureFactory.f_LOAD_ONDEMAND)) {
                l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
                l_gameInitializationInterface.init_3(l_abeClientInformation, l_canvas.getCustomCommandListener_0(), l_resourceLoadingLevelFactory.f_LOAD_EARLY.getLevel_0())
                this.f_EVENT.setResourceLoadingLevel_1(l_resourceLoadingLevelFactory.f_LOAD_EARLY)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("No Loading Feature Available"))
            }
            GameInitializedEventHandler.getInstance_0().fireEvent_1(this.f_EVENT)
        }
    }
    initGame_3(l_abeClientInformation, l_canvas, l_gameInitializationInterfaceFactoryInterface) {
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(MainFeatureFactory.getInstance_0().f_STATIC)) {
            l_gameInitializationInterface := l_gameInitializationInterfaceFactoryInterface.getInstance_0()
            l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
            l_gameInitializationInterface.init_3(l_abeClientInformation, l_canvas.getCustomCommandListener_0(), l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0())
            this.f_EVENT.setResourceLoadingLevel_1(l_resourceLoadingLevelFactory.f_LOAD_ALL)
            GameInitializedEventHandler.getInstance_0().fireEvent_1(this.f_EVENT)
            ChangedGameFeatureListener.getInstance_0().remove_1(MainFeatureFactory.getInstance_0().f_STATIC)
        }
    }
    static getInstance_0() {
        return GameInitializationUtil.f_instance
    }
}


