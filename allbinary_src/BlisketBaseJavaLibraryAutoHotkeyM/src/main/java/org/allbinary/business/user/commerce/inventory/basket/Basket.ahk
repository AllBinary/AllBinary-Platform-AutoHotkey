; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.basket

class Basket extends JObject {
    static jinterfaces := " BasketInterface Serializable "
    f_items := JNull

    initFields_Basket() {
        this.f_items := StdUtil.getInstance_0().createHashMap_0()
    }
    jinit_Basket_0() {
        this.jinit_JObject_0()
        this.initFields_Basket()
        return this
    }
    addItem_2(l_id, l_num) {
        if (this.f_items.containsKey_1(l_id)) {
            l_oldNumStr := JString.newString_1(this.f_items.get_1(l_id))
            l_oldNumInt := JInteger.valueOf_1(l_oldNumStr)
            l_numInt := JInteger.valueOf_1(l_num)
            l_newNumInt := JR.i32(l_oldNumInt.intValue_0() + l_numInt.intValue_0())
            this.f_items.put_2(l_id, l_newNumInt.toString_0())
        } else {
            this.f_items.put_2(l_id, l_num)
        }
    }
    removeItem_1(l_id) {
        this.f_items.remove_1(l_id)
    }
    adjustItem_2(l_id, l_num) {
        if ((JInteger.valueOf_1(l_num).intValue_0() > 0)) {
            this.f_items.put_2(l_id, l_num)
        } else {
            this.f_items.remove_1(l_id)
        }
    }
    getTotalWeight_0() {
        l_itemsAndNumberInBasket := this.getItems_0()
        l_totalWeight := Money().jinit_Money_0()
        if ((l_itemsAndNumberInBasket.size_0() > 0)) {
            l_items := l_itemsAndNumberInBasket.keySet_0()
            l_product := JNull
            l_weightFloat := JNull
            l_itemArray := l_items.toArray_0()
            l_size := l_itemArray.Length
            l_index := 0
            jforN73215 := true
            while ((jforN73215 ? (jforN73215 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_product := JString.newString_1(l_itemArray[l_index + 1])
                l_weightFloat := JR.f32(InventoryEntity().jinit_InventoryEntity_0().getWeight_1(l_product))
                l_weightFloat := JR.f32(JR.f32(this.getNumberOf_1(l_product).floatValue_0() * l_weightFloat.floatValue_0()))
                l_totalWeight.add_1(l_weightFloat.toString_0())
            }
        }
        return l_totalWeight.toString_0()
    }
    getNumberOfItems_0() {
        return this.f_items.size_0()
    }
    getIds_0() {
        l_set := this.f_items.keySet_0()
        return l_set
    }
    getItems_0() {
        return this.f_items
    }
    getNumberOf_1(l_product) {
        l_numStr := this.f_items.get_1(l_product)
        return JInteger.valueOf_1(l_numStr)
    }
    getSubTotal_0() {
        l_itemsAndNumberInBasket := this.getItems_0()
        l_subTotal := Money().jinit_Money_0()
        if ((l_itemsAndNumberInBasket.size_0() > 0)) {
            l_items := l_itemsAndNumberInBasket.keySet_0()
            l_inventoryEntityFactory := InventoryEntityFactory.getInstance_0()
            l_inventoryEntity := l_inventoryEntityFactory.getInventoryEntityInstance_0()
            l_itemArray := l_items.toArray_0()
            l_size := l_itemArray.Length
            l_index := 0
            jforN74296 := true
            while ((jforN74296 ? (jforN74296 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_product := JString.newString_1(l_itemArray[l_index + 1])
                l_itemInterface := l_inventoryEntity.getItem_1(l_product)
                l_productTotal := l_itemInterface.getPrice_0()
                l_productTotal.multiply_1(this.getNumberOf_1(l_product).intValue_0())
                l_subTotal.add_1(l_productTotal.toString_0())
            }
        }
        return l_subTotal
    }
}


