.class Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;
.super Ljava/lang/Object;
.source "TouchControllerInputView.java"

# interfaces
.implements Landroid/view/inputmethod/InputConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputConnectionImpl"
.end annotation


# instance fields
.field private final clipboardManager:Landroid/content/ClipboardManager;

.field private delayedNewStateByBatchEdit:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

.field private extractTextToken:Ljava/lang/Integer;

.field private hasZeroExtractToken:Z

.field private inBatchEdit:I

.field private final onStateChanged:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;

.field private state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 251
    iput v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    .line 254
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->hasZeroExtractToken:Z

    .line 257
    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 258
    iput-object p3, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->onStateChanged:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;

    .line 259
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/content/ClipboardManager;

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    .line 260
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->refreshState()V

    .line 261
    invoke-interface {p3, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;->onStateChanged(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    return-void
.end method

.method private commitTextAsNewState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/CharSequence;I)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 3

    .line 359
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$200(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 360
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v0, v2, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$300(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    if-lez p3, :cond_0

    .line 362
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    add-int/2addr v2, p2

    add-int/2addr v2, p3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 363
    :cond_0
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p2

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result p2

    sub-int v2, p2, p3

    .line 364
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 365
    new-instance p3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    sget-object v1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    .line 367
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-direct {v2, p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 369
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {p3, v0, v1, v2, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object p3

    .line 372
    :cond_1
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v0, v2, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$300(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    if-lez p3, :cond_2

    .line 374
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    add-int/2addr v2, p2

    add-int/2addr v2, p3

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 375
    :cond_2
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p2

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result p2

    sub-int v2, p2, p3

    .line 376
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 377
    new-instance p3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    sget-object v1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    .line 379
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-direct {v2, p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 381
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {p3, v0, v1, v2, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object p3
.end method

.method private getExtractedText()Landroid/view/inputmethod/ExtractedText;
    .locals 3

    .line 501
    new-instance v0, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {v0}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 502
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 503
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    iput v1, v0, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 504
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v1

    iput v1, v0, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    const/4 v1, 0x0

    .line 505
    iput v1, v0, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    const/4 v2, -0x1

    .line 506
    iput v2, v0, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 507
    iput v1, v0, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    return-object v0
.end method

.method static synthetic lambda$finishComposingText$2(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 4

    .line 484
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 485
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    .line 486
    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    .line 487
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    .line 488
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v0
.end method

.method static synthetic lambda$performContextMenuAction$3(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 5

    .line 551
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 552
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    .line 553
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    sget-object v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    .line 554
    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    .line 555
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v0
.end method

.method static synthetic lambda$setComposingRegion$6(IILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 3

    .line 665
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 666
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    sub-int/2addr p1, p0

    invoke-direct {v2, p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 668
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p0

    .line 669
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {v0, v1, v2, p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v0
.end method

.method static synthetic lambda$setComposingText$7(Ljava/lang/CharSequence;ILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 4

    .line 677
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$200(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 678
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v0, v2, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$300(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    if-lez p1, :cond_0

    .line 680
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v2, p1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 681
    :cond_0
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    sub-int/2addr v2, p1

    .line 682
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 683
    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    .line 685
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-direct {v2, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    new-instance p0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-direct {p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 687
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {v1, v0, v2, p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v1

    .line 690
    :cond_1
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v0, v2, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$300(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    if-lez p1, :cond_2

    .line 692
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v2, p1

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 693
    :cond_2
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    sub-int/2addr v2, p1

    .line 694
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 695
    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    .line 697
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-direct {v2, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    new-instance p0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-direct {p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 699
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {v1, v0, v2, p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v1
.end method

.method static synthetic lambda$setSelection$8(IILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 4

    .line 708
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 709
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    .line 710
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    sub-int/2addr p1, p0

    invoke-direct {v3, p0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 712
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v0
.end method

.method private minus(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;
    .locals 4

    .line 265
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    .line 266
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    .line 267
    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v2

    .line 269
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    if-ge v3, v1, :cond_0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result p2

    sub-int p2, v3, p2

    .line 271
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    sub-int/2addr v1, v3

    .line 272
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result p1

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr v0, p1

    const/4 p1, 0x0

    .line 274
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr v1, p1

    .line 275
    new-instance p1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-direct {p1, p2, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    return-object p1
.end method

.method private refreshState()V
    .locals 7

    .line 279
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 281
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 282
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v4

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 283
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v5

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 284
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v6

    .line 279
    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    .line 286
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->getExtractedText()Landroid/view/inputmethod/ExtractedText;

    move-result-object v0

    .line 287
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->hasZeroExtractToken:Z

    if-eqz v1, :cond_0

    .line 288
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    .line 290
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->extractTextToken:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 291
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->extractTextToken:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3, v0}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    :cond_1
    return-void
.end method

.method private updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V
    .locals 1

    const/4 v0, 0x1

    .line 311
    invoke-direct {p0, v0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(ZLnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    return-void
.end method

.method private updateState(ZLnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V
    .locals 1

    .line 315
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-interface {p2, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;->update(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p2

    .line 316
    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 317
    iget v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 319
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->refreshState()V

    .line 321
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->onStateChanged:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;

    invoke-interface {p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;->onStateChanged(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public beginBatchEdit()Z
    .locals 2

    .line 327
    iget v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    return v1
.end method

.method public clearMetaKeyStates(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public closeConnection()V
    .locals 2

    .line 338
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$100(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 339
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$100(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;->updateInputAreaRect(Landroid/graphics/RectF;)V

    :cond_0
    return-void
.end method

.method public commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public commitCorrection(Landroid/view/inputmethod/CorrectionInfo;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 6

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 390
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 391
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 395
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 398
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 400
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 401
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;Ljava/lang/CharSequence;I)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    :cond_2
    :goto_2
    if-ge v1, v3, :cond_4

    .line 404
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->characterSenderStrategy:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    if-eqz p1, :cond_3

    .line 405
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->characterSenderStrategy:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;->sendEnter()V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public deleteSurroundingText(II)Z
    .locals 1

    .line 413
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;II)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    const/4 p1, 0x1

    return p1
.end method

.method public deleteSurroundingTextInCodePoints(II)Z
    .locals 6

    .line 436
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 437
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    .line 438
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lez p1, :cond_0

    if-ltz v2, :cond_0

    add-int/lit8 v5, v2, 0x1

    .line 445
    invoke-static {v1, v5}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v5

    .line 446
    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v4, v5

    sub-int/2addr v2, v5

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-lez p2, :cond_1

    .line 456
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_1

    .line 457
    invoke-static {v1, v0}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 458
    invoke-static {p1}, Ljava/lang/Character;->charCount(I)I

    move-result p1

    add-int/2addr v3, p1

    add-int/2addr v0, p1

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 464
    :cond_1
    invoke-virtual {p0, v4, v3}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->deleteSurroundingText(II)Z

    move-result p1

    return p1
.end method

.method public endBatchEdit()Z
    .locals 3

    .line 469
    iget v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    if-nez v0, :cond_1

    .line 471
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->delayedNewStateByBatchEdit:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    if-eqz v0, :cond_0

    .line 472
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    const/4 v0, 0x0

    .line 473
    iput-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->delayedNewStateByBatchEdit:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    goto :goto_0

    .line 475
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->refreshState()V

    .line 476
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->onStateChanged:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-interface {v0, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;->onStateChanged(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    .line 479
    :cond_1
    :goto_0
    iget v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    if-lez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public finishComposingText()Z
    .locals 1

    .line 484
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda12;-><init>()V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    const/4 v0, 0x1

    return v0
.end method

.method public getCursorCapsMode(I)I
    .locals 2

    .line 495
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 496
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    invoke-static {v0, v1, p1}, Landroid/text/TextUtils;->getCapsMode(Ljava/lang/CharSequence;II)I

    move-result p1

    goto :goto_0

    .line 497
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v1

    invoke-static {v0, v1, p1}, Landroid/text/TextUtils;->getCapsMode(Ljava/lang/CharSequence;II)I

    move-result p1

    :goto_0
    return p1
.end method

.method public getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .locals 0

    .line 513
    iget p2, p1, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    if-nez p2, :cond_0

    const/4 p1, 0x1

    .line 514
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->hasZeroExtractToken:Z

    goto :goto_0

    .line 516
    :cond_0
    iget p1, p1, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->extractTextToken:Ljava/lang/Integer;

    .line 518
    :goto_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->getExtractedText()Landroid/view/inputmethod/ExtractedText;

    move-result-object p1

    return-object p1
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSelectedText(I)Ljava/lang/CharSequence;
    .locals 1

    .line 530
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$200(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$400(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getTextAfterCursor(II)Ljava/lang/CharSequence;
    .locals 1

    .line 535
    iget-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p2

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result p2

    add-int/2addr p1, p2

    .line 536
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 537
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTextBeforeCursor(II)Ljava/lang/CharSequence;
    .locals 1

    .line 542
    iget-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p2

    invoke-virtual {p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result p2

    sub-int p1, p2, p1

    const/4 v0, 0x0

    .line 543
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 544
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$commitText$0$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ljava/lang/CharSequence;ILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 0

    .line 401
    invoke-direct {p0, p3, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->commitTextAsNewState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/CharSequence;I)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$deleteSurroundingText$1$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(IILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 5

    .line 414
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 415
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 416
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    sub-int/2addr v1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 417
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$400(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object v1

    .line 418
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v3

    add-int/2addr v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 419
    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    invoke-virtual {v4}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v4

    sub-int/2addr v4, p1

    invoke-direct {v3, v4, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 420
    new-instance p1, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    invoke-virtual {v4}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v4

    invoke-direct {p1, v4, p2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 421
    new-instance p2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 423
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->minus(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->minus(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p1

    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    .line 425
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 426
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v3, v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 428
    invoke-virtual {p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p3

    invoke-direct {p2, v2, p1, v3, p3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object p2
.end method

.method synthetic lambda$performContextMenuAction$4$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 5

    .line 560
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 561
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$500(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    .line 562
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v3

    invoke-direct {v2, v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 563
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->minus(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    .line 564
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;-><init>(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Z)V

    return-object v0
.end method

.method synthetic lambda$performContextMenuAction$5$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ljava/lang/CharSequence;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 584
    invoke-direct {p0, p2, p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->commitTextAsNewState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/CharSequence;I)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method

.method public performContextMenuAction(I)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    return v1

    .line 581
    :pswitch_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    if-lez p1, :cond_0

    .line 582
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 584
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;Ljava/lang/CharSequence;)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 571
    :pswitch_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz p1, :cond_0

    .line 572
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 575
    invoke-static {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputStateKt;->getSelectionText(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;

    move-result-object v1

    .line 573
    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    .line 572
    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    goto :goto_0

    .line 559
    :pswitch_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-static {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputStateKt;->getSelectionText(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;

    move-result-object p1

    .line 560
    new-instance v1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;)V

    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    .line 566
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz v1, :cond_0

    .line 567
    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    goto :goto_0

    .line 551
    :pswitch_3
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    :cond_0
    :goto_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x102001f
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performEditorAction(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public performPrivateCommand(Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public reportFullscreenMode(Z)Z
    .locals 0

    .line 606
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodManager;->isFullscreenMode()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 607
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->extractTextToken:Ljava/lang/Integer;

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public requestCursorUpdates(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 619
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x42

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 620
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_0

    return v2

    .line 623
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->characterSenderStrategy:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    if-eqz p1, :cond_c

    .line 624
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->characterSenderStrategy:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;->sendEnter()V

    goto/16 :goto_0

    .line 626
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_4

    .line 627
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_2

    return v2

    .line 630
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 631
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda13;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto/16 :goto_0

    .line 633
    :cond_3
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda14;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda14;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 635
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_7

    .line 636
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_5

    return v2

    .line 639
    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 640
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 642
    :cond_6
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 644
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x43

    if-ne v0, v1, :cond_9

    .line 645
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_8

    return v2

    .line 648
    :cond_8
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 649
    :cond_9
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x70

    if-ne v0, v1, :cond_b

    .line 650
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_a

    return v2

    .line 653
    :cond_a
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda4;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda4;-><init>()V

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    goto :goto_0

    .line 655
    :cond_b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getIndexByKey(I)I

    move-result v0

    .line 656
    invoke-static {v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->containsIndex(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 657
    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->execKey(Landroid/view/KeyEvent;I)V

    :cond_c
    :goto_0
    return v2
.end method

.method public setComposingRegion(II)Z
    .locals 1

    .line 665
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda5;-><init>(II)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(ZLnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    const/4 p1, 0x1

    return p1
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 1

    .line 676
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;-><init>(Ljava/lang/CharSequence;I)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    const/4 p1, 0x1

    return p1
.end method

.method public setSelection(II)Z
    .locals 1

    .line 708
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda10;-><init>(II)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;)V

    const/4 p1, 0x1

    return p1
.end method

.method public updateState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 2

    .line 296
    iget v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->inBatchEdit:I

    if-lez v0, :cond_0

    .line 297
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->delayedNewStateByBatchEdit:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    return-void

    .line 300
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0, p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 303
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 304
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->this$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 306
    :cond_2
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->state:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 307
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->refreshState()V

    return-void
.end method
