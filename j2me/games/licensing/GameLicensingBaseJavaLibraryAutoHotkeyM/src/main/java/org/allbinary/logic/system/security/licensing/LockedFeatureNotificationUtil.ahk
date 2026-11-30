; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LockedFeatureNotificationUtil extends JObject {
    f_gameNotificationEvent := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LockedFeatureNotificationUtil")
            return
        LockedFeatureNotificationUtil.f_instance := LockedFeatureNotificationUtil().jinit_LockedFeatureNotificationUtil_0()
    }

    initFields_LockedFeatureNotificationUtil() {
        this.f_gameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, LicenseStrings.getInstance_0().f_LOCKED, SmallIntegerSingletonFactory.getInstance_0().getAt_1(3), BasicColorFactory.getInstance_0().f_RED, BooleanFactory.getInstance_0().f_FALSE)
    }

    jinit_LockedFeatureNotificationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LockedFeatureNotificationUtil()
        return this
    }
    static getInstance_0() {
        return LockedFeatureNotificationUtil.f_instance
    }
    fire_0() {
        PrimaryPlayerQueueFactory.getInstance_0().add_1(ErrorSound.getInstance_0())
        GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_gameNotificationEvent)
    }
    fireWithColor_1(l_basicColor) {
        PrimaryPlayerQueueFactory.getInstance_0().add_1(ErrorSound.getInstance_0())
        this.f_gameNotificationEvent.setBasicColorP_1(l_basicColor)
        GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_gameNotificationEvent)
    }
}


