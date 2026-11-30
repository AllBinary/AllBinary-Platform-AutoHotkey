; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatisticsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_storeFrontOrdersHistoryStatisticsInterface := JNull

    initFields_StoreFrontOrdersHistoryStatisticsView() {
    }
    jinit_StoreFrontOrdersHistoryStatisticsView_1(l_storeFrontOrdersHistoryStatisticsInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontOrdersHistoryStatisticsView()
        this.f_storeFrontOrdersHistoryStatisticsInterface := l_storeFrontOrdersHistoryStatisticsInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_storeFrontOrdersHistoryStatisticsInterface.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, StoreFrontOrdersHistoryStatisticsData.getInstance_0().f_NAME, l_hashMap)
        return l_node
    }
}


