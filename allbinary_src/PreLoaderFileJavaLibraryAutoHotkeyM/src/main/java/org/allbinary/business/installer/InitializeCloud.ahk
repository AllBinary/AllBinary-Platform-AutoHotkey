; Generated Code Do Not Modify
; package org.allbinary.business.installer

class InitializeCloud extends JObject {
    f_logUtil := JNull
    static f_CLOUD := "cloud/"
    static f_CLOUD_UPDATE := "cloudupdate/"

    initFields_InitializeCloud() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InitializeCloud_0() {
        this.jinit_JObject_0()
        this.initFields_InitializeCloud()
        return this
    }
    initialize_5(l_cloud, l_overwriteNewer, l_overwriteAll, l_current, l_total) {
        try {
            if (AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io")) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_stringBuffer.append_1(l_cloud)
                l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_DATA_PATH)
                l_path := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_realPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
                l_file := AbFile.createAbFileFromAbPath_1(l_path)
                l_fileBasicArrayList := Directory.getInstance_0().search_2(l_file, true)
                l_size := l_fileBasicArrayList.size_0()
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Searched: ")
                l_stringBuffer.append_1(l_path.toFileSystemString_0())
                l_stringBuffer.append_1(" BasicArrayList: ")
                l_stringBuffer.appendint_1(l_size)
                l_portion := JR.i32(JR.idiv(l_size, l_total) + 1)
                l_start := JR.i32(l_portion * l_current)
                l_end := JR.i32(l_start + l_portion)
                if ((l_end > l_size)) {
                    l_end := l_size
                }
                l_stringBuffer.append_1(" Section: ")
                l_stringBuffer.appendint_1(l_start)
                l_stringBuffer.append_1(" - ")
                l_stringBuffer.appendint_1(l_end)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "initialize()")
                l_nextFile := JNull
                l_index := l_start
                jforN71555 := true
                while ((jforN71555 ? (jforN71555 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
                    l_nextFile := l_fileBasicArrayList.get_1(l_index)
                    if (l_nextFile.isDirectory_0()) {
                    } else {
                        FileUtil.getInstance_0().copyToCloud_6(l_nextFile, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll)
                    }
                }
                this.f_logUtil.putF_3("Copied Files To Cloud", this, "initialize()")
            }
            return true
        } catch Any as jcaughtN70318e {
            jcaughtN70318 := JR.caught(jcaughtN70318e)
            if (JR.instanceOf(jcaughtN70318, "Exception")) {
                l_e := jcaughtN70318
            this.f_logUtil.put_4("Unable to copy installer files into cloud", this, "initialize()", l_e)
            return false
            } else {
                throw jcaughtN70318
            }
        }
    }
}


