.class public Lcom/kdt/mcgui/LauncherMenuButton;
.super Lfr/spse/extended_view/ExtendedButton;
.source "LauncherMenuButton.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lfr/spse/extended_view/ExtendedButton;-><init>(Landroid/content/Context;)V

    .line 25
    invoke-direct {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->setSettings()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lfr/spse/extended_view/ExtendedButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 29
    invoke-direct {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->setSettings()V

    return-void
.end method

.method private setSettings()V
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07009d

    .line 37
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 38
    invoke-virtual {p0, v1}, Lcom/kdt/mcgui/LauncherMenuButton;->setCompoundDrawablePadding(I)V

    const/4 v2, 0x0

    .line 39
    invoke-virtual {p0, v1, v2, v2, v2}, Lcom/kdt/mcgui/LauncherMenuButton;->setPaddingRelative(IIII)V

    const/16 v1, 0x10

    .line 40
    invoke-virtual {p0, v1}, Lcom/kdt/mcgui/LauncherMenuButton;->setGravity(I)V

    .line 42
    invoke-virtual {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070024

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v2, v1}, Lcom/kdt/mcgui/LauncherMenuButton;->setTextSize(IF)V

    .line 45
    invoke-virtual {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v1

    invoke-virtual {v1}, Lfr/spse/extended_view/ExtendedViewData;->getSizeCompounds()[I

    move-result-object v1

    const v3, 0x7f0700ff

    .line 46
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    aput v0, v1, v2

    .line 47
    invoke-virtual {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v0

    invoke-virtual {v0, v1}, Lfr/spse/extended_view/ExtendedViewData;->setSizeCompounds([I)V

    .line 48
    invoke-virtual {p0}, Lcom/kdt/mcgui/LauncherMenuButton;->postProcessDrawables()V

    return-void
.end method
