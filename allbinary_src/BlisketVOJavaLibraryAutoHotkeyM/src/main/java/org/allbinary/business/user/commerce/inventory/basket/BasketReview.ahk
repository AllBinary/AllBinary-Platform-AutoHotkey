; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.basket

class BasketReview extends JObject {
    f_items := JNull

    initFields_BasketReview() {
        this.f_items := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_BasketReview_0() {
        this.jinit_JObject_0()
        this.initFields_BasketReview()
        return this
    }
    isValid_0() {
        return true
    }
    addItem_1(l_item) {
        this.f_items.add_1(l_item)
    }
    getItems_0() {
        return this.f_items
    }
    removeItem_1(l_id) {
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN72501 := true
        while ((jforN72501 ? (jforN72501 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            if ((l_item.getId_0().compareTo_1(l_id) == 0)) {
                this.f_items.remove_1(l_item)
            }
        }
    }
    adjustItem_2(l_id, l_num) {
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN72873 := true
        while ((jforN72873 ? (jforN72873 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            if ((l_item.getId_0().compareTo_1(l_id) == 0)) {
                l_item.setNumber_1(l_num)
            }
        }
    }
    getTotalWeight_0() {
        l_weightFloat := 0.0
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN73286 := true
        while ((jforN73286 ? (jforN73286 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            l_weightFloat := JR.f32(l_weightFloat + JR.f32(l_item.getWeight_0()).floatValue_0())
        }
        return JR.f32(l_weightFloat).toString_0()
    }
    getNumberOfItems_0() {
        return this.f_items.size_0()
    }
    getIds_0() {
        l_idSet := HashSet().jinit_HashSet_0()
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN73753 := true
        while ((jforN73753 ? (jforN73753 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            l_idSet.add_1(l_item.getId_0())
        }
        return l_idSet
    }
    getNumberOf_1(l_id) {
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN74084 := true
        while ((jforN74084 ? (jforN74084 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            if ((l_item.getId_0().compareTo_1(l_id) == 0)) {
                return l_item.getNumber_0()
            }
        }
        return 0
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(BasketData.f_BASKET)
        l_itemArray := this.f_items.toArray_0()
        l_size := l_itemArray.Length
        l_index := 0
        jforN74547 := true
        while ((jforN74547 ? (jforN74547 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_itemArray[l_index + 1]
            l_node.appendChild_1(ItemView().jinit_ItemView_2(l_item, BasicArrayListD().jinit_BasicArrayListD_0()).toXmlNode_1(l_document))
        }
        return l_node
    }
}


