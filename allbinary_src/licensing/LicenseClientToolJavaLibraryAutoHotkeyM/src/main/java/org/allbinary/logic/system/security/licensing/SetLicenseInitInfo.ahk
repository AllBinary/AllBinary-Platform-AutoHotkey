; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class SetLicenseInitInfo extends JObject {
    f_vector := JNull
    static f_stdinput := JNull

    static __New() {
        if (this.Prototype.__Class != "SetLicenseInitInfo")
            return
        SetLicenseInitInfo.f_stdinput := BufferedReader().jinit_BufferedReader_1(InputStreamReader().jinit_InputStreamReader_1(System.f_in))
    }

    initFields_SetLicenseInitInfo() {
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_SetLicenseInitInfo_1(l_options) {
        this.jinit_JObject_0()
        this.initFields_SetLicenseInitInfo()
        LicenseInitInfoUtil.getInstance_0().setFilePath_1((PrintLicenseInitInfo.f_PATH . PATH_GLOBALS.getInstance_0().f_INIT_PATH))
        l_index := 1
        jforN68808 := true
        while ((jforN68808 ? (jforN68808 := false, true) : (l_index++, true)) && ((l_index < l_options.Length))) {
            this.f_vector.add_1(l_options[l_index + 1])
        }
        return this
    }
    getLicenseInitInfo_0() {
        l_licenseInitInfoUtil := LicenseInitInfoUtil.getInstance_0()
        if (FileFactory.getInstance_0().isFile_1(l_licenseInitInfoUtil.f_INITFILENAME)) {
            return l_licenseInitInfoUtil.read_0()
        } else {
            return LicenseInitInfo().jinit_LicenseInitInfo_0()
        }
    }
    createNewLicenseInitInfo_1(l_licenceServerVector) {
        try {
            if ((l_licenceServerVector == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("null BasicArrayList Passed - Just Make Empty if you want"))
            }
            l_licenseInitInfo := this.getLicenseInitInfo_0()
            System.f_out.println_1("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            l_licenseInitInfo.clearServers_0()
            l_file := JFile().jinit_JFile_1((PrintLicenseInitInfo.f_PATH . "licenseservers.txt"))
            l_reader := FileReader().jinit_FileReader_1(l_file)
            l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(l_reader)
            while (l_lineNumberReader.ready_0()) {
                l_licenseInitInfo.addServer_1(l_lineNumberReader.readLine_0())
            }
            LicenseInitInfoUtil.getInstance_0().write_1(l_licenseInitInfo)
            LicenseInitInfoUtil.getInstance_0().read_0()
        } catch Any as jcaughtN69177e {
            jcaughtN69177 := JR.caught(jcaughtN69177e)
            if (JR.instanceOf(jcaughtN69177, "Exception")) {
                l_e := jcaughtN69177
            System.f_out.print_1(("Error: " . JR.str(l_e)))
            l_e.printStackTrace_0()
            } else {
                throw jcaughtN69177
            }
        }
    }
    static main_1(l_args) {
        l_initInfo := SetLicenseInitInfo().jinit_SetLicenseInitInfo_1(l_args)
        l_initInfo.createNewLicenseInitInfo_1(BasicArrayListD().jinit_BasicArrayListD_0())
    }
}


