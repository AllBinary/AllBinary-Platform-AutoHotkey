; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatisticsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_storeFrontInventoryStatisticsInterface := JNull

    initFields_StoreFrontInventoryStatisticsView() {
    }
    jinit_StoreFrontInventoryStatisticsView_1(l_storeFrontInventoryStatisticsInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontInventoryStatisticsView()
        this.f_storeFrontInventoryStatisticsInterface := l_storeFrontInventoryStatisticsInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_storeFrontInventoryStatisticsInterface.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, StoreFrontInventoryStatisticsData.getInstance_0().f_NAME, l_hashMap)
        return l_node
    }
}


