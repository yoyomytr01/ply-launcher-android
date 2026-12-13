.class Lfr/spse/gamepad_remapper/RemapperView$3;
.super Ljava/lang/Object;
.source "RemapperView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/spse/gamepad_remapper/RemapperView;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/spse/gamepad_remapper/RemapperView;


# direct methods
.method constructor <init>(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$3;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 221
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Dialog dismissed !"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 222
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$3;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->access$300(Lfr/spse/gamepad_remapper/RemapperView;)Lfr/spse/gamepad_remapper/RemapperView$Listener;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lfr/spse/gamepad_remapper/RemapperView$Listener;->onRemapDone(Lfr/spse/gamepad_remapper/Remapper;)V

    return-void
.end method
