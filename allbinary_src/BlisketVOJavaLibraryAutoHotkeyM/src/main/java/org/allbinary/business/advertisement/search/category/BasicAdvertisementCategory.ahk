; Generated Code Do Not Modify
; package org.allbinary.business.advertisement.search.category

class BasicAdvertisementCategory extends JObject {
    static jinterfaces := " AdvertisementCategoryInterface "
    f_categoryId := JNull

    initFields_BasicAdvertisementCategory() {
    }
    jinit_BasicAdvertisementCategory_1(l_categoryId) {
        this.jinit_JObject_0()
        this.initFields_BasicAdvertisementCategory()
        this.f_categoryId := l_categoryId
        return this
    }
    toString_0() {
        return this.f_categoryId
    }
}


