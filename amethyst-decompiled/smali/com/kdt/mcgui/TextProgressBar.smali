.class public Lcom/kdt/mcgui/TextProgressBar;
.super Landroid/widget/ProgressBar;
.source "TextProgressBar.java"


# instance fields
.field private mText:Ljava/lang/String;

.field private mTextPadding:I

.field private mTextPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const v1, 0x1010078

    .line 21
    invoke-direct {p0, p1, v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    .line 34
    const-string p1, ""

    iput-object p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    .line 21
    invoke-direct {p0}, Lcom/kdt/mcgui/TextProgressBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x1010078

    .line 23
    invoke-direct {p0, p1, p2, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    .line 34
    const-string p1, ""

    iput-object p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    .line 23
    invoke-direct {p0}, Lcom/kdt/mcgui/TextProgressBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    const p3, 0x1010078

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    .line 34
    const-string p1, ""

    iput-object p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    .line 26
    invoke-direct {p0}, Lcom/kdt/mcgui/TextProgressBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    const p3, 0x1010078

    .line 29
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    .line 34
    const-string p1, ""

    iput-object p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    .line 30
    invoke-direct {p0}, Lcom/kdt/mcgui/TextProgressBar;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 37
    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800bb

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/TextProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x23

    .line 38
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/TextProgressBar;->setProgress(I)V

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    .line 40
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 41
    iget-object v0, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFlags(I)V

    .line 42
    iget-object v0, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    monitor-enter p0

    .line 47
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 48
    iget-object v0, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-double v1, v1

    const-wide v3, 0x3fe199999999999aL    # 0.55

    mul-double v1, v1, v3

    double-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 49
    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getProgress()I

    move-result v0

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getWidth()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getMax()I

    move-result v1

    div-int/2addr v0, v1

    iget v1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    .line 50
    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    iget-object v3, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    float-to-int v1, v1

    .line 52
    iget-object v2, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v3, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final setText(I)V
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/TextProgressBar;->setText(Ljava/lang/String;)V

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mText:Ljava/lang/String;

    .line 62
    invoke-virtual {p0}, Lcom/kdt/mcgui/TextProgressBar;->invalidate()V

    return-void
.end method

.method public final setTextPadding(I)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/kdt/mcgui/TextProgressBar;->mTextPadding:I

    return-void
.end method
