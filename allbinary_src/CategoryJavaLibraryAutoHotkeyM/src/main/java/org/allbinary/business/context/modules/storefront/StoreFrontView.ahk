; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFrontView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_storeFrontInterface := JNull

    initFields_StoreFrontView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontView_1(l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(("Constructing: StoreFrontView for: " . l_storeFrontInterface.getName_0()), this, l_commonStrings.f_GET_INSTANCE)
        }
        this.f_storeFrontInterface := l_storeFrontInterface
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_storeFrontInterface.toHashMap_0()
        l_storeFrontData := StoreFrontData.getInstance_0()
        l_hashMap.put_2(l_storeFrontData.f_CURRENTHOMEHOSTNAME, this.f_storeFrontInterface.getCurrentHomeHostName_0())
        l_hashMap.put_2(l_storeFrontData.f_CURRENTHOMEHOSTNAMEPATH, this.f_storeFrontInterface.getCurrentHomeHostNamePath_0())
        l_hashMap.put_2(l_storeFrontData.f_CURRENTHOSTNAME, this.f_storeFrontInterface.getCurrentHostName_0())
        l_hashMap.put_2(l_storeFrontData.f_CURRENTHOSTNAMEPATH, this.f_storeFrontInterface.getCurrentHostNamePath_0())
        l_hashMap.put_2(BasketData.f_NAME, this.f_storeFrontInterface.getBasketName_0())
        l_node := ModDomHelper.createNameValueNodes_3(l_document, l_storeFrontData.f_NAME, l_hashMap)
        return l_node
    }
}


