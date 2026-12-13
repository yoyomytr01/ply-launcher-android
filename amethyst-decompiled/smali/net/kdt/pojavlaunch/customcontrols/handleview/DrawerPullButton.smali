.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;
.super Landroid/view/View;
.source "DrawerPullButton.java"


# instance fields
.field private final mBackgroundPaint:Landroid/graphics/Paint;

.field private mDrawable:Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 16
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 17
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 23
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080098

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mDrawable:Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;

    const v0, 0x3ea8f5c3    # 0.33f

    .line 24
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->setAlpha(F)V

    .line 25
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mBackgroundPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 30
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingLeft()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getHeight()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v3, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v4, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v5, v0

    const/4 v8, 0x1

    iget-object v9, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mBackgroundPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/high16 v7, 0x43340000    # 180.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 32
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mDrawable:Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingLeft()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingTop()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingRight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingBottom()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;->setBounds(IIII)V

    .line 33
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 34
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->getPaddingBottom()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 35
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/DrawerPullButton;->mDrawable:Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;

    invoke-virtual {v0, p1}, Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;->draw(Landroid/graphics/Canvas;)V

    .line 36
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
