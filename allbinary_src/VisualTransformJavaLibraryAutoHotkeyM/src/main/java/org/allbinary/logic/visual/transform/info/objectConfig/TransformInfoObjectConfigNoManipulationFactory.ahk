; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigNoManipulationFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectConfigNoManipulationFactory")
            return
        TransformInfoObjectConfigNoManipulationFactory.f_instance := TransformInfoObjectConfigNoManipulationFactory().jinit_TransformInfoObjectConfigNoManipulationFactory_0()
    }

    initFields_TransformInfoObjectConfigNoManipulationFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformInfoObjectConfigNoManipulationFactory.f_instance
    }
    jinit_TransformInfoObjectConfigNoManipulationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfigNoManipulationFactory()
        return this
    }
    getInstance_2(l_transformInfoInterface, l_objectConfigFileAbPath) {
        try {
            l_transformInfoObjectConfigData := TransformInfoObjectConfigData.getInstance_0()
            l_data := CryptFileReader().jinit_CryptFileReader_2(l_transformInfoObjectConfigData.f_UNCRYPTED_EXTENSION, l_transformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_objectConfigFileAbPath)
            return TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, DomDocumentHelper.create_1(l_data))
        } catch Any as jcaughtN69960e {
            jcaughtN69960 := JR.caught(jcaughtN69960e)
            if (JR.instanceOf(jcaughtN69960, "Exception")) {
                l_e := jcaughtN69960
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Could Not Load Object Config", this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69960
            }
        }
    }
}


