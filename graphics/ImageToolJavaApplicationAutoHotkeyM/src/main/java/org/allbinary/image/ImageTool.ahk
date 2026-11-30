; Generated Code Do Not Modify
; package org.allbinary.image

class ImageTool extends JObject {
    f_logUtil := JNull

    initFields_ImageTool() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ImageTool_0() {
        this.jinit_JObject_0()
        this.initFields_ImageTool()
        return this
    }
    static main_1(l_args) {
        EventQueue.invokeLater_1(ImageTool_ImageTool_Anon_main_1().jinit_ImageTool_ImageTool_Anon_main_1_0())
    }
}

class ImageTool_ImageTool_Anon_main_1 extends ARunnable {

    initFields_ImageTool_ImageTool_Anon_main_1() {
    }
        jinit_ImageTool_ImageTool_Anon_main_1_0() {
            this.jinit_ARunnable_0()
            this.initFields_ImageTool_ImageTool_Anon_main_1()
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                l_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_RUN)
                ImageToolJFrame().jinit_ImageToolJFrame_0().setVisible_1(true)
            } catch Any as jcaughtN68217e {
                jcaughtN68217 := JR.caught(jcaughtN68217e)
                if (JR.instanceOf(jcaughtN68217, "Exception")) {
                    l_e := jcaughtN68217
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN68217
                }
            }
        }
}


