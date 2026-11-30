; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig.generator

class BasicGenerator extends TransformInfoObjectConfigGenerator {
    f_logUtil := JNull

    initFields_BasicGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicGenerator_0() {
        this.jinit_TransformInfoObjectConfigGenerator_0()
        this.initFields_BasicGenerator()
        return this
    }
    process_1(l_input) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3("Processing", this, this.f_commonStrings.f_PROCESS)
        }
        return l_input
    }
}


