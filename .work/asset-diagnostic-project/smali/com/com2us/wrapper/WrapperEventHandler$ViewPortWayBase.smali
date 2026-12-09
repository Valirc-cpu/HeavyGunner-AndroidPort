.class Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;
.super Ljava/lang/Object;
.source "WrapperEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewPortWayBase"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperEventHandler;


# direct methods
.method private constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;)V
    .locals 0

    .prologue
    .line 118
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;)V
    .locals 0

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;)V
    .locals 0

    .prologue
    .line 118
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;)V

    return-void
.end method


# virtual methods
.method ApplyViewPort([IZI)Z
    .locals 1
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    .line 120
    const/4 v0, 0x1

    return v0
.end method
