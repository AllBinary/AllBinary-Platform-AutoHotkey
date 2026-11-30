; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class Advertisements extends JObject {
    f_bannerList := JNull
    f_pageList := JNull
    f_myRandomFactory := JNull

    initFields_Advertisements() {
        this.f_bannerList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_pageList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
    }

    jinit_Advertisements_0() {
        this.jinit_JObject_0()
        this.initFields_Advertisements()
        return this
    }
    addPage_1(l_advertisementProcessorInterface) {
        if ((!this.f_pageList.contains_1(l_advertisementProcessorInterface))) {
            this.f_pageList.add_1(l_advertisementProcessorInterface)
        }
    }
    startRandomPage_0() {
        l_size := this.f_pageList.size_0()
        if ((l_size > 0)) {
            l_random := this.f_myRandomFactory.getAbsoluteNextInt_1(l_size)
            l_advertisementProcessorInterface := this.f_pageList.f_objectArray[l_random + 1]
            l_advertisementProcessorInterface.start_0()
        }
    }
    processRandomPage_0() {
        if (LockedUtil.getInstance_0().isLocked_0()) {
            l_size := this.f_pageList.size_0()
            if ((l_size > 0)) {
                l_random := this.f_myRandomFactory.getAbsoluteNextInt_1(l_size)
                l_advertisementProcessorInterface := this.f_pageList.f_objectArray[l_random + 1]
                l_advertisementProcessorInterface.process_0()
            }
        }
    }
    stopAllPage_0() {
        l_index := this.f_pageList.size_0()
        while ((((--l_index) >= 0))) {
            l_advertisementProcessorInterface := this.f_pageList.f_objectArray[l_index + 1]
            l_advertisementProcessorInterface.stop_0()
        }
    }
    addBanner_1(l_advertisementProcessorInterface) {
        if ((!this.f_bannerList.contains_1(l_advertisementProcessorInterface))) {
            this.f_bannerList.add_1(l_advertisementProcessorInterface)
        }
    }
    startAll_0() {
        l_index := this.f_bannerList.size_0()
        while ((((--l_index) >= 0))) {
            l_advertisementProcessorInterface := this.f_bannerList.f_objectArray[l_index + 1]
            l_advertisementProcessorInterface.start_0()
        }
    }
    stopAllBanner_0() {
        l_index := this.f_bannerList.size_0()
        while ((((--l_index) >= 0))) {
            l_advertisementProcessorInterface := this.f_bannerList.f_objectArray[l_index + 1]
            l_advertisementProcessorInterface.stop_0()
        }
    }
    getBanner_1(l_index) {
        l_advertisementProcessorInterface := this.f_bannerList.f_objectArray[l_index + 1]
        return l_advertisementProcessorInterface
    }
    stopAll_0() {
        this.stopAllBanner_0()
        this.stopAllPage_0()
    }
}


