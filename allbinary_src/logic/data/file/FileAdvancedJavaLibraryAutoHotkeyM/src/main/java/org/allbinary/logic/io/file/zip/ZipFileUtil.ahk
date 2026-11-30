; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.zip

class ZipFileUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ZipFileUtil")
            return
        ZipFileUtil.f_instance := ZipFileUtil().jinit_ZipFileUtil_0()
    }

    initFields_ZipFileUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_ZipFileUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ZipFileUtil()
        return this
    }
    static getInstance_0() {
        return ZipFileUtil.f_instance
    }
    create_2(l_outFilename, l_fileBasicArrayList) {
        try {
            l_zipFile := AbFile.createAbFile_1(l_outFilename)
            if (l_zipFile.exists_0()) {
                l_zipFile.delete_0()
            }
            l_zipFile.createNewFile_0()
            l_outputStream := ZipOutputStream().jinit_ZipOutputStream_1(AbFileOutputStream.createFromAbFile_1(l_zipFile))
            l_streamUtil := StreamUtil.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_byteArray := JR.newArray(16384, 0)
            l_fileInputStream := JNull
            l_size := l_fileBasicArrayList.size_0()
            l_current := 0
            l_i := 0
            jforN72473 := true
            while ((jforN72473 ? (jforN72473 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_file := l_fileBasicArrayList.get_1(l_i)
                if (l_file.isDirectory_0()) {
                } else if (l_file.isFile_0()) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.appendint_1(l_current)
                    l_stringBuffer.append_1(" Creating Zip File Entry: ")
                    l_stringBuffer.append_1(l_file.getPath_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "create()")
                    try {
                        l_fileInputStream := AbFileInputStream.createFromAbFile_1(l_file)
                        l_outputStream.putNextEntry_1(ZipEntry().jinit_ZipEntry_1(l_file.getPath_0()))
                        l_streamUtil.get_3(l_fileInputStream, l_outputStream, l_byteArray)
                        l_outputStream.closeEntry_0()
                        l_streamUtil.close_1(l_fileInputStream)
                    } catch Any as jcaughtN72779e {
                        jcaughtN72779 := JR.caught(jcaughtN72779e)
                        if (JR.instanceOf(jcaughtN72779, "Exception")) {
                            l_e := jcaughtN72779
                        this.f_logUtil.putF_3(("Skipping File (Probably Local): " . l_file.getPath_0()), this, "create()")
                        } else {
                            throw jcaughtN72779
                        }
                    }
                }
                l_current++
            }
            l_streamUtil.close_1(l_outputStream)
        } catch Any as jcaughtN72011e {
            jcaughtN72011 := JR.caught(jcaughtN72011e)
            if (JR.instanceOf(jcaughtN72011, "Exception")) {
                l_e := jcaughtN72011
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "create", l_e)
            } else {
                throw jcaughtN72011
            }
        }
    }
    unzip_3(l_path, l_zipFile, l_fileName) {
        l_buffer := JR.newArray(16384, 0)
        l_inputStream := JNull
        try {
            l_inputStream := ZipInputStream().jinit_ZipInputStream_1(AbFileInputStream.createFromAbFile_1(l_zipFile))
            l_zipEntry := JNull
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_fileUtil := FileUtil.getInstance_0()
            while ((((l_zipEntry := l_inputStream.getNextEntry_0())) != JNull)) {
                l_entryName := l_zipEntry.getName_0()
                if (l_zipEntry.isDirectory_0()) {
                } else {
                    l_entryFile := AbFile.createAbFile_1((l_path . l_entryName))
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("ZipEntry Name: ")
                    l_stringBuffer.append_1(l_entryName)
                    l_stringBuffer.append_1(" isFile: ")
                    l_stringBuffer.appendboolean_1(l_entryFile.isFile_0())
                    l_stringBuffer.append_1(" isDirectory: ")
                    l_stringBuffer.appendboolean_1(l_entryFile.isDirectory_0())
                    l_stringBuffer.append_1(" getParent: ")
                    l_stringBuffer.append_1(l_entryFile.getParent_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "unzip")
                    l_dataOutputStream := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(l_entryFile)
                    l_fileUtil.write_3(l_inputStream, l_dataOutputStream, l_buffer)
                }
                l_inputStream.closeEntry_0()
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_inputStream)
        }
    }
}


