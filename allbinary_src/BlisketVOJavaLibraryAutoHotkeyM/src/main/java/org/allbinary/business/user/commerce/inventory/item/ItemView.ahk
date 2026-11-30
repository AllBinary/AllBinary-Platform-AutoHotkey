; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class ItemView extends JObject {
    f_itemInterface := JNull
    f_vector := JNull

    initFields_ItemView() {
    }
    jinit_ItemView_2(l_itemInterface, l_vector) {
        this.jinit_JObject_0()
        this.initFields_ItemView()
        this.f_itemInterface := l_itemInterface
        this.f_vector := l_vector
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.f_itemInterface.toHashMap_0()
        l_keySet := l_hashMap.keySet_0()
        l_node := l_document.createElement_1(ItemData.f_ITEM)
        l_basicItemView := BasicItemView().jinit_BasicItemView_2(this.f_itemInterface, this.f_vector)
        l_node.appendChild_1(l_basicItemView.toXmlNode_1(l_document))
        l_stringUtil := StringUtil.getInstance_0()
        l_nameArray := l_keySet.toArray_0()
        l_size := l_nameArray.Length
        l_index := 0
        jforN69591 := true
        while ((jforN69591 ? (jforN69591 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_name := l_nameArray[l_index + 1]
            l_value := l_hashMap.get_1(l_name)
            l_value := l_stringUtil.getNonNull_1(l_value)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        l_shippingAddressNode := l_document.createElement_1(StreetAddressData.f_NAME)
        l_shippingAddressNode.appendChild_1(this.f_itemInterface.getShippingAddress_0().toXmlNode_1(l_document))
        return l_node
    }
}


