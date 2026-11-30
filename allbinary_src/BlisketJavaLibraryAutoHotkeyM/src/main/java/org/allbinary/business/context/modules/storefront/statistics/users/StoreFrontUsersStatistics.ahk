; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatistics extends JObject {
    static jinterfaces := " StoreFrontUsersStatisticsInterface "
    f_totalNumberOfUsers := JNull
    f_totalUsersByRoleHashMap := JNull

    initFields_StoreFrontUsersStatistics() {
    }
    jinit_StoreFrontUsersStatistics_1(l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontUsersStatistics()
        this.f_totalUsersByRoleHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_userEntityInterface := UserEntityFactory.getInstance_0()
        l_userVector := l_userEntityInterface.getCustomers_0()
        this.f_totalNumberOfUsers := l_userVector.size_0()
        l_size := l_userVector.size_0()
        l_index := 0
        jforN70033 := true
        while ((jforN70033 ? (jforN70033 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userInterface := l_userVector.get_1(l_index)
            l_nextUserRole := l_userInterface.getRole_0()
            l_currentNumberOfUsersForRole := this.getNewTotal_1(l_nextUserRole)
            this.f_totalUsersByRoleHashMap.put_2(l_nextUserRole, l_currentNumberOfUsersForRole)
        }
        return this
    }
    getNewTotal_1(l_userRole) {
        l_numberOfUsersForRoleLong := this.f_totalUsersByRoleHashMap.get_1(l_userRole)
        if ((l_numberOfUsersForRoleLong == JNull)) {
            l_numberOfUsersForRoleLong := 0
        }
        return (l_numberOfUsersForRoleLong.longValue_0() + 1)
    }
    getNumberOfUsers_0() {
        return this.f_totalNumberOfUsers
    }
    getNumberOfUsersByRole_1(l_role) {
        l_totalForRole := this.f_totalUsersByRoleHashMap.get_1(l_role)
        return l_totalForRole
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(StoreFrontUsersStatisticsData.getInstance_0().f_NUMBEROFUSERS, this.getNumberOfUsers_0().toString_0())
        l_setOfUserRoles := this.f_totalUsersByRoleHashMap.keySet_0()
        l_nextUserRole := JNull
        l_userRoleArray := l_setOfUserRoles.toArray_0()
        l_size := l_userRoleArray.Length
        l_index := 0
        jforN71057 := true
        while ((jforN71057 ? (jforN71057 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextUserRole := l_userRoleArray[l_index + 1]
            l_totalForRole := this.f_totalUsersByRoleHashMap.get_1(l_nextUserRole)
            l_hashMap.put_2(l_nextUserRole.toString_0(), l_totalForRole.toString_0())
        }
        return l_hashMap
    }
    toVector_0() {
        return JNull
    }
    getKey_0() {
        return JNull
    }
}


