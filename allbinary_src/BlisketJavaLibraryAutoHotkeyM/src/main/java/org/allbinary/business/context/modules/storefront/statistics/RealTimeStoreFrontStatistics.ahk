; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics

class RealTimeStoreFrontStatistics extends JObject {
    static jinterfaces := " StoreFrontStatisticsInterface "
    f_storeFrontAdvertisementsStatisticsInterface := JNull
    f_storeFrontUsersStatisticsInterface := JNull
    f_storeFrontInventoryStatisticsInterface := JNull
    f_storeFrontOrderHistoryStatisticsInterface := JNull

    initFields_RealTimeStoreFrontStatistics() {
    }
    jinit_RealTimeStoreFrontStatistics_1(l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_RealTimeStoreFrontStatistics()
        this.f_storeFrontAdvertisementsStatisticsInterface := StoreFrontAdvertisementsStatistics().jinit_StoreFrontAdvertisementsStatistics_1(l_storeFrontInterface)
        this.f_storeFrontUsersStatisticsInterface := StoreFrontUsersStatistics().jinit_StoreFrontUsersStatistics_1(l_storeFrontInterface)
        this.f_storeFrontInventoryStatisticsInterface := StoreFrontInventoryStatistics().jinit_StoreFrontInventoryStatistics_1(l_storeFrontInterface)
        this.f_storeFrontOrderHistoryStatisticsInterface := StoreFrontOrdersHistoryStatistics().jinit_StoreFrontOrdersHistoryStatistics_1(l_storeFrontInterface)
        return this
    }
    getAdvertisements_0() {
        return this.f_storeFrontAdvertisementsStatisticsInterface
    }
    getUsers_0() {
        return this.f_storeFrontUsersStatisticsInterface
    }
    getInventory_0() {
        return this.f_storeFrontInventoryStatisticsInterface
    }
    getOrders_0() {
        return this.f_storeFrontOrderHistoryStatisticsInterface
    }
}


