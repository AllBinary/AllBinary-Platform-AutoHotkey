; Generated Code Do Not Modify
; package views.generic.advertisement.area

class AdvertisementAreaView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_advertisementAreaName := JNull

    initFields_AdvertisementAreaView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdvertisementAreaView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_AdvertisementAreaView()
        this.f_advertisementAreaName := this.getPropertiesHashMap_0().get_1(AdvertisementAreaData.getInstance_0().f_NAME)
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_advertisementAreasEntityInterface := AdvertisementAreasEntityFactory.getInstance_0()
            l_advertisementAreaInterface := l_advertisementAreasEntityInterface.get_2(this.getTransformInfoInterface_0().getStoreName_0(), this.f_advertisementAreaName)
            return JNull
        } catch Any as jcaughtN70474e {
            jcaughtN70474 := JR.caught(jcaughtN70474e)
            if (JR.instanceOf(jcaughtN70474, "Exception")) {
                l_e := jcaughtN70474
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70474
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
        } catch Any as jcaughtN70905e {
            jcaughtN70905 := JR.caught(jcaughtN70905e)
            if (JR.instanceOf(jcaughtN70905, "Exception")) {
                l_e := jcaughtN70905
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70905
            }
        }
    }
}


