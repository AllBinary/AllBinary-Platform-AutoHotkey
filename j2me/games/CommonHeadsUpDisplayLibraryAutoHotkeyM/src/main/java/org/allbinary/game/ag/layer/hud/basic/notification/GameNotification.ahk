; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.notification

class GameNotification extends JObject {
    f_stringList := JNull
    f_timeList := JNull
    f_colorList := JNull
    static f_NULL_GAME_NOTIFICATION_EVENT := JNull

    static __New() {
        if (this.Prototype.__Class != "GameNotification")
            return
        GameNotification.f_NULL_GAME_NOTIFICATION_EVENT := GameNotificationEvent().jinit_GameNotificationEvent_5(NullUtil.getInstance_0().f_NULL_OBJECT, StringUtil.getInstance_0().f_EMPTY_STRING, 0, BasicColorFactory.getInstance_0().f_RED, BooleanFactory.getInstance_0().f_FALSE)
    }

    initFields_GameNotification() {
        this.f_stringList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_timeList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_colorList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_GameNotification_0() {
        this.jinit_JObject_0()
        this.initFields_GameNotification()
        return this
    }
    add_3(l_string, l_seconds, l_basicColor) {
        if ((!this.f_stringList.contains_1(l_string))) {
            this.f_stringList.add_1(l_string)
            this.f_timeList.add_1(l_seconds)
            this.f_colorList.add_1(l_basicColor)
        }
    }
    clear_0() {
        this.f_stringList.clear_0()
        this.f_timeList.clear_0()
        this.f_colorList.clear_0()
    }
    getSize_0() {
        return this.f_stringList.size_0()
    }
}


