.class public Lnet/kdt/pojavlaunch/colorselector/ColorSelector;
.super Lcom/kdt/SideDialogView;
.source "ColorSelector.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;
.implements Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;
.implements Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;
.implements Landroid/text/TextWatcher;


# static fields
.field private static final ALPHA_MASK:I = 0xffffff


# instance fields
.field private mAlphaEnabled:Z

.field private mAlphaSelected:I

.field private mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

.field private mColorSelectionListener:Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;

.field private mColorView:Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;

.field private final mHsvSelected:[F

.field private final mHueTemplate:[F

.field private mHueView:Lnet/kdt/pojavlaunch/colorselector/HueView;

.field private mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

.field private mTextColors:Landroid/content/res/ColorStateList;

.field private mTextView:Landroid/widget/EditText;

.field private mWatch:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;)V
    .locals 1

    const v0, 0x7f0d0022

    .line 37
    invoke-direct {p0, p1, p2, v0}, Lcom/kdt/SideDialogView;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;I)V

    const/4 p1, 0x3

    .line 27
    new-array p2, p1, [F

    fill-array-data p2, :array_0

    iput-object p2, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueTemplate:[F

    .line 28
    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    const/16 p1, 0xff

    .line 29
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaSelected:I

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mWatch:Z

    .line 33
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaEnabled:Z

    .line 38
    iput-object p3, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorSelectionListener:Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private notifyColorSelector(I)V
    .locals 1

    .line 170
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorSelectionListener:Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;

    if-eqz v0, :cond_0

    .line 171
    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;->onColorSelected(I)V

    :cond_0
    return-void
.end method

.method public static setAlpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 144
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mWatch:Z

    if-eqz v0, :cond_0

    .line 146
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    .line 147
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextColors:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 148
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->runColor(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 150
    :catch_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    const/high16 v0, -0x10000

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 153
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mWatch:Z

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method protected dispatchColorChange()V
    .locals 5

    .line 117
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaSelected:I

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    invoke-static {v0, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    .line 118
    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorView:Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;

    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->setColor(I)V

    const/4 v1, 0x0

    .line 119
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mWatch:Z

    .line 120
    iget-object v2, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v1, "%08X"

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->notifyColorSelector(I)V

    return-void
.end method

.method public onAlphaSelected(I)V
    .locals 0

    .line 101
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaSelected:I

    .line 102
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->dispatchColorChange()V

    return-void
.end method

.method public onHueSelected(F)V
    .locals 3

    .line 87
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueTemplate:[F

    const/4 v2, 0x0

    aput p1, v1, v2

    aput p1, v0, v2

    .line 88
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->setColor(IZ)V

    .line 89
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->dispatchColorChange()V

    return-void
.end method

.method protected onInflate()V
    .locals 2

    .line 43
    invoke-super {p0}, Lcom/kdt/SideDialogView;->onInflate()V

    .line 45
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0089

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/colorselector/HueView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueView:Lnet/kdt/pojavlaunch/colorselector/HueView;

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a008a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0086

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    .line 48
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0087

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorView:Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a0088

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    const/high16 v0, -0x10000

    .line 50
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->runColor(I)V

    .line 51
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueView:Lnet/kdt/pojavlaunch/colorselector/HueView;

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->setHueSelectionListener(Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;)V

    .line 52
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->setRectSelectionListener(Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;)V

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->setAlphaSelectionListener(Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;)V

    .line 54
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 55
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextView:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mTextColors:Landroid/content/res/ColorStateList;

    .line 56
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaEnabled:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->setVisibility(I)V

    .line 60
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    const v1, 0x7f0a01e0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 62
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mDialogContent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/high16 v1, 0x41300000    # 11.0f

    .line 63
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setElevation(F)V

    .line 64
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationZ(F)V

    :cond_1
    return-void
.end method

.method public onLuminosityIntensityChanged(FF)V
    .locals 2

    .line 94
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    const/4 v1, 0x1

    aput p2, v0, v1

    const/4 p2, 0x2

    .line 95
    aput p1, v0, p2

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->dispatchColorChange()V

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method protected runColor(I)V
    .locals 4

    .line 126
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 127
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueTemplate:[F

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    const/4 v2, 0x0

    aget v3, v1, v2

    aput v3, v0, v2

    .line 128
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueView:Lnet/kdt/pojavlaunch/colorselector/HueView;

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/colorselector/HueView;->setHue(F)V

    .line 129
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHueTemplate:[F

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->setColor(IZ)V

    .line 130
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mLuminosityIntensityView:Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mHsvSelected:[F

    const/4 v2, 0x2

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v0, v2, v1}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->setLuminosityIntensity(FF)V

    .line 131
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaSelected:I

    .line 132
    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaEnabled:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    :goto_0
    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->setAlpha(I)V

    .line 133
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorView:Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->setColor(I)V

    return-void
.end method

.method public setAlphaEnabled(Z)V
    .locals 1

    .line 162
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaEnabled:Z

    .line 163
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 164
    :goto_0
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->setVisibility(I)V

    .line 165
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mAlphaView:Lnet/kdt/pojavlaunch/colorselector/AlphaView;

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->setAlpha(I)V

    :cond_1
    return-void
.end method

.method public setColorSelectionListener(Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->mColorSelectionListener:Lnet/kdt/pojavlaunch/colorselector/ColorSelectionListener;

    return-void
.end method

.method public show(Z)V
    .locals 1

    const/high16 v0, -0x10000

    .line 72
    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->show(ZI)V

    return-void
.end method

.method public show(ZI)V
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->appear(Z)V

    .line 81
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->runColor(I)V

    .line 82
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->dispatchColorChange()V

    return-void
.end method
