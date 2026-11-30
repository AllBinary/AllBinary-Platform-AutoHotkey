; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics

class RealTimeStoreFrontStatisticsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_storeFrontStatisticsInterface := JNull
    f_userRole := JNull

    initFields_RealTimeStoreFrontStatisticsView() {
    }
    jinit_RealTimeStoreFrontStatisticsView_2(l_storeFrontStatisticsInterface, l_userRole) {
        this.jinit_JObject_0()
        this.initFields_RealTimeStoreFrontStatisticsView()
        this.f_storeFrontStatisticsInterface := l_storeFrontStatisticsInterface
        this.f_userRole := l_userRole
        return this
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(StoreFrontStatisticsData.getInstance_0().f_NAME)
        l_storeFrontAdvertisementsStatisticsInterface := this.f_storeFrontStatisticsInterface.getAdvertisements_0()
        l_storeFrontAdvertisementsStatisticsDomNodeInterface := StoreFrontAdvertisementsStatisticsView().jinit_StoreFrontAdvertisementsStatisticsView_1(l_storeFrontAdvertisementsStatisticsInterface)
        l_node.appendChild_1(l_storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode_1(l_document))
        l_storeFrontInventoryStatisticsInterface := this.f_storeFrontStatisticsInterface.getInventory_0()
        l_storeFrontInventoryStatisticsDomNodeInterface := StoreFrontInventoryStatisticsView().jinit_StoreFrontInventoryStatisticsView_1(l_storeFrontInventoryStatisticsInterface)
        l_node.appendChild_1(l_storeFrontInventoryStatisticsDomNodeInterface.toXmlNode_1(l_document))
        l_storeFrontOrdersHistoryStatisticsInterface := this.f_storeFrontStatisticsInterface.getOrders_0()
        l_storeFrontOrdersHistoryStatisticsDomNodeInterface := StoreFrontOrdersHistoryStatisticsView().jinit_StoreFrontOrdersHistoryStatisticsView_1(l_storeFrontOrdersHistoryStatisticsInterface)
        l_node.appendChild_1(l_storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode_1(l_document))
        if ((JR.eq(this.f_userRole, UserRoleFactory.getInstance_0().f_ADMINISTRATOR))) {
            l_storeFrontUsersStatisticsInterface := this.f_storeFrontStatisticsInterface.getUsers_0()
            l_storeFrontUsersStatisticsDomNodeInterface := StoreFrontUsersStatisticsView().jinit_StoreFrontUsersStatisticsView_1(l_storeFrontUsersStatisticsInterface)
            l_node.appendChild_1(l_storeFrontUsersStatisticsDomNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
}


