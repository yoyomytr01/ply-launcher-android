.class Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;
.super Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;
.source "GamepadMapperAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RebinderButton"
.end annotation


# instance fields
.field public iconResourceId:I

.field public final localeResourceId:I

.field private mButtonHolder:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 139
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    .line 140
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    .line 141
    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->localeResourceId:I

    return-void
.end method


# virtual methods
.method public changeViewHolder(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V
    .locals 1

    .line 145
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->mButtonHolder:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    if-eqz p1, :cond_0

    .line 146
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->mIsDown:Z

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->access$200(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;Z)V

    :cond_0
    return-void
.end method

.method protected onDownStateChanged(Z)V
    .locals 1

    .line 151
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->mButtonHolder:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->access$200(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;Z)V

    return-void
.end method
