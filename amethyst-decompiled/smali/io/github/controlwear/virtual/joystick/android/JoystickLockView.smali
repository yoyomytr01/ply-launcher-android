.class public Lio/github/controlwear/virtual/joystick/android/JoystickLockView;
.super Landroid/view/View;
.source "JoystickLockView.java"


# instance fields
.field private final mBackgroundPaint:Landroid/graphics/Paint;

.field private final mBorderPaint:Landroid/graphics/Paint;

.field private final mEnabledPaint:Landroid/graphics/Paint;

.field private mIsEnabled:Z

.field private mRadius:F


# direct methods
.method public constructor <init>(Landroid/content/Context;FLandroid/graphics/Paint;Landroid/graphics/Paint;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    iput p2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mRadius:F

    .line 19
    iput-object p3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 20
    iput-object p4, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mBorderPaint:Landroid/graphics/Paint;

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mEnabledPaint:Landroid/graphics/Paint;

    .line 22
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 37
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 38
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 39
    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mRadius:F

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mBackgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 40
    iget-boolean v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mIsEnabled:Z

    if-eqz v1, :cond_0

    .line 41
    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mRadius:F

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mEnabledPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 43
    :cond_0
    iget v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mRadius:F

    iget-object v3, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 26
    iput-boolean p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mIsEnabled:Z

    .line 27
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->invalidate()V

    return-void
.end method

.method public setRadius(F)V
    .locals 0

    .line 31
    iput p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->mRadius:F

    .line 32
    invoke-virtual {p0}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->invalidate()V

    return-void
.end method
