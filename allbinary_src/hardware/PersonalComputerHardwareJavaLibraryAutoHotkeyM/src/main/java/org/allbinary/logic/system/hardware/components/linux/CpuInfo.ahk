; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class CpuInfo extends JObject {
    f_name := JNull
    static f_PROCESSOR := JNull
    static f_VENDORID := JNull
    static f_CPUFAMILY := JNull
    static f_MODEL := JNull
    static f_MODELNAME := JNull
    static f_STEPPING := JNull
    static f_CPUMHZ := JNull
    static f_CACHESIZE := JNull
    static f_FDIVBUG := JNull
    static f_HLTBUG := JNull
    static f_F00FBUG := JNull
    static f_COMABUG := JNull
    static f_FPU := JNull
    static f_FPUEXCEPTION := JNull
    static f_CPUIDLEVEL := JNull
    static f_WP := JNull
    static f_FLAGS := JNull
    static f_BOGOMIPS := JNull

    static __New() {
        if (this.Prototype.__Class != "CpuInfo")
            return
        CpuInfo.f_PROCESSOR := CpuInfo().jinit_CpuInfo_1("processor")
        CpuInfo.f_VENDORID := CpuInfo().jinit_CpuInfo_1("vendor_id")
        CpuInfo.f_CPUFAMILY := CpuInfo().jinit_CpuInfo_1("cpu family")
        CpuInfo.f_MODEL := CpuInfo().jinit_CpuInfo_1("model")
        CpuInfo.f_MODELNAME := CpuInfo().jinit_CpuInfo_1("model name")
        CpuInfo.f_STEPPING := CpuInfo().jinit_CpuInfo_1("stepping")
        CpuInfo.f_CPUMHZ := CpuInfo().jinit_CpuInfo_1("cpu MHz")
        CpuInfo.f_CACHESIZE := CpuInfo().jinit_CpuInfo_1("cache size")
        CpuInfo.f_FDIVBUG := CpuInfo().jinit_CpuInfo_1("fdiv_bug")
        CpuInfo.f_HLTBUG := CpuInfo().jinit_CpuInfo_1("hlt_bug")
        CpuInfo.f_F00FBUG := CpuInfo().jinit_CpuInfo_1("f00f_bug")
        CpuInfo.f_COMABUG := CpuInfo().jinit_CpuInfo_1("coma_bug")
        CpuInfo.f_FPU := CpuInfo().jinit_CpuInfo_1("fpu")
        CpuInfo.f_FPUEXCEPTION := CpuInfo().jinit_CpuInfo_1("fpu_exception")
        CpuInfo.f_CPUIDLEVEL := CpuInfo().jinit_CpuInfo_1("cache size")
        CpuInfo.f_WP := CpuInfo().jinit_CpuInfo_1("yes")
        CpuInfo.f_FLAGS := CpuInfo().jinit_CpuInfo_1("flags")
        CpuInfo.f_BOGOMIPS := CpuInfo().jinit_CpuInfo_1("bogomips")
    }

    initFields_CpuInfo() {
    }
    jinit_CpuInfo_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_CpuInfo()
        this.f_name := l_name
        return this
    }
    toString_0() {
        return this.f_name
    }
}


