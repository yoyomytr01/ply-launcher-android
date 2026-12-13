.class public Lfr/spse/gamepad_remapper/RemapperView$Builder;
.super Ljava/lang/Object;
.source "RemapperView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/spse/gamepad_remapper/RemapperView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

.field private remapA:Z

.field private remapB:Z

.field private remapDpad:Z

.field private remapLeftJoystick:Z

.field private remapLeftJoystickButton:Z

.field private remapLeftShoulder:Z

.field private remapLeftTrigger:Z

.field private remapRightJoystick:Z

.field private remapRightJoystickButton:Z

.field private remapRightShoulder:Z

.field private remapRightTrigger:Z

.field private remapSelect:Z

.field private remapStart:Z

.field private remapX:Z

.field private remapY:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 379
    invoke-direct {p0, v0}, Lfr/spse/gamepad_remapper/RemapperView$Builder;-><init>(Lfr/spse/gamepad_remapper/RemapperView$Listener;)V

    return-void
.end method

.method public constructor <init>(Lfr/spse/gamepad_remapper/RemapperView$Listener;)V
    .locals 0

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 386
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    return-void
.end method

.method static synthetic lambda$build$0(Lfr/spse/gamepad_remapper/RemapperView;Landroid/view/View;)V
    .locals 0

    .line 585
    invoke-static {p0}, Lfr/spse/gamepad_remapper/RemapperView;->access$1000(Lfr/spse/gamepad_remapper/RemapperView;)V

    const/4 p1, 0x1

    .line 586
    invoke-virtual {p0, p1}, Lfr/spse/gamepad_remapper/RemapperView;->requestFocus(I)Z

    return-void
.end method

.method static synthetic lambda$build$1(Lfr/spse/gamepad_remapper/RemapperView;Landroid/view/View;)V
    .locals 0

    .line 592
    invoke-static {p0}, Lfr/spse/gamepad_remapper/RemapperView;->access$800(Lfr/spse/gamepad_remapper/RemapperView;)V

    const/4 p1, 0x1

    .line 593
    invoke-virtual {p0, p1}, Lfr/spse/gamepad_remapper/RemapperView;->requestFocus(I)Z

    return-void
.end method

