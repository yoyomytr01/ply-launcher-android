.class public interface abstract Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;
.super Ljava/lang/Object;
.source "ModItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SearchResultCallback"
.end annotation


# static fields
.field public static final ERROR_INTERNAL:I = 0x0

.field public static final ERROR_NO_RESULTS:I = 0x1


# virtual methods
.method public abstract onSearchError(I)V
.end method

.method public abstract onSearchFinished()V
.end method
