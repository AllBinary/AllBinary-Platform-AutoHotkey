; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles

class OpenGLCapabilities extends JObject {
    f_logUtil := JNull
    f_CUSTOM_GL_SURFACE_VIEW := false
    f_stringUtil := JNull
    f_initialized := false
    f_glVersionString := JNull
    f_glShaderVersionString := JNull
    f_shaderVersion := 0
    f_glRenderer := JNull
    f_glVendor := JNull
    f_glExtensions := JNull
    f_possiblyAccelerated := false
    f_acceleratedString := JNull
    f_maxTextureSize := 0
    f_VERSION_1_0 := JNull
    f_VERSION_1_1 := JNull
    f_VERSION_2_0 := JNull
    f_VERSION_3_0 := JNull
    f_VERSION_3_1 := JNull
    f_VERSION_3_2 := JNull
    f_VERSION_HIGHER_THAN_EXISTS := JNull
    f_VERSION_UNK := JNull
    f_GL_EXT_GPU_SHADER_100 := JNull
    f_GL_EXT_GPU_SHADER4 := JNull
    f_glVersion := JNull
    f_glInstanceVersion := JNull
    f_glExtensionDrawTexture := false
    f_glThreedDrawTexture := false
    f_glExtensionGPUShader4 := false
    f_glExtensionGPUShader100 := false
    f_vertexBufferObjectSupport := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLCapabilities")
            return
        OpenGLCapabilities.f_instance := OpenGLCapabilities().jinit_OpenGLCapabilities_0()
    }

    initFields_OpenGLCapabilities() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_CUSTOM_GL_SURFACE_VIEW := true
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_initialized := false
        this.f_glVersionString := this.f_stringUtil.f_EMPTY_STRING
        this.f_glShaderVersionString := this.f_stringUtil.f_EMPTY_STRING
        this.f_shaderVersion := 0
        this.f_glRenderer := this.f_stringUtil.f_EMPTY_STRING
        this.f_glVendor := this.f_stringUtil.f_EMPTY_STRING
        this.f_glExtensions := this.f_stringUtil.f_EMPTY_STRING
        this.f_acceleratedString := this.f_stringUtil.f_EMPTY_STRING
        this.f_maxTextureSize := 64
        this.f_VERSION_1_0 := "1.0"
        this.f_VERSION_1_1 := "1.1"
        this.f_VERSION_2_0 := "2.0"
        this.f_VERSION_3_0 := "3.0"
        this.f_VERSION_3_1 := "3.1"
        this.f_VERSION_3_2 := "3.2"
        this.f_VERSION_HIGHER_THAN_EXISTS := "999.999"
        this.f_VERSION_UNK := "Unk"
        this.f_GL_EXT_GPU_SHADER_100 := "GL_ARB_shading_language_100"
        this.f_GL_EXT_GPU_SHADER4 := "GL_EXT_gpu_shader4"
        this.f_glVersion := this.f_glVersionString
        this.f_glInstanceVersion := this.f_VERSION_UNK
    }
    static getInstance_0() {
        return OpenGLCapabilities.f_instance
    }
    jinit_OpenGLCapabilities_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLCapabilities()
        return this
    }
    isInitialized_0() {
        return this.f_initialized
    }
    requireInitialization_0() {
    }
    initCapabilities_1(l_gl) {
        l_METHOD_NAME := "initGLCapabilities"
        try {
            l_features := Features.getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
            l_openGLImageSpecificFactory := OpenGLImageSpecificFactory.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            this.f_glVersionString := l_gl.glGetString_1(GL10.f_GL_VERSION)
            l_GL_SHADING_LANGUAGE_VERSION := 0x8b8c
            this.f_glShaderVersionString := l_gl.glGetString_1(l_GL_SHADING_LANGUAGE_VERSION)
            if ((this.f_glShaderVersionString == JNull)) {
                this.f_glShaderVersionString := this.f_stringUtil.f_EMPTY_STRING
            }
            try {
                if (((this.f_glShaderVersionString != JNull) && (this.f_glShaderVersionString.indexOf_1(JR.charString(46)) >= 0))) {
                    l_startIndex := this.f_glShaderVersionString.lastIndexOf_1(JR.charString(32))
                    if ((l_startIndex >= 0)) {
                        this.f_glShaderVersionString := this.f_glShaderVersionString.substring_1(JR.i32(l_startIndex + 1))
                    }
                    this.f_shaderVersion := JInteger.parseInt_1(this.f_glShaderVersionString.replace_2(CommonSeps.getInstance_0().f_PERIOD, StringUtil.getInstance_0().f_EMPTY_STRING))
                }
            } catch Any as jcaughtN74507e {
                jcaughtN74507 := JR.caught(jcaughtN74507e)
                if (JR.instanceOf(jcaughtN74507, "Exception")) {
                    l_e := jcaughtN74507
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_METHOD_NAME, l_e)
                } else {
                    throw jcaughtN74507
                }
            }
            this.f_glRenderer := l_gl.glGetString_1(GL10.f_GL_RENDERER)
            this.f_glVendor := l_gl.glGetString_1(GL10.f_GL_VENDOR)
            this.f_glExtensions := l_gl.glGetString_1(GL10.f_GL_EXTENSIONS)
            if ((this.f_glExtensions.indexOf_1(this.f_GL_EXT_GPU_SHADER_100) >= 0)) {
                this.f_glExtensionGPUShader100 := true
            } else {
                this.f_glExtensionGPUShader100 := false
            }
            if ((this.f_glExtensions.indexOf_1(this.f_GL_EXT_GPU_SHADER4) >= 0)) {
                this.f_glExtensionGPUShader4 := true
            } else {
                this.f_glExtensionGPUShader4 := false
            }
            if ((this.f_glRenderer == JNull)) {
                this.f_glRenderer := this.f_stringUtil.f_EMPTY_STRING
            }
            if ((this.f_glRenderer.toLowerCase_0().indexOf_1("pixelflinger") >= 0)) {
                this.f_acceleratedString := ("Probably Not for " . this.f_glRenderer)
                this.f_possiblyAccelerated := false
            } else {
                this.f_acceleratedString := ("Probably for " . this.f_glRenderer)
                this.f_possiblyAccelerated := true
            }
            this.f_glExtensionDrawTexture := false
            if ((this.f_glVersionString == JNull)) {
                this.f_glVersionString := this.f_stringUtil.f_EMPTY_STRING
                this.f_glVersion := this.f_VERSION_UNK
            } else if ((this.f_glVersionString.indexOf_1(" 1.0") >= 0)) {
                this.f_glVersion := this.f_VERSION_1_0
            } else if ((this.f_glVersionString.indexOf_1(" 1.1") >= 0)) {
                this.f_glVersion := this.f_VERSION_1_1
            } else {
                this.f_glVersion := this.f_VERSION_UNK
            }
            if (JR.instanceOf(l_gl, "GL11")) {
                this.f_glInstanceVersion := this.f_VERSION_1_1
            } else if (JR.instanceOf(l_gl, "GL10")) {
                this.f_glInstanceVersion := this.f_VERSION_1_0
            }
            if ((this.f_glVendor == JNull)) {
                this.f_glVendor := this.f_stringUtil.f_EMPTY_STRING
            }
            if ((this.f_glExtensions == JNull)) {
                this.f_glExtensions := this.f_stringUtil.f_EMPTY_STRING
            }
            if (this.f_possiblyAccelerated) {
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("VBO:?").appendboolean_1(((JR.eq(this.f_glInstanceVersion, this.f_VERSION_1_1)))).append_1("||").appendboolean_1(this.isExtension_1(l_openGLFeatureFactory.f_OPENGL_VERTEX_BUFFER_OBJECT)).toString_0(), this, l_METHOD_NAME)
                if ((((JR.eq(this.f_glInstanceVersion, this.f_VERSION_1_1)) || this.isExtension_1(l_openGLFeatureFactory.f_OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if (AndroidUtil.isAndroid_0()) {
                        PreLogUtil.put_3("VBO implementation was detected, but disabled by default for Android", this, l_METHOD_NAME)
                    } else {
                        PreLogUtil.put_3("VBO implementation was detected, but disabled for now", this, l_METHOD_NAME)
                    }
                }
            }
            l_stringUtil := StringUtil.getInstance_0()
            if (l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT)) {
                if (this.f_vertexBufferObjectSupport) {
                    l_openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL11VBOImageFactory().jinit_OpenGLESGL11VBOImageFactory_0())
                } else {
                    l_stringBuffer.append_1("OpenGL is on but ")
                    l_stringBuffer.append_1(l_stringUtil.toString_1(l_openGLFeatureFactory.f_OPENGL_DRAW_TEXTURE))
                    l_stringBuffer.append_1(" was not available")
                    PreLogUtil.put_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
                    l_openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory_0())
                }
            } else {
                l_stringBuffer.append_1(l_stringUtil.toString_1(l_openGLFeatureFactory.f_OPENGL_AUTO_SELECT))
                l_stringBuffer.append_1(" is not on")
                PreLogUtil.put_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
                l_openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory_0())
            }
            l_maxTextureSizeArray := JR.newArray(1, 0)
            l_gl.glGetIntegerv_3(GL10.f_GL_MAX_TEXTURE_SIZE, l_maxTextureSizeArray, 0)
            this.f_maxTextureSize := l_maxTextureSizeArray[1]
            this.f_initialized := true
        } catch Any as jcaughtN74094e {
            jcaughtN74094 := JR.caught(jcaughtN74094e)
            if (JR.instanceOf(jcaughtN74094, "Exception")) {
                l_e := jcaughtN74094
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_METHOD_NAME, l_e)
            } else {
                throw jcaughtN74094
            }
        }
    }
    isExtension_1(l_gameFeature) {
        l_index := this.f_glExtensions.indexOf_1(l_gameFeature.getName_0())
        if ((l_index >= 0)) {
            return true
        } else {
            return false
        }
    }
    isGlExtensionDrawTexture_0() {
        this.requireInitialization_0()
        return this.f_glExtensionDrawTexture
    }
    isGlExtensionGPUShader100_0() {
        return this.f_glExtensionGPUShader100
    }
    isGlExtensionGPUShader4_0() {
        this.requireInitialization_0()
        return this.f_glExtensionGPUShader4
    }
    getGlVersion_0() {
        this.requireInitialization_0()
        return this.f_glVersion
    }
    getGlVersionString_0() {
        this.requireInitialization_0()
        return this.f_glVersionString
    }
    getGlShaderVersion_0() {
        this.requireInitialization_0()
        return this.f_glShaderVersionString
    }
    isGlThreedDrawTexture_0() {
        this.requireInitialization_0()
        return this.f_glThreedDrawTexture
    }
    getGlRenderer_0() {
        this.requireInitialization_0()
        return this.f_glRenderer
    }
    isVertexBufferObjectSupport_0() {
        this.requireInitialization_0()
        return this.f_vertexBufferObjectSupport
    }
    isTextureSizeValid_1(l_widthAndHeight) {
        this.requireInitialization_0()
        if ((this.f_maxTextureSize >= l_widthAndHeight)) {
            return true
        }
        return false
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("GL_VERSION: ")
        l_stringBuffer.append_1(this.f_glVersionString)
        l_stringBuffer.append_1(" GL_SHADING_LANGUAGE_VERSION: ")
        l_stringBuffer.append_1(this.f_glShaderVersionString)
        l_stringBuffer.append_1(" GL_RENDERER: ")
        l_stringBuffer.append_1(this.f_glRenderer)
        l_stringBuffer.append_1(" GL_VENDOR: ")
        l_stringBuffer.append_1(this.f_glVendor)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(" Is Accelerated: ")
        l_stringBuffer.append_1(this.f_acceleratedString)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(" VBO Support: ")
        l_stringBuffer.appendboolean_1(this.isVertexBufferObjectSupport_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(" Max Texture Size: ")
        l_stringBuffer.appendint_1(this.f_maxTextureSize)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(" GL_EXTENSIONS: ")
        try {
            l_tokenizer := Tokenizer().jinit_Tokenizer_1(l_commonSeps.f_SPACE)
            l_list := l_tokenizer.getTokensFromString_2(this.f_glExtensions, BasicArrayListD().jinit_BasicArrayListD_0())
            l_size := l_list.size_0()
            l_index := 0
            jforN79164 := true
            while ((jforN79164 ? (jforN79164 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
                l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_list.f_objectArray[l_index + 1]))
            }
        } catch Any as jcaughtN78983e {
            jcaughtN78983 := JR.caught(jcaughtN78983e)
            if (JR.instanceOf(jcaughtN78983, "Exception")) {
                l_e := jcaughtN78983
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_TOSTRING, l_e)
            } else {
                throw jcaughtN78983
            }
        }
        return l_stringBuffer.toString_0()
    }
}


