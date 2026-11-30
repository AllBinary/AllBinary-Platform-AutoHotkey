; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.registration

class RegistrationConfiguration extends JObject {
    f_logUtil := JNull
    f_registrationCode := JNull
    f_NAME := JNull
    f_FILE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RegistrationConfiguration")
            return
        RegistrationConfiguration.f_SINGLETON := RegistrationConfiguration().jinit_RegistrationConfiguration_0()
    }

    initFields_RegistrationConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_registrationCode := "No Registration Code"
        this.f_NAME := "registrationid"
        this.f_FILE := "Registration.dat"
    }
    jinit_RegistrationConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_RegistrationConfiguration()
        try {
            if (FileFactory.getInstance_0().isFile_1(this.f_FILE)) {
                this.read_0()
            } else {
                this.write_0()
            }
        } catch Any as jcaughtN70795e {
            jcaughtN70795 := JR.caught(jcaughtN70795e)
            if (JR.instanceOf(jcaughtN70795, "Exception")) {
                l_e := jcaughtN70795
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN70795
            }
        }
        return this
    }
    static getInstance_0() {
        return RegistrationConfiguration.f_SINGLETON
    }
    read_0() {
        l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory.getFileInputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
        l_dataInputStream := DataInputStream().jinit_DataInputStream_1(l_fileInputStream)
        this.setRegistrationCode_1(l_dataInputStream.readUTF_0())
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Read Configuration: ").append_1(this.toString_0()).toString_0(), this, "read")
    }
    write_0() {
        l_dataOutputStream := JNull
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Write Configuration: ").append_1(this.toString_0()).toString_0(), this, "write")
            l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
            l_dataOutputStream := AbDataOutputStream().jinit_AbDataOutputStream_1(l_fileOutputStream)
            l_dataOutputStream.writeUTF_1(this.getRegistrationCode_0())
            l_dataOutputStream.flush_0()
        } finally {
            StreamUtil.getInstance_0().close_1(l_dataOutputStream)
        }
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("Registration Code: ").append_1(this.getRegistrationCode_0()).toString_0()
    }
    setRegistrationCode_1(l_registrationCode) {
        this.f_registrationCode := l_registrationCode
    }
    getRegistrationCode_0() {
        return this.f_registrationCode
    }
}


