.class public Lcom/kdt/mcgui/MineEditText;
.super Landroidx/appcompat/widget/AppCompatEditText;
.source "MineEditText.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;)V

    .line 11
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineEditText;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 16
    invoke-virtual {p0}, Lcom/kdt/mcgui/MineEditText;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 1

    .line 20
    const-string v0, "#131313"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/MineEditText;->setBackgroundColor(I)V

    const/4 v0, 0x5

    .line 21
    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/kdt/mcgui/MineEditText;->setPadding(IIII)V

    return-void
.end method
