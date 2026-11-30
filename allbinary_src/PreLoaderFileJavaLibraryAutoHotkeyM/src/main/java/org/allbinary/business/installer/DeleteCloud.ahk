; Generated Code Do Not Modify
; package org.allbinary.business.installer

class DeleteCloud extends JObject {
    f_logUtil := JNull

    initFields_DeleteCloud() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DeleteCloud_0() {
        this.jinit_JObject_0()
        this.initFields_DeleteCloud()
        return this
    }
    delete_3(l_prePath, l_current, l_total) {
        try {
            if (AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io")) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
                l_stringBuffer.append_1(l_prePath)
                l_path := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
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
                jforN70290 := true
                while ((jforN70290 ? (jforN70290 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
                    l_nextFile := l_fileBasicArrayList.get_1(l_index)
                    try {
                        if ((l_nextFile.getPath_0().indexOf_1(FileUploadData.getInstance_0().f_FILE) < 0)) {
                            l_nextFile.delete_0()
                        }
                    } catch Any as jcaughtN70354e {
                        jcaughtN70354 := JR.caught(jcaughtN70354e)
                        if (JR.instanceOf(jcaughtN70354, "Exception")) {
                            l_e := jcaughtN70354
                        } else {
                            throw jcaughtN70354
                        }
                    }
                }
                this.f_logUtil.putF_3("Deleted Files From Cloud", this, "initialize()")
            }
            return true
        } catch Any as jcaughtN69304e {
            jcaughtN69304 := JR.caught(jcaughtN69304e)
            if (JR.instanceOf(jcaughtN69304, "Exception")) {
                l_e := jcaughtN69304
            this.f_logUtil.put_4("Unable to copy installer files into cloud", this, "initialize()", l_e)
            return false
            } else {
                throw jcaughtN69304
            }
        }
    }
}


