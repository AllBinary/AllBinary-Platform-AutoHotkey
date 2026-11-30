; Generated Code Do Not Modify
; package tags.generic

class GenericViewTag extends TransformTag {
    f_logUtil := JNull
    f_output := JNull
    f_file := JNull

    initFields_GenericViewTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericViewTag_0() {
        this.jinit_TransformTag_0()
        this.initFields_GenericViewTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    setOutput_1(l_value) {
        this.f_output := l_value
        this.getPropertiesHashMap_0().put_2(InputOutputTypeData.getInstance_0().f_NAME, this.f_output)
    }
    setFile_1(l_value) {
        this.f_file := l_value
        this.getPropertiesHashMap_0().put_2(InputOutputTypeData.getInstance_0().f_FILE, this.f_file)
    }
}


