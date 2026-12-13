.class public final synthetic Lnet/objecthunter/exp4j/Expression$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lnet/objecthunter/exp4j/Expression;


# direct methods
.method public synthetic constructor <init>(Lnet/objecthunter/exp4j/Expression;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression$$ExternalSyntheticLambda0;->f$0:Lnet/objecthunter/exp4j/Expression;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/objecthunter/exp4j/Expression$$ExternalSyntheticLambda0;->f$0:Lnet/objecthunter/exp4j/Expression;

    invoke-virtual {v0}, Lnet/objecthunter/exp4j/Expression;->evaluate()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method
