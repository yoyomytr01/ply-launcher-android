.class public Lnet/objecthunter/exp4j/function/Functions;
.super Ljava/lang/Object;
.source "Functions.java"


# static fields
.field private static final BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

.field private static final INDEX_ABS:I = 0x11

.field private static final INDEX_ACOS:I = 0xd

.field private static final INDEX_ASIN:I = 0xc

.field private static final INDEX_ATAN:I = 0xe

.field private static final INDEX_CBRT:I = 0x10

.field private static final INDEX_CEIL:I = 0x12

.field private static final INDEX_COS:I = 0x1

.field private static final INDEX_COSH:I = 0x7

.field private static final INDEX_COT:I = 0x5

.field private static final INDEX_COTH:I = 0xb

.field private static final INDEX_CSC:I = 0x3

.field private static final INDEX_CSCH:I = 0x9

.field private static final INDEX_EXP:I = 0x15

.field private static final INDEX_EXPM1:I = 0x16

.field private static final INDEX_FLOOR:I = 0x13

.field private static final INDEX_LOG:I = 0x19

.field private static final INDEX_LOG10:I = 0x17

.field private static final INDEX_LOG1P:I = 0x1a

.field private static final INDEX_LOG2:I = 0x18

.field private static final INDEX_LOGB:I = 0x1b

.field private static final INDEX_POW:I = 0x14

.field private static final INDEX_SEC:I = 0x4

.field private static final INDEX_SECH:I = 0xa

.field private static final INDEX_SGN:I = 0x1c

.field private static final INDEX_SIN:I = 0x0

.field private static final INDEX_SINH:I = 0x6

.field private static final INDEX_SQRT:I = 0xf

.field private static final INDEX_TAN:I = 0x2

.field private static final INDEX_TANH:I = 0x8

.field private static final INDEX_TO_DEGREE:I = 0x1e

