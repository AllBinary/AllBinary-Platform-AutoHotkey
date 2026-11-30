; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.android

class AndroidHardware extends JObject {
    static jinterfaces := " HardwareInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_componentInterfaceVector := JNull
    f_PROC_BUS_INPUT_DIRECTORY := JNull
    f_DEVICES := JNull
    f_MINHARDWARE := 0

    initFields_AndroidHardware() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_componentInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_PROC_BUS_INPUT_DIRECTORY := "/proc/bus/input/"
        this.f_DEVICES := (this.f_PROC_BUS_INPUT_DIRECTORY . "devices/")
        this.f_MINHARDWARE := 3
    }
    jinit_AndroidHardware_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidHardware()
        this.init_1(this.f_DEVICES)
        l_size := this.f_componentInterfaceVector.size_0()
        if ((l_size < this.f_MINHARDWARE)) {
            throw JR.throwable(Exception().jinit_Exception_1("Not Enough Data For A Valid License On Linux"))
        }
        return this
    }
    init_1(l_filePath) {
        l_lineNumberReader := NullCloseable.f_NULL_CLOSEABLE
        try {
            l_lineNumberReader := this.get_1(l_filePath)
        } catch Any as jcaughtN69944e {
            jcaughtN69944 := JR.caught(jcaughtN69944e)
            if (JR.instanceOf(jcaughtN69944, "Exception")) {
                l_e := jcaughtN69944
            this.f_logUtil.put_4(("Hardware Data: " . this.toString_0()), this, this.f_commonStrings.f_INIT, l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69944
            }
        } finally {
            if ((l_lineNumberReader != JNull)) {
                l_lineNumberReader.close_0()
            }
        }
    }
    get_1(l_filePath) {
        this.f_componentInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_pciFile := FileReader().jinit_FileReader_1(l_filePath)
        l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(l_pciFile)
        this.f_logUtil.putF_3("File Found", this, this.f_commonStrings.f_CONSTRUCTOR)
        l_nextLine := l_lineNumberReader.readLine_0()
        while ((l_nextLine != JNull)) {
            l_nextLine := l_lineNumberReader.readLine_0()
            this.f_componentInterfaceVector.add_1(UnknownHardware().jinit_UnknownHardware_1(l_nextLine))
        }
        return l_lineNumberReader
    }
    getComponent_1(l_index) {
        return this.f_componentInterfaceVector.get_1(l_index)
    }
    toString_0() {
        l_stringBuilder := StringMaker().jinit_StringMaker_0()
        l_size := this.f_componentInterfaceVector.size_0()
        l_index := 0
        jforN70881 := true
        while ((jforN70881 ? (jforN70881 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_componentInterface := this.f_componentInterfaceVector.get_1(l_index)
            l_stringBuilder.append_1(l_componentInterface.toString_0())
            l_stringBuilder.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        }
        return l_stringBuilder.toString_0()
    }
    compareTo_1(l_hardwareInterface) {
        return true
    }
    difference_1(l_hardwareInterface) {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
}


