; Generated Code Do Not Modify
; package org.allbinary.logic.java.help

class JavaHelpUtil extends JObject {
    f_logUtil := JNull
    f_point := JNull
    f_dimension := JNull
    f_contextSensitiveHelpActionEvent := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "JavaHelpUtil")
            return
        JavaHelpUtil.f_instance := JavaHelpUtil().jinit_JavaHelpUtil_0()
    }

    initFields_JavaHelpUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_point := Point().jinit_Point_2(0, 0)
        this.f_dimension := Dimension().jinit_Dimension_2(640, 480)
        this.f_contextSensitiveHelpActionEvent := ActionEvent().jinit_ActionEvent_3(JLabel().jinit_JLabel_0(), ActionEvent.f_ACTION_FIRST, JNull)
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return JavaHelpUtil.f_instance
    }
    jinit_JavaHelpUtil_0() {
        this.jinit_JObject_0()
        this.initFields_JavaHelpUtil()
        return this
    }
    getHelpSet_1_String(l_filePath) {
        try {
            l_helpSetURI := JFile().jinit_JFile_1(l_filePath).toURI_0()
            l_helpSetURL := l_helpSetURI.toURL_0()
            return this.getHelpSet_1(l_helpSetURL)
        } catch Any as jcaughtN69041e {
            jcaughtN69041 := JR.caught(jcaughtN69041e)
            if (JR.instanceOf(jcaughtN69041, "Exception")) {
                l_e := jcaughtN69041
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, JavaHelpUtil.getInstance_0(), "set", l_e)
            return JNull
            } else {
                throw jcaughtN69041
            }
        }
    }
    getHelpSet_1_URL(l_url) {
        try {
            return HelpSet().jinit_HelpSet_2(JNull, l_url)
        } catch Any as jcaughtN69333e {
            jcaughtN69333 := JR.caught(jcaughtN69333e)
            if (JR.instanceOf(jcaughtN69333, "Exception")) {
                l_e := jcaughtN69333
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, JavaHelpUtil.getInstance_0(), "set", l_e)
            return JNull
            } else {
                throw jcaughtN69333
            }
        }
    }
    show_1(l_helpSet) {
        try {
            l_helpBroker := l_helpSet.createHelpBroker_0()
            l_helpBroker.setLocation_1(this.f_point)
            l_helpBroker.setSize_1(this.f_dimension)
            CSH_DisplayHelpFromSource().jinit_CSH_DisplayHelpFromSource_1(l_helpBroker).actionPerformed_1(this.f_contextSensitiveHelpActionEvent)
            this.f_logUtil.putF_3("CSH Action", JavaHelpUtil.getInstance_0(), "show")
        } catch Any as jcaughtN69528e {
            jcaughtN69528 := JR.caught(jcaughtN69528e)
            if (JR.instanceOf(jcaughtN69528, "Exception")) {
                l_e := jcaughtN69528
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, JavaHelpUtil.getInstance_0(), "show", l_e)
            } else {
                throw jcaughtN69528
            }
        }
    }
    static main_1(l_args) {
        try {
            l_javaHelpUtil := JavaHelpUtil.getInstance_0()
            l_javaHelpUtil.show_1(l_javaHelpUtil.getHelpSet_1("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
        } catch Any as jcaughtN69883e {
            jcaughtN69883 := JR.caught(jcaughtN69883e)
            if (JR.instanceOf(jcaughtN69883, "Exception")) {
                l_e := jcaughtN69883
            } else {
                throw jcaughtN69883
            }
        }
    }
    getHelpSet_1(a1) {
        if (JR.isStr(a1))
            return this.getHelpSet_1_String(a1)
        if (JR.isA(a1, "URL"))
            return this.getHelpSet_1_URL(a1)
        return this.getHelpSet_1_String(a1)
    }
}


