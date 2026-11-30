; Generated Code Do Not Modify
; package admin.taghelpers

class StoreFrontHelper extends TagHelper {
    f_storeFrontInterface := JNull
    f_currentLocation := JNull
    f_currentHomeLocation := JNull

    initFields_StoreFrontHelper() {
    }
    jinit_StoreFrontHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_StoreFrontHelper()
        l_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
            this.f_currentLocation := Replace().jinit_Replace_2(CommonSeps.getInstance_0().f_SPACE, "%20").all_1((this.f_storeFrontInterface.getCurrentHostName_0() . this.f_storeFrontInterface.getCurrentHostNamePath_0()))
            this.f_currentHomeLocation := Replace().jinit_Replace_2(CommonSeps.getInstance_0().f_SPACE, "%20").all_1((this.f_storeFrontInterface.getCurrentHomeHostName_0() . this.f_storeFrontInterface.getCurrentHomeHostNamePath_0()))
        } else {
            l_stringUtil := StringUtil.getInstance_0()
            this.f_storeFrontInterface := StoreFront().jinit_StoreFront_0()
            this.f_currentLocation := l_stringUtil.f_EMPTY_STRING
            this.f_currentHomeLocation := l_stringUtil.f_EMPTY_STRING
        }
        return this
    }
    getCurrentLocation_0() {
        return this.f_currentLocation
    }
    getCurrentHomeLocation_0() {
        return this.f_currentHomeLocation
    }
}


