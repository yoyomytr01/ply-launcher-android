.class public Lcom/kdt/mcgui/MineButton;
.super Landroidx/appcompat/widget/AppCompatButton;
.source "MineButton.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 14
    invoke-direct {p0, p1, v0}, Lcom/kdt/mcgui/MineButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineButton;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 3

    .line 23
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f090001

    invoke-static {v0, v1}, Landroidx/core/content/res/ResourcesCompat;->getFont(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/MineButton;->setTypeface(Landroid/graphics/Typeface;)V

    .line 24
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08009c

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/MineButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 25
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070030

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/kdt/mcgui/MineButton;->setTextSize(IF)V

    return-void
.end method
