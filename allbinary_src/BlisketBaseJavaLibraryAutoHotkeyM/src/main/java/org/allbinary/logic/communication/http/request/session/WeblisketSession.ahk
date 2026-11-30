; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request.session

class WeblisketSession extends JObject {
    static jinterfaces := " WeblisketSessionInterface "
    f_session := JNull

    initFields_WeblisketSession() {
    }
    jinit_WeblisketSession_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        this.jinit_WeblisketSession_2(l_hashMap, l_pageContext.getRequest_0())
        return this
    }
    jinit_WeblisketSession_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        this.jinit_JObject_0()
        this.initFields_WeblisketSession()
        l_propertiesHashMap := l_hashMap
        l_request := l_httpServletRequest
        this.f_session := l_request.getSession_1(true)
        if ((this.getStoreName_0() == JNull)) {
            this.setStoreName_1(l_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME))
        }
        return this
    }
    getId_0() {
        return this.f_session.getId_0()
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
    setRole_1(l_aRole) {
        this.f_session.setAttribute_2(UserRoleData.f_NAME.toString_0(), l_aRole)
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
    getRole_0() {
        l_userRole := this.f_session.getAttribute_1(UserRoleData.f_NAME.toString_0())
        if ((l_userRole != JNull)) {
            return UserRoleB.getRole_1(l_userRole.getBasicUserRole_0().getRole_0())
        } else {
            return JNull
        }
    }
    getOrder_0() {
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getStoreName_0())
        l_basketName := l_storeFrontInterface.getBasketName_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_basketName))) {
            l_orderInterface := this.f_session.getAttribute_1(l_basketName)
            if ((l_orderInterface == JNull)) {
                l_orderInterface := Order().jinit_Order_1(Basket().jinit_Basket_0())
            }
            this.f_session.setAttribute_2(l_basketName, l_orderInterface)
            return l_orderInterface
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Basket Name Not Found"))
        }
    }
    setAuthenticated_1(l_value) {
        this.f_session.setAttribute_2(WeblisketSessionData.f_AUTHENTICATED, BooleanFactory.getInstance_0().f_FALSE_STRING)
    }
    clear_0() {
        this.f_session.removeAttribute_1(WeblisketSessionData.f_AUTHENTICATED)
        this.f_session.removeAttribute_1(WeblisketSessionData.f_TIMEOUT)
        this.f_session.removeAttribute_1(UserRoleData.f_NAME.toString_0())
        this.f_session.removeAttribute_1(UserData.f_USERNAME)
    }
    getCreationTime_0() {
        return this.f_session.getCreationTime_0()
    }
    getLastAccessedTime_0() {
        return this.f_session.getLastAccessedTime_0()
    }
    removeBasket_0() {
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getStoreName_0())
        l_basketName := l_storeFrontInterface.getBasketName_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_basketName))) {
            this.f_session.removeAttribute_1(l_basketName)
        }
    }
    jinit_WeblisketSession_2(a1, a2) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext"))
            return this.jinit_WeblisketSession_2_HashMap_PageContext(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HttpServletRequest"))
            return this.jinit_WeblisketSession_2_HashMap_HttpServletRequest(a1, a2)
        return this.jinit_WeblisketSession_2_HashMap_PageContext(a1, a2)
    }
}


