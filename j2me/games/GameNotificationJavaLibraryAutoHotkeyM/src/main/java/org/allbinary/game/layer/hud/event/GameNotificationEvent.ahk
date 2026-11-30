; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.event

class GameNotificationEvent extends AllBinaryEventObject {
    f_string := JNull
    f_seconds := JNull
    f_basicColor := JNull
    f_removeable := JNull

    initFields_GameNotificationEvent() {
        this.f_string := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_basicColor := BasicColorFactory.getInstance_0().f_BLACK
    }
    jinit_GameNotificationEvent_5(l_anyType, l_string, l_seconds, l_basicColor, l_permanent) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_GameNotificationEvent()
        this.setString_1(l_string)
        this.f_seconds := l_seconds
        this.setBasicColorP_1(l_basicColor)
        this.f_removeable := l_permanent
        return this
    }
    getString_0() {
        return this.f_string
    }
    getSeconds_0() {
        return this.f_seconds
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    getPermanent_0() {
        return this.f_removeable
    }
    setString_1(l_string) {
        this.f_string := l_string
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
}


