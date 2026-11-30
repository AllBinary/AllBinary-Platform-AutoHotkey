; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class AdConfiguration extends JObject {
    f_INNERACTIVE := JNull
    f_LEADBOLT := JNull
    f_ADMOB := JNull

    initFields_AdConfiguration() {
    }
    jinit_AdConfiguration_1(l_advertIdArray) {
        this.jinit_JObject_0()
        this.initFields_AdConfiguration()
        this.f_INNERACTIVE := l_advertIdArray[1]
        this.f_ADMOB := l_advertIdArray[2]
        this.f_LEADBOLT := l_advertIdArray[3]
        return this
    }
    getValidAdSpots_0() {
        return JR.newArray(0, JNull)
    }
    process_1(l_gameState) {
    }
    processDemo_1(l_state) {
    }
    setShowAds_0() {
    }
    setToggleAds_1(l_showAds) {
    }
    isShowAds_0() {
        return true
    }
}


