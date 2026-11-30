; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImagePersistanceUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImagePersistanceUtil")
            return
        ImagePersistanceUtil.f_instance := ImagePersistanceUtil().jinit_ImagePersistanceUtil_0()
    }

    initFields_ImagePersistanceUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_ImagePersistanceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImagePersistanceUtil()
        return this
    }
    static getInstance_0() {
        return ImagePersistanceUtil.f_instance
    }
    saveWithBatik_2(l_file, l_bufferedImage) {
        l_batikPNGImageWriter := PNGImageWriter().jinit_PNGImageWriter_0()
        l_fileOutputStream := AbFileOutputStream.createFromAbFile_1(l_file)
        try {
            l_batikPNGImageWriter.writeImage_2(l_bufferedImage, l_fileOutputStream)
        } finally {
            l_fileOutputStream.flush_0()
            StreamUtil.getInstance_0().close_1(l_fileOutputStream)
        }
        this.f_logUtil.putF_3(("Wrote Image: " . l_file.getAbsolutePath_0()), this, this.f_commonStrings.f_SAVE)
    }
    saveWithImageIO_2_String_BufferedImage(l_filePath, l_bufferedImage) {
        this.saveWithImageIO_2(JFile().jinit_JFile_1(l_filePath), l_bufferedImage)
    }
    saveWithImageIO_2_File_BufferedImage(l_file, l_bufferedImage) {
        l_writer := JNull
        l_ios := JNull
        try {
            l_iter := ImageIO.getImageWritersByFormatName_1("jpeg")
            if ((!l_iter.hasNext_0())) {
                this.f_logUtil.putF_3("Unable to save image to jpeg file type.", this, this.f_commonStrings.f_SAVE)
                return
            }
            l_writer := l_iter.next_0()
            l_ios := ImageIO.createImageOutputStream_1(l_file)
            l_writer.setOutput_1(l_ios)
            l_iwp := l_writer.getDefaultWriteParam_0()
            l_iwp.setCompressionMode_1(ImageWriteParam.f_MODE_EXPLICIT)
            l_iwp.setCompressionQuality_1(JR.f32(0.95))
            l_writer.write_3(JNull, IIOImage().jinit_IIOImage_3(l_bufferedImage, JNull, JNull), l_iwp)
            this.f_logUtil.putF_3(("Wrote Image: " . l_file.getAbsolutePath_0()), this, this.f_commonStrings.f_SAVE)
        } catch Any as jcaughtN69793e {
            jcaughtN69793 := JR.caught(jcaughtN69793e)
            if (JR.instanceOf(jcaughtN69793, "Exception")) {
                l_e := jcaughtN69793
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_SAVE, l_e)
            } else {
                throw jcaughtN69793
            }
        } finally {
            try {
                if ((l_ios != JNull)) {
                    l_ios.flush_0()
                    try {
                        if ((l_ios != JNull)) {
                            this.f_logUtil.putF_3(l_ios.toString_0(), l_ios, this.f_commonStrings.f_CLOSE)
                            l_ios.close_0()
                        }
                    } catch Any as jcaughtN69853e {
                        jcaughtN69853 := JR.caught(jcaughtN69853e)
                        if (JR.instanceOf(jcaughtN69853, "Exception")) {
                            l_e := jcaughtN69853
                        this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, l_ios, this.f_commonStrings.f_CLOSE, l_e)
                        } else {
                            throw jcaughtN69853
                        }
                    }
                }
                if ((l_writer != JNull)) {
                    l_writer.dispose_0()
                }
            } catch Any as jcaughtN69801e {
                jcaughtN69801 := JR.caught(jcaughtN69801e)
                if (JR.instanceOf(jcaughtN69801, "IOException")) {
                    l_e2 := jcaughtN69801
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_SAVE, l_e2)
                } else {
                    throw jcaughtN69801
                }
            }
        }
    }
    saveWithImageIO_2(a1, a2) {
        if (JR.isStr(a1) && JR.isA(a2, "BufferedImage"))
            return this.saveWithImageIO_2_String_BufferedImage(a1, a2)
        if (JR.isA(a1, "JFile") && JR.isA(a2, "BufferedImage"))
            return this.saveWithImageIO_2_File_BufferedImage(a1, a2)
        return this.saveWithImageIO_2_String_BufferedImage(a1, a2)
    }
}


