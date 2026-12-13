.class public Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;
.super Ljava/lang/RuntimeException;
.source "PresentedException.java"


# instance fields
.field final extraArgs:[Ljava/lang/Object;

.field final localizationStringId:I


# direct methods
.method public varargs constructor <init>(I[Ljava/lang/Object;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 10
    iput p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->localizationStringId:I

    .line 11
    iput-object p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->extraArgs:[Ljava/lang/Object;

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/Throwable;I[Ljava/lang/Object;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 16
    iput p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->localizationStringId:I

    .line 17
    iput-object p3, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->extraArgs:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public toString(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 21
    iget v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->localizationStringId:I

    iget-object v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->extraArgs:[Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
