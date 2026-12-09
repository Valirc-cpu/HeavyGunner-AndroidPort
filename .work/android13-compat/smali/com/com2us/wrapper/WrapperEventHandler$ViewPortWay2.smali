.class Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;
.super Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;
.source "WrapperEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewPortWay2"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperEventHandler;


# direct methods
.method private constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 142
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-direct {p0, p1, v0, v0}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;)V
    .locals 0

    .prologue
    .line 142
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;)V

    return-void
.end method


# virtual methods
.method ApplyViewPort([IZI)Z
    .locals 4
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    const/4 v3, 0x1

    .line 145
    aget v0, p1, v3

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenHeight()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenHeight()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    aput v0, p1, v3

    .line 146
    aget v0, p1, v3

    if-ltz v0, :cond_0

    aget v0, p1, v3

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$0(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;->outOfGameScreenRangeAndReleaseEvent([IZI)Z

    move-result v0

    .line 149
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$0(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;->innerOfGameScreenRangeAndTouchEvent([IZI)Z

    move-result v0

    goto :goto_0
.end method
