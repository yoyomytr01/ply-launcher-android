.class public Lnet/kdt/pojavlaunch/customcontrols/ControlData;
.super Ljava/lang/Object;
.source "ControlData.java"


# static fields
.field public static final SPECIALBTN_KEYBOARD:I = -0x1

.field public static final SPECIALBTN_MENU:I = -0x9

.field public static final SPECIALBTN_MOUSEBCK:I = -0xa

.field public static final SPECIALBTN_MOUSEFWD:I = -0xb

.field public static final SPECIALBTN_MOUSEMID:I = -0x6

.field public static final SPECIALBTN_MOUSEPRI:I = -0x3

.field public static final SPECIALBTN_MOUSESEC:I = -0x4

.field public static final SPECIALBTN_SCROLLDOWN:I = -0x8

.field public static final SPECIALBTN_SCROLLUP:I = -0x7

.field public static final SPECIALBTN_TOGGLECTRL:I = -0x2

.field public static final SPECIALBTN_VIRTUALMOUSE:I = -0x5

.field private static SPECIAL_BUTTONS:[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

.field private static SPECIAL_BUTTON_NAME_ARRAY:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static builder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lnet/objecthunter/exp4j/ExpressionBuilder;",
            ">;"
        }
    .end annotation
.end field

.field private static conversionMap:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public bgColor:I

.field public cornerRadius:F

.field public displayInGame:Z

.field public displayInMenu:Z

.field public dynamicX:Ljava/lang/String;

.field public dynamicY:Ljava/lang/String;

.field private height:F

.field public transient isHideable:Z

.field public isSwipeable:Z

.field public isToggle:Z

