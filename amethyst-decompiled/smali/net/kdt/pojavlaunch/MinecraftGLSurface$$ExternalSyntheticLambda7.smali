.class public final synthetic Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/view/KeyEvent;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;ILandroid/view/KeyEvent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$2:Landroid/view/KeyEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;->f$2:Landroid/view/KeyEvent;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->lambda$processKeyEvent$2$net-kdt-pojavlaunch-MinecraftGLSurface(ILandroid/view/KeyEvent;)V

    return-void
.end method
