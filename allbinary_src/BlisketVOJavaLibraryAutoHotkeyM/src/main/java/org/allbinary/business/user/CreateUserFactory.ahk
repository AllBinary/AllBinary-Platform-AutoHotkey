; Generated Code Do Not Modify
; package org.allbinary.business.user

class CreateUserFactory extends JObject {

    initFields_CreateUserFactory() {
    }
    jinit_CreateUserFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CreateUserFactory()
        return this
    }
    static getInstance_1(l_hashMap) {
        if ((l_hashMap != JNull)) {
            l_roleString := l_hashMap.get_1(UserRoleData.f_NAME.toString_0())
            if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_roleString))) {
                l_role := UserRoleB.getRole_1(l_roleString)
                return l_role.getUserFactory_0().getInstance_1(l_hashMap)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("No Role Specified"))
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Null HashMap"))
        }
    }
}


