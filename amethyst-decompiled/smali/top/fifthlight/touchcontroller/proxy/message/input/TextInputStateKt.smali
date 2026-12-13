.class public final Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputStateKt;
.super Ljava/lang/Object;
.source "TextInputState.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u001a\n\u0010\u0007\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u0008\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\t\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\n\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u000b\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u000c\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\r\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u000e\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u000f\u001a\u00020\u0002*\u00020\u0002\u001a\n\u0010\u0010\u001a\u00020\u0002*\u00020\u0002\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F\u00a2\u0006\u0006\u001a\u0004\u0008\u0003\u0010\u0004\"\u0015\u0010\u0005\u001a\u00020\u0001*\u00020\u00028F\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0004\u00a8\u0006\u0011"
    }
    d2 = {
        "compositionText",
        "",
        "Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;",
        "getCompositionText",
        "(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;",
        "selectionText",
        "getSelectionText",
        "doBackspace",
        "doDelete",
        "doHome",
        "doEnd",
        "doArrowLeft",
        "doArrowRight",
        "doShiftLeft",
        "doShiftRight",
        "doShiftHome",
        "doShiftEnd",
        "TouchController-Proxy-Client"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final doArrowLeft(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-lez v0, :cond_1

    .line 83
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 84
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 82
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    if-lez v0, :cond_2

    .line 88
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 89
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 87
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static final doArrowRight(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-lez v0, :cond_1

    .line 100
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 101
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 99
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 103
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 105
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-direct {v5, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 106
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/16 v7, 0x9

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 104
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static final doBackspace(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 23
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_1

    .line 25
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRangeKt;->removeRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object v3

    .line 26
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v5, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 27
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 24
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    if-lez v0, :cond_2

    .line 31
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->removeRange(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 32
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 33
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 30
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static final doDelete(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 42
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_1

    .line 44
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRangeKt;->removeRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object v3

    .line 45
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v5, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 46
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 43
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 50
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v1

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->removeRange(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 51
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 52
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 49
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static final doEnd(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 73
    :cond_0
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 74
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 72
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final doHome(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(I)V

    .line 64
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 62
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final doShiftEnd(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 204
    new-instance v4, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-direct {v4, v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 205
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 203
    invoke-static/range {v1 .. v7}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 210
    :cond_1
    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-direct {v3, v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 211
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    .line 209
    invoke-static/range {v0 .. v6}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final doShiftHome(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 187
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-direct {v5, v1, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 188
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x1

    move-object v2, p0

    .line 186
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 193
    :cond_1
    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v3, v1, v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 194
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x1

    move-object v0, p0

    .line 192
    invoke-static/range {v0 .. v6}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final doShiftLeft(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 115
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 116
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    if-lez v0, :cond_3

    .line 118
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-direct {v5, v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 119
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x1

    move-object v2, p0

    .line 117
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 125
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 126
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    if-lez v0, :cond_3

    .line 128
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {v5, v0, v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 129
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x1

    move-object v2, p0

    .line 127
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 136
    :cond_2
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    if-lez v0, :cond_3

    .line 138
    new-instance v5, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-direct {v5, v0, v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 139
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 137
    invoke-static/range {v2 .. v8}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_3
    :goto_0
    return-object p0
.end method

.method public static final doShiftRight(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 10

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 150
    :cond_0
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 151
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 153
    new-instance v6, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-direct {v6, v0, v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 154
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v5

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    .line 152
    invoke-static/range {v3 .. v9}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto/16 :goto_0

    .line 160
    :cond_1
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelectionLeft()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 161
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 163
    new-instance v6, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-direct {v6, v0, v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 164
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v5

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object v3, p0

    .line 162
    invoke-static/range {v3 .. v9}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    goto :goto_0

    .line 171
    :cond_2
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 173
    new-instance v6, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v0

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {v6, v0, v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;-><init>(II)V

    .line 174
    sget-object v0, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->Companion:Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange$Companion;->getEMPTY()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v5

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    .line 172
    invoke-static/range {v3 .. v9}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->copy$default(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;ZILjava/lang/Object;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p0

    :cond_3
    :goto_0
    return-object p0
.end method

.method public static final getCompositionText(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p0

    invoke-static {v0, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRangeKt;->substring(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getSelectionText(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object p0

    invoke-static {v0, p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRangeKt;->substring(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
