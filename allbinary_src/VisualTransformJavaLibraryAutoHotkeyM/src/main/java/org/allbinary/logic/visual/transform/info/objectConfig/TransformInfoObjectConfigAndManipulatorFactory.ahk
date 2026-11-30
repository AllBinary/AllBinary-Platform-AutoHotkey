; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigAndManipulatorFactory extends TransformInfoObjectConfigAndManipulatorFactoryBase {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectConfigAndManipulatorFactory")
            return
        TransformInfoObjectConfigAndManipulatorFactory.f_instance := TransformInfoObjectConfigAndManipulatorFactory().jinit_TransformInfoObjectConfigAndManipulatorFactory_0()
    }

    initFields_TransformInfoObjectConfigAndManipulatorFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformInfoObjectConfigAndManipulatorFactory.f_instance
    }
    jinit_TransformInfoObjectConfigAndManipulatorFactory_0() {
        this.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0()
        this.initFields_TransformInfoObjectConfigAndManipulatorFactory()
        return this
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(l_abeClientInformation, l_transformInfoInterface, l_objectConfigFileAbPath) {
        try {
            l_data := CryptFileReader().jinit_CryptFileReader_2(TransformInfoObjectConfigData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance_0().f_ENCRYPTED_EXTENSION).get_1(l_objectConfigFileAbPath)
            return this.getInstance_3(l_abeClientInformation, l_transformInfoInterface, DomDocumentHelper.create_1(l_data))
        } catch Any as jcaughtN71333e {
            jcaughtN71333 := JR.caught(jcaughtN71333e)
            if (JR.instanceOf(jcaughtN71333, "Exception")) {
                l_e := jcaughtN71333
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71333
            }
        }
    }
    getInstance_2(l_abeClientInformation, l_transformInfoInterface) {
        try {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (((l_transformInfoInterface != JNull) && (!l_stringValidationUtil.isEmpty_1(l_transformInfoInterface.getStoreName_0())))) {
                return GenericStoreTransformInfoObjectConfig().jinit_GenericStoreTransformInfoObjectConfig_2(l_abeClientInformation, l_transformInfoInterface)
            } else {
                return TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(l_transformInfoInterface)
            }
        } catch Any as jcaughtN71801e {
            jcaughtN71801 := JR.caught(jcaughtN71801e)
            if (JR.instanceOf(jcaughtN71801, "Exception")) {
                l_e := jcaughtN71801
            l_error := "Failed To Get Instance: "
            if ((l_transformInfoInterface != JNull)) {
                l_error := (l_error . l_transformInfoInterface.getName_0())
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71801
            }
        }
    }
    getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(l_abeClientInformation, l_transformInfoInterface, l_document) {
        try {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (((l_transformInfoInterface != JNull) && (!l_stringValidationUtil.isEmpty_1(l_transformInfoInterface.getStoreName_0())))) {
                return GenericStoreTransformInfoObjectConfig().jinit_GenericStoreTransformInfoObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_document)
            } else {
                return TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document)
            }
        } catch Any as jcaughtN72397e {
            jcaughtN72397 := JR.caught(jcaughtN72397e)
            if (JR.instanceOf(jcaughtN72397, "Exception")) {
                l_e := jcaughtN72397
            l_error := "Failed To Get Instance: "
            if ((l_transformInfoInterface != JNull)) {
                l_error := (l_error . l_transformInfoInterface.getName_0())
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), "getInstance(document)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72397
            }
        }
    }
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "AbPath"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "TransformInfoInterface") && JR.isA(a3, "Document"))
            return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_Document(a1, a2, a3)
        return this.getInstance_3_AbeClientInformationInterface_TransformInfoInterface_AbPath(a1, a2, a3)
    }
}


