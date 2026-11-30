; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.advertisements

class StoreFrontAdvertisementsStatisticsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_storeFrontAdvertisementsStatisticsInterface := JNull

    initFields_StoreFrontAdvertisementsStatisticsView() {
    }
    jinit_StoreFrontAdvertisementsStatisticsView_1(l_storeFrontAdvertisementsStatisticsInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontAdvertisementsStatisticsView()
        this.f_storeFrontAdvertisementsStatisticsInterface := l_storeFrontAdvertisementsStatisticsInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_storeFrontAdvertisementsStatisticsInterface.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, StoreFrontAdvertisementsStatisticsData.getInstance_0().f_NAME, l_hashMap)
        return l_node
    }
}


