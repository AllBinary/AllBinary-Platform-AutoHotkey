; Generated Code Do Not Modify
; package views.generic.inventory

class InventorySearchProductUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_ITEM_NOT_FOUND := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InventorySearchProductUtil")
            return
        InventorySearchProductUtil.f_instance := InventorySearchProductUtil().jinit_InventorySearchProductUtil_0()
    }

    initFields_InventorySearchProductUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_ITEM_NOT_FOUND := "Item Not Found."
    }

    jinit_InventorySearchProductUtil_0() {
        this.jinit_JObject_0()
        this.initFields_InventorySearchProductUtil()
        return this
    }
    static getInstance_0() {
        return InventorySearchProductUtil.f_instance
    }
    getProduct_3(l_abeClientInformation, l_searchRequest, l_product) {
        try {
            l_inventoryEntityInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            l_itemInterface := l_inventoryEntityInterface.getItem_1(l_product)
            if ((l_itemInterface != JNull)) {
                l_viewDocumentInterface := TransformStoreDocumentFactory.getInstance_1(l_searchRequest)
                l_viewDocumentInterface.getBaseNode_0().appendChild_1(BasicItemView().jinit_BasicItemView_2(l_itemInterface, BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(l_viewDocumentInterface.getDoc_0()))
                l_success := XmlDocumentHelper.toString_1(l_viewDocumentInterface.getDoc_0())
                l_outputStr := StoreTransformer().jinit_StoreTransformer_2(l_abeClientInformation, TransformInfoHttpSearch().jinit_TransformInfoHttpSearch_1(l_searchRequest)).translate_1(l_success)
                return l_outputStr
            } else {
                return this.f_ITEM_NOT_FOUND
            }
        } catch Any as jcaughtN75712e {
            jcaughtN75712 := JR.caught(jcaughtN75712e)
            if (JR.instanceOf(jcaughtN75712, "Exception")) {
                l_e := jcaughtN75712
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "getProduct", l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1("Failed to getProduct"))
            } else {
                throw jcaughtN75712
            }
        }
    }
}


