; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class GameAdStateBase extends JObject {
    f_adConfigurationP := JNull
    f_advertisementsP := JNull
    f_okayToShowAdsP := false

    initFields_GameAdStateBase() {
        this.f_advertisementsP := Advertisements().jinit_Advertisements_0()
    }
    jinit_GameAdStateBase_1(l_adConfiguration) {
        this.jinit_JObject_0()
        this.initFields_GameAdStateBase()
        this.f_adConfigurationP := l_adConfiguration
        return this
    }
    initViewArray_1(l_viewArray) {
    }
    onStart_1(l_anyType) {
        this.init_0()
    }
    init_0() {
    }
    isShowingAtLocation_1(l_location) {
        return false
    }
    isShowingAt_0() {
        return false
    }
    show_0() {
    }
    hide_0() {
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    processAdState_2(l_gameState, l_gameType) {
    }
    processPageAdState_0() {
    }
    playingAdState_0() {
    }
    playingAdStateWH_2(l_width, l_height) {
    }
    notPlayingAdState_0() {
    }
    setGameIsReady_1(l_gameIsReady) {
    }
    isGameIsReady_0() {
        return false
    }
    getAdvertisements_0() {
        return this.f_advertisementsP
    }
    getAdConfiguration_0() {
        return this.f_adConfigurationP
    }
    isOkayToShowPageAd_0() {
        return false
    }
    setOkayToShowAds_1(l_okayToShowAds) {
        this.f_okayToShowAdsP := l_okayToShowAds
    }
    isOkayToShowAds_0() {
        return this.f_okayToShowAdsP
    }
    isEnabled_0() {
        return false
    }
}


