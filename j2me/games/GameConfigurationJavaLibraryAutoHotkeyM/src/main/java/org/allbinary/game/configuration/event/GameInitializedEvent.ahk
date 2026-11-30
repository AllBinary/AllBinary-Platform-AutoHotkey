; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class GameInitializedEvent extends AllBinaryEventObject {
    f_resourceLoadingLevel := JNull
    f_level := 0

    initFields_GameInitializedEvent() {
        this.f_resourceLoadingLevel := ResourceLoadingLevelFactory.getInstance_0().f_LEVEL
    }
    jinit_GameInitializedEvent_1(l_anyType) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_GameInitializedEvent()
        return this
    }
    setLevel_1(l_level) {
        this.f_level := l_level
        this.f_resourceLoadingLevel := ResourceLoadingLevelFactory.getInstance_0().f_LEVEL
    }
    getLevel_0() {
        return this.f_level
    }
    setResourceLoadingLevel_1(l_resourceLoadingLevel) {
        this.f_resourceLoadingLevel := l_resourceLoadingLevel
        this.f_level := this.f_resourceLoadingLevel.getLevel_0()
    }
    getResourceLoadingLevel_0() {
        return this.f_resourceLoadingLevel
    }
}


