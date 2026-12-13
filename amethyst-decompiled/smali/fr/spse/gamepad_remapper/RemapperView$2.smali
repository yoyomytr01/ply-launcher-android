.class Lfr/spse/gamepad_remapper/RemapperView$2;
.super Ljava/lang/Object;
.source "RemapperView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/spse/gamepad_remapper/RemapperView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private halfPassed:Z

.field final synthetic this$0:Lfr/spse/gamepad_remapper/RemapperView;


# direct methods
.method constructor <init>(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 144
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->halfPassed:Z

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    .line 148
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 150
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-virtual {v0}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f28f5c3    # 0.66f

    mul-float v0, v0, v1

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    iget-object v1, v1, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 151
    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    iget-object v1, v1, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x0

    if-nez v1, :cond_0

    div-float v1, v0, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 152
    :goto_0
    iget-object v4, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v4}, Lfr/spse/gamepad_remapper/RemapperView;->access$100(Lfr/spse/gamepad_remapper/RemapperView;)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, p1

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float v0, v0, v3

    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-virtual {v3}, Lfr/spse/gamepad_remapper/RemapperView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v5, 0x3e28f5c3    # 0.165f

    mul-float v3, v3, v5

    add-float/2addr v3, v1

    add-float/2addr v0, v3

    invoke-static {v4, v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$002(Lfr/spse/gamepad_remapper/RemapperView;F)F

    .line 154
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$200(Lfr/spse/gamepad_remapper/RemapperView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$100(Lfr/spse/gamepad_remapper/RemapperView;)I

    move-result v0

    if-ltz v0, :cond_3

    float-to-double v0, p1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    const/high16 v5, 0x437f0000    # 255.0f

    cmpg-double v7, v0, v3

    if-gez v7, :cond_1

    const/4 v0, 0x0

    .line 156
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->halfPassed:Z

    .line 157
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$200(Lfr/spse/gamepad_remapper/RemapperView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    mul-float p1, p1, v2

    sub-float/2addr v6, p1

    mul-float v6, v6, v5

    float-to-int p1, v6

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_1

    .line 159
    :cond_1
    iget-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->halfPassed:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 160
    iput-boolean v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->halfPassed:Z

    .line 161
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$200(Lfr/spse/gamepad_remapper/RemapperView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 162
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-virtual {v0}, Lfr/spse/gamepad_remapper/RemapperView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    iget-object v2, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v3}, Lfr/spse/gamepad_remapper/RemapperView;->access$100(Lfr/spse/gamepad_remapper/RemapperView;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView;->access$202(Lfr/spse/gamepad_remapper/RemapperView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 164
    :cond_2
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v0}, Lfr/spse/gamepad_remapper/RemapperView;->access$200(Lfr/spse/gamepad_remapper/RemapperView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    mul-float p1, p1, v5

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 168
    :cond_3
    :goto_1
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$2;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-virtual {p1}, Lfr/spse/gamepad_remapper/RemapperView;->invalidate()V

    return-void
.end method
