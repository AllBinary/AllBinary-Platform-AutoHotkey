; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseClientAndServerTest extends JObject {
    f_logUtil := JNull
    f_vector := JNull

    initFields_LicenseClientAndServerTest() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_LicenseClientAndServerTest_1(l_options) {
        this.jinit_JObject_0()
        this.initFields_LicenseClientAndServerTest()
        LicenseInitInfoUtil.getInstance_0().setFilePath_1((PrintLicenseInitInfo.f_PATH . PATH_GLOBALS.getInstance_0().f_INIT_PATH))
        l_index := 1
        jforN69586 := true
        while ((jforN69586 ? (jforN69586 := false, true) : (l_index++, true)) && ((l_index < l_options.Length))) {
            this.f_vector.add_1(l_options[l_index + 1])
        }
        if ((l_options.Length < 2)) {
            l_file := JFile().jinit_JFile_1((PrintLicenseInitInfo.f_PATH . "testlicenseservers.txt"))
            l_reader := FileReader().jinit_FileReader_1(l_file)
            l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(l_reader)
            while (l_lineNumberReader.ready_0()) {
                this.f_vector.add_1(l_lineNumberReader.readLine_0())
            }
        }
        return this
    }
    test_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        try {
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            l_TESTING := "Testing with new licence:<br/>"
            l_PROCESSING := "Processing: <br/>"
            l_END := "<br/>End<br/>"
            l_RESULT := "Test Result: "
            l_size := this.f_vector.size_0()
            l_index := 0
            jforN70336 := true
            while ((jforN70336 ? (jforN70336 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_stringBuffer.append_1(l_TESTING)
                l_serverName := this.f_vector.get_1(l_index)
                try {
                    l_licenseInitInfo := LicenseInitInfo().jinit_LicenseInitInfo_0()
                    l_licenseInitInfo.addServer_1(l_serverName)
                    LicenseInitInfoUtil.getInstance_0().write_1(l_licenseInitInfo)
                    l_abeClientInformation := AbeClientInformationInterfaceFactory.getInstance_0()
                    l_xmlRpcAbeLicenseClient := XmlRpcAbeLicenseRetrievalClient().jinit_XmlRpcAbeLicenseRetrievalClient_1(l_abeClientInformation)
                    l_abeLicenseInterface := l_xmlRpcAbeLicenseClient.get_1(JNull)
                    if ((l_abeLicenseInterface != JNull)) {
                        l_stringBuffer.append_1(l_PROCESSING)
                        l_stringBuffer.append_1(l_abeLicenseInterface.toString_0())
                    }
                    l_stringBuffer.append_1(l_END)
                    this.f_logUtil.putF_3((l_RESULT . l_stringBuffer.toString_0()), this, "test")
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                } catch Any as jcaughtN70444e {
                    jcaughtN70444 := JR.caught(jcaughtN70444e)
                    if (JR.instanceOf(jcaughtN70444, "Exception")) {
                        l_e := jcaughtN70444
                    l_list.add_1(l_serverName)
                    this.f_logUtil.put_4(("Test Error: " . l_stringBuffer.toString_0()), this, "test", l_e)
                    } else {
                        throw jcaughtN70444
                    }
                }
            }
            this.f_logUtil.putF_3(((("Total Servers Failed: " . JR.str(l_list.size_0())) . " Failed Servers: ") . l_list.toString_0()), this, "test")
        } catch Any as jcaughtN70088e {
            jcaughtN70088 := JR.caught(jcaughtN70088e)
            if (JR.instanceOf(jcaughtN70088, "Exception")) {
                l_e := jcaughtN70088
            this.f_logUtil.put_4(("Test Error: " . l_stringBuffer.toString_0()), this, "test", l_e)
            } else {
                throw jcaughtN70088
            }
        }
    }
    static main_1(l_args) {
        try {
            l_licensingTest := LicenseClientAndServerTest().jinit_LicenseClientAndServerTest_1(l_args)
            l_licensingTest.test_0()
        } catch Any as jcaughtN71367e {
            jcaughtN71367 := JR.caught(jcaughtN71367e)
            if (JR.instanceOf(jcaughtN71367, "Exception")) {
                l_e := jcaughtN71367
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.put_4(CommonStrings.getInstance_0().f_EXCEPTION, "main()", "main()", l_e)
            } else {
                throw jcaughtN71367
            }
        }
    }
}


