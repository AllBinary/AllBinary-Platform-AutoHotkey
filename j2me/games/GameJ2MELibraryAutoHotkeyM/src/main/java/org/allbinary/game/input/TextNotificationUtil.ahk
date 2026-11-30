; Generated Code Do Not Modify
; package org.allbinary.game.input

class TextNotificationUtil extends JObject {
    f_TWO := JNull
    f_FALSE := JNull
    f_gameNotificationEventHandler := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TextNotificationUtil")
            return
        TextNotificationUtil.f_instance := TextNotificationUtil().jinit_TextNotificationUtil_0()
    }

    initFields_TextNotificationUtil() {
        this.f_TWO := SmallIntegerSingletonFactory.getInstance_0().getAt_1(2)
        this.f_FALSE := BooleanFactory.getInstance_0().f_FALSE
        this.f_gameNotificationEventHandler := GameNotificationEventHandler.getInstance_0()
    }

    jinit_TextNotificationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TextNotificationUtil()
        return this
    }
    static getInstance_0() {
        return TextNotificationUtil.f_instance
    }
    fireError_1(l_message) {
        PrimaryPlayerQueueFactory.getInstance_0().add_1(ErrorSound.getInstance_0())
        this.fire_1(l_message)
    }
    fireNew_1(l_message) {
        PrimaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
        this.fire_1(l_message)
    }
    fireSuccess_1(l_message) {
        PrimaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
        this.fire_1(l_message)
    }
    fire_1(l_message) {
        l_gameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, l_message, this.f_TWO, BasicColorFactory.getInstance_0().f_RED, this.f_FALSE)
        this.f_gameNotificationEventHandler.fireEvent_1(l_gameNotificationEvent)
    }
}


