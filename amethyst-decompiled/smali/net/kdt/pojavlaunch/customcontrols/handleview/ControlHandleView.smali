.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;
.super Landroid/view/View;
.source "ControlHandleView.java"


# instance fields
.field private final mDrawable:Landroid/graphics/drawable/Drawable;

.field private final mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

.field private mXOffset:F

.field private mYOffset:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 20
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v1, 0x7f080099

    invoke-static {p1, v1, v0}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 32
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 21
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    const v0, 0x7f080099

    invoke-static {p1, v0, p2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 32
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 26
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->init()V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;
    .locals 0

    .line 18
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    return-object p0
.end method

.method private init()V
    .locals 3

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07009d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 48
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 49
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 50
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41280000    # 10.5f

    .line 52
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setTranslationZ(F)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 92
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v0, :cond_0

    .line 93
    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_0
    const/16 v0, 0x8

    .line 94
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setVisibility(I)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 75
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mXOffset:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setX(F)V

    .line 76
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    add-float/2addr v0, p1

    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mYOffset:F

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setY(F)V

    .line 78
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getX()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(F)V

    .line 79
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getY()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(F)V

    .line 82
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getX()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 83
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->getY()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 84
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->regenerateDynamicCoordinates()V

    goto :goto_0

    .line 71
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mXOffset:F

    .line 72
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mYOffset:F

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public setControlButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setVisibility(I)V

    .line 59
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mView:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 60
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->mPositionListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 62
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v0

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setX(F)V

    .line 63
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setY(F)V

    return-void
.end method
