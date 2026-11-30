; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class DbWorkFlowFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DbWorkFlowFactory")
            return
        DbWorkFlowFactory.f_instance := DbWorkFlowFactory().jinit_DbWorkFlowFactory_0()
    }

    initFields_DbWorkFlowFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return DbWorkFlowFactory.f_instance
    }
    jinit_DbWorkFlowFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DbWorkFlowFactory()
        return this
    }
    getInstance_2(l_abeClientInformation, l_hashMap) {
        try {
            l_className := l_hashMap.get_1(DynamicObjectData.f_NAME)
            l_params := JR.newArray(1, JNull)
            l_classes := JR.newArray(1, JNull)
            l_classes[1] := JR.getClass(l_hashMap)
            l_params[1] := l_hashMap
            l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
            return WorkFlowWrapper().jinit_WorkFlowWrapper_1(l_anyType)
        } catch Any as jcaughtN69675e {
            jcaughtN69675 := JR.caught(jcaughtN69675e)
            if (JR.instanceOf(jcaughtN69675, "LicensingException")) {
                l_e := jcaughtN69675
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInstance(HashMap)", l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69675, "Exception")) {
                l_e := jcaughtN69675
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInstance(HashMap)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69675
            }
        }
    }
}


