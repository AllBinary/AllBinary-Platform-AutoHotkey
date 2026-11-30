; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class DbInitInfo extends DbConnectionInfo {
    f_commonStrings := JNull
    f_directory := JNull
    f_httpData := JNull
    f_GET_URL := JNull
    f_PACKAGE := JNull
    f_initFileName := JNull
    f_hasRead := false

    initFields_DbInitInfo() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_directory := Directory.getInstance_0()
        this.f_httpData := HttpData.getInstance_0()
        this.f_GET_URL := "getUrl"
        this.f_PACKAGE := FREEBLISKET_PATH_GLOBALS.getInstance_0().f_DBINITPATH
        this.f_hasRead := false
    }
    jinit_DbInitInfo_2(l_initFileName, l_read) {
        this.jinit_DbConnectionInfo_0()
        this.initFields_DbInitInfo()
        this.f_initFileName := l_initFileName
        if (l_read) {
            this.updateIfNeeded_0()
        } else {
            this.setHasRead_1(true)
        }
        return this
    }
    getUrl_0() {
        l_url := super.getUrl_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
            PreLogUtil.put_3((this.f_httpData.f_URL_LABEL . l_url), this, this.f_GET_URL)
        }
        return l_url
    }
    write_0() {
        l_PATH := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . this.f_PACKAGE), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_directory.create_1(l_PATH)
        l_FILEABPATH := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . this.f_PACKAGE), this.f_initFileName)
        try {
            l_newFile := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
            l_newFile.createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_newFile)
            try {
                l_cryptedJdbcDriver := WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(this.getJdbcDriver_0()).getBytes_0()
                l_cryptedName := WeakCrypt().jinit_WeakCrypt_1(2).encrypt_1(this.getName_0()).getBytes_0()
                l_cryptedUserName := WeakCrypt().jinit_WeakCrypt_1(3).encrypt_1(this.getUserName_0()).getBytes_0()
                l_cryptedPassword := WeakCrypt().jinit_WeakCrypt_1(4).encrypt_1(this.getPassword_0()).getBytes_0()
                l_cryptedSchema := WeakCrypt().jinit_WeakCrypt_1(5).encrypt_1(this.getSchema_0()).getBytes_0()
                l_cryptedServer := WeakCrypt().jinit_WeakCrypt_1(6).encrypt_1(this.getServer_0()).getBytes_0()
                l_cryptedPort := WeakCrypt().jinit_WeakCrypt_1(7).encrypt_1(this.getPort_0()).getBytes_0()
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedJdbcDriver))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedName))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedUserName))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedPassword))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedSchema))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedServer))
                l_dataOutputStream.writeUTF_1(DatabaseEncoder.encode_1(l_cryptedPort))
                this.f_hasRead := false
            } finally {
                StreamUtil.getInstance_0().close_1(l_dataOutputStream)
            }
        } catch Any as jcaughtN73545e {
            jcaughtN73545 := JR.caught(jcaughtN73545e)
            if (JR.instanceOf(jcaughtN73545, "Exception")) {
                l_e := jcaughtN73545
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(("Failed Write: " . l_FILEABPATH.toString_0()), this, "write", l_e)
            }
            } else {
                throw jcaughtN73545
            }
        }
    }
    load_0() {
        l_FILEABPATH := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . this.f_PACKAGE), this.f_initFileName)
        try {
            l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
            if (l_file.isFile_0()) {
                l_iFile := AbFileInputStream.createFromAbFile_1(l_file)
                l_iData := AbDataInputStream().jinit_AbDataInputStream_1(l_iFile)
                try {
                    l_decryptedJdbcDriver := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedName := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedUserName := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedPassword := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedSchema := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedServer := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    l_decryptedPort := JString.newString_1(DatabaseEncoder.decode_1(l_iData.readUTF_0()))
                    this.setJdbcDriver_1(WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(l_decryptedJdbcDriver))
                    this.setName_1(WeakCrypt().jinit_WeakCrypt_1(2).decrypt_1(l_decryptedName))
                    this.setUserName_1(WeakCrypt().jinit_WeakCrypt_1(3).decrypt_1(l_decryptedUserName))
                    this.setPassword_1(WeakCrypt().jinit_WeakCrypt_1(4).decrypt_1(l_decryptedPassword))
                    this.setSchema_1(WeakCrypt().jinit_WeakCrypt_1(5).decrypt_1(l_decryptedSchema))
                    this.setServer_1(WeakCrypt().jinit_WeakCrypt_1(6).decrypt_1(l_decryptedServer))
                    this.setPort_1(WeakCrypt().jinit_WeakCrypt_1(7).decrypt_1(l_decryptedPort))
                    l_stringUtil := StringUtil.getInstance_0()
                } finally {
                    StreamUtil.getInstance_0().close_1(l_iData)
                }
            } else {
                this.f_hasRead := false
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
                    PreLogUtil.put_3(("Not a File - Failed Loading: " . l_FILEABPATH.toString_0()), this, this.f_commonStrings.f_LOAD)
                }
            }
        } catch Any as jcaughtN75014e {
            jcaughtN75014 := JR.caught(jcaughtN75014e)
            if (JR.instanceOf(jcaughtN75014, "Exception")) {
                l_e := jcaughtN75014
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(("Failed Loading: " . l_FILEABPATH.toString_0()), this, this.f_commonStrings.f_LOAD, l_e)
            }
            } else {
                throw jcaughtN75014
            }
        }
    }
    setHasRead_1(l_value) {
        this.f_hasRead := l_value
    }
    updateIfNeeded_0() {
        try {
            if ((!this.f_hasRead)) {
                this.f_hasRead := true
                this.load_0()
            }
        } catch Any as jcaughtN76759e {
            jcaughtN76759 := JR.caught(jcaughtN76759e)
            if (JR.instanceOf(jcaughtN76759, "Exception")) {
                l_e := jcaughtN76759
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADERERROR)) {
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, "updateIfNeeded", l_e)
            }
            } else {
                throw jcaughtN76759
            }
        }
    }
    getName_0() {
        this.updateIfNeeded_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
            PreLogUtil.put_3(("Name: " . super.getName_0()), this, "getName")
        }
        return super.getName_0()
    }
    getUserName_0() {
        this.updateIfNeeded_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PRELOADER)) {
            PreLogUtil.put_3(("Name: " . JR.str(super.getUserName_0())), this, "getUserName")
        }
        return super.getUserName_0()
    }
    getPassword_0() {
        this.updateIfNeeded_0()
        return super.getPassword_0()
    }
    getSchema_0() {
        this.updateIfNeeded_0()
        return super.getSchema_0()
    }
    getServer_0() {
        this.updateIfNeeded_0()
        return super.getServer_0()
    }
    getPort_0() {
        this.updateIfNeeded_0()
        return super.getPort_0()
    }
}


