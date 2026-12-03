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
    glTexParameterfv_4(l_target, l_pname, l_param, l_offset) {
        throw JR.abstractMethod("glTexParameterfv")
    }
    glCurrentPaletteMatrixOES_1(l_matrixpaletteindex) {
        throw JR.abstractMethod("glCurrentPaletteMatrixOES")
    }
    glDrawTexfOES_5(l_x, l_y, l_z, l_width, l_height) {
        throw JR.abstractMethod("glDrawTexfOES")
    }
    glDrawTexfvOES_2(l_coords, l_offset) {
        throw JR.abstractMethod("glDrawTexfvOES")
    }
    glDrawTexfvOES_1(l_coords) {
        throw JR.abstractMethod("glDrawTexfvOES")
    }
    glDrawTexiOES_5(l_x, l_y, l_z, l_width, l_height) {
        throw JR.abstractMethod("glDrawTexiOES")
    }
    glDrawTexivOES_2(l_coords, l_offset) {
        throw JR.abstractMethod("glDrawTexivOES")
    }
    glDrawTexivOES_1(l_coords) {
        throw JR.abstractMethod("glDrawTexivOES")
    }
    glDrawTexsOES_5(l_x, l_y, l_z, l_width, l_height) {
        throw JR.abstractMethod("glDrawTexsOES")
    }
    glDrawTexsvOES_2(l_coords, l_offset) {
        throw JR.abstractMethod("glDrawTexsvOES")
    }
    glDrawTexsvOES_1(l_coords) {
        throw JR.abstractMethod("glDrawTexsvOES")
    }
    glDrawTexxOES_5(l_x, l_y, l_z, l_width, l_height) {
        throw JR.abstractMethod("glDrawTexxOES")
    }
    glDrawTexxvOES_2(l_coords, l_offset) {
        throw JR.abstractMethod("glDrawTexxvOES")
    }
    glDrawTexxvOES_1(l_coords) {
        throw JR.abstractMethod("glDrawTexxvOES")
    }
    glEnable_1(l_cap) {
        throw JR.abstractMethod("glEnable")
    }
    glEnableClientState_1(l_array) {
        throw JR.abstractMethod("glEnableClientState")
    }
    glLoadPaletteFromModelViewMatrixOES_0() {
        throw JR.abstractMethod("glLoadPaletteFromModelViewMatrixOES")
    }
    glMatrixIndexPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer) {
        throw JR.abstractMethod("glMatrixIndexPointerOES")
    }
    glMatrixIndexPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glMatrixIndexPointerOES")
    }
    glWeightPointerOES_4_int_int_int_Buffer(l_size, l_type, l_stride, l_pointer) {
        throw JR.abstractMethod("glWeightPointerOES")
    }
    glWeightPointerOES_4_int_int_int_int(l_size, l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glWeightPointerOES")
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


