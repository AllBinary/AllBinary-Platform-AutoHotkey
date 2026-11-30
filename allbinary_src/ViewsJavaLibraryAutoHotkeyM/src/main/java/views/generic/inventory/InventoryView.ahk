; Generated Code Do Not Modify
; package views.generic.inventory

class InventoryView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_InventoryView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InventoryView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_InventoryView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Starting", this, "toXmlNode")
            }
            l_inventoryEntityInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            l_inventoryNode := l_document.createElement_1(InventoryData.f_INVENTORY)
            l_itemVector := l_inventoryEntityInterface.getItems_1(StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0()))
            l_inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, SearchData.f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, l_itemVector.size_0().toString_0()))
            l_size := l_itemVector.size_0()
            l_index := 0
            jforN75999 := true
            while ((jforN75999 ? (jforN75999 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_itemInterface := l_itemVector.get_1(l_index)
                if ((l_itemInterface != JNull)) {
                    l_node := BasicItemView().jinit_BasicItemView_2(l_itemInterface, BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(l_document)
                    l_inventoryNode.appendChild_1(l_node)
                } else {
                    this.f_logUtil.putF_3("Inventory", this, "toXmlNode")
                }
            }
            return l_inventoryNode
        } catch Any as jcaughtN75544e {
            jcaughtN75544 := JR.caught(jcaughtN75544e)
            if (JR.instanceOf(jcaughtN75544, "Exception")) {
                l_e := jcaughtN75544
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75544
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN76627e {
            jcaughtN76627 := JR.caught(jcaughtN76627e)
            if (JR.instanceOf(jcaughtN76627, "Exception")) {
                l_e := jcaughtN76627
            l_error := "Failed to view Inventory"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN76627
            }
        }
    }
}


