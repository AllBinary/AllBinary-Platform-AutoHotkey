; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles

class GL10 extends JObject {
    static jinterfaces := " GL "
    static f_GL_ADD := 260
    static f_GL_ALIASED_LINE_WIDTH_RANGE := 33902
    static f_GL_ALIASED_POINT_SIZE_RANGE := 33901
    static f_GL_ALPHA := 6406
    static f_GL_ALPHA_BITS := 3413
    static f_GL_ALPHA_TEST := 3008
    static f_GL_ALWAYS := 519
    static f_GL_AMBIENT := 4608
    static f_GL_AMBIENT_AND_DIFFUSE := 5634
    static f_GL_AND := 5377
    static f_GL_AND_INVERTED := 5380
    static f_GL_AND_REVERSE := 5378
    static f_GL_BACK := 1029
    static f_GL_BLEND := 3042
    static f_GL_BLUE_BITS := 3412
    static f_GL_BYTE := 5120
    static f_GL_CCW := 2305
    static f_GL_CLAMP_TO_EDGE := 33071
    static f_GL_CLEAR := 5376
    static f_GL_COLOR_ARRAY := 32886
    static f_GL_COLOR_BUFFER_BIT := 16384
    static f_GL_COLOR_LOGIC_OP := 3058
    static f_GL_COLOR_MATERIAL := 2903
    static f_GL_COMPRESSED_TEXTURE_FORMATS := 34467
    static f_GL_CONSTANT_ATTENUATION := 4615
    static f_GL_COPY := 5379
    static f_GL_COPY_INVERTED := 5388
    static f_GL_CULL_FACE := 2884
    static f_GL_CW := 2304
    static f_GL_DECAL := 8449
    static f_GL_DECR := 7683
    static f_GL_DEPTH_BITS := 3414
    static f_GL_DEPTH_BUFFER_BIT := 256
    static f_GL_DEPTH_TEST := 2929
    static f_GL_DIFFUSE := 4609
    static f_GL_DITHER := 3024
    static f_GL_DONT_CARE := 4352
    static f_GL_DST_ALPHA := 772
    static f_GL_DST_COLOR := 774
    static f_GL_EMISSION := 5632
    static f_GL_EQUAL := 514
    static f_GL_EQUIV := 5385
    static f_GL_EXP := 2048
    static f_GL_EXP2 := 2049
    static f_GL_EXTENSIONS := 7939
    static f_GL_FALSE := 0
    static f_GL_FASTEST := 4353
    static f_GL_FIXED := 5132
    static f_GL_FLAT := 7424
    static f_GL_FLOAT := 5126
    static f_GL_FOG := 2912
    static f_GL_FOG_COLOR := 2918
    static f_GL_FOG_DENSITY := 2914
    static f_GL_FOG_END := 2916
    static f_GL_FOG_HINT := 3156
    static f_GL_FOG_MODE := 2917
    static f_GL_FOG_START := 2915
    static f_GL_FRONT := 1028
    static f_GL_FRONT_AND_BACK := 1032
    static f_GL_GEQUAL := 518
    static f_GL_GREATER := 516
    static f_GL_GREEN_BITS := 3411
    static f_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES := 35739
    static f_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES := 35738
    static f_GL_INCR := 7682
    static f_GL_INVALID_ENUM := 1280
    static f_GL_INVALID_OPERATION := 1282
    static f_GL_INVALID_VALUE := 1281
    static f_GL_INVERT := 5386
    static f_GL_KEEP := 7680
    static f_GL_LEQUAL := 515
    static f_GL_LESS := 513
    static f_GL_LIGHT_MODEL_AMBIENT := 2899
    static f_GL_LIGHT_MODEL_TWO_SIDE := 2898
    static f_GL_LIGHT0 := 16384
    static f_GL_LIGHT1 := 16385
    static f_GL_LIGHT2 := 16386
    static f_GL_LIGHT3 := 16387
    static f_GL_LIGHT4 := 16388
    static f_GL_LIGHT5 := 16389
    static f_GL_LIGHT6 := 16390
    static f_GL_LIGHT7 := 16391
    static f_GL_LIGHTING := 2896
    static f_GL_LINE_LOOP := 2
    static f_GL_LINE_SMOOTH := 2848
    static f_GL_LINE_SMOOTH_HINT := 3154
    static f_GL_LINE_STRIP := 3
    static f_GL_LINEAR := 9729
    static f_GL_LINEAR_ATTENUATION := 4616
    static f_GL_LINEAR_MIPMAP_LINEAR := 9987
    static f_GL_LINEAR_MIPMAP_NEAREST := 9985
    static f_GL_LINES := 1
    static f_GL_LUMINANCE := 6409
    static f_GL_LUMINANCE_ALPHA := 6410
    static f_GL_MAX_ELEMENTS_INDICES := 33001
    static f_GL_MAX_ELEMENTS_VERTICES := 33000
    static f_GL_MAX_LIGHTS := 3377
    static f_GL_MAX_MODELVIEW_STACK_DEPTH := 3382
    static f_GL_MAX_PROJECTION_STACK_DEPTH := 3384
    static f_GL_MAX_TEXTURE_SIZE := 3379
    static f_GL_MAX_TEXTURE_STACK_DEPTH := 3385
    static f_GL_MAX_TEXTURE_UNITS := 34018
    static f_GL_MAX_VIEWPORT_DIMS := 3386
    static f_GL_MODELVIEW := 5888
    static f_GL_MODULATE := 8448
    static f_GL_MULTISAMPLE := 32925
    static f_GL_NAND := 5390
    static f_GL_NEAREST := 9728
    static f_GL_NEAREST_MIPMAP_LINEAR := 9986
    static f_GL_NEAREST_MIPMAP_NEAREST := 9984
    static f_GL_NEVER := 512
    static f_GL_NICEST := 4354
    static f_GL_NO_ERROR := 0
    static f_GL_NOOP := 5381
    static f_GL_NOR := 5384
    static f_GL_NORMAL_ARRAY := 32885
    static f_GL_NORMALIZE := 2977
    static f_GL_NOTEQUAL := 517
    static f_GL_NUM_COMPRESSED_TEXTURE_FORMATS := 34466
    static f_GL_ONE := 1
    static f_GL_ONE_MINUS_DST_ALPHA := 773
    static f_GL_ONE_MINUS_DST_COLOR := 775
    static f_GL_ONE_MINUS_SRC_ALPHA := 771
    static f_GL_ONE_MINUS_SRC_COLOR := 769
    static f_GL_OR := 5383
    static f_GL_OR_INVERTED := 5389
    static f_GL_OR_REVERSE := 5387
    static f_GL_OUT_OF_MEMORY := 1285
    static f_GL_PACK_ALIGNMENT := 3333
    static f_GL_PALETTE4_R5_G6_B5_OES := 35730
    static f_GL_PALETTE4_RGB5_A1_OES := 35732
    static f_GL_PALETTE4_RGB8_OES := 35728
    static f_GL_PALETTE4_RGBA4_OES := 35731
    static f_GL_PALETTE4_RGBA8_OES := 35729
    static f_GL_PALETTE8_R5_G6_B5_OES := 35735
    static f_GL_PALETTE8_RGB5_A1_OES := 35737
    static f_GL_PALETTE8_RGB8_OES := 35733
    static f_GL_PALETTE8_RGBA4_OES := 35736
    static f_GL_PALETTE8_RGBA8_OES := 35734
    static f_GL_PERSPECTIVE_CORRECTION_HINT := 3152
    static f_GL_POINT_SMOOTH := 2832
    static f_GL_POINT_SMOOTH_HINT := 3153
    static f_GL_POINTS := 0
    static f_GL_POINT_FADE_THRESHOLD_SIZE := 33064
    static f_GL_POINT_SIZE := 2833
    static f_GL_POLYGON_OFFSET_FILL := 32823
    static f_GL_POLYGON_SMOOTH_HINT := 3155
    static f_GL_POSITION := 4611
    static f_GL_PROJECTION := 5889
    static f_GL_QUADRATIC_ATTENUATION := 4617
    static f_GL_RED_BITS := 3410
    static f_GL_RENDERER := 7937
    static f_GL_REPEAT := 10497
    static f_GL_REPLACE := 7681
    static f_GL_RESCALE_NORMAL := 32826
    static f_GL_RGB := 6407
    static f_GL_RGBA := 6408
    static f_GL_SAMPLE_ALPHA_TO_COVERAGE := 32926
    static f_GL_SAMPLE_ALPHA_TO_ONE := 32927
    static f_GL_SAMPLE_COVERAGE := 32928
    static f_GL_SCISSOR_TEST := 3089
    static f_GL_SET := 5391
    static f_GL_SHININESS := 5633
    static f_GL_SHORT := 5122
    static f_GL_SMOOTH := 7425
    static f_GL_SMOOTH_LINE_WIDTH_RANGE := 2850
    static f_GL_SMOOTH_POINT_SIZE_RANGE := 2834
    static f_GL_SPECULAR := 4610
    static f_GL_SPOT_CUTOFF := 4614
    static f_GL_SPOT_DIRECTION := 4612
    static f_GL_SPOT_EXPONENT := 4613
    static f_GL_SRC_ALPHA := 770
    static f_GL_SRC_ALPHA_SATURATE := 776
    static f_GL_SRC_COLOR := 768
    static f_GL_STACK_OVERFLOW := 1283
    static f_GL_STACK_UNDERFLOW := 1284
    static f_GL_STENCIL_BITS := 3415
    static f_GL_STENCIL_BUFFER_BIT := 1024
    static f_GL_STENCIL_TEST := 2960
    static f_GL_SUBPIXEL_BITS := 3408
    static f_GL_TEXTURE := 5890
    static f_GL_TEXTURE_2D := 3553
    static f_GL_TEXTURE_COORD_ARRAY := 32888
    static f_GL_TEXTURE_ENV := 8960
    static f_GL_TEXTURE_ENV_COLOR := 8705
    static f_GL_TEXTURE_ENV_MODE := 8704
    static f_GL_TEXTURE_MAG_FILTER := 10240
    static f_GL_TEXTURE_MIN_FILTER := 10241
    static f_GL_TEXTURE_WRAP_S := 10242
    static f_GL_TEXTURE_WRAP_T := 10243
    static f_GL_TEXTURE0 := 33984
    static f_GL_TEXTURE1 := 33985
    static f_GL_TEXTURE2 := 33986
    static f_GL_TEXTURE3 := 33987
    static f_GL_TEXTURE4 := 33988
    static f_GL_TEXTURE5 := 33989
    static f_GL_TEXTURE6 := 33990
    static f_GL_TEXTURE7 := 33991
    static f_GL_TEXTURE8 := 33992
    static f_GL_TEXTURE9 := 33993
    static f_GL_TEXTURE10 := 33994
    static f_GL_TEXTURE11 := 33995
    static f_GL_TEXTURE12 := 33996
    static f_GL_TEXTURE13 := 33997
    static f_GL_TEXTURE14 := 33998
    static f_GL_TEXTURE15 := 33999
    static f_GL_TEXTURE16 := 34000
    static f_GL_TEXTURE17 := 34001
    static f_GL_TEXTURE18 := 34002
    static f_GL_TEXTURE19 := 34003
    static f_GL_TEXTURE20 := 34004
    static f_GL_TEXTURE21 := 34005
    static f_GL_TEXTURE22 := 34006
    static f_GL_TEXTURE23 := 34007
    static f_GL_TEXTURE24 := 34008
    static f_GL_TEXTURE25 := 34009
    static f_GL_TEXTURE26 := 34010
    static f_GL_TEXTURE27 := 34011
    static f_GL_TEXTURE28 := 34012
    static f_GL_TEXTURE29 := 34013
    static f_GL_TEXTURE30 := 34014
    static f_GL_TEXTURE31 := 34015
    static f_GL_TRIANGLE_FAN := 6
    static f_GL_TRIANGLE_STRIP := 5
    static f_GL_TRIANGLES := 4
    static f_GL_TRUE := 1
    static f_GL_UNPACK_ALIGNMENT := 3317
    static f_GL_UNSIGNED_BYTE := 5121
    static f_GL_UNSIGNED_SHORT := 5123
    static f_GL_UNSIGNED_SHORT_4_4_4_4 := 32819
    static f_GL_UNSIGNED_SHORT_5_5_5_1 := 32820
    static f_GL_UNSIGNED_SHORT_5_6_5 := 33635
    static f_GL_VENDOR := 7936
    static f_GL_VERSION := 7938
    static f_GL_VERTEX_ARRAY := 32884
    static f_GL_XOR := 5382
    static f_GL_ZERO := 0

    jinit_GL10_0() {
        return this
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


