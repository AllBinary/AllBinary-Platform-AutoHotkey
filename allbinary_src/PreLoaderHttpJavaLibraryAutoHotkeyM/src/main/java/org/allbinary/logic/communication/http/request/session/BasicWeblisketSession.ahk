; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request.session

class BasicWeblisketSession extends JObject {
    f_session := JNull
    f_pageContext := JNull

    initFields_BasicWeblisketSession() {
    }
    jinit_BasicWeblisketSession_1(l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_BasicWeblisketSession()
        this.f_pageContext := l_pageContext
        l_request := l_pageContext.getRequest_0()
        this.f_session := l_request.getSession_1(true)
        return this
    }
    setRole_1(l_aRole) {
        this.f_session.setAttribute_2(BasicUserRoleData.f_NAME.toString_0(), l_aRole)
    }
    getRole_0() {
        return this.f_session.getAttribute_1(BasicUserRoleData.f_NAME.toString_0())
    }
    setPassword_1(l_password) {
        this.f_session.setAttribute_2(UserData.f_PASSWORD, l_password)
    }
    setUserName_1(l_userName) {
        this.f_session.setAttribute_2(UserData.f_USERNAME, l_userName)
    }
    setPaymentMethod_1(l_value) {
        this.f_session.setAttribute_2(PaymentGatewayData.f_NAME.toString_0(), l_value)
    }
    setAuthenticated_0() {
        this.f_session.setAttribute_2(WeblisketSessionData.f_AUTHENTICATED, BooleanFactory.getInstance_0().f_TRUE_STRING)
    }
    setAttempts_1(l_value) {
        this.f_session.setAttribute_2(WeblisketSessionData.f_ATTEMPTS, l_value)
    }
    setTimeout_1(l_value) {
        this.f_session.setAttribute_2(WeblisketSessionData.f_TIMEOUT, l_value)
    }
    setStoreName_1(l_value) {
        this.f_session.setAttribute_2(StoreFrontData.getInstance_0().f_NAME, l_value)
    }
    getWebAppPath_0() {
        return this.f_session.getAttribute_1(GLOBALS2.f_WEBAPPPATH)
    }
    getUserName_0() {
        return this.f_session.getAttribute_1(UserData.f_USERNAME)
    }
    getPassword_0() {
        return this.f_session.getAttribute_1(UserData.f_PASSWORD)
    }
    getPaymentMethod_0() {
        return this.f_session.getAttribute_1(PaymentGatewayData.f_NAME.toString_0())
    }
    getAuthentication_0() {
        return this.f_session.getAttribute_1(WeblisketSessionData.f_AUTHENTICATED)
    }
    getAttempts_0() {
        return this.f_session.getAttribute_1(WeblisketSessionData.f_ATTEMPTS)
    }
    getTimeout_0() {
        return this.f_session.getAttribute_1(WeblisketSessionData.f_TIMEOUT)
    }
    getStoreName_0() {
        return this.f_session.getAttribute_1(StoreFrontData.getInstance_0().f_NAME)
    }
    setAuthenticated_1(l_value) {
        this.f_session.setAttribute_2(WeblisketSessionData.f_AUTHENTICATED, BooleanFactory.getInstance_0().f_FALSE_STRING)
    }
    clear_0() {
        this.f_session.removeAttribute_1(WeblisketSessionData.f_AUTHENTICATED)
        this.f_session.removeAttribute_1(WeblisketSessionData.f_TIMEOUT)
        this.f_session.removeAttribute_1(BasicUserRoleData.f_NAME.toString_0())
        this.f_session.removeAttribute_1(UserData.f_USERNAME)
    }
    getCreationTime_0() {
        return this.f_session.getCreationTime_0()
    }
    getLastAccessedTime_0() {
        l_lastAccessedTime := this.f_session.getLastAccessedTime_0()
        return l_lastAccessedTime
    }
}


