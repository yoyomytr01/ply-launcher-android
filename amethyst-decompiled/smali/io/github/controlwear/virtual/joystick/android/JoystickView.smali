.class public Lio/github/controlwear/virtual/joystick/android/JoystickView;
.super Landroid/view/View;
.source "JoystickView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;,
        Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;
    }
.end annotation


# static fields
.field public static BUTTON_DIRECTION_BOTH:I = 0x0

.field private static final DEFAULT_ALPHA_BORDER:I = 0xff

.field private static final DEFAULT_AUTO_RECENTER_BUTTON:Z = true

.field private static final DEFAULT_BACKGROUND_COLOR:I = 0x0

.field private static final DEFAULT_BUTTON_STICK_TO_BORDER:Z = false

.field private static final DEFAULT_COLOR_BORDER:I = 0x0

.field private static final DEFAULT_COLOR_BUTTON:I = -0x1000000

.field private static final DEFAULT_DEADZONE:I = 0xa

.field private static final DEFAULT_FIXED_CENTER:Z = true

.field private static final DEFAULT_SIZE:I = 0xc8

.field private static final DEFAULT_WIDTH_BORDER:I = 0x3


# instance fields
.field private axisToCenter:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

.field private mAutoReCenterButton:Z

.field private mBackgroundRadius:F

.field private mBackgroundSizeRatio:F

.field private mBorderAlpha:I

.field private mBorderRadius:I

.field private mButtonDirection:I

.field private mButtonRadius:I

.field private mButtonSizeRatio:F

.field private mButtonStickToBorder:Z

.field private mCallback:Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;

.field private mCenterX:I

.field private mCenterY:I

.field private mDeadzone:I

.field private mEnabled:Z

.field private mFixedCenter:Z

.field private mFixedCenterX:I

.field private mFixedCenterY:I

.field private mForwardLock:Z

.field private mForwardLockCenterX:I

.field private mForwardLockCenterY:I

.field private mForwardLockDistance:I

.field private final mForwardLockDrawable:Landroid/graphics/drawable/VectorDrawable;

.field private final mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

.field private mForwardLockViewSize:I

.field private final mPaintBackground:Landroid/graphics/Paint;

.field private final mPaintCircleBorder:Landroid/graphics/Paint;

.field private final mPaintCircleButton:Landroid/graphics/Paint;

.field private mPosX:I

.field private mPosY:I

