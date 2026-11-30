; Generated Code Do Not Modify
; package org.allbinary.business.user.role

class BasicUserRoles extends JObject {
    f_roleVector := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicUserRoles")
            return
        BasicUserRoles.f_instance := BasicUserRoles().jinit_BasicUserRoles_0()
    }

    initFields_BasicUserRoles() {
        this.f_roleVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_BasicUserRoles_0() {
        this.jinit_JObject_0()
        this.initFields_BasicUserRoles()
        return this
    }
    static getInstance_0() {
        return BasicUserRoles.f_instance
    }
    getRole_1(l_role) {
        l_roleVector := this.getAll_0()
        l_size := l_roleVector.size_0()
        l_index := 0
        jforN66696 := true
        while ((jforN66696 ? (jforN66696 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userRole := l_roleVector.get_1(l_index)
            if ((l_role.compareTo_1(l_userRole.toString_0()) == 0)) {
                return l_userRole
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1("Unable to get role - Unknown Role"))
    }
    getAll_0() {
        return this.f_roleVector
    }
}