.field private static final INDEX_TO_RADIAN:I = 0x1d


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x1f

    .line 55
    new-array v0, v0, [Lnet/objecthunter/exp4j/function/Function;

    sput-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    .line 58
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$1;

    const-string v2, "sin"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$1;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 64
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$2;

    const-string v2, "cos"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$2;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 70
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$3;

    const-string v3, "tan"

    invoke-direct {v1, v3}, Lnet/objecthunter/exp4j/function/Functions$3;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    .line 76
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$4;

    const-string v4, "cot"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$4;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x5

    aput-object v1, v0, v4

    .line 86
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$5;

    const-string v4, "log"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$5;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x19

    aput-object v1, v0, v4

    .line 92
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$6;

    const-string v4, "log2"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$6;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x18

    aput-object v1, v0, v4

    .line 98
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$7;

    const-string v4, "log10"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$7;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x17

    aput-object v1, v0, v4

    .line 104
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$8;

    const-string v4, "log1p"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$8;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x1a

    aput-object v1, v0, v4

    .line 110
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$9;

    const-string v4, "abs"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$9;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x11

    aput-object v1, v0, v4

    .line 116
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$10;

    const-string v4, "acos"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$10;-><init>(Ljava/lang/String;)V

    const/16 v4, 0xd

    aput-object v1, v0, v4

    .line 122
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$11;

    const-string v4, "asin"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$11;-><init>(Ljava/lang/String;)V

    const/16 v4, 0xc

    aput-object v1, v0, v4

    .line 128
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$12;

    const-string v4, "atan"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$12;-><init>(Ljava/lang/String;)V

    const/16 v4, 0xe

    aput-object v1, v0, v4

    .line 134
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$13;

    const-string v4, "cbrt"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$13;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x10

    aput-object v1, v0, v4

    .line 140
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$14;

    const-string v4, "floor"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$14;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x13

    aput-object v1, v0, v4

    .line 146
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$15;

    const-string v4, "sinh"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$15;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x6

    aput-object v1, v0, v4

    .line 152
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$16;

    const-string v4, "sqrt"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$16;-><init>(Ljava/lang/String;)V

    const/16 v4, 0xf

    aput-object v1, v0, v4

    .line 158
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$17;

    const-string v4, "tanh"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$17;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x8

    aput-object v1, v0, v4

    .line 164
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$18;

    const-string v4, "cosh"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$18;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x7

    aput-object v1, v0, v4

    .line 170
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$19;

    const-string v4, "ceil"

    invoke-direct {v1, v4}, Lnet/objecthunter/exp4j/function/Functions$19;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x12

    aput-object v1, v0, v4

    .line 176
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$20;

    const-string v4, "pow"

    invoke-direct {v1, v4, v3}, Lnet/objecthunter/exp4j/function/Functions$20;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x14

    aput-object v1, v0, v4

    .line 182
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$21;

    const-string v4, "exp"

    invoke-direct {v1, v4, v2}, Lnet/objecthunter/exp4j/function/Functions$21;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x15

    aput-object v1, v0, v4

    .line 188
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$22;

    const-string v4, "expm1"

    invoke-direct {v1, v4, v2}, Lnet/objecthunter/exp4j/function/Functions$22;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x16

    aput-object v1, v0, v4

    .line 194
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$23;

    const-string v4, "signum"

    invoke-direct {v1, v4, v2}, Lnet/objecthunter/exp4j/function/Functions$23;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    .line 206
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$24;

    const-string v2, "csc"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$24;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 216
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$25;

    const-string v2, "sec"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$25;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 226
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$26;

    const-string v2, "csch"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$26;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 237
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$27;

    const-string v2, "sech"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$27;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 243
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$28;

    const-string v2, "coth"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$28;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 249
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$29;

    const-string v2, "logb"

    invoke-direct {v1, v2, v3}, Lnet/objecthunter/exp4j/function/Functions$29;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 255
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$30;

    const-string/jumbo v2, "toradian"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$30;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    .line 261
    new-instance v1, Lnet/objecthunter/exp4j/function/Functions$31;

    const-string/jumbo v2, "todegree"

    invoke-direct {v1, v2}, Lnet/objecthunter/exp4j/function/Functions$31;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBuiltinFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;
    .locals 25

    move-object/from16 v0, p0

    .line 278
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v2, 0x15

    const/16 v3, 0x14

    const/16 v4, 0x13

    const/16 v5, 0x12

    const/16 v6, 0x11

    const/16 v7, 0x10

    const/16 v8, 0xf

    const/16 v9, 0xe

    const/16 v10, 0xd

    const/16 v11, 0xc

    const/16 v12, 0xb

    const/16 v13, 0xa

    const/16 v14, 0x9

    const/16 v15, 0x8

    const/16 v16, 0x7

    const/16 v17, 0x6

    const/16 v18, 0x5

    const/16 v19, 0x4

    const/16 v20, 0x3

    const/16 v21, 0x2

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v24, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "log1p"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v24, 0x1d

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "log10"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v24, 0x1c

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "floor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v24, 0x1b

    goto/16 :goto_0

    :sswitch_3
    const-string v1, "expm1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v24, 0x1a

    goto/16 :goto_0

    :sswitch_4
    const-string v1, "tanh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v24, 0x19

    goto/16 :goto_0

    :sswitch_5
    const-string v1, "sqrt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v24, 0x18

    goto/16 :goto_0

    :sswitch_6
    const-string v1, "sinh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v24, 0x17

    goto/16 :goto_0

    :sswitch_7
    const-string v1, "sech"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v24, 0x16

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "log2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v24, 0x15

    goto/16 :goto_0

    :sswitch_9
    const-string v1, "csch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v24, 0x14

    goto/16 :goto_0

    :sswitch_a
    const-string v1, "coth"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v24, 0x13

    goto/16 :goto_0

    :sswitch_b
    const-string v1, "cosh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v24, 0x12

    goto/16 :goto_0

    :sswitch_c
    const-string v1, "ceil"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v24, 0x11

    goto/16 :goto_0

    :sswitch_d
    const-string v1, "cbrt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v24, 0x10

    goto/16 :goto_0

    :sswitch_e
    const-string v1, "atan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v24, 0xf

    goto/16 :goto_0

    :sswitch_f
    const-string v1, "asin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v24, 0xe

    goto/16 :goto_0

    :sswitch_10
    const-string v1, "acos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v24, 0xd

    goto/16 :goto_0

    :sswitch_11
    const-string v1, "tan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_0

    :cond_11
    const/16 v24, 0xc

    goto/16 :goto_0

    :sswitch_12
    const-string v1, "sin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_0

    :cond_12
    const/16 v24, 0xb

    goto/16 :goto_0

    :sswitch_13
    const-string v1, "sec"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :cond_13
    const/16 v24, 0xa

    goto/16 :goto_0

    :sswitch_14
    const-string v1, "pow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_0

    :cond_14
    const/16 v24, 0x9

    goto/16 :goto_0

    :sswitch_15
    const-string v1, "log"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :cond_15
    const/16 v24, 0x8

    goto/16 :goto_0

    :sswitch_16
    const-string v1, "exp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_0

    :cond_16
    const/16 v24, 0x7

    goto :goto_0

    :sswitch_17
    const-string v1, "csc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_0

    :cond_17
    const/16 v24, 0x6

    goto :goto_0

    :sswitch_18
    const-string v1, "cot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_0

    :cond_18
    const/16 v24, 0x5

    goto :goto_0

    :sswitch_19
    const-string v1, "cos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto :goto_0

    :cond_19
    const/16 v24, 0x4

    goto :goto_0

    :sswitch_1a
    const-string v1, "abs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_0

    :cond_1a
    const/16 v24, 0x3

    goto :goto_0

    :sswitch_1b
    const-string v1, "signum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_0

    :cond_1b
    const/16 v24, 0x2

    goto :goto_0

    :sswitch_1c
    const-string/jumbo v1, "toradian"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_0

    :cond_1c
    const/16 v24, 0x1

    goto :goto_0

    :sswitch_1d
    const-string/jumbo v1, "todegree"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_0

    :cond_1d
    const/16 v24, 0x0

    :goto_0
    packed-switch v24, :pswitch_data_0

    const/4 v0, 0x0

    return-object v0

    .line 308
    :pswitch_0
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x1a

    aget-object v0, v0, v1

    return-object v0

    .line 304
    :pswitch_1
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x17

    aget-object v0, v0, v1

    return-object v0

    .line 312
    :pswitch_2
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v4

    return-object v0

    .line 322
    :pswitch_3
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x16

    aget-object v0, v0, v1

    return-object v0

    .line 298
    :pswitch_4
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v15

    return-object v0

    .line 314
    :pswitch_5
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v8

    return-object v0

    .line 294
    :pswitch_6
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v17

    return-object v0

    .line 332
    :pswitch_7
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v13

    return-object v0

    .line 306
    :pswitch_8
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x18

    aget-object v0, v0, v1

    return-object v0

    .line 330
    :pswitch_9
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v14

    return-object v0

    .line 334
    :pswitch_a
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v12

    return-object v0

    .line 296
    :pswitch_b
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v16

    return-object v0

    .line 310
    :pswitch_c
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v5

    return-object v0

    .line 316
    :pswitch_d
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v7

    return-object v0

    .line 292
    :pswitch_e
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v9

    return-object v0

    .line 288
    :pswitch_f
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v11

    return-object v0

    .line 290
    :pswitch_10
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v10

    return-object v0

    .line 284
    :pswitch_11
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v21

    return-object v0

    .line 280
    :pswitch_12
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v23

    return-object v0

    .line 328
    :pswitch_13
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v19

    return-object v0

    .line 318
    :pswitch_14
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v3

    return-object v0

    .line 302
    :pswitch_15
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x19

    aget-object v0, v0, v1

    return-object v0

    .line 320
    :pswitch_16
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v2

    return-object v0

    .line 326
    :pswitch_17
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v20

    return-object v0

    .line 286
    :pswitch_18
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v18

    return-object v0

    .line 282
    :pswitch_19
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v22

    return-object v0

    .line 300
    :pswitch_1a
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    aget-object v0, v0, v6

    return-object v0

    .line 324
    :pswitch_1b
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x1c

    aget-object v0, v0, v1

    return-object v0

    .line 336
    :pswitch_1c
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x1d

    aget-object v0, v0, v1

    return-object v0

    .line 338
    :pswitch_1d
    sget-object v0, Lnet/objecthunter/exp4j/function/Functions;->BUILT_IN_FUNCTIONS:[Lnet/objecthunter/exp4j/function/Function;

    const/16 v1, 0x1e

    aget-object v0, v0, v1

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x4dbf8af9 -> :sswitch_1d
        -0x36158fa4 -> :sswitch_1c
        -0x35ca8eeb -> :sswitch_1b
        0x17872 -> :sswitch_1a
        0x18187 -> :sswitch_19
        0x18188 -> :sswitch_18
        0x181f3 -> :sswitch_17
        0x18a1d -> :sswitch_16
        0x1a344 -> :sswitch_15
        0x1b258 -> :sswitch_14
        0x1bc51 -> :sswitch_13
        0x1bcd8 -> :sswitch_12
        0x1bfa1 -> :sswitch_11
        0x2d9986 -> :sswitch_10
        0x2dd4d7 -> :sswitch_f
        0x2dd7a0 -> :sswitch_e
        0x2e7ee1 -> :sswitch_d
        0x2e8905 -> :sswitch_c
        0x2eafc1 -> :sswitch_b
        0x2eafe0 -> :sswitch_a
        0x2ebcd5 -> :sswitch_9
        0x32c56e -> :sswitch_8
        0x35ce37 -> :sswitch_7
        0x35de90 -> :sswitch_6
        0x35fd20 -> :sswitch_5
        0x3634e7 -> :sswitch_4
        0x5c78441 -> :sswitch_3
        0x5d0240c -> :sswitch_2
        0x625e863 -> :sswitch_1
        0x625e8a3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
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
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
