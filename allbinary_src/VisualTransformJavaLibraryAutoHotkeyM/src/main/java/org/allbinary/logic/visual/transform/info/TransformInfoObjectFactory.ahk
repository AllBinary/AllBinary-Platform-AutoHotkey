; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoObjectFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectFactory")
            return
        TransformInfoObjectFactory.f_instance := TransformInfoObjectFactory().jinit_TransformInfoObjectFactory_0()
    }

    initFields_TransformInfoObjectFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformInfoObjectFactory.f_instance
    }
    jinit_TransformInfoObjectFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectFactory()
        return this
    }
    getInstance_2(l_abeClientInformation, l_transformInfoInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORY)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.putF_3(("Creating View: " . l_transformInfoInterface.getName_0()), this, l_commonStrings.f_GET_INSTANCE)
            }
            l_params := JR.newArray(1, JNull)
            l_classes := JR.newArray(1, JNull)
            l_classes[1] := TransformInfoInterface
            l_params[1] := l_transformInfoInterface
            l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, l_transformInfoInterface.getObjectFile_0(), l_classes, l_params)
            if ((l_anyType == JNull)) {
                if ((l_transformInfoInterface != JNull)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("`nNo Such View Name: ")
                    l_stringBuffer.append_1(l_transformInfoInterface.getName_0())
                    l_stringBuffer.append_1("`nNo Such View Object: ")
                    l_stringBuffer.append_1(l_transformInfoInterface.getObjectFile_0())
                    throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("No Such View Object since transformInfo is null"))
                }
            }
            return l_anyType
        } catch Any as jcaughtN70151e {
            jcaughtN70151 := JR.caught(jcaughtN70151e)
            if (JR.instanceOf(jcaughtN70151, "LicensingException")) {
                l_e := jcaughtN70151
            l_error := "Failed To Get Instance: "
            if ((l_transformInfoInterface != JNull)) {
                l_error := (l_error . l_transformInfoInterface.getName_0())
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_error, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70151, "Exception")) {
                l_e := jcaughtN70151
            l_error := "Failed To Get Instance: "
            if ((l_transformInfoInterface != JNull)) {
                l_error := (l_error . l_transformInfoInterface.getName_0())
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_error, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70151
            }
        }
    }
}


