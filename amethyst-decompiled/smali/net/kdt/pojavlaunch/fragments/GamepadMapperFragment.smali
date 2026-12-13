.class public Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;
.super Landroidx/fragment/app/Fragment;
.source "GamepadMapperFragment.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/view/View$OnGenericMotionListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# static fields
.field public static final TAG:Ljava/lang/String; = "GamepadMapperFragment"


# instance fields
.field private final mExitHandler:Landroid/os/Handler;

.field private final mExitRunnable:Ljava/lang/Runnable;

.field private mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

.field private mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

.field private mMapperAdapter:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

.field private final mRemapperViewBuilder:Lfr/spse/gamepad_remapper/RemapperView$Builder;


# direct methods
.method public constructor <init>()V
    .locals 2

    const v0, 0x7f0d002d

    .line 55
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    .line 31
    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;-><init>(Lfr/spse/gamepad_remapper/RemapperView$Listener;)V

    const/4 v1, 0x1

    .line 32
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapA(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 33
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapB(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 34
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapX(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 35
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapY(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 36
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 37
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 38
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapStart(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 39
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapSelect(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 40
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 41
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 42
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 43
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 44
    invoke-virtual {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapDpad(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mRemapperViewBuilder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitHandler:Landroid/os/Handler;

    .line 46
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;Z)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->handleExitButton(Z)V

    return-void
.end method

.method private createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V
    .locals 7

    .line 78
    new-instance v6, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$1;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mMapperAdapter:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$1;-><init>(Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V

    iput-object v6, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    return-void
.end method

.method private handleExitButton(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 90
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitHandler:Landroid/os/Handler;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 91
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitHandler:Landroid/os/Handler;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mExitRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$net-kdt-pojavlaunch-fragments-GamepadMapperFragment()V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method public onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 105
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->getView()Landroid/view/View;

    move-result-object p1

    .line 106
    invoke-static {p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGamepadEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V

    .line 108
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-virtual {v0, p1, p2, v1}, Lfr/spse/gamepad_remapper/RemapperManager;->handleMotionEventInput(Landroid/content/Context;Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p1, 0x1

    if-ne p3, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 115
    :goto_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mMapperAdapter:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->setGrabState(Z)V

    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->getView()Landroid/view/View;

    move-result-object p1

    .line 97
    invoke-static {p3}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGamepadEvent(Landroid/view/KeyEvent;)Z

    move-result p2

    if-eqz p2, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    if-nez p2, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V

    .line 99
    :cond_1
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mGamepad:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-virtual {p2, p1, p3, v0}, Lfr/spse/gamepad_remapper/RemapperManager;->handleKeyEventInput(Landroid/content/Context;Landroid/view/KeyEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 60
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a0111

    .line 61
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    .line 62
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mMapperAdapter:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    .line 63
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 64
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mMapperAdapter:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 65
    invoke-virtual {p2, p0}, Landroidx/recyclerview/widget/RecyclerView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 66
    invoke-virtual {p2, p0}, Landroidx/recyclerview/widget/RecyclerView;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    .line 67
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z

    .line 68
    new-instance p2, Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mRemapperViewBuilder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

    invoke-direct {p2, v0, v1}, Lfr/spse/gamepad_remapper/RemapperManager;-><init>(Landroid/content/Context;Lfr/spse/gamepad_remapper/RemapperView$Builder;)V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    const p2, 0x7f0a0110

    .line 69
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    .line 70
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0d0060

    invoke-direct {v0, p1, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const p1, 0x7f10008c

    .line 71
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f10008d

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 72
    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const/4 p1, 0x0

    .line 73
    invoke-virtual {p2, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 74
    invoke-virtual {p2, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method
