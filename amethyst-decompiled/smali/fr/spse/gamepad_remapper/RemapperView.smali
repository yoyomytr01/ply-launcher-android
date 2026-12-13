.class public Lfr/spse/gamepad_remapper/RemapperView;
.super Landroid/widget/TextView;
.source "RemapperView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/spse/gamepad_remapper/RemapperView$Builder;,
        Lfr/spse/gamepad_remapper/RemapperView$Listener;
    }
.end annotation


# static fields
.field private static final CORNER_RADIUS:F = 15.0f

.field private static final HORIZONTAL_MARGIN:I = 0x28

.field private static final VERTICAL_MARGIN:I = 0x28


# instance fields
.field private final animator:Landroid/animation/ValueAnimator;

.field private final backgroundColor:I

.field private dialog:Landroid/app/Dialog;

.field private final disabledColor:I

.field private dotXPos:F

.field protected drawableList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final enabledColor:I

.field private index:I

.field protected inputList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final inputMapKeys:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final inputMapMotions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isListening:Z

.field private listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

.field private mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

.field private final reverseAnimator:Landroid/animation/ValueAnimator;

.field protected textList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$3mbPViiIbNcaX3J-kX6O2H1pwDc(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 93
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapKeys:Ljava/util/Map;

    .line 65
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapMotions:Ljava/util/Map;

    .line 69
    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->animator:Landroid/animation/ValueAnimator;

    .line 70
    new-instance p2, Landroid/animation/ValueAnimator;

    invoke-direct {p2}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p2, p0, Lfr/spse/gamepad_remapper/RemapperView;->reverseAnimator:Landroid/animation/ValueAnimator;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    const/4 v1, -0x1

    .line 82
    iput v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    const/4 v1, 0x0

    .line 85
    iput-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    .line 86
    iput v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->dotXPos:F

    const/16 v1, 0x51

    .line 95
    invoke-virtual {p0, v1}, Lfr/spse/gamepad_remapper/RemapperView;->setGravity(I)V

    const/16 v1, 0x78

    .line 96
    invoke-virtual {p0, v0, v0, v0, v1}, Lfr/spse/gamepad_remapper/RemapperView;->setPadding(IIII)V

    .line 98
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 99
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x1010435

    const/4 v3, 0x1

    .line 101
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 102
    iget v2, v0, Landroid/util/TypedValue;->data:I

    iput v2, p0, Lfr/spse/gamepad_remapper/RemapperView;->enabledColor:I

    const v2, -0x333334

    .line 103
    iput v2, p0, Lfr/spse/gamepad_remapper/RemapperView;->disabledColor:I

    const v2, 0x1010031

    .line 104
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 105
    iget v0, v0, Landroid/util/TypedValue;->data:I

    iput v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->backgroundColor:I

    .line 108
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v0, 0x2

    .line 109
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    const-wide/16 v1, 0x4b0

    .line 110
    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 111
    new-instance v3, Lfr/spse/gamepad_remapper/RemapperView$1;

    invoke-direct {v3, p0}, Lfr/spse/gamepad_remapper/RemapperView$1;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p1, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 140
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 141
    new-array p1, v0, [F

    fill-array-data p1, :array_1

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 142
    invoke-virtual {p2, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 143
    new-instance p1, Lfr/spse/gamepad_remapper/RemapperView$2;

    invoke-direct {p1, p0}, Lfr/spse/gamepad_remapper/RemapperView$2;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 172
    new-instance p1, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda2;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p0, p1}, Lfr/spse/gamepad_remapper/RemapperView;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$002(Lfr/spse/gamepad_remapper/RemapperView;F)F
    .locals 0

    .line 56
    iput p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->dotXPos:F

    return p1
.end method

.method static synthetic access$100(Lfr/spse/gamepad_remapper/RemapperView;)I
    .locals 0

    .line 56
    iget p0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    return p0
.end method

.method static synthetic access$1000(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->decrementMappedPointer()V

    return-void
.end method

.method static synthetic access$200(Lfr/spse/gamepad_remapper/RemapperView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 56
    iget-object p0, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$202(Lfr/spse/gamepad_remapper/RemapperView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 56
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic access$300(Lfr/spse/gamepad_remapper/RemapperView;)Lfr/spse/gamepad_remapper/RemapperView$Listener;
    .locals 0

    .line 56
    iget-object p0, p0, Lfr/spse/gamepad_remapper/RemapperView;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    return-object p0
.end method

.method static synthetic access$302(Lfr/spse/gamepad_remapper/RemapperView;Lfr/spse/gamepad_remapper/RemapperView$Listener;)Lfr/spse/gamepad_remapper/RemapperView$Listener;
    .locals 0

    .line 56
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    return-object p1
.end method

.method static synthetic access$400(Lfr/spse/gamepad_remapper/RemapperView;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    return p0
.end method

.method static synthetic access$500(Landroid/view/InputDevice;)Z
    .locals 0

    .line 56
    invoke-static {p0}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadDevice(Landroid/view/InputDevice;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/view/MotionEvent;)I
    .locals 0

    .line 56
    invoke-static {p0}, Lfr/spse/gamepad_remapper/RemapperView;->findTriggeredAxis(Landroid/view/MotionEvent;)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lfr/spse/gamepad_remapper/RemapperView;)Ljava/util/Map;
    .locals 0

    .line 56
    iget-object p0, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapMotions:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$800(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->incrementMappedPointer()V

    return-void
.end method

.method static synthetic access$902(Lfr/spse/gamepad_remapper/RemapperView;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 56
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->dialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private decrementMappedPointer()V
    .locals 3

    .line 296
    iget v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 297
    iput v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    const/4 v0, 0x0

    .line 298
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    .line 300
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->reverseAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 301
    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda6;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p0, v0, v1, v2}, Lfr/spse/gamepad_remapper/RemapperView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 302
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    iget v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private destroy()V
    .locals 2

    const/4 v0, 0x0

    .line 310
    invoke-virtual {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView;->setFocusable(Z)V

    .line 311
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 312
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private static findTriggeredAxis(Landroid/view/MotionEvent;)I
    .locals 9

    .line 176
    sget-object v0, Lfr/spse/gamepad_remapper/Settings;->SUPPORTED_AXIS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    .line 177
    invoke-virtual {p0, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v4

    float-to-double v4, v4

    const-wide v6, 0x3feb333333333333L    # 0.85

    cmpl-double v8, v4, v6

    if-ltz v8, :cond_0

    return v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private incrementMappedPointer()V
    .locals 4

    .line 279
    iget v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    .line 280
    iget-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    if-eqz v0, :cond_1

    .line 281
    iget v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    .line 283
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 284
    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda1;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p0, v0, v1, v2}, Lfr/spse/gamepad_remapper/RemapperView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 285
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    iget v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 288
    :cond_0
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    new-instance v1, Lfr/spse/gamepad_remapper/Remapper;

    iget-object v2, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapKeys:Ljava/util/Map;

    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapMotions:Ljava/util/Map;

    invoke-direct {v1, v2, v3}, Lfr/spse/gamepad_remapper/Remapper;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Listener;->onRemapDone(Lfr/spse/gamepad_remapper/Remapper;)V

    .line 289
    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->destroy()V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 292
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    return-void
.end method

.method private init()V
    .locals 3

    .line 212
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    .line 214
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    .line 215
    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->incrementMappedPointer()V

    .line 216
    iput-boolean v2, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    .line 218
    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->dialog:Landroid/app/Dialog;

    new-instance v2, Lfr/spse/gamepad_remapper/RemapperView$3;

    invoke-direct {v2, p0}, Lfr/spse/gamepad_remapper/RemapperView$3;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 226
    new-instance v1, Lfr/spse/gamepad_remapper/RemapperView$4;

    invoke-direct {v1, p0}, Lfr/spse/gamepad_remapper/RemapperView$4;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p0, v1}, Lfr/spse/gamepad_remapper/RemapperView;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    .line 246
    new-instance v1, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda3;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p0, v1}, Lfr/spse/gamepad_remapper/RemapperView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 248
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 249
    invoke-static {p0, v0}, Lkotlin/io/path/PathTreeWalk$$ExternalSyntheticApiModelOutline0;->m(Lfr/spse/gamepad_remapper/RemapperView;Z)V

    .line 251
    :cond_0
    invoke-virtual {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView;->setFocusable(Z)V

    .line 252
    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda4;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView;->post(Ljava/lang/Runnable;)Z

    .line 253
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->requestFocus()Z

    .line 254
    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lfr/spse/gamepad_remapper/RemapperView$$ExternalSyntheticLambda5;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p0, v0, v1, v2}, Lfr/spse/gamepad_remapper/RemapperView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static isDpadKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x401

    .line 190
    invoke-virtual {p0, v0}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x201

    invoke-virtual {p0, v0}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isGamepadDevice(Landroid/view/InputDevice;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/16 v1, 0x401

    .line 206
    invoke-virtual {p0, v1}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v1

    if-nez v1, :cond_1

    const v1, 0x1000010

    .line 207
    invoke-virtual {p0, v1}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isGamepadKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    const/16 v0, 0x401

    .line 195
    invoke-virtual {p0, v0}, Landroid/view/KeyEvent;->isFromSource(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 196
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    invoke-static {p0}, Lfr/spse/gamepad_remapper/RemapperView;->isDpadKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isGamepadMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const v0, 0x1000010

    .line 185
    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 317
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    const/16 v0, 0xff

    .line 320
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 321
    iget v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->backgroundColor:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x28

    int-to-float v3, v0

    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x28

    int-to-float v4, v0

    const/high16 v5, 0x41700000    # 15.0f

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v1, 0x42200000    # 40.0f

    const/4 v2, 0x0

    move-object v0, p1

    move-object v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 326
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 327
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 328
    iget v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->disabledColor:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getPaddingBottom()I

    move-result v1

    add-int/lit8 v1, v1, 0x28

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 330
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3f28f5c3    # 0.66f

    mul-float v1, v1, v3

    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 331
    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_0

    div-float v2, v1, v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    .line 333
    :goto_1
    iget-object v4, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    int-to-float v4, v3

    mul-float v4, v4, v1

    .line 335
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3e28f5c3    # 0.165f

    mul-float v5, v5, v6

    add-float/2addr v5, v2

    add-float/2addr v4, v5

    .line 336
    invoke-virtual {p1, v4, v0, v8}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 338
    :cond_1
    iget v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->enabledColor:I

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 339
    iget v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->dotXPos:F

    invoke-virtual {p1, v1, v0, v8}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    .line 342
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 343
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x64

    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getHeight()I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fd999999999999aL    # 0.4

    mul-double v2, v2, v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    sub-double/2addr v2, v6

    double-to-int v2, v2

    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x64

    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->getHeight()I

    move-result v8

    int-to-double v8, v8

    mul-double v8, v8, v4

    add-double/2addr v8, v6

    double-to-int v4, v8

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 344
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->mCurrentIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 347
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method synthetic lambda$decrementMappedPointer$3$fr-spse-gamepad_remapper-RemapperView()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 301
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    return-void
.end method

.method synthetic lambda$incrementMappedPointer$2$fr-spse-gamepad_remapper-RemapperView()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    return-void
.end method

.method synthetic lambda$init$0$fr-spse-gamepad_remapper-RemapperView(Landroid/view/View;Z)V
    .locals 0

    .line 246
    invoke-virtual {p0}, Lfr/spse/gamepad_remapper/RemapperView;->requestFocus()Z

    return-void
.end method

.method synthetic lambda$init$1$fr-spse-gamepad_remapper-RemapperView()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 255
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    return-void
.end method

.method public onKey(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 264
    iget-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->isListening:Z

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 265
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_1

    return v0

    .line 266
    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    if-nez p1, :cond_2

    return v0

    .line 267
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadDevice(Landroid/view/InputDevice;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p2}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 269
    :cond_3
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputMapKeys:Ljava/util/Map;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    iget v2, p0, Lfr/spse/gamepad_remapper/RemapperView;->index:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    invoke-direct {p0}, Lfr/spse/gamepad_remapper/RemapperView;->incrementMappedPointer()V

    :cond_4
    return v0
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 352
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->onSizeChanged(IIII)V

    return-void
.end method
