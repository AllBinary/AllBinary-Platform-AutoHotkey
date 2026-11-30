; Generated Code Do Not Modify
; package org.allbinary.layer

class LayerManagerLogging extends LayerManagerLoggingBase {
    f_logUtil := JNull
    f_stringBuilder := JNull
    f_APPEND := JNull
    f_APPEND_ := JNull
    f__AT_ := JNull
    f_ATTEMPT_REMOVE_ := JNull
    f_REMOVE_ := JNull
    f_REMOVE := JNull
    f_DID_NOT_REMOVE := JNull
    f_CLEAR := JNull
    static f_instance := JNull
    static f_removeFailed := false

    static __New() {
        if (this.Prototype.__Class != "LayerManagerLogging")
            return
        LayerManagerLogging.f_instance := LayerManagerLogging().jinit_LayerManagerLogging_0()
    }

    initFields_LayerManagerLogging() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringBuilder := StringMaker().jinit_StringMaker_0()
        this.f_APPEND := "append"
        this.f_APPEND_ := " append: "
        this.f__AT_ := " at: "
        this.f_ATTEMPT_REMOVE_ := " Remove Attempt: "
        this.f_REMOVE_ := " Remove: "
        this.f_REMOVE := "remove"
        this.f_DID_NOT_REMOVE := " Did not remove: "
        this.f_CLEAR := " Clear List"
    }

    jinit_LayerManagerLogging_0() {
        this.jinit_LayerManagerLoggingBase_0()
        this.initFields_LayerManagerLogging()
        return this
    }
    static getInstance_0() {
        return LayerManagerLogging.f_instance
    }
    append_1(l_layerInterface) {
        this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
        this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_APPEND_).append_1(l_layerInterface.getName_0()).toString_0(), this, this.f_APPEND)
    }
    appendAt_2(l_layerInterface, l_index) {
        this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
        this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_APPEND_).append_1(l_layerInterface.getName_0()).append_1(this.f__AT_).appendint_1(l_index).toString_0(), this, this.f_APPEND)
    }
    remove_1(l_layerInterface) {
        if ((l_layerInterface == JNull)) {
            this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
            this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_ATTEMPT_REMOVE_).append_1(StringUtil.getInstance_0().toString_1(l_layerInterface)).toString_0(), this, this.f_REMOVE)
        } else {
            this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
            this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_ATTEMPT_REMOVE_).append_1(l_layerInterface.getName_0()).toString_0(), this, this.f_REMOVE)
        }
    }
    removeResult_3(l_layerManager, l_layerInterface, l_result) {
        if ((l_layerInterface == JNull)) {
            this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
            this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_REMOVE_).append_1(StringUtil.getInstance_0().toString_1(l_layerInterface)).toString_0(), this, this.f_REMOVE)
        } else if (l_result) {
            if (LayerManagerLogging.f_removeFailed) {
                this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
                this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_REMOVE_).append_1(l_layerInterface.getName_0()).toString_0(), this, this.f_REMOVE)
            }
        } else {
            this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
            this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_DID_NOT_REMOVE).append_1(l_layerInterface.getName_0()).toString_0(), this, this.f_REMOVE)
            LayerManagerLogging.f_removeFailed := true
        }
    }
    log_1(l_layerManager) {
        this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
        l_size := l_layerManager.getSize_0()
        l_commonSeps := CommonSeps.getInstance_0()
        this.f_stringBuilder.append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(l_layerManager))).append_1(l_commonSeps.f_COLON_SEP)
        this.f_stringBuilder.appendint_1(l_size).append_1(l_commonSeps.f_COLON_SEP)
        l_allBinaryLayer := JNull
        l_index := 0
        jforN72940 := true
        while ((jforN72940 ? (jforN72940 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_allBinaryLayer := (l_layerManager.getLayerAt_1(l_index))
            this.f_stringBuilder.append_1(l_allBinaryLayer.getName_0()).append_1(l_commonSeps.f_COMMA)
        }
        this.f_logUtil.putF_3(this.f_stringBuilder.toString_0(), this, this.f_REMOVE)
    }
    clear_0() {
        this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
        this.f_logUtil.putF_3(this.f_stringBuilder.appendint_1(TsUtil.getInstance_0().hashCode_1(this)).append_1(this.f_CLEAR).toString_0(), this, this.f_CLEAR)
    }
}


