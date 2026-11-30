; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class BasicItemView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_basicItemData := JNull
    f_itemInterface := JNull
    f_vector := JNull

    initFields_BasicItemView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }
    jinit_BasicItemView_2(l_itemInterface, l_vector) {
        this.jinit_JObject_0()
        this.initFields_BasicItemView()
        this.f_itemInterface := l_itemInterface
        this.f_vector := l_vector
        return this
    }
    toXmlNode_1(l_document) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRODUCTSEARCHLOGGING)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toXmlNode")
        }
        l_hashMap := this.f_itemInterface.toHashMap_0()
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        l_hashMap.put_2(this.f_basicItemData.f_IMAGE, l_EMPTY_STRING)
        l_stringUtil := StringUtil.getInstance_0()
        l_keySet := l_hashMap.keySet_0()
        l_node := l_document.createElement_1(this.f_basicItemData.f_ITEM)
        l_nameArray := l_keySet.toArray_0()
        l_size2 := l_nameArray.Length
        l_index := 0
        jforN70936 := true
        while ((jforN70936 ? (jforN70936 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_name := l_nameArray[l_index + 1]
            l_value := l_hashMap.get_1(l_name)
            l_value := l_stringUtil.getNonNull_1(l_value)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        l_totalNode := ModDomHelper.createNameValueNodes_3(l_document, this.f_basicItemData.f_TOTAL, this.f_itemInterface.getTotal_0().toString_0())
        l_node.appendChild_1(l_totalNode)
        l_size := this.f_vector.size_0()
        l_index := 0
        jforN71425 := true
        while ((jforN71425 ? (jforN71425 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_domNodeInterface := this.f_vector.get_1(l_index)
            l_customNode := l_domNodeInterface.toXmlNode_1(l_document)
            l_node.appendChild_1(l_customNode)
        }
        return l_node
    }
    toXmlDoc_0() {
        return JNull
    }
    view_0() {
        return JNull
    }
}


