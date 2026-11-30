; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.notification

class GameNotificationHud extends BasicHud {
    static jinterfaces := " GameNotificationListenerInterface "
    f_METHOD_NAME := JNull
    f_lastGameNotificationEvent := JNull
    static f_NULL_GAME_NOTIFICATION := JNull

    static __New() {
        if (this.Prototype.__Class != "GameNotificationHud")
            return
        GameNotificationHud.f_NULL_GAME_NOTIFICATION := GameNotificationHud().jinit_GameNotificationHud_4(BasicHudFactory.getInstance_0().f_TOPCENTER, BasicHudFactory.getInstance_0().f_HORIZONTAL, 0, BasicColorFactory.getInstance_0().f_RED)
    }

    initFields_GameNotificationHud() {
        this.f_METHOD_NAME := "onGameNotificationEvent"
        this.f_lastGameNotificationEvent := GameNotification.f_NULL_GAME_NOTIFICATION_EVENT
    }
    jinit_GameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor) {
        this.jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
        this.initFields_GameNotificationHud()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onGameNotificationEvent_1(l_gameNotificationEvent) {
        if ((!JR.eq(this.f_lastGameNotificationEvent, l_gameNotificationEvent))) {
            this.f_lastGameNotificationEvent := l_gameNotificationEvent
            this.f_logUtil.putF_3(l_gameNotificationEvent.getString_0(), this, this.f_METHOD_NAME)
        }
        this.add_4(l_gameNotificationEvent.getString_0(), l_gameNotificationEvent.getSeconds_0(), l_gameNotificationEvent.getBasicColorP_0(), l_gameNotificationEvent.getPermanent_0())
    }
    add_4(l_string, l_seconds, l_basicColor, l_permanent) {
    }
    processTick_0() {
    }
    paint_1(l_graphics) {
    }
    clear_0() {
    }
}


