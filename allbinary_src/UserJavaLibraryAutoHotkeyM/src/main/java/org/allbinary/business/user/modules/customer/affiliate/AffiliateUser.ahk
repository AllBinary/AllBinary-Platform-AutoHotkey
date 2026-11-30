; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.customer.affiliate

class AffiliateUser extends User {
    f_affiliateSales := JNull

    initFields_AffiliateUser() {
    }
    jinit_AffiliateUser_0() {
        this.jinit_User_0()
        this.initFields_AffiliateUser()
        this.f_affiliateSales := AffiliateSales().jinit_AffiliateSales_0()
        return this
    }
    jinit_AffiliateUser_1(l_userHashMap) {
        this.jinit_User_1(l_userHashMap)
        this.initFields_AffiliateUser()
        this.f_affiliateSales := AffiliateSales().jinit_AffiliateSales_0()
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
        return this.f_affiliateSales.isValid_0()
    }
}


