; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class UserRoleB extends UserRole {
    static f_roleVector := JNull

    static __New() {
        if (this.Prototype.__Class != "UserRoleB")
            return
        UserRoleB.f_roleVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_UserRoleB() {
    }
    jinit_UserRoleB_2(l_aBasicUserRole, l_aUserFactoryInterface) {
        this.jinit_UserRole_2(l_aBasicUserRole, l_aUserFactoryInterface)
        this.initFields_UserRoleB()
        UserRoleB.f_roleVector.add_1(this)
        return this
    }
    static getRole_1(l_role) {
        UserRoleFactory.getInstance_0()
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_role))) {
            l_roleVector := UserRoleB.getAll_0()
            l_size := l_roleVector.size_0()
            l_index := 0
            jforN68740 := true
            while ((jforN68740 ? (jforN68740 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_userRole := l_roleVector.get_1(l_index)
                if ((l_role.compareTo_1(l_userRole.toString_0()) == 0)) {
                    return l_userRole
                }
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(("Unable to get role - Unknown Role = " . l_role)))
    }
    static getAll_0() {
        UserRoleFactory.getInstance_0()
        return UserRoleB.f_roleVector
    }
}


