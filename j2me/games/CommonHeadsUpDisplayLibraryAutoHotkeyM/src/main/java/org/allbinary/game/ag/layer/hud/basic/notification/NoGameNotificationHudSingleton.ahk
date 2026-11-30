; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.notification

class NoGameNotificationHudSingleton extends JObject {
    f_logUtil := JNull
    f_gameNotificationHud := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoGameNotificationHudSingleton")
            return
        NoGameNotificationHudSingleton.f_instance := NoGameNotificationHudSingleton().jinit_NoGameNotificationHudSingleton_0()
    }

    initFields_NoGameNotificationHudSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameNotificationHud := GameNotificationHud.f_NULL_GAME_NOTIFICATION
    }
    static getInstance_0() {
        return NoGameNotificationHudSingleton.f_instance
    }
    jinit_NoGameNotificationHudSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_NoGameNotificationHudSingleton()
        try {
            l_basicHudFactory := BasicHudFactory.getInstance_0()
            this.f_gameNotificationHud := NoGameGameNotificationHud().jinit_NoGameGameNotificationHud_0()
        } catch Any as jcaughtN69104e {
            jcaughtN69104 := JR.caught(jcaughtN69104e)
            if (JR.instanceOf(jcaughtN69104, "Exception")) {
                l_e := jcaughtN69104
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN69104
            }
        }
        return this
    }
    getGameNotificationHud_0() {
        return this.f_gameNotificationHud
    }
}


