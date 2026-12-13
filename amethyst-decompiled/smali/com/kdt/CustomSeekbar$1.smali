.class Lcom/kdt/CustomSeekbar$1;
.super Ljava/lang/Object;
.source "CustomSeekbar.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kdt/CustomSeekbar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private internalChanges:Z

.field private previousProgress:I

.field final synthetic this$0:Lcom/kdt/CustomSeekbar;


# direct methods
.method constructor <init>(Lcom/kdt/CustomSeekbar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    .line 27
    iput p1, p0, Lcom/kdt/CustomSeekbar$1;->previousProgress:I

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 30
    iget-boolean v0, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    .line 33
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$000(Lcom/kdt/CustomSeekbar;)I

    move-result v0

    add-int/2addr p2, v0

    .line 34
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0, p2}, Lcom/kdt/CustomSeekbar;->access$100(Lcom/kdt/CustomSeekbar;I)I

    move-result p2

    .line 36
    iget v0, p0, Lcom/kdt/CustomSeekbar$1;->previousProgress:I

    if-eq p2, v0, :cond_1

    .line 37
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 38
    iput p2, p0, Lcom/kdt/CustomSeekbar$1;->previousProgress:I

    .line 39
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 44
    :cond_1
    iget-object p1, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-virtual {p1, p2}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_1
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 59
    iget-boolean v0, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 60
    iput-boolean v0, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    .line 62
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kdt/CustomSeekbar;->setProgress(I)V

    .line 64
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 65
    iget-object v0, p0, Lcom/kdt/CustomSeekbar$1;->this$0:Lcom/kdt/CustomSeekbar;

    invoke-static {v0}, Lcom/kdt/CustomSeekbar;->access$200(Lcom/kdt/CustomSeekbar;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_1
    const/4 p1, 0x0

    .line 67
    iput-boolean p1, p0, Lcom/kdt/CustomSeekbar$1;->internalChanges:Z

    return-void
.end method
