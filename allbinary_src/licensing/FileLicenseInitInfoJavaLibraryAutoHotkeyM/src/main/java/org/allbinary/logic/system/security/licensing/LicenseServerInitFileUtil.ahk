; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseServerInitFileUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_NULL_OUTPUT_STREAM := JNull

    initFields_LicenseServerInitFileUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_NULL_OUTPUT_STREAM := SimpleFileUtil.nullOutputStream_0()
    }

    jinit_LicenseServerInitFileUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseServerInitFileUtil()
        return this
    }
    init_0() {
        try {
            l_filePath := LicenseInitInfoUtil.getInstance_0().f_INITFILENAME
            LicenseInitInfoUtil.getInstance_0().setFilePath_1(StringUtil.getInstance_0().f_EMPTY_STRING)
            if (FileFactory.getInstance_0().isFile_1(l_filePath)) {
                this.f_logUtil.putF_3("Using Existing License File", this, this.f_commonStrings.f_INIT)
            } else {
                this.write_0()
            }
        } catch Any as jcaughtN71249e {
            jcaughtN71249 := JR.caught(jcaughtN71249e)
            if (JR.instanceOf(jcaughtN71249, "Exception")) {
                l_e := jcaughtN71249
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN71249
            }
        }
    }
    write_0() {
        l_fileOutputStream := this.f_NULL_OUTPUT_STREAM
        try {
            l_resourceUtil := ResourceUtil.getInstance_0()
            l_filePath := LicenseInitInfoUtil.getInstance_0().f_INITFILENAME
            l_inputStream := l_resourceUtil.getResourceAsStream_1(l_filePath)
            this.f_logUtil.putF_3("Writing Default License File", this, this.f_commonStrings.f_INIT)
            l_fileStreamFactory := FileStreamFactory.getInstance_0()
            l_fileOutputStream := l_fileStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, l_filePath)
            l_b := 0
            l_index := 0
            while (true) {
                l_b := l_inputStream.read_0()
                if ((l_b == JR.i32(-(1)))) {
                    break
                }
                l_fileOutputStream.write_1(l_b)
                l_index++
            }
            this.f_logUtil.putF_3(("Wrote Bytes: " . JR.str(l_index)), this, this.f_commonStrings.f_INIT)
            l_fileOutputStream.flush_0()
        } catch Any as jcaughtN71675e {
            jcaughtN71675 := JR.caught(jcaughtN71675e)
            if (JR.instanceOf(jcaughtN71675, "Exception")) {
                l_e := jcaughtN71675
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN71675
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_fileOutputStream)
        }
    }
}


