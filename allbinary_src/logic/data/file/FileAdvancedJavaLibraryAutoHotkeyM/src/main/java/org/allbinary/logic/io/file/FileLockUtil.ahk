; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileLockUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileLockUtil")
            return
        FileLockUtil.f_instance := FileLockUtil().jinit_FileLockUtil_0()
    }

    initFields_FileLockUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return FileLockUtil.f_instance
    }
    jinit_FileLockUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FileLockUtil()
        return this
    }
    getAll_2(l_vector, l_isReturnOnFailure) {
        l_fileLockVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN69538 := true
        while ((jforN69538 ? (jforN69538 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_file := l_vector.get_1(l_index)
            l_fileLock := this.getLock_1(l_file)
            if ((l_fileLock != JNull)) {
                this.f_logUtil.putF_3(("File Lock Obtained: " . l_file.getAbsolutePath_0()), this, "getAll")
                l_fileLockVector.add_1(l_fileLock)
            } else if (l_isReturnOnFailure) {
                this.f_logUtil.putF_3(("Total Locks Obtained: " . JR.str(l_fileLockVector.size_0())), this, "getAll")
                return l_fileLockVector
            }
        }
        this.f_logUtil.putF_3(("Total Locks Obtained: " . JR.str(l_fileLockVector.size_0())), this, "getAll")
        return l_fileLockVector
    }
    getAllPossible_1(l_vector) {
        return this.getAll_2(l_vector, false)
    }
    getAllOrNone_1(l_vector) {
        l_fileLockVector := this.getAll_2(l_vector, true)
        if ((l_vector.size_0() != l_fileLockVector.size_0())) {
            return BasicArrayListD().jinit_BasicArrayListD_0()
        } else {
            return l_fileLockVector
        }
    }
    getLock_1_AbFile(l_file) {
        try {
            return this.getLock_1(AbFileOutputStream.createFromAbFileAppend_2(l_file, true))
        } catch Any as jcaughtN70367e {
            jcaughtN70367 := JR.caught(jcaughtN70367e)
            if (JR.instanceOf(jcaughtN70367, "Exception")) {
                l_e := jcaughtN70367
            this.f_logUtil.put_4("Exception returns null", this, "getLock", l_e)
            return JNull
            } else {
                throw jcaughtN70367
            }
        } finally {
        }
    }
    getLock_1_AbFileOutputStream(l_fileOutputStream) {
        try {
            l_fileLock := this.getLock_1(l_fileOutputStream.getChannel_0())
            return l_fileLock
        } catch Any as jcaughtN70575e {
            jcaughtN70575 := JR.caught(jcaughtN70575e)
            if (JR.instanceOf(jcaughtN70575, "Exception")) {
                l_e := jcaughtN70575
            this.f_logUtil.put_4("Exception returns null", this, "getLock", l_e)
            return JNull
            } else {
                throw jcaughtN70575
            }
        } finally {
            this.f_logUtil.putF_3("Finally - Closing FileOutputStream", this, "getLock")
            StreamUtil.getInstance_0().close_1(l_fileOutputStream)
        }
    }
    getLock_1_FileChannel(l_fileChannel) {
        try {
            l_fileLock := l_fileChannel.tryLock_0()
            return l_fileLock
        } catch Any as jcaughtN70883e {
            jcaughtN70883 := JR.caught(jcaughtN70883e)
            if (JR.instanceOf(jcaughtN70883, "Exception")) {
                l_e := jcaughtN70883
            this.f_logUtil.put_4("Exception returns null", this, "getLock", l_e)
            return JNull
            } else {
                throw jcaughtN70883
            }
        } finally {
            this.f_logUtil.putF_3("Finally - Closing FileChannel", this, "getLock")
            l_fileChannel.close_0()
        }
    }
    getLock_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.getLock_1_AbFile(a1)
        if (JR.isA(a1, "AbFileOutputStream"))
            return this.getLock_1_AbFileOutputStream(a1)
        if (JR.isA(a1, "FileChannel"))
            return this.getLock_1_FileChannel(a1)
        return this.getLock_1_AbFile(a1)
    }
}


