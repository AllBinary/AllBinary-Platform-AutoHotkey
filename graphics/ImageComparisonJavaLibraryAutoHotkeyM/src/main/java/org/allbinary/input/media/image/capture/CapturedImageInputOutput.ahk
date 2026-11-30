; Generated Code Do Not Modify
; package org.allbinary.input.media.image.capture

class CapturedImageInputOutput extends JObject {
    static jinterfaces := " ImageIOInterface "
    f_logUtil := JNull

    initFields_CapturedImageInputOutput() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_CapturedImageInputOutput_0() {
        this.jinit_JObject_0()
        this.initFields_CapturedImageInputOutput()
        return this
    }
    save_1(l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_capturedBufferedImageCacheable := ((CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(l_frame))
        this.f_logUtil.putF_3((("Saving: " . l_capturedBufferedImageCacheable.toString_0())), this, l_commonStrings.f_SAVE)
        this.save_2(l_capturedBufferedImageCacheable.getBufferedImage_0(), l_frame)
    }
    save_2(l_bufferedImage, l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_imageUtil := ImageUtil.getInstance_0()
        l_filePathStringBuffer := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer.append_1(ImageOutputData.f_SAVE_PATH)
        l_filePathStringBuffer.append_1(LongUtil.fillIn_1(l_frame.toString_0()))
        l_filePathStringBuffer.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        l_filePath := l_filePathStringBuffer.toString_0()
        this.f_logUtil.putF_3(((("Image File Path: " . l_filePath) . l_imageUtil.toString_1(l_bufferedImage))), this, l_commonStrings.f_SAVE)
        l_imagePersistanceUtil := ImagePersistanceUtil.getInstance_0()
        l_imagePersistanceUtil.saveWithImageIO_2(l_filePath, l_bufferedImage)
    }
}


