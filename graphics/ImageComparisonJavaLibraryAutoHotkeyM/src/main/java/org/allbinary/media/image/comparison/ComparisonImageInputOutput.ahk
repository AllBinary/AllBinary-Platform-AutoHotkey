; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ComparisonImageInputOutput extends JObject {
    static jinterfaces := " ImageIOInterface "
    f_logUtil := JNull
    static f_ROOT_NAME := "_Changed_"

    initFields_ComparisonImageInputOutput() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ComparisonImageInputOutput_0() {
        this.jinit_JObject_0()
        this.initFields_ComparisonImageInputOutput()
        return this
    }
    save_1(l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        if ((l_frame > 0)) {
            l_imageComparisonResultFrameCacheable := (ImageComparisonResultCacheSingleton.getInstance_0()).get_1(l_frame)
            if ((l_imageComparisonResultFrameCacheable != JNull)) {
                l_imageComparisonResult := l_imageComparisonResultFrameCacheable.getImageComparisonResult_0()
                this.save_2(l_imageComparisonResult, l_imageComparisonResultFrameCacheable.getFrame_0())
            } else {
                this.f_logUtil.putF_3(("Comparison Results Not Available for Output: " . JR.str(l_frame)), this, l_commonStrings.f_SAVE)
            }
        } else {
            this.f_logUtil.putF_3(("No Comparison Results: for first frame: " . JR.str(l_frame)), this, l_commonStrings.f_SAVE)
        }
    }
    save_2(l_imageComparisonResult, l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_filePathStringBuffer := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer.append_1(ImageOutputData.f_SAVE_PATH)
        l_filePathStringBuffer.append_1(LongUtil.fillIn_1(l_frame.toString_0()))
        l_filePathStringBuffer.append_1(ComparisonImageInputOutput.f_ROOT_NAME)
        l_filePathStringBuffer1 := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer1.append_1(l_filePathStringBuffer.toString_0())
        l_filePathStringBuffer1.append_1("_1")
        l_filePathStringBuffer1.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        l_filePath1 := l_filePathStringBuffer1.toString_0()
        l_filePathStringBuffer2 := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer2.append_1(l_filePathStringBuffer.toString_0())
        l_filePathStringBuffer2.append_1("_2")
        l_filePathStringBuffer2.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        l_filePath2 := l_filePathStringBuffer2.toString_0()
        l_bufferedImageCacheables := ChangedPixelsUtil.generateBufferedImageChacheables_1(l_imageComparisonResult)
        this.f_logUtil.putF_3(("Comparison Image File Path 1: " . l_filePath1), this, l_commonStrings.f_SAVE)
        this.f_logUtil.putF_3(("Comparison Image File Path 2: " . l_filePath2), this, l_commonStrings.f_SAVE)
        l_bufferedImageArray := JR.newArray(2, JNull)
        l_bufferedImageArray[1] := l_bufferedImageCacheables[1].getBufferedImage_0()
        l_bufferedImageArray[2] := l_bufferedImageCacheables[2].getBufferedImage_0()
        l_imagePersistanceUtil := ImagePersistanceUtil.getInstance_0()
        l_imagePersistanceUtil.saveWithImageIO_2(l_filePath1, l_bufferedImageArray[1])
        l_imagePersistanceUtil.saveWithImageIO_2(l_filePath2, l_bufferedImageArray[2])
    }
}


