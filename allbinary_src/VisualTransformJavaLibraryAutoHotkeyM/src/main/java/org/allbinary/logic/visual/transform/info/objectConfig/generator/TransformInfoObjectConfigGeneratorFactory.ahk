; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig.generator

class TransformInfoObjectConfigGeneratorFactory extends JObject {
    static jinterfaces := " TransformInfoObjectConfigGeneratorFactoryInterface "
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectConfigGeneratorFactory")
            return
        TransformInfoObjectConfigGeneratorFactory.f_instance := TransformInfoObjectConfigGeneratorFactory().jinit_TransformInfoObjectConfigGeneratorFactory_0()
    }

    initFields_TransformInfoObjectConfigGeneratorFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformInfoObjectConfigGeneratorFactory.f_instance
    }
    jinit_TransformInfoObjectConfigGeneratorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfigGeneratorFactory()
        return this
    }
    getInstance_1(l_transformInfoInterface) {
        l_type := l_transformInfoInterface.getObjectConfigInterface_0().getOutputTypeName_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(("Generating Instance for type: " . l_type), this, l_commonStrings.f_GET_INSTANCE)
        }
        if ((((l_type == JNull) || (l_type.compareTo_1(InputOutputTypeData.getInstance_0().f_RESPONSE) == 0)) || l_transformInfoInterface.isChild_0())) {
            return BasicGenerator().jinit_BasicGenerator_0()
        } else if ((l_type.compareTo_1(InputOutputTypeData.getInstance_0().f_FILE) == 0)) {
            return StoreFileGenerator().jinit_StoreFileGenerator_1(l_transformInfoInterface)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Such TransformInfoObjectConfigGenerator Type"))
        }
    }
}


