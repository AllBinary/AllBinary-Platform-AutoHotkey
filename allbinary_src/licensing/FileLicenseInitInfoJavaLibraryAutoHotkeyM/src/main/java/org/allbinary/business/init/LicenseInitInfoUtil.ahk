; Generated Code Do Not Modify
; package org.allbinary.business.init

class LicenseInitInfoUtil extends JObject {
    f_logUtil := JNull
    f_stringUtil := JNull
    f_INITFILENAME := JNull
    f_ABOUT := JNull
    f_PRIVACY_POLICY := JNull
    f_filePath := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseInitInfoUtil")
            return
        LicenseInitInfoUtil.f_instance := LicenseInitInfoUtil().jinit_LicenseInitInfoUtil_0()
    }

    initFields_LicenseInitInfoUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_INITFILENAME := "licenseinitdata.dat"
        this.f_ABOUT := "about"
        this.f_PRIVACY_POLICY := "privacy_policy"
        this.f_filePath := this.f_stringUtil.f_EMPTY_STRING
    }

    jinit_LicenseInitInfoUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseInitInfoUtil()
        return this
    }
    static getInstance_0() {
        return LicenseInitInfoUtil.f_instance
    }
    setFilePath_1(l_filePath) {
        this.f_filePath := l_filePath
    }
    write_1(l_initData) {
        if ((JR.eq(this.f_filePath, this.f_stringUtil.f_EMPTY_STRING))) {
            this.f_filePath := (URLGLOBALS.getMainPath_0() . PATH_GLOBALS.getInstance_0().f_INIT_PATH)
        }
        try {
            l_tsUtil := TsUtil.getInstance_0()
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstance_2(this.f_filePath, this.f_INITFILENAME)
            l_licenseIdCrypted := l_tsUtil.getByteArray_1(WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(l_initData.getLicenseId_0()))
            l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_licenseIdCrypted))
            l_numberOfLicenseServers := l_initData.getNumberOfServers_0()
            l_dataOutputStream.writeInt_1(l_numberOfLicenseServers)
            l_licenseServerCrypted := JNull
            l_index := 0
            jforN71534 := true
            while ((jforN71534 ? (jforN71534 := false, true) : (l_index++, true)) && ((l_index < l_numberOfLicenseServers))) {
                l_licenseServerCrypted := l_tsUtil.getByteArray_1(WeakCrypt().jinit_WeakCrypt_1(3).encrypt_1(l_initData.getServer_1(l_index)))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_licenseServerCrypted))
            }
        } catch Any as jcaughtN71138e {
            jcaughtN71138 := JR.caught(jcaughtN71138e)
            if (JR.instanceOf(jcaughtN71138, "Exception")) {
                l_e := jcaughtN71138
            this.f_logUtil.put_4(("Command Failed: " . this.f_INITFILENAME), this, "write", l_e)
            FileStreamFactory.getInstance_0().delete_2(this.f_filePath, this.f_INITFILENAME)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71138
            }
        }
    }
    read_0() {
        return this.readAgain_1(0)
    }
    readAgain_1(l_initializeCounter) {
        l_METHOD_NAME := "readAgain"
        if ((JR.eq(this.f_filePath, this.f_stringUtil.f_EMPTY_STRING))) {
            this.f_filePath := (URLGLOBALS.getMainPath_0() . PATH_GLOBALS.getInstance_0().f_INIT_PATH)
        }
        try {
            this.f_logUtil.putF_3(("LicenseInitInfo File: " . this.f_INITFILENAME), this, l_METHOD_NAME)
            l_fileStreamFactory := FileStreamFactory.getInstance_0()
            l_iFile := l_fileStreamFactory.getFileInputStreamInstance_2(this.f_filePath, this.f_INITFILENAME)
            if ((l_iFile != JNull)) {
                l_iData := AbDataInputStream().jinit_AbDataInputStream_1(l_iFile)
                l_initInfo := LicenseInitInfo().jinit_LicenseInitInfo_0()
                l_decodedByteArray := DatabaseEncoder.decode_1(l_iData.readUTF_0())
                l_licenseIdDecoded := JString.newString_1(l_decodedByteArray)
                l_initInfo.setLicenseId_1(WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(l_licenseIdDecoded))
                l_numberOfLicenseServers := l_iData.readInt_0()
                l_NEXT_FILE := StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_NEXT).append_1(" License Server From File: ").toString_0()
                l_licenseServerDecoded := JNull
                l_index := 0
                jforN72919 := true
                while ((jforN72919 ? (jforN72919 := false, true) : (l_index++, true)) && ((l_index < l_numberOfLicenseServers))) {
                    l_decodedByteArray := DatabaseEncoder.decode_1(l_iData.readUTF_0())
                    l_licenseServerDecoded := JString.newString_1(l_decodedByteArray)
                    l_initInfo.setServer_2(WeakCrypt().jinit_WeakCrypt_1(3).decrypt_1(l_licenseServerDecoded), l_index)
                    this.f_logUtil.putF_3((l_NEXT_FILE . l_initInfo.getServer_1(l_index)), this, l_METHOD_NAME)
                }
                return l_initInfo
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Could Not Load License InitInfo: " . this.f_INITFILENAME)))
            }
        } catch Any as jcaughtN72197e {
            jcaughtN72197 := JR.caught(jcaughtN72197e)
            if (JR.instanceOf(jcaughtN72197, "Exception")) {
                l_e := jcaughtN72197
            try {
                this.f_logUtil.put_4(("Command Failed: " . this.f_INITFILENAME), this, l_METHOD_NAME, l_e)
            } catch Any as jcaughtN73262e {
                jcaughtN73262 := JR.caught(jcaughtN73262e)
                if (JR.instanceOf(jcaughtN73262, "Exception")) {
                    l_e2 := jcaughtN73262
                this.f_logUtil.put_4(("LicenseInitInfo Read Retry: " . this.f_INITFILENAME), this, "readAgain()", l_e2)
                } else {
                    throw jcaughtN73262
                }
            }
            throw JR.throwable(Exception().jinit_Exception_1(("LicenseInitInfo Read Error: " . this.f_INITFILENAME)))
            } else {
                throw jcaughtN72197
            }
        }
    }
    getFilePath_0() {
        return this.f_filePath
    }
}


