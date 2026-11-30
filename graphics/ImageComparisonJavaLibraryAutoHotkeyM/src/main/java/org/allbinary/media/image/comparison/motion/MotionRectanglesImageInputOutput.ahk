; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.motion

class MotionRectanglesImageInputOutput extends JObject {
    static jinterfaces := " ImageIOInterface "
    f_logUtil := JNull
    f_NUMBER_OF_IMAGES := 0

    initFields_MotionRectanglesImageInputOutput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NUMBER_OF_IMAGES := 1
    }
    jinit_MotionRectanglesImageInputOutput_0() {
        this.jinit_JObject_0()
        this.initFields_MotionRectanglesImageInputOutput()
        return this
    }
    save_1(l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_motionRectanglesResultsFrameCacheable := (AllMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(l_frame)
        if ((l_motionRectanglesResultsFrameCacheable != JNull)) {
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            this.save_2(l_motionRectangles, l_frame)
            l_motionRectanglesResultsFrameCacheable := (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(l_frame)
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            this.save_2(l_motionRectangles, l_frame)
            l_motionRectanglesResultsFrameCacheable := (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0()).get_1(l_frame)
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            this.save_2(l_motionRectangles, l_frame)
        } else {
            this.f_logUtil.putF_3(("No Motion Rectangle Results for Frame: " . JR.str(l_frame)), this, l_commonStrings.f_SAVE)
        }
    }
    save_2(l_motionRectangles, l_frame) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_filePathStringBuffer := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer.append_1(ImageOutputData.f_SAVE_PATH)
        l_filePathStringBuffer.append_1(LongUtil.fillIn_1(l_frame.toString_0()))
        l_filePathStringBuffer.append_1("_")
        l_filePathStringBuffer.append_1(l_motionRectangles.getName_0())
        l_filePathStringBuffer1 := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer1.append_1(l_filePathStringBuffer.toString_0())
        l_filePathStringBuffer1.append_1("_1")
        l_filePathStringBuffer1.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        l_filePathStringBuffer2 := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer2.append_1(l_filePathStringBuffer.toString_0())
        l_filePathStringBuffer2.append_1("_2")
        l_filePathStringBuffer2.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        l_filePathStringBuffer3 := StringMaker().jinit_StringMaker_0()
        l_filePathStringBuffer3.append_1(l_filePathStringBuffer.toString_0())
        l_filePathStringBuffer3.append_1(MediaDataFactory.getInstance_0().f_JPG.getExtension_0())
        this.f_logUtil.putF_3(("Motion Image File Path 1: " . l_filePathStringBuffer1.toString_0()), this, l_commonStrings.f_SAVE)
        this.f_logUtil.putF_3(("Motion Image File Path 2: " . l_filePathStringBuffer2.toString_0()), this, l_commonStrings.f_SAVE)
        this.f_logUtil.putF_3(("Motion Image File Path 2: " . l_filePathStringBuffer3.toString_0()), this, l_commonStrings.f_SAVE)
        l_bufferedImageCacheables := JR.newArray(this.f_NUMBER_OF_IMAGES, JNull)
        l_imageComparisonInfo := l_motionRectangles.getImageComparisonResult_0()
        l_originalBufferedImage := l_imageComparisonInfo.getBufferedImages_0()[1]
        l_bufferedImageInfo := BufferedImageInfoFactory.getInstance_3(l_imageComparisonInfo.f_imageWidth, l_imageComparisonInfo.f_imageHeight, l_originalBufferedImage.getType_0())
        l_poolInterface := BufferedImagePoolSingleton.getInstance_0()
        l_index := 0
        jforN72821 := true
        while ((jforN72821 ? (jforN72821 := false, true) : (l_index++, true)) && ((l_index < this.f_NUMBER_OF_IMAGES))) {
            l_bufferedImageCacheables[l_index + 1] := l_poolInterface.remove_1(l_bufferedImageInfo)
        }
        l_bufferedImageCacheables[1].getBufferedImage_0().setData_1(l_imageComparisonInfo.getBufferedImages_0()[2].getData_0())
        if ((this.f_NUMBER_OF_IMAGES > 1)) {
            l_bufferedImageCacheables[2].getBufferedImage_0().setData_1(l_imageComparisonInfo.getBufferedImages_0()[2].getData_0())
        }
        l_bufferedImageGraphicsArray := JNull
        l_bufferedImageGraphicsArray := JR.newArray(this.f_NUMBER_OF_IMAGES, JNull)
        l_index := 0
        jforN73222 := true
        while ((jforN73222 ? (jforN73222 := false, true) : (l_index++, true)) && ((l_index < this.f_NUMBER_OF_IMAGES))) {
            l_bufferedImageGraphicsArray[l_index + 1] := l_bufferedImageCacheables[l_index + 1].getBufferedImage_0().getGraphics_0()
        }
        l_rectangelList := l_motionRectangles.getVector_0()
        l_size := l_rectangelList.size_0()
        l_index2 := 0
        jforN73460 := true
        while ((jforN73460 ? (jforN73460 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
            l_motionRectangle := l_rectangelList.get_1(l_index2)
            l_rectangle := l_motionRectangle.getRectangle_0()
            l_index := 0
            jforN73577 := true
            while ((jforN73577 ? (jforN73577 := false, true) : (l_index++, true)) && ((l_index < this.f_NUMBER_OF_IMAGES))) {
                l_bufferedImageGraphicsArray[l_index + 1].setColor_1(Color.f_ORANGE)
                l_bufferedImageGraphicsArray[l_index + 1].drawRect_4(l_rectangle.f_x, l_rectangle.f_y, l_rectangle.f_width, l_rectangle.f_height)
            }
        }
        l_imagePersistanceUtil := ImagePersistanceUtil.getInstance_0()
        if ((this.f_NUMBER_OF_IMAGES > 1)) {
            l_imagePersistanceUtil.saveWithImageIO_2(l_filePathStringBuffer1.toString_0(), l_bufferedImageCacheables[2].getBufferedImage_0())
        }
        l_imagePersistanceUtil.saveWithImageIO_2(l_filePathStringBuffer2.toString_0(), l_bufferedImageCacheables[1].getBufferedImage_0())
        if ((this.f_NUMBER_OF_IMAGES > 2)) {
            l_imagePersistanceUtil.saveWithImageIO_2(l_filePathStringBuffer3.toString_0(), l_bufferedImageCacheables[3].getBufferedImage_0())
        }
    }
}


