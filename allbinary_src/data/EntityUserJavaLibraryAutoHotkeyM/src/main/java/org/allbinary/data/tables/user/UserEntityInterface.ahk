; Generated Code Do Not Modify
; package org.allbinary.data.tables.user

class UserEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_UserEntityInterface_0() {
        return this
    }
    getAdministrators_0() {
        throw JR.abstractMethod("getAdministrators")
    }
    getStoreManagers_1(l_storeFrontInterface) {
        throw JR.abstractMethod("getStoreManagers")
    }
    getCustomers_0() {
        throw JR.abstractMethod("getCustomers")
    }
    getUsersWithRole_1(l_userRole) {
        throw JR.abstractMethod("getUsersWithRole")
    }
    getUsers_1(l_storeFrontInterface) {
        throw JR.abstractMethod("getUsers")
    }
    getUser_1(l_userName) {
        throw JR.abstractMethod("getUser")
    }
    login_2(l_userName, l_password) {
        throw JR.abstractMethod("login")
    }
    deleteWhere_2(l_key, l_value) {
        throw JR.abstractMethod("deleteWhere")
    }
    insert_1(l_values) {
        throw JR.abstractMethod("insert")
    }
    update_2(l_userName, l_updatedValues) {
        throw JR.abstractMethod("update")
    }
}


