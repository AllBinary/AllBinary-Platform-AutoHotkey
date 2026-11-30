; Generated Code Do Not Modify
; package org.allbinary.business.init

class InstallerInfo extends JObject {
    f_logUtil := JNull
    static f_instance := JNull
    static f_INITFILENAME := "installerdata.dat"
    static f_PACKAGE := JNull
    static f_userName := JNull
    static f_password := JNull
    static f_hasRead := false

    static __New() {
        if (this.Prototype.__Class != "InstallerInfo")
            return
        InstallerInfo.f_instance := InstallerInfo().jinit_InstallerInfo_0()
        InstallerInfo.f_PACKAGE := PATH_GLOBALS.getInstance_0().f_INIT_PATH
        InstallerInfo.f_userName := StringUtil.getInstance_0().f_EMPTY_STRING
        InstallerInfo.f_password := StringUtil.getInstance_0().f_EMPTY_STRING
    }

    initFields_InstallerInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InstallerInfo_0() {
        this.jinit_JObject_0()
        this.initFields_InstallerInfo()
        return this
    }
    write_0() {
        l_FILEABPATH := AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . InstallerInfo.f_PACKAGE), InstallerInfo.f_INITFILENAME)
        try {
            l_newFile := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
            l_newFile.createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_newFile)
            l_cryptedUserName := WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(this.getUserName_0()).getBytes_0()
            l_cryptedPassword := WeakCrypt().jinit_WeakCrypt_1(2).encrypt_1(this.getPassword_0()).getBytes_0()
            l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedUserName))
            l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedPassword))
            InstallerInfo.f_hasRead := false
        } catch Any as jcaughtN72784e {
            jcaughtN72784 := JR.caught(jcaughtN72784e)
            if (JR.instanceOf(jcaughtN72784, "Exception")) {
                l_e := jcaughtN72784
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                this.f_logUtil.putF_3("Failed", this, "write")
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72784
            }
        }
    }
    read_0() {
        l_FILEABPATH := AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . InstallerInfo.f_PACKAGE), InstallerInfo.f_INITFILENAME)
        try {
            l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
            if (l_file.isFile_0()) {
                l_iFile := AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file)
                l_iData := AbDataInputStream().jinit_AbDataInputStream_1(l_iFile)
                l_decryptedUserName := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                l_decryptedPassword := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                this.setUserName_1(WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(l_decryptedUserName))
                this.setPassword_1(WeakCrypt().jinit_WeakCrypt_1(2).decrypt_1(l_decryptedPassword))
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    this.f_logUtil.putF_3(("Not a File - Failed Loading: " . l_FILEABPATH.toString_0()), this, "read")
                }
            }
        } catch Any as jcaughtN73492e {
            jcaughtN73492 := JR.caught(jcaughtN73492e)
            if (JR.instanceOf(jcaughtN73492, "Exception")) {
                l_e := jcaughtN73492
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                this.f_logUtil.putF_3("Failed", this, "read")
            }
            } else {
                throw jcaughtN73492
            }
        }
    }
    static setHasRead_1(l_value) {
        InstallerInfo.f_hasRead := l_value
    }
    setUserName_1(l_userName) {
        InstallerInfo.f_userName := l_userName
    }
    setPassword_1(l_password) {
        InstallerInfo.f_password := l_password
    }
    updateIfNeeded_0() {
        if ((!InstallerInfo.f_hasRead)) {
            InstallerInfo.f_hasRead := true
            this.read_0()
            if (((InstallerInfo.f_userName == JNull) || (InstallerInfo.f_password == JNull))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    this.f_logUtil.putF_3("Failed", this, "updateIfNeeded")
                }
            }
        }
    }
    getUserName_0() {
        this.updateIfNeeded_0()
        return InstallerInfo.f_userName
    }
    getPassword_0() {
        this.updateIfNeeded_0()
        return InstallerInfo.f_password
    }
    isValid_2(l_userName, l_password) {
        this.updateIfNeeded_0()
        if (((((InstallerInfo.f_userName != JNull) && (InstallerInfo.f_userName.compareTo_1(l_userName) == 0)) && (InstallerInfo.f_password != JNull)) && (InstallerInfo.f_password.compareTo_1(l_password) == 0))) {
            return true
        }
        return false
    }
}


