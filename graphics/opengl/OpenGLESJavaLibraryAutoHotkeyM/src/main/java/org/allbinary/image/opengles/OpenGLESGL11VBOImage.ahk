; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESGL11VBOImage extends OpenGLESImage {
    f_glUtil := JNull
    f_textureVertexFloatBuffer := JNull
    f_regionRectangleFloatArray := JNull
    f_regionRectangleVertexFloatBuffer := JNull
    f_regionTextureRectangleFloatArray := JNull
    f_regionTextureVertexFloatBuffer := JNull

    initFields_OpenGLESGL11VBOImage() {
        this.f_glUtil := GLUtil.getInstance_0()
        this.f_textureVertexFloatBuffer := ByteBuffer.allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
        this.f_regionRectangleFloatArray := [JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0), JR.f32(0.0)]
        this.f_regionRectangleVertexFloatBuffer := ByteBuffer.allocateDirect_1(JR.i32(JR.i32(4 * 4) * 3)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
        this.f_regionTextureRectangleFloatArray := JR.newArray(8, 0.0)
        this.f_regionTextureVertexFloatBuffer := ByteBuffer.allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
    }
    jinit_OpenGLESGL11VBOImage_3(l_image, l_bitmapFactory, l_textureFactory) {
        this.jinit_OpenGLESImage_3(l_image, l_bitmapFactory, l_textureFactory)
        this.initFields_OpenGLESGL11VBOImage()
        this.initVertices_0()
        this.f_regionRectangleVertexFloatBuffer.put_1(FloatBuffer.wrap_1(this.f_regionRectangleFloatArray))
        this.f_regionTextureVertexFloatBuffer.put_1(FloatBuffer.wrap_1(this.f_regionTextureRectangleFloatArray))
        return this
    }
    initVertices_0() {
        this.f_textureVertexFloatBuffer.put_1(JR.f32(0.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(1.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(1.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(1.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(0.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(0.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(1.0))
        this.f_textureVertexFloatBuffer.put_1(JR.f32(0.0))
        this.f_textureVertexFloatBuffer.rewind_0()
    }
    set_1(l_gl) {
        l_gl10 := l_gl
        if (super.initTexture_1(l_gl10)) {
            this.f_textureFactory.load_6(l_gl10, GL10.f_GL_TEXTURE_2D, 0, this, 0, true)
            l_gl10.glDisable_1(GL10.f_GL_TEXTURE_2D)
            OpenGLLogUtil.getInstance_0().logError_2(l_gl10, this)
        }
    }
    drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) {
        this.f_regionRectangleFloatArray[1] := JR.f32(l_x)
        this.f_regionRectangleFloatArray[8] := JR.f32(JR.i32(l_viewHeight - l_y))
        this.f_regionRectangleFloatArray[2] := JR.f32(this.f_regionRectangleFloatArray[8] - l_height)
        this.f_regionRectangleFloatArray[4] := JR.f32(JR.f32(l_x) + l_width)
        this.f_regionRectangleFloatArray[5] := this.f_regionRectangleFloatArray[2]
        this.f_regionRectangleFloatArray[7] := JR.f32(l_x)
        this.f_regionRectangleFloatArray[10] := this.f_regionRectangleFloatArray[4]
        this.f_regionRectangleFloatArray[11] := this.f_regionRectangleFloatArray[8]
        this.f_regionTextureRectangleFloatArray[1] := JR.f32(JR.fdiv(l_x_src, JR.f32(this.getWidth_0())))
        this.f_regionTextureRectangleFloatArray[2] := JR.f32(JR.fdiv((JR.f32(l_y_src + l_height)), JR.f32(this.getHeight_0())))
        this.f_regionTextureRectangleFloatArray[3] := JR.f32(JR.fdiv((JR.f32(l_x_src + l_width)), JR.f32(this.getWidth_0())))
        this.f_regionTextureRectangleFloatArray[4] := this.f_regionTextureRectangleFloatArray[2]
        this.f_regionTextureRectangleFloatArray[5] := this.f_regionTextureRectangleFloatArray[1]
        this.f_regionTextureRectangleFloatArray[6] := JR.f32(JR.fdiv(l_y_src, JR.f32(this.getHeight_0())))
        this.f_regionTextureRectangleFloatArray[7] := this.f_regionTextureRectangleFloatArray[3]
        this.f_regionTextureRectangleFloatArray[8] := this.f_regionTextureRectangleFloatArray[6]
        this.f_glUtil.position_2(this.f_regionRectangleVertexFloatBuffer, 0)
        l_gl.glVertexPointer_4(3, GL10.f_GL_FLOAT, 0, this.f_regionRectangleVertexFloatBuffer)
        l_gl.glEnableClientState_1(GL10.f_GL_VERTEX_ARRAY)
        l_gl.glEnable_1(GL10.f_GL_TEXTURE_2D)
        l_gl.glBindTexture_2(GL10.f_GL_TEXTURE_2D, this.f_openGLESImageProperties.f_textureID)
        l_gl.glEnableClientState_1(GL10.f_GL_TEXTURE_COORD_ARRAY)
        this.f_glUtil.position_2(this.f_regionTextureVertexFloatBuffer, 0)
        l_gl.glTexCoordPointer_4(2, GL10.f_GL_FLOAT, 0, this.f_regionTextureVertexFloatBuffer)
        l_gl.glDrawArrays_3(GL10.f_GL_TRIANGLE_STRIP, 0, 4)
        l_gl.glDisableClientState_1(GL10.f_GL_VERTEX_ARRAY)
        l_gl.glDisableClientState_1(GL10.f_GL_TEXTURE_COORD_ARRAY)
        l_gl.glDisable_1(GL10.f_GL_TEXTURE_2D)
    }
    draw_4(l_gl, l_x, l_y, l_z) {
        this.f_regionRectangleFloatArray[1] := JR.f32(l_x)
        this.f_regionRectangleFloatArray[8] := JR.f32((JR.i32(DisplayInfoSingleton.getInstance_0().getLastHeight_0() - l_y)))
        this.f_regionRectangleFloatArray[2] := JR.f32(this.f_regionRectangleFloatArray[8] - JR.f32(this.getHeight_0()))
        this.f_regionRectangleFloatArray[4] := JR.f32((JR.i32(l_x + this.getWidth_0())))
        this.f_regionRectangleFloatArray[5] := this.f_regionRectangleFloatArray[2]
        this.f_regionRectangleFloatArray[7] := JR.f32(l_x)
        this.f_regionRectangleFloatArray[10] := this.f_regionRectangleFloatArray[4]
        this.f_regionRectangleFloatArray[11] := this.f_regionRectangleFloatArray[8]
        this.f_glUtil.position_2(this.f_regionRectangleVertexFloatBuffer, 0)
        l_gl.glVertexPointer_4(3, GL10.f_GL_FLOAT, 0, this.f_regionRectangleVertexFloatBuffer)
        l_gl.glEnableClientState_1(GL10.f_GL_VERTEX_ARRAY)
        l_gl.glEnable_1(GL10.f_GL_TEXTURE_2D)
        l_gl.glBindTexture_2(GL10.f_GL_TEXTURE_2D, this.f_openGLESImageProperties.f_textureID)
        l_gl.glEnableClientState_1(GL10.f_GL_TEXTURE_COORD_ARRAY)
        this.f_glUtil.position_2(this.f_textureVertexFloatBuffer, 0)
        l_gl.glTexCoordPointer_4(2, GL10.f_GL_FLOAT, 0, this.f_textureVertexFloatBuffer)
        l_gl.glDrawArrays_3(GL10.f_GL_TRIANGLE_STRIP, 0, 4)
        l_gl.glDisableClientState_1(GL10.f_GL_VERTEX_ARRAY)
        l_gl.glDisableClientState_1(GL10.f_GL_TEXTURE_COORD_ARRAY)
        l_gl.glDisable_1(GL10.f_GL_TEXTURE_2D)
    }
}


