; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.users

class StoreFrontUsersStatisticsView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_storeFrontUsersStatisticsInterface := JNull

    initFields_StoreFrontUsersStatisticsView() {
    }
    jinit_StoreFrontUsersStatisticsView_1(l_storeFrontUsersStatisticsInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontUsersStatisticsView()
        this.f_storeFrontUsersStatisticsInterface := l_storeFrontUsersStatisticsInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_storeFrontUsersStatisticsInterface.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, StoreFrontUsersStatisticsData.getInstance_0().f_NAME, l_hashMap)
        return l_node
    }
}


