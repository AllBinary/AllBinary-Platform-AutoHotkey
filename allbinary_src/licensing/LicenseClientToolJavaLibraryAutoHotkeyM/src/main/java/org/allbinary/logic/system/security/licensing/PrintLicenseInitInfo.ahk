; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class PrintLicenseInitInfo extends JObject {
    static f_PATH := "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"

    initFields_PrintLicenseInitInfo() {
    }
    jinit_PrintLicenseInitInfo_1(l_options) {
        this.jinit_JObject_0()
        this.initFields_PrintLicenseInitInfo()
        LicenseInitInfoUtil.getInstance_0().setFilePath_1((PrintLicenseInitInfo.f_PATH . PATH_GLOBALS.getInstance_0().f_INIT_PATH))
        return this
    }
    getLicenseInitInfo_0() {
        l_licenseInitInfoUtil := LicenseInitInfoUtil.getInstance_0()
        if (FileFactory.getInstance_0().isFile_1(l_licenseInitInfoUtil.getFilePath_0())) {
            return l_licenseInitInfoUtil.read_0()
        } else {
            System.f_out.println_1(("No Licence File at: " . l_licenseInitInfoUtil.getFilePath_0()))
            return LicenseInitInfo().jinit_LicenseInitInfo_0()
        }
    }
    printInitInfo_0() {
        try {
            l_licenseInitInfo := this.getLicenseInitInfo_0()
            System.f_out.println_1(("License ID: " . l_licenseInitInfo.getLicenseId_0()))
            l_list := l_licenseInitInfo.getServerList_0()
            l_size := l_list.size_0()
            l_index := 0
            jforN68517 := true
            while ((jforN68517 ? (jforN68517 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                System.f_out.println_1(("Lic Serv: " . JR.str(l_list.get_1(l_index))))
            }
        } catch Any as jcaughtN68312e {
            jcaughtN68312 := JR.caught(jcaughtN68312e)
            if (JR.instanceOf(jcaughtN68312, "Exception")) {
                l_e := jcaughtN68312
            System.f_out.print_1(("Error: " . JR.str(l_e)))
            l_e.printStackTrace_0()
            } else {
                throw jcaughtN68312
            }
        }
    }
    static main_1(l_args) {
        l_initInfo := PrintLicenseInitInfo().jinit_PrintLicenseInitInfo_1(l_args)
        l_initInfo.printInitInfo_0()
    }
}


