; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoImageFileUtil extends JObject {
    f_directory := JNull
    f_fileName := JNull
    f_imageFileAbPath := JNull

    initFields_LogoImageFileUtil() {
        this.f_directory := Directory.getInstance_0()
    }
    jinit_LogoImageFileUtil_2(l_imageAbPath, l_imageFile) {
        this.jinit_JObject_0()
        this.initFields_LogoImageFileUtil()
        this.f_fileName := l_imageFile
        this.f_imageFileAbPath := l_imageAbPath
        return this
    }
    saveFiles_1(l_fileItem) {
        if ((this.f_fileName == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Image File Name Was Null"))
        }
        if ((!this.f_directory.create_1(this.f_imageFileAbPath))) {
            throw JR.throwable(Exception().jinit_Exception_1("Unable to save file to non creatable directory"))
        }
        l_originalImageFile := AbFile.createAbFile_1((this.f_imageFileAbPath.toString_0() . this.f_fileName))
        l_originalImageFile.createNewFile_0()
        FileUtil.getInstance_0().write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_fileItem.get_0()), l_originalImageFile)
    }
}