.method static synthetic lambda$build$2(Landroid/app/AlertDialog;Landroid/widget/ImageButton;Lfr/spse/gamepad_remapper/RemapperView;Landroid/widget/Button;Landroid/content/DialogInterface;)V
    .locals 0

    .line 580
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    const/4 p0, 0x0

    .line 581
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setFocusable(Z)V

    .line 582
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setFocusableInTouchMode(Z)V

    .line 584
    new-instance p4, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda3;

    invoke-direct {p4, p2}, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda3;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p1, p4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 589
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setFocusable(Z)V

    .line 590
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    .line 591
    new-instance p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda4;

    invoke-direct {p0, p2}, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda4;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$build$3(Lfr/spse/gamepad_remapper/RemapperView;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 603
    invoke-virtual {p0, p2, p3}, Lfr/spse/gamepad_remapper/RemapperView;->onKey(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public build(Landroid/content/Context;)Lfr/spse/gamepad_remapper/RemapperView;
    .locals 9

    .line 477
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 478
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lfr/spse/gamepad_remapper/R$layout;->remapper_view:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 479
    sget v2, Lfr/spse/gamepad_remapper/R$id;->remapper_view:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lfr/spse/gamepad_remapper/RemapperView;

    .line 480
    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    invoke-static {v2, v3}, Lfr/spse/gamepad_remapper/RemapperView;->access$302(Lfr/spse/gamepad_remapper/RemapperView;Lfr/spse/gamepad_remapper/RemapperView$Listener;)Lfr/spse/gamepad_remapper/RemapperView$Listener;

    .line 482
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapA:Z

    if-eqz v3, :cond_0

    .line 483
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x60

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 484
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 485
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_a:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    :cond_0
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapB:Z

    if-eqz v3, :cond_1

    .line 488
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x61

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 489
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_b:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 492
    :cond_1
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapX:Z

    if-eqz v3, :cond_2

    .line 493
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x63

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 494
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_x:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 495
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_x:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    :cond_2
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapY:Z

    if-eqz v3, :cond_3

    .line 498
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x64

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 499
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_y:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_y:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    :cond_3
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapStart:Z

    if-eqz v3, :cond_4

    .line 503
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x6c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 504
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_start:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_start:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 507
    :cond_4
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapSelect:Z

    if-eqz v3, :cond_5

    .line 508
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v4, 0x6d

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 509
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$drawable;->button_select:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 510
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v4, Lfr/spse/gamepad_remapper/R$string;->button_select:I

    invoke-static {v0, v4}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    :cond_5
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystick:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    .line 513
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 515
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_left:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_left:I

    sget v6, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5, v6}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_left:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_left:I

    sget v6, Lfr/spse/gamepad_remapper/R$string;->bind_process_bottom:I

    invoke-static {v0, v5, v6}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 520
    :cond_6
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystickButton:Z

    if-eqz v3, :cond_7

    .line 521
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x6a

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 522
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_left_click:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 523
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_left:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickButtonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    :cond_7
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystick:Z

    if-eqz v3, :cond_8

    .line 526
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0xb

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 527
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0xe

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 528
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_right:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    sget v6, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5, v6}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_right:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 531
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    sget v6, Lfr/spse/gamepad_remapper/R$string;->bind_process_bottom:I

    invoke-static {v0, v5, v6}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    :cond_8
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystickButton:Z

    if-eqz v3, :cond_9

    .line 534
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x6b

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 535
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->stick_right_click:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 536
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->joystickButtonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 538
    :cond_9
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftShoulder:Z

    if-eqz v3, :cond_a

    .line 539
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x66

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 540
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->shoulder_left:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 541
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_left:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->shoulderLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 543
    :cond_a
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightShoulder:Z

    if-eqz v3, :cond_b

    .line 544
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x67

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->shoulder_right:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 546
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->shoulderLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 548
    :cond_b
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftTrigger:Z

    if-eqz v3, :cond_c

    .line 549
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 550
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->trigger_left:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 551
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_left:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->triggerLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    :cond_c
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightTrigger:Z

    if-eqz v3, :cond_d

    .line 554
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x12

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 555
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->trigger_right:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 556
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->triggerLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 558
    :cond_d
    iget-boolean v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapDpad:Z

    if-eqz v3, :cond_e

    .line 559
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0xf

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 560
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    const/16 v5, 0x10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 561
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->dpad_right:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 562
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->drawableList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$drawable;->dpad_down:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_right:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->dpadLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 564
    iget-object v3, v2, Lfr/spse/gamepad_remapper/RemapperView;->textList:Ljava/util/List;

    sget v5, Lfr/spse/gamepad_remapper/R$string;->bind_process_down:I

    invoke-static {v0, v5}, Lfr/spse/gamepad_remapper/RemapperUtils;->dpadLabel(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 567
    :cond_e
    sget v0, Lfr/spse/gamepad_remapper/R$id;->back_button:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 568
    sget v3, Lfr/spse/gamepad_remapper/R$id;->skip_button:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 571
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 572
    invoke-virtual {v5, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 573
    invoke-virtual {v5, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 574
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 576
    invoke-static {v2, v4}, Lfr/spse/gamepad_remapper/RemapperView;->access$902(Lfr/spse/gamepad_remapper/RemapperView;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 577
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    const v6, 0x106000d

    invoke-virtual {v5, v6}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 579
    new-instance v5, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v0, v2, v3}, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;-><init>(Landroid/app/AlertDialog;Landroid/widget/ImageButton;Lfr/spse/gamepad_remapper/RemapperView;Landroid/widget/Button;)V

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 598
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 599
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v5, p1

    const-wide v7, 0x3feccccccccccccdL    # 0.9

    mul-double v5, v5, v7

    double-to-int p1, v5

    const/4 v3, -0x1

    invoke-direct {v0, v3, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    .line 601
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda1;

    invoke-direct {p1, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;)V

    const-wide/16 v5, 0x1f4

    invoke-virtual {v1, p1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 603
    new-instance p1, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda2;

    invoke-direct {p1, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda2;-><init>(Lfr/spse/gamepad_remapper/RemapperView;)V

    invoke-virtual {v4, p1}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    return-object v2
.end method

.method public remapA(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 435
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapA:Z

    return-object p0
.end method

.method public remapB(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 450
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapB:Z

    return-object p0
.end method

.method public remapDpad(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 410
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapDpad:Z

    return-object p0
.end method

.method public remapLeftJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 390
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystick:Z

    return-object p0
.end method

.method public remapLeftJoystickButton(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 400
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystickButton:Z

    return-object p0
.end method

.method public remapLeftShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 415
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftShoulder:Z

    return-object p0
.end method

.method public remapLeftTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 425
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftTrigger:Z

    return-object p0
.end method

.method public remapRightJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 395
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystick:Z

    return-object p0
.end method

.method public remapRightJoystickButton(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 405
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystickButton:Z

    return-object p0
.end method

.method public remapRightShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 420
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightShoulder:Z

    return-object p0
.end method

.method public remapRightTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 430
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightTrigger:Z

    return-object p0
.end method

.method public remapSelect(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 460
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapSelect:Z

    return-object p0
.end method

.method public remapStart(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 455
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapStart:Z

    return-object p0
.end method

.method public remapX(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 440
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapX:Z

    return-object p0
.end method

.method public remapY(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 445
    iput-boolean p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapY:Z

    return-object p0
.end method

.method public setRemapListener(Lfr/spse/gamepad_remapper/RemapperView$Listener;)Lfr/spse/gamepad_remapper/RemapperView$Builder;
    .locals 0

    .line 465
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder;->listener:Lfr/spse/gamepad_remapper/RemapperView$Listener;

    return-object p0
.end method
