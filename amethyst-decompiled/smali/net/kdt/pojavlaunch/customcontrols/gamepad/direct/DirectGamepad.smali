.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepad;
.super Ljava/lang/Object;
.source "DirectGamepad.java"

# interfaces
.implements Lfr/spse/gamepad_remapper/GamepadHandler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleGamepadInput(IF)V
    .locals 16

    move/from16 v0, p1

    move/from16 v1, p2

    const-wide v2, 0x3feb333333333333L    # 0.85

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-eqz v0, :cond_a

    if-eq v0, v4, :cond_9

    const/4 v7, 0x2

    const/16 v8, 0xb

    if-eq v0, v8, :cond_8

    const/16 v9, 0x60

    if-eq v0, v9, :cond_7

    const/16 v9, 0x61

    if-eq v0, v9, :cond_6

    const/16 v9, 0x63

    if-eq v0, v9, :cond_0

    const/16 v7, 0x64

    const/4 v9, 0x3

    if-eq v0, v7, :cond_5

    const/4 v7, 0x5

    const/4 v10, 0x4

    const-wide v11, -0x4014cccccccccccdL    # -0.85

    const/16 v13, 0xc

    const/16 v14, 0xd

    const/16 v15, 0xe

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    const/4 v7, -0x1

    :cond_0
    :goto_0
    :pswitch_0
    const/4 v9, -0x1

    goto/16 :goto_5

    :pswitch_1
    const/4 v7, 0x6

    goto :goto_0

    :pswitch_2
    const/4 v7, 0x7

    goto :goto_0

    :pswitch_3
    const/16 v7, 0xa

    goto :goto_0

    :pswitch_4
    const/16 v7, 0x9

    goto :goto_0

    :pswitch_5
    const/4 v7, 0x4

    goto :goto_0

    .line 41
    :pswitch_6
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v8, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 42
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v14, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 43
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v15, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 44
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v13, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void

    :pswitch_7
    const/16 v7, 0xc

    goto :goto_0

    :pswitch_8
    const/16 v7, 0xe

    goto :goto_0

    :pswitch_9
    const/16 v7, 0xd

    goto :goto_0

    :pswitch_a
    const/16 v7, 0xb

    goto :goto_0

    :pswitch_b
    const/4 v7, -0x1

    const/4 v9, 0x5

    goto :goto_5

    :pswitch_c
    const/4 v7, -0x1

    const/4 v9, 0x4

    goto :goto_5

    .line 61
    :pswitch_d
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    float-to-double v6, v1

    cmpg-double v1, v6, v11

    if-gez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v8, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 65
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    cmpl-double v1, v6, v2

    if-lez v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    invoke-virtual {v0, v14, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void

    .line 51
    :pswitch_e
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    float-to-double v6, v1

    cmpg-double v1, v6, v11

    if-gez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v0, v15, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 55
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    cmpl-double v1, v6, v2

    if-lez v1, :cond_4

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    :goto_4
    invoke-virtual {v0, v13, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void

    :pswitch_f
    const/4 v7, -0x1

    goto :goto_5

    :cond_5
    const/4 v7, 0x3

    goto :goto_0

    :cond_6
    const/4 v7, 0x1

    goto :goto_0

    :cond_7
    const/4 v7, 0x0

    goto :goto_0

    :cond_8
    const/4 v7, -0x1

    const/4 v9, 0x2

    goto :goto_5

    :cond_9
    const/4 v7, -0x1

    const/4 v9, 0x1

    goto :goto_5

    :cond_a
    const/4 v7, -0x1

    const/4 v9, 0x0

    :goto_5
    if-eq v7, v6, :cond_c

    .line 72
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    float-to-double v10, v1

    cmpl-double v8, v10, v2

    if-lez v8, :cond_b

    goto :goto_6

    :cond_b
    const/4 v4, 0x0

    :goto_6
    invoke-virtual {v0, v7, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :cond_c
    if-eq v9, v6, :cond_d

    .line 75
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadAxisBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v9, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    :cond_d
    return-void

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x66
        :pswitch_5
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
