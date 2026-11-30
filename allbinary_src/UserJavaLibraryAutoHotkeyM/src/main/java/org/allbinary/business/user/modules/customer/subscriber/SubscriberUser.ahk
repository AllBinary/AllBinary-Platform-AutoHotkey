; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.customer.subscriber

class SubscriberUser extends User {
    f_subscription := JNull

    initFields_SubscriberUser() {
    }
    jinit_SubscriberUser_0() {
        this.jinit_User_0()
        this.initFields_SubscriberUser()
        this.f_subscription := Subscription().jinit_Subscription_0()
        return this
    }
    jinit_SubscriberUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_SubscriberUser()
        this.f_subscription := Subscription().jinit_Subscription_0()
        return this
    }
    validateSession_1(l_weblisketSession) {
        super.validateSession_1(l_weblisketSession)
        this.updateSession_1(l_weblisketSession)
    }
    updateSession_1(l_weblisketSession) {
        l_weblisketSession.setStoreName_1(this.getPermissions_0())
    }
    isSessionValid_0() {
        return this.f_subscription.isSubscribed_0()
    }
}


