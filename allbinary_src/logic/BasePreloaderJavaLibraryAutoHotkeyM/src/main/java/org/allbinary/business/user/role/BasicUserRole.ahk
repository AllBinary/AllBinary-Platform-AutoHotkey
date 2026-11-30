; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class BasicUserRole extends JObject {
    static jinterfaces := " Serializable "
    f_m_int_RoleId := 0
    f_role := JNull
    f_displayValue := JNull
    f_sessionTimeout := 0
    f_sessionInactivityTimeout := 0

    initFields_BasicUserRole() {
    }
    jinit_BasicUserRole_4(l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout) {
        this.jinit_BasicUserRole_5(l_aRole, l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout)
        return this
    }
    jinit_BasicUserRole_5(l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout) {
        this.jinit_JObject_0()
        this.initFields_BasicUserRole()
        this.f_m_int_RoleId := l_a_int_RoleId
        this.f_role := l_aRole
        this.f_displayValue := l_aDisplayValue
        this.f_sessionTimeout := l_aSessionTimeout
        this.f_sessionInactivityTimeout := l_aSessionInactivityTimeout
        BasicUserRoles.getInstance_0().f_roleVector.add_1(this)
        return this
    }
    getRoleId_0() {
        return this.f_m_int_RoleId
    }
    getRole_0() {
        return this.f_role
    }
    getSessionTimeout_0() {
        return this.f_sessionTimeout
    }
    getSessionInactivityTimeout_0() {
        return this.f_sessionInactivityTimeout
    }
    equals_1(l_basicUserRole) {
        if ((this.getRoleId_0() == l_basicUserRole.getRoleId_0())) {
            return true
        }
        return false
    }
    toString_0() {
        return this.getRole_0()
    }
}