.field public keycodes:[I

.field public name:Ljava/lang/String;

.field public opacity:F

.field public passThruEnabled:Z

.field public strokeColor:I

.field public strokeWidth:F

.field private width:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->builder:Ljava/lang/ref/WeakReference;

    .line 42
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->conversionMap:Ljava/lang/ref/WeakReference;

    .line 45
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildExpressionBuilder()V

    .line 46
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildConversionMap()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 74
    const-string v0, "button"

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I[IFFZ)V
    .locals 6

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v0, p0

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[IFFZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v0, p0

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 78
    new-array v0, v0, [I

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[I)V
    .locals 3

    .line 82
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-direct {p0, p1, p2, v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[IFF)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[IFF)V
    .locals 7

    const/high16 v5, 0x42480000    # 50.0f

    const/high16 v6, 0x42480000    # 50.0f

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 86
    invoke-direct/range {v0 .. v6}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[IFFFF)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[IFFFF)V
    .locals 8

    .line 98
    invoke-static {p3}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v3

    invoke-static {p4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v7}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[IFFZ)V
    .locals 9

    const/high16 v0, 0x42480000    # 50.0f

    if-eqz p5, :cond_0

    const/high16 v7, 0x42480000    # 50.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v7, 0x42a00000    # 80.0f

    :goto_0
    if-eqz p5, :cond_1

    const/high16 v8, 0x42480000    # 50.0f

    goto :goto_1

    :cond_1
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v8, 0x41f00000    # 30.0f

    :goto_1
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    .line 94
    invoke-direct/range {v2 .. v8}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[IFFFF)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/high16 v6, 0x42480000    # 50.0f

    const/4 v7, 0x0

    const/high16 v5, 0x42480000    # 50.0f

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 102
    invoke-direct/range {v0 .. v7}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZ)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x4d000000    # 1.3421773E8f

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    .line 114
    invoke-direct/range {v0 .. v16}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZFIIFFZZZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZFIIFFZZZZ)V
    .locals 2

    move-object v0, p0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 118
    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    .line 119
    invoke-static {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->inflateKeycodeArray([I)[I

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    move-object v1, p3

    .line 120
    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    move-object v1, p4

    .line 121
    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    move v1, p5

    .line 122
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->width:F

    move v1, p6

    .line 123
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->height:F

    move v1, p7

    .line 124
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    move v1, p8

    .line 125
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    move v1, p9

    .line 126
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    move v1, p10

    .line 127
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    move v1, p11

    .line 128
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    move v1, p12

    .line 129
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    move v1, p13

    .line 130
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    move/from16 v1, p14

    .line 131
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    move/from16 v1, p15

    .line 132
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    move/from16 v1, p16

    .line 133
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 10

    const/high16 v0, 0x42480000    # 50.0f

    if-eqz p5, :cond_0

    const/high16 v7, 0x42480000    # 50.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v7, 0x42a00000    # 80.0f

    :goto_0
    if-eqz p5, :cond_1

    const/high16 v8, 0x42480000    # 50.0f

    goto :goto_1

    :cond_1
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v8, 0x41f00000    # 30.0f

    :goto_1
    const/4 v9, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 110
    invoke-direct/range {v2 .. v9}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZ)V

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 19

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 138
    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    iget-object v3, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    iget-object v4, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    iget-object v5, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    iget v6, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->width:F

    iget v7, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->height:F

    iget-boolean v8, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    iget v9, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    iget v10, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    iget v11, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    iget v12, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    iget v13, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    iget-boolean v14, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    iget-boolean v15, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    move-object/from16 v18, v1

    iget-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    move/from16 v16, v1

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    move/from16 v17, v0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v17}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;FFZFIIFFZZZZ)V

    return-void
.end method

.method private static buildConversionMap()V
    .locals 4

    .line 240
    new-instance v0, Landroid/util/ArrayMap;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 241
    const-string/jumbo v1, "top"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    const-string v1, "left"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    const-string v1, "right"

    const-string v2, "DUMMY_RIGHT"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    const-string v1, "bottom"

    const-string v2, "DUMMY_BOTTOM"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    const-string/jumbo v1, "width"

    const-string v2, "DUMMY_WIDTH"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    const-string v1, "height"

    const-string v2, "DUMMY_HEIGHT"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    const-string v1, "screen_width"

    const-string v2, "DUMMY_DATA"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    const-string v1, "screen_height"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->getMarginDistance()F

    move-result v1

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "margin"

    invoke-virtual {v0, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    const-string v1, "preferred_scale"

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->conversionMap:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static buildExpressionBuilder()V
    .locals 4

    .line 208
    new-instance v0, Lnet/objecthunter/exp4j/ExpressionBuilder;

    const-string v1, "1 + 1"

    invoke-direct {v0, v1}, Lnet/objecthunter/exp4j/ExpressionBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData$2;

    const-string v2, "dp"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData$2;-><init>(Ljava/lang/String;I)V

    .line 209
    invoke-virtual {v0, v1}, Lnet/objecthunter/exp4j/ExpressionBuilder;->function(Lnet/objecthunter/exp4j/function/Function;)Lnet/objecthunter/exp4j/ExpressionBuilder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData$1;

    const-string v2, "px"

    invoke-direct {v1, v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData$1;-><init>(Ljava/lang/String;I)V

    .line 215
    invoke-virtual {v0, v1}, Lnet/objecthunter/exp4j/ExpressionBuilder;->function(Lnet/objecthunter/exp4j/function/Function;)Lnet/objecthunter/exp4j/ExpressionBuilder;

    move-result-object v0

    .line 221
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->builder:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static buildSpecialButtonArray()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 181
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTON_NAME_ARRAY:Ljava/util/List;

    if-nez v0, :cond_1

    .line 182
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 183
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 184
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "SPECIAL_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 186
    :cond_0
    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTON_NAME_ARRAY:Ljava/util/List;

    .line 187
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 190
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTON_NAME_ARRAY:Ljava/util/List;

    return-object v0
.end method

.method private static calculate(Ljava/lang/String;)F
    .locals 2

    .line 194
    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setExpression(Ljava/lang/String;)V

    .line 195
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->builder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/ExpressionBuilder;

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/ExpressionBuilder;->build()Lnet/objecthunter/exp4j/Expression;

    move-result-object p0

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/Expression;->evaluate()D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method private fillConversionMap()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 296
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->conversionMap:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    if-nez v0, :cond_0

    .line 298
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildConversionMap()V

    .line 299
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->conversionMap:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 302
    :cond_0
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "right"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "bottom"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "width"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_width"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_height"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "preferred_scale"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 15

    .line 159
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTONS:[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    if-nez v0, :cond_0

    .line 160
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v1, -0x1

    filled-new-array {v1}, [I

    move-result-object v3

    const-string v5, "${margin}"

    const/4 v6, 0x0

    const-string v2, "Keyboard"

    const-string v4, "${margin} * 3 + ${width} * 2"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v2, -0x2

    filled-new-array {v2}, [I

    move-result-object v2

    const-string v3, "${bottom} - ${margin}"

    const-string v4, "GUI"

    const-string v5, "${margin}"

    invoke-direct {v1, v4, v2, v5, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v3, -0x3

    filled-new-array {v3}, [I

    move-result-object v3

    const-string v4, "PRI"

    const-string v6, "${screen_height} - ${margin} * 3 - ${height} * 3"

    invoke-direct {v2, v4, v3, v5, v6}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v4, -0x4

    filled-new-array {v4}, [I

    move-result-object v4

    const-string v7, "${margin} * 3 + ${width} * 2"

    const-string v8, "SEC"

    invoke-direct {v3, v8, v4, v7, v6}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v6, -0x5

    filled-new-array {v6}, [I

    move-result-object v11

    const-string v13, "${margin}"

    const/4 v14, 0x0

    const-string v10, "Mouse"

    const-string v12, "${right}"

    move-object v9, v4

    invoke-direct/range {v9 .. v14}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v7, -0x6

    filled-new-array {v7}, [I

    move-result-object v7

    const-string v8, "MID"

    invoke-direct {v6, v8, v7, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v7, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v8, -0x7

    filled-new-array {v8}, [I

    move-result-object v8

    const-string v9, "SCROLLUP"

    invoke-direct {v7, v9, v8, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v8, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v9, -0x8

    filled-new-array {v9}, [I

    move-result-object v9

    const-string v10, "SCROLLDOWN"

    invoke-direct {v8, v10, v9, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v10, -0x9

    filled-new-array {v10}, [I

    move-result-object v10

    const-string v11, "MENU"

    invoke-direct {v9, v11, v10, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v11, -0xa

    filled-new-array {v11}, [I

    move-result-object v11

    const-string v12, "BCK"

    invoke-direct {v10, v12, v11, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v12, -0xb

    filled-new-array {v12}, [I

    move-result-object v12

    const-string v13, "FWD"

    invoke-direct {v11, v13, v12, v5, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    const/16 v5, 0xb

    new-array v5, v5, [Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v12, 0x0

    aput-object v0, v5, v12

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    const/4 v0, 0x5

    aput-object v6, v5, v0

    const/4 v0, 0x6

    aput-object v7, v5, v0

    const/4 v0, 0x7

    aput-object v8, v5, v0

    const/16 v0, 0x8

    aput-object v9, v5, v0

    const/16 v0, 0x9

    aput-object v10, v5, v0

    const/16 v0, 0xa

    aput-object v11, v5, v0

    sput-object v5, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTONS:[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 177
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->SPECIAL_BUTTONS:[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    return-object v0
.end method

.method private static inflateKeycodeArray([I)[I
    .locals 3

    const/4 v0, 0x0

    .line 199
    filled-new-array {v0, v0, v0, v0}, [I

    move-result-object v1

    .line 200
    array-length v2, p0

    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method private static setExpression(Ljava/lang/String;)V
    .locals 1

    .line 230
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->builder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildExpressionBuilder()V

    .line 231
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->builder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/objecthunter/exp4j/ExpressionBuilder;

    invoke-virtual {v0, p0}, Lnet/objecthunter/exp4j/ExpressionBuilder;->expression(Ljava/lang/String;)Lnet/objecthunter/exp4j/ExpressionBuilder;

    return-void
.end method


# virtual methods
.method public containsKeycode(I)Z
    .locals 5

    .line 265
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne p1, v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public getHeight()F
    .locals 1

    .line 282
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->height:F

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 274
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->width:F

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    return v0
.end method

.method public insertDynamicPos(Ljava/lang/String;)F
    .locals 1

    .line 257
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->fillConversionMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/utils/JSONUtils;->insertSingleJSONValue(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 260
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->calculate(Ljava/lang/String;)F

    move-result p1

    return p1
.end method

.method public setHeight(F)V
    .locals 0

    .line 286
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->height:F

    return-void
.end method

.method public setWidth(F)V
    .locals 0

    .line 278
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->width:F

    return-void
.end method
