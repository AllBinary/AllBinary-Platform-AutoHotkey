; Generated Code Do Not Modify
; package views.generic.inventory

class InventoryColumnUtil extends JObject {
    f_logUtil := JNull
    f_basicItemData := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InventoryColumnUtil")
            return
        InventoryColumnUtil.f_instance := InventoryColumnUtil().jinit_InventoryColumnUtil_0()
    }

    initFields_InventoryColumnUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
    }

    jinit_InventoryColumnUtil_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryColumnUtil()
        return this
    }
    static getInstance_0() {
        return InventoryColumnUtil.f_instance
    }
    getColumnWhereLike_3(l_inventoryEntity, l_category, l_column) {
        this.f_logUtil.putF_3(("Start Category: " . l_category), this, "getKeywords")
        l_keywords := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vectorOfHashMaps := l_inventoryEntity.getAllRows_0()
        l_size := l_vectorOfHashMaps.size_0()
        l_index := 0
        jforN71721 := true
        while ((jforN71721 ? (jforN71721 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_hashMap := l_vectorOfHashMaps.get_1(l_index)
            l_categoryName := l_hashMap.get_1(this.f_basicItemData.f_CATEGORY)
            if (((!StringValidationUtil.getInstance_0().isEmpty_1(l_categoryName)) && l_categoryName.startsWith_1(l_category))) {
                l_keywords.add_1(l_hashMap.get_1(l_column))
            }
        }
        return l_keywords
    }
}


