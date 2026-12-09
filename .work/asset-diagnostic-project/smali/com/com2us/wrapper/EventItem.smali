.class public Lcom/com2us/wrapper/EventItem;
.super Ljava/lang/Object;
.source "EventItem.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable",
        "<",
        "Lcom/com2us/wrapper/EventItem;",
        ">;"
    }
.end annotation


# instance fields
.field private param1:I

.field private param2:I

.field private touchCount:I

.field private type:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0
    .param p1, "_type"    # I
    .param p2, "_param1"    # I
    .param p3, "_param2"    # I
    .param p4, "_touchCount"    # I

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/com2us/wrapper/EventItem;->type:I

    .line 11
    iput p2, p0, Lcom/com2us/wrapper/EventItem;->param1:I

    .line 12
    iput p3, p0, Lcom/com2us/wrapper/EventItem;->param2:I

    .line 13
    iput p4, p0, Lcom/com2us/wrapper/EventItem;->touchCount:I

    .line 14
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/com2us/wrapper/EventItem;)I
    .locals 2
    .param p1, "another"    # Lcom/com2us/wrapper/EventItem;

    .prologue
    .line 25
    invoke-virtual {p1}, Lcom/com2us/wrapper/EventItem;->getType()I

    move-result v0

    iget v1, p0, Lcom/com2us/wrapper/EventItem;->type:I

    if-ne v0, v1, :cond_0

    .line 26
    invoke-virtual {p1}, Lcom/com2us/wrapper/EventItem;->getParam1()I

    move-result v0

    iget v1, p0, Lcom/com2us/wrapper/EventItem;->param1:I

    if-ne v0, v1, :cond_0

    .line 27
    invoke-virtual {p1}, Lcom/com2us/wrapper/EventItem;->getParam2()I

    move-result v0

    iget v1, p0, Lcom/com2us/wrapper/EventItem;->param2:I

    if-ne v0, v1, :cond_0

    .line 28
    invoke-virtual {p1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v0

    iget v1, p0, Lcom/com2us/wrapper/EventItem;->touchCount:I

    if-ne v0, v1, :cond_0

    .line 29
    const/4 v0, 0x0

    .line 31
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/com2us/wrapper/EventItem;

    invoke-virtual {p0, p1}, Lcom/com2us/wrapper/EventItem;->compareTo(Lcom/com2us/wrapper/EventItem;)I

    move-result v0

    return v0
.end method

.method public getParam1()I
    .locals 1

    .prologue
    .line 19
    iget v0, p0, Lcom/com2us/wrapper/EventItem;->param1:I

    return v0
.end method

.method public getParam2()I
    .locals 1

    .prologue
    .line 21
    iget v0, p0, Lcom/com2us/wrapper/EventItem;->param2:I

    return v0
.end method

.method public getTouchCount()I
    .locals 1

    .prologue
    .line 23
    iget v0, p0, Lcom/com2us/wrapper/EventItem;->touchCount:I

    return v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 17
    iget v0, p0, Lcom/com2us/wrapper/EventItem;->type:I

    return v0
.end method

.method public setParam1(I)V
    .locals 0
    .param p1, "_param1"    # I

    .prologue
    .line 18
    iput p1, p0, Lcom/com2us/wrapper/EventItem;->param1:I

    return-void
.end method

.method public setParam2(I)V
    .locals 0
    .param p1, "_param2"    # I

    .prologue
    .line 20
    iput p1, p0, Lcom/com2us/wrapper/EventItem;->param2:I

    return-void
.end method

.method public setTouchCount(I)V
    .locals 0
    .param p1, "_touchCount"    # I

    .prologue
    .line 22
    iput p1, p0, Lcom/com2us/wrapper/EventItem;->touchCount:I

    return-void
.end method

.method public setType(I)V
    .locals 0
    .param p1, "_type"    # I

    .prologue
    .line 16
    iput p1, p0, Lcom/com2us/wrapper/EventItem;->type:I

    return-void
.end method
