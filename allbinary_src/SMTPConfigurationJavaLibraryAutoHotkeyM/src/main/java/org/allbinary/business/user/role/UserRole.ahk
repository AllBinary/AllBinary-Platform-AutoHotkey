; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class UserRole extends JObject {
    static jinterfaces := " Serializable "
    f_basicUserRole := JNull
    f_userFactoryInterface := JNull

    initFields_UserRole() {
    }
    jinit_UserRole_2(l_aBasicUserRole, l_aUserFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_UserRole()
        this.f_basicUserRole := l_aBasicUserRole
        this.f_userFactoryInterface := l_aUserFactoryInterface
        return this
    }
    toString_0() {
        return this.f_basicUserRole.toString_0()
    }
    getBasicUserRole_0() {
        return this.f_basicUserRole
    }
    getUserFactory_0() {
        return this.f_userFactoryInterface
    }
    getSessionTimeout_0() {
        return this.f_basicUserRole.getSessionTimeout_0()
    }
    getSessionInactivityTimeout_0() {
        return this.f_basicUserRole.getSessionInactivityTimeout_0()
    }
}


