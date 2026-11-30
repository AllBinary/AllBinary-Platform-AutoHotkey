; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles

class GL11Ext extends JObject {
    static jinterfaces := " GL "
    static f_GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES := 35742
    static f_GL_MATRIX_INDEX_ARRAY_OES := 34884
    static f_GL_MATRIX_INDEX_ARRAY_POINTER_OES := 34889
    static f_GL_MATRIX_INDEX_ARRAY_SIZE_OES := 34886
    static f_GL_MATRIX_INDEX_ARRAY_STRIDE_OES := 34888
    static f_GL_MATRIX_INDEX_ARRAY_TYPE_OES := 34887
    static f_GL_MATRIX_PALETTE_OES := 34880
    static f_GL_MAX_PALETTE_MATRICES_OES := 34882
    static f_GL_MAX_VERTEX_UNITS_OES := 34468
    static f_GL_TEXTURE_CROP_RECT_OES := 35741
    static f_GL_WEIGHT_ARRAY_BUFFER_BINDING_OES := 34974
    static f_GL_WEIGHT_ARRAY_OES := 34477
    static f_GL_WEIGHT_ARRAY_POINTER_OES := 34476
    static f_GL_WEIGHT_ARRAY_SIZE_OES := 34475
    static f_GL_WEIGHT_ARRAY_STRIDE_OES := 34474
    static f_GL_WEIGHT_ARRAY_TYPE_OES := 34473

    jinit_GL11Ext_0() {
        return this
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    glMatrixIndexPointerOES_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glMatrixIndexPointerOES_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glMatrixIndexPointerOES_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glMatrixIndexPointerOES_4_int_int_int_int(a1, a2, a3, a4)
    }
    glWeightPointerOES_4(a1, a2, a3, a4) {
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isInt(a4))
            return this.glWeightPointerOES_4_int_int_int_int(a1, a2, a3, a4)
        if (JR.isInt(a1) && JR.isInt(a2) && JR.isInt(a3) && JR.isA(a4, "JBuffer"))
            return this.glWeightPointerOES_4_int_int_int_Buffer(a1, a2, a3, a4)
        return this.glWeightPointerOES_4_int_int_int_int(a1, a2, a3, a4)
    }
}