.field private pointerID:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 191
    invoke-direct {p0, p1, v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 209
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    .line 101
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    .line 102
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    .line 103
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    .line 104
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterX:I

    .line 106
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    .line 107
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    .line 110
    iput-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    const/4 v1, -0x1

    .line 159
    iput v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    .line 174
    sget-object v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->BOTH:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    iput-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->axisToCenter:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    .line 211
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v1, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView:[I

    invoke-virtual {p1, p2, v1, v0, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 222
    :try_start_0
    sget p2, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_buttonColor:I

    const/high16 v1, -0x1000000

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 223
    sget v1, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_borderColor:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 224
    sget v2, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_borderAlpha:I

    const/16 v3, 0xff

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderAlpha:I

    .line 225
    sget v2, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_backgroundColor:I

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 226
    sget v3, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_borderWidth:I

    const/4 v4, 0x3

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    .line 227
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_fixedCenter:I

    const/4 v5, 0x1

    invoke-virtual {p1, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenter:Z

    .line 228
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_autoReCenterButton:I

    invoke-virtual {p1, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mAutoReCenterButton:Z

    .line 229
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_buttonStickToBorder:I

    invoke-virtual {p1, v4, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonStickToBorder:Z

    .line 230
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_deadzone:I

    const/16 v6, 0xa

    invoke-virtual {p1, v4, v6}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    iput v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mDeadzone:I

    .line 231
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_enabled:I

    invoke-virtual {p1, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mEnabled:Z

    .line 232
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_buttonSizeRatio:I

    const/high16 v6, 0x3e800000    # 0.25f

    invoke-virtual {p1, v4, v5, v5, v6}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result v4

    iput v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonSizeRatio:F

    .line 233
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_backgroundSizeRatio:I

    const/high16 v6, 0x3f400000    # 0.75f

    invoke-virtual {p1, v4, v5, v5, v6}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result v4

    iput v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundSizeRatio:F

    .line 234
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_buttonDirection:I

    sget v6, Lio/github/controlwear/virtual/joystick/android/JoystickView;->BUTTON_DIRECTION_BOTH:I

    invoke-virtual {p1, v4, v6}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    iput v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    .line 235
    sget v4, Lio/github/controlwear/virtual/joystick/android/R$styleable;->JoystickView_JV_forwardLockDistance:I

    invoke-virtual {p1, v4, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 242
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleButton:Landroid/graphics/Paint;

    .line 243
    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 244
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 247
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    .line 248
    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 249
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 250
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float p2, v3

    .line 251
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz v1, :cond_0

    .line 254
    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderAlpha:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 257
    :cond_0
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintBackground:Landroid/graphics/Paint;

    .line 258
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 259
    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 262
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lio/github/controlwear/virtual/joystick/android/R$drawable;->lock:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/VectorDrawable;

    iput-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDrawable:Landroid/graphics/drawable/VectorDrawable;

    .line 264
    new-instance v0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float v2, v2

    invoke-direct {v0, v1, v2, p2, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;-><init>(Landroid/content/Context;FLandroid/graphics/Paint;Landroid/graphics/Paint;)V

    iput-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    .line 265
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getAlpha()F

    move-result p1

    invoke-virtual {v0, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setAlpha(F)V

    .line 266
    new-instance p1, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    invoke-direct {p1, p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;-><init>(Lio/github/controlwear/virtual/joystick/android/JoystickView;)V

    invoke-virtual {p0, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void

    :catchall_0
    move-exception p2

    .line 237
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 238
    throw p2
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 196
    invoke-direct {p0, p1, p2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lio/github/controlwear/virtual/joystick/android/JoystickView;)Lio/github/controlwear/virtual/joystick/android/JoystickLockView;
    .locals 0

    .line 16
    iget-object p0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/controlwear/virtual/joystick/android/JoystickView;)I
    .locals 0

    .line 16
    iget p0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    return p0
.end method

.method private getAngle()I
    .locals 4

    .line 553
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x5a

    return v0

    .line 555
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    sub-int/2addr v0, v1

    int-to-double v0, v0

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    sub-int/2addr v2, v3

    int-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-int v0, v0

    if-gez v0, :cond_1

    add-int/lit16 v0, v0, 0x168

    :cond_1
    return v0
.end method

.method private getForwardLockDistance()I
    .locals 2

    .line 573
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 574
    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    sub-int/2addr v1, v0

    iput v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterY:I

    return v0
.end method

.method private getStrength()I
    .locals 4

    .line 564
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x64

    return v0

    .line 566
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    sub-int v2, v0, v1

    sub-int/2addr v0, v1

    mul-int v2, v2, v0

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    sub-int v3, v0, v1

    sub-int/2addr v0, v1

    mul-int v3, v3, v0

    add-int/2addr v2, v3

    int-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v0, v0, v2

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderRadius:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method private initPosition()V
    .locals 2

    .line 302
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    .line 303
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    return-void
.end method

.method private measure(I)I
    .locals 1

    .line 422
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-nez v0, :cond_0

    const/16 p1, 0xc8

    return p1

    .line 428
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    return p1
.end method

.method private notifyOnMove(II)V
    .locals 2

    .line 538
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCallback:Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;

    if-nez v0, :cond_0

    return-void

    .line 539
    :cond_0
    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mDeadzone:I

    if-ge p2, v1, :cond_1

    const/4 p2, 0x0

    .line 540
    :cond_1
    invoke-interface {v0, p1, p2}, Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;->onMove(II)V

    return-void
.end method


# virtual methods
.method public getAxisToCenter()Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;
    .locals 1

    .line 859
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->axisToCenter:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    return-object v0
.end method

.method public getBackgroundSizeRatio()F
    .locals 1

    .line 635
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundSizeRatio:F

    return v0
.end method

.method public getBorderAlpha()I
    .locals 1

    .line 688
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderAlpha:I

    return v0
.end method

.method public getButtonDirection()I
    .locals 1

    .line 606
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    return v0
.end method

.method public getButtonSizeRatio()F
    .locals 1

    .line 625
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonSizeRatio:F

    return v0
.end method

.method public getNormalizedX()I
    .locals 3

    .line 663
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x32

    return v0

    .line 666
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getWidth()I

    move-result v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getNormalizedY()I
    .locals 3

    .line 676
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x32

    return v0

    .line 679
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getHeight()I

    move-result v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public isAutoReCenterButton()Z
    .locals 1

    .line 644
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mAutoReCenterButton:Z

    return v0
.end method

.method public isButtonStickToBorder()Z
    .locals 1

    .line 653
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonStickToBorder:Z

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    .line 615
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mEnabled:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 307
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 333
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    int-to-float v0, v0

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    int-to-float v1, v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintBackground:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 336
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    int-to-float v0, v0

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    int-to-float v1, v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderRadius:I

    int-to-float v2, v2

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 340
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    if-eqz v0, :cond_1

    .line 341
    invoke-direct {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getForwardLockDistance()I

    .line 343
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setVisibility(I)V

    .line 344
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getX()F

    move-result v1

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setX(F)V

    .line 345
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getY()F

    move-result v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setY(F)V

    goto :goto_1

    .line 347
    :cond_1
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setVisibility(I)V

    .line 350
    :goto_1
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    if-eqz v0, :cond_2

    .line 351
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    int-to-float v0, v0

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    int-to-float v1, v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    sub-float/2addr v1, v2

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float v2, v2

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleButton:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 358
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-double v0, v0

    const-wide v2, 0x3fe6666666666666L    # 0.7

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 359
    iget-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDrawable:Landroid/graphics/drawable/VectorDrawable;

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    sub-int v3, v2, v0

    iget v4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    int-to-float v5, v4

    iget v6, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    sub-float/2addr v5, v6

    int-to-float v7, v0

    sub-float/2addr v5, v7

    float-to-int v5, v5

    add-int/2addr v2, v0

    int-to-float v0, v4

    sub-float/2addr v0, v6

    add-float/2addr v0, v7

    float-to-int v0, v0

    invoke-virtual {v1, v3, v5, v2, v0}, Landroid/graphics/drawable/VectorDrawable;->setBounds(IIII)V

    .line 364
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDrawable:Landroid/graphics/drawable/VectorDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/VectorDrawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_2

    .line 366
    :cond_2
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    add-int/2addr v0, v1

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    add-int/2addr v1, v2

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float v2, v2

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleButton:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 415
    invoke-direct {p0, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->measure(I)I

    move-result p1

    invoke-direct {p0, p2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->measure(I)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 417
    invoke-virtual {p0, p1, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 387
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 389
    invoke-direct {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->initPosition()V

    .line 392
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    .line 393
    iget p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonSizeRatio:F

    mul-float p3, p3, p1

    float-to-int p3, p3

    iput p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    .line 394
    iget p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundSizeRatio:F

    mul-float p1, p1, p3

    float-to-int p1, p1

    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderRadius:I

    int-to-float p1, p1

    .line 395
    iget-object p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p3

    div-float/2addr p3, p2

    sub-float/2addr p1, p3

    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    .line 398
    iget p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    iget-object p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p3

    float-to-int p3, p3

    div-int/lit8 p3, p3, 0x2

    sub-int/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    .line 399
    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    sub-int/2addr p2, p1

    iput p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterY:I

    .line 402
    iget p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float p1, p1

    iget-object p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p2

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    .line 403
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 405
    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    mul-int/lit8 p2, p2, 0x2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 406
    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockViewSize:I

    mul-int/lit8 p2, p2, 0x2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 407
    iget-object p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p2, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    :cond_0
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    iget p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setRadius(F)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 447
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 452
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3

    .line 453
    iget v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    if-gez v3, :cond_1

    iget v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    float-to-int v3, v3

    :goto_0
    iput v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    .line 454
    iget v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    if-lez v3, :cond_2

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    float-to-int v0, v0

    :goto_1
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    .line 457
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-ne v0, v3, :cond_4

    .line 458
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    if-ne v0, v3, :cond_4

    .line 459
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->setAction(I)V

    .line 462
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_5

    .line 463
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    if-ne v0, v2, :cond_5

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 466
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_6

    .line 468
    iput v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    .line 471
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mAutoReCenterButton:Z

    if-eqz v0, :cond_6

    .line 472
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->resetButtonPosition()V

    .line 479
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_a

    .line 482
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterX:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v2, v0

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenterY:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v5, v0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    iget-object v5, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    add-float/2addr v0, v5

    float-to-double v5, v0

    cmpl-double v0, v2, v5

    if-lez v0, :cond_7

    return v1

    .line 486
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->pointerID:I

    .line 488
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    if-gez v0, :cond_8

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    goto :goto_2

    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    :goto_2
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    .line 489
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    if-lez v0, :cond_9

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    goto :goto_3

    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    :goto_3
    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    .line 495
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_b

    .line 496
    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenter:Z

    if-nez v0, :cond_b

    .line 497
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    .line 498
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    .line 502
    :cond_b
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    sub-int v3, v0, v2

    sub-int/2addr v0, v2

    mul-int v3, v3, v0

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iget v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    sub-int v5, v0, v2

    sub-int/2addr v0, v2

    mul-int v5, v5, v0

    add-int/2addr v3, v5

    int-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 507
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderRadius:I

    int-to-double v5, v0

    cmpl-double v7, v2, v5

    if-gtz v7, :cond_c

    iget-boolean v5, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonStickToBorder:Z

    if-eqz v5, :cond_d

    const-wide/16 v5, 0x0

    cmpl-double v7, v2, v5

    if-eqz v7, :cond_d

    .line 508
    :cond_c
    iget v5, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    iget v6, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    sub-int/2addr v5, v6

    mul-int v5, v5, v0

    int-to-double v7, v5

    div-double/2addr v7, v2

    int-to-double v5, v6

    add-double/2addr v7, v5

    double-to-int v5, v7

    iput v5, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    .line 509
    iget v5, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    iget v6, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    sub-int/2addr v5, v6

    mul-int v5, v5, v0

    int-to-double v7, v5

    div-double/2addr v7, v2

    int-to-double v2, v6

    add-double/2addr v7, v2

    double-to-int v0, v7

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    .line 513
    :cond_d
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    if-eqz v0, :cond_10

    .line 515
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterY:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_e

    :goto_4
    const/4 v1, 0x1

    goto :goto_5

    .line 517
    :cond_e
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterX:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v2, v0

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockCenterY:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v5, p1

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonRadius:I

    int-to-float p1, p1

    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    add-float/2addr p1, v0

    float-to-double v5, p1

    cmpg-double p1, v2, v5

    if-gez p1, :cond_f

    goto :goto_4

    .line 520
    :cond_f
    :goto_5
    iget-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    if-eq v1, p1, :cond_10

    .line 521
    iput-boolean v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    .line 522
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {p1, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setEnabled(Z)V

    .line 523
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCallback:Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;

    if-eqz p1, :cond_10

    iget-boolean v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    invoke-interface {p1, v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;->onForwardLock(Z)V

    .line 528
    :cond_10
    invoke-direct {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getAngle()I

    move-result p1

    invoke-direct {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getStrength()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->notifyOnMove(II)V

    .line 531
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return v4
.end method

.method public resetButtonPosition()V
    .locals 2

    .line 583
    sget-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$2;->$SwitchMap$io$github$controlwear$virtual$joystick$android$JoystickView$AxisToCenter:[I

    iget-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->axisToCenter:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-virtual {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 592
    :cond_0
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    goto :goto_0

    .line 589
    :cond_1
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    goto :goto_0

    .line 585
    :cond_2
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterX:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosX:I

    .line 586
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCenterY:I

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPosY:I

    :goto_0
    return-void
.end method

.method public setAlpha(F)V
    .locals 1

    .line 320
    invoke-super {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 321
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    if-eqz v0, :cond_0

    .line 322
    invoke-virtual {v0, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method public setAutoReCenterButton(Z)V
    .locals 0

    .line 812
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mAutoReCenterButton:Z

    return-void
.end method

.method public setAxisToCenter(Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;)V
    .locals 0

    .line 867
    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->axisToCenter:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1

    .line 735
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintBackground:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 736
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setBackgroundSizeRatio(F)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 802
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundSizeRatio:F

    :cond_2
    return-void
.end method

.method public setBorderAlpha(I)V
    .locals 1

    .line 723
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderAlpha:I

    .line 724
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 725
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setBorderColor(I)V
    .locals 1

    .line 710
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p1, :cond_0

    .line 712
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderAlpha:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 714
    :cond_0
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setBorderWidth(I)V
    .locals 2

    .line 745
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleBorder:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 746
    iget v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBorderRadius:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    iput v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mBackgroundRadius:F

    .line 747
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setButtonColor(I)V
    .locals 1

    .line 700
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mPaintCircleButton:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 701
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setButtonDirection(I)V
    .locals 0

    .line 833
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonDirection:I

    return-void
.end method

.method public setButtonSizeRatio(F)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 789
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonSizeRatio:F

    :cond_2
    return-void
.end method

.method public setButtonStickToBorder(Z)V
    .locals 0

    .line 821
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mButtonStickToBorder:Z

    return-void
.end method

.method public setDeadzone(I)V
    .locals 0

    .line 841
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mDeadzone:I

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 778
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mEnabled:Z

    return-void
.end method

.method public setFixedCenter(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 766
    invoke-direct {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->initPosition()V

    .line 768
    :cond_0
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mFixedCenter:Z

    .line 769
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->invalidate()V

    return-void
.end method

.method public setForwardLock(Z)V
    .locals 0

    const/4 p1, 0x1

    .line 846
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLock:Z

    return-void
.end method

.method public setForwardLockDistance(I)V
    .locals 0

    .line 851
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockDistance:I

    return-void
.end method

.method public setOnMoveListener(Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;)V
    .locals 0

    .line 756
    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mCallback:Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 312
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 314
    :cond_0
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView;->mForwardLockView:Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    invoke-virtual {v0, p1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setVisibility(I)V

    :cond_1
    return-void
.end method
