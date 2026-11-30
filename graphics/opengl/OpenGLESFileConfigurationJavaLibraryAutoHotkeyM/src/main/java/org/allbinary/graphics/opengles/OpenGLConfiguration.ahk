; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLConfiguration extends JObject {
    f_logUtil := JNull
    f_FILE := JNull
    f_commonStrings := JNull
    f_tsUtil := JNull
    f_opengl := false
    f_type := JNull
    f_imageColor := JNull
    f_color := JNull
    f_versionSelector := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLConfiguration")
            return
        OpenGLConfiguration.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_OpenGLConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_FILE := "OpenGLConfiguration.dat"
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_opengl := false
        this.f_type := OpenGLFeatureFactory.getInstance_0().f_OPENGL_AS_GAME_THREAD
        this.f_imageColor := OpenGLFeatureFactory.getInstance_0().f_IMAGE_COLOR_DEPTH_4444
        this.f_color := OpenGLFeatureFactory.getInstance_0().f_IMAGE_COLOR_DEPTH_4444
        this.f_versionSelector := OpenGLFeatureFactory.getInstance_0().f_OPENGL_AUTO_SELECT
    }
    static getInstance_0() {
        if ((JR.eq(OpenGLConfiguration.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            OpenGLConfiguration.f_instance := OpenGLConfiguration().jinit_OpenGLConfiguration_0()
        }
        return OpenGLConfiguration.f_instance
    }
    jinit_OpenGLConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLConfiguration()
        try {
            if (FileFactory.getInstance_0().isFile_1(this.f_FILE)) {
                this.read_0()
            } else {
                this.write_0()
            }
        } catch Any as jcaughtN72864e {
            jcaughtN72864 := JR.caught(jcaughtN72864e)
            if (JR.instanceOf(jcaughtN72864, "Exception")) {
                l_e := jcaughtN72864
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN72864
            }
        }
        return this
    }
    read_0() {
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory.getFileInputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
        l_dataInputStream := DataInputStream().jinit_DataInputStream_1(l_fileInputStream)
        l_openGLValue := l_dataInputStream.readInt_0()
        if ((l_openGLValue == 0)) {
            this.setOpenGL_1(false)
        } else if ((l_openGLValue == 1)) {
            this.setOpenGL_1(true)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Invalid OpenGL Setting"))
        }
        l_version := l_dataInputStream.readUTF_0()
        if ((this.f_tsUtil.compareTo_2(l_version, l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT.getName_0()) == 0)) {
            this.setVersionSelector_1(l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT)
        } else if ((this.f_tsUtil.compareTo_2(l_version, l_openGLFeatureFactory.f_OPENGL_MINIMUM.getName_0()) == 0)) {
            this.setVersionSelector_1(l_openGLFeatureFactory.f_OPENGL_MINIMUM)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading version selector: " . l_version)))
        }
        l_type := l_dataInputStream.readUTF_0()
        if ((this.f_tsUtil.compareTo_2(l_type, l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD.getName_0()) == 0)) {
            this.setType_1(l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)
        } else if ((this.f_tsUtil.compareTo_2(l_type, l_openGLFeatureFactory.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0()) == 0)) {
            this.setType_1(l_openGLFeatureFactory.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("OpenGLConfiguration: Error reading image color"))
        }
        l_imageColor := l_dataInputStream.readUTF_0()
        if ((this.f_tsUtil.compareTo_2(l_imageColor, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            this.setImageColor_1(l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444)
        } else if ((this.f_tsUtil.compareTo_2(l_imageColor, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            this.setImageColor_1(l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444)
        } else if ((this.f_tsUtil.compareTo_2(l_imageColor, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444.getName_0()) == 0)) {
            this.setImageColor_1(l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading image color: " . l_imageColor)))
        }
        l_color := l_dataInputStream.readUTF_0()
        if ((this.f_tsUtil.compareTo_2(l_color, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_4444.getName_0()) == 0)) {
            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_4444)
        } else if ((this.f_tsUtil.compareTo_2(l_color, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_565.getName_0()) == 0)) {
            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_565)
        } else if ((this.f_tsUtil.compareTo_2(l_color, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_8888.getName_0()) == 0)) {
            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_8888)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("OpenGLConfiguration: Error reading color: " . l_color)))
        }
        PreLogUtil.put_3(("Read Configuration: " . this.toString_0()), this, "read")
    }
    write_0() {
        l_closeable := NullCloseable.f_NULL_CLOSEABLE
        try {
            PreLogUtil.put_3(("Write Configuration: " . this.toString_0()), this, "write")
            l_fileInputStreamFactory := FileStreamFactory.getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().f_EMPTY_STRING, this.f_FILE)
            l_dataOutputStream := AbDataOutputStream().jinit_AbDataOutputStream_1(l_fileOutputStream)
            l_closeable := l_dataOutputStream
            if (this.isOpenGL_0()) {
                l_dataOutputStream.writeInt_1(1)
            } else {
                l_dataOutputStream.writeInt_1(0)
            }
            l_dataOutputStream.writeUTF_1(this.getVersionSelector_0().getName_0())
            l_dataOutputStream.writeUTF_1(this.getType_0().getName_0())
            l_dataOutputStream.writeUTF_1(this.getImageColor_0().getName_0())
            l_dataOutputStream.writeUTF_1(this.getColor_0().getName_0())
            l_dataOutputStream.flush_0()
        } catch Any as jcaughtN75084e {
            jcaughtN75084 := JR.caught(jcaughtN75084e)
            if (JR.instanceOf(jcaughtN75084, "Exception")) {
                l_e := jcaughtN75084
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75084
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_closeable)
        }
    }
    init_0() {
        l_features := Features.getInstance_0()
        if (ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(MainFeatureFactory.getInstance_0().f_STATIC)) {
            l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
            if (this.isOpenGL_0()) {
                if (((l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL_2D) || l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL_3D)) || l_features.isFeature_1(l_openGLFeatureFactory.f_OPENGL_2D_AND_3D))) {
                    if ((!l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL))) {
                        this.f_logUtil.putF_3("Turning on OpenGL as Default", this, this.f_commonStrings.f_INIT)
                        l_features.addDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)
                        this.f_logUtil.putF_3(("Using OpenGL Type Feature: " . JR.str(this.getType_0())), this, this.f_commonStrings.f_INIT)
                        l_features.addDefault_1(this.getType_0())
                        this.f_logUtil.putF_3(("Using OpenGL ImageColor Feature: " . JR.str(this.getImageColor_0())), this, this.f_commonStrings.f_INIT)
                        l_features.addDefault_1(this.getImageColor_0())
                        this.f_logUtil.putF_3(("Using OpenGL Color Feature: " . JR.str(this.getColor_0())), this, this.f_commonStrings.f_INIT)
                        l_features.addDefault_1(this.getColor_0())
                        this.f_logUtil.putF_3(("Using OpenGL Version Selector Feature: " . JR.str(this.getVersionSelector_0())), this, this.f_commonStrings.f_INIT)
                        l_features.addDefault_1(this.getVersionSelector_0())
                    }
                } else {
                    this.f_logUtil.putF_3("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.f_commonStrings.f_INIT)
                }
            } else {
                this.f_logUtil.putF_3("OpenGL is Off", this, this.f_commonStrings.f_INIT)
            }
        } else {
            if ((this.isOpenGL_0() && (!l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)))) {
                PreLogUtil.put_3("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.f_commonStrings.f_INIT)
            }
        }
        PreLogUtil.put_3(this.toString_0(), this, this.f_commonStrings.f_INIT)
    }
    update_2(l_gameFeature, l_colorLocked) {
        l_features := Features.getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        l_modified := false
        if ((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL))) {
            if (l_features.isFeature_1(l_gameFeature)) {
                if ((!this.isOpenGL_0())) {
                    this.setOpenGL_1(true)
                    l_modified := true
                }
            } else {
                if (this.isOpenGL_0()) {
                    this.setOpenGL_1(false)
                    l_modified := true
                }
            }
        }
        if (((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_AS_GAME_THREAD)))) {
            if (l_features.isFeature_1(l_gameFeature)) {
                if ((!JR.eq(l_gameFeature, this.getType_0()))) {
                    this.setType_1(l_gameFeature)
                    l_modified := true
                }
            }
        }
        if ((((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444)) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_565))) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_8888)))) {
            if (l_features.isFeature_1(l_gameFeature)) {
                if ((!JR.eq(this.getImageColor_0(), l_gameFeature))) {
                    this.setImageColor_1(l_gameFeature)
                    if (l_colorLocked) {
                        if ((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_4444))) {
                            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_4444)
                        } else if ((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_565))) {
                            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_565)
                        } else if ((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_IMAGE_COLOR_DEPTH_8888))) {
                            this.setColor_1(l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_8888)
                        }
                    }
                    l_modified := true
                }
            }
        }
        if ((((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_4444)) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_565))) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_COLOR_DEPTH_8888)))) {
            if (l_features.isFeature_1(l_gameFeature)) {
                if ((!JR.eq(this.getColor_0(), l_gameFeature))) {
                    this.setColor_1(l_gameFeature)
                    l_modified := true
                }
            }
        }
        if (((JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT)) || (JR.eq(l_gameFeature, l_openGLFeatureFactory.f_OPENGL_MINIMUM)))) {
            if (l_features.isFeature_1(l_gameFeature)) {
                this.setVersionSelector_1(l_gameFeature)
            }
            l_modified := true
        }
        if (l_modified) {
            this.write_0()
        }
    }
    setOpenGL_1(l_opengl) {
        this.f_opengl := l_opengl
    }
    isOpenGL_0() {
        return this.f_opengl
    }
    setImageColor_1(l_imageColor) {
        this.f_imageColor := l_imageColor
    }
    getImageColor_0() {
        return this.f_imageColor
    }
    setColor_1(l_color) {
        this.f_color := l_color
    }
    getColor_0() {
        return this.f_color
    }
    setVersionSelector_1(l_versionSelector) {
        this.f_versionSelector := l_versionSelector
    }
    getVersionSelector_0() {
        return this.f_versionSelector
    }
    setType_1(l_type) {
        this.f_type := l_type
    }
    getType_0() {
        return this.f_type
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1(" isOpenGL: ")
        l_stringBuffer.appendboolean_1(this.isOpenGL_0())
        l_stringBuffer.append_1(" VersionSelector: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.getVersionSelector_0()))
        l_stringBuffer.append_1(" Type: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.getType_0()))
        l_stringBuffer.append_1(" Image Color: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.getImageColor_0()))
        l_stringBuffer.append_1(" Color: ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.getColor_0()))
        return l_stringBuffer.toString_0()
    }
}


