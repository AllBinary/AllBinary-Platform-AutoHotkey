; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class TestRemoteLogUtil extends JObject {
    static f_PATH := "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"

    initFields_TestRemoteLogUtil() {
    }
    jinit_TestRemoteLogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TestRemoteLogUtil()
        Globals.getInstance_0().init_2(JR.getClass(this).getClassLoader_0(), TestRemoteLogUtil.f_PATH)
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "Test", "TestClass", Exception().jinit_Exception_1("Pretend Exception"))
        return this
    }
    static main_1(l_args) {
        TestRemoteLogUtil().jinit_TestRemoteLogUtil_0()
    }
}


