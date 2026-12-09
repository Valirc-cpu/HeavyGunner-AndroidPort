.class public Lcom/com2us/wrapper/WrapperEventHandler;
.super Ljava/lang/Object;
.source "WrapperEventHandler.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;,
        Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;,
        Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;,
        Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay0;,
        Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay1;,
        Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;,
        Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay3;,
        Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;
    }
.end annotation


# static fields
.field private static wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;


# instance fields
.field private final CS_KEY_PRESSEVENT:I

.field private final CS_KEY_RELEASEEVENT:I

.field private CurrentPointerCount:I

.field private final DRAG_APPROVED_INTERVAL:I

.field private final DRAG_DELAY_TIME:I

.field private MAX_TOUCH_POINT:I

.field private Point:[[I

.field private PointerCountInGame:I

.field private SpointID:I

.field private dragTime:[J

.field private eventQueue:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/com2us/wrapper/EventItem;",
            ">;"
        }
    .end annotation
.end field

.field private holdEvent:Z

.field private isShowInputControls:Z

.field private multiTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;

.field private prevPoint:[[I

.field private prevStatus:[I

.field private singleTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;

.field private touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

.field private viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperEventHandler;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperEventHandler;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    .line 13
    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    .line 22
    iput v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->SpointID:I

    .line 23
    iput v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->PointerCountInGame:I

    .line 24
    iput v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CurrentPointerCount:I

    .line 26
    iput v2, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CS_KEY_PRESSEVENT:I

    .line 27
    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CS_KEY_RELEASEEVENT:I

    .line 29
    const/16 v0, 0x28

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->DRAG_DELAY_TIME:I

    .line 30
    iput v2, p0, Lcom/com2us/wrapper/WrapperEventHandler;->DRAG_APPROVED_INTERVAL:I

    .line 32
    iput-boolean v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    .line 33
    iput-boolean v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->isShowInputControls:Z

    .line 35
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    .line 38
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;
    .locals 1

    .prologue
    .line 14
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->prevStatus:[I

    return-object v0
.end method

.method static synthetic access$10(Lcom/com2us/wrapper/WrapperEventHandler;)I
    .locals 1

    .prologue
    .line 18
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    return v0
.end method

.method static synthetic access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->Point:[[I

    return-object v0
.end method

.method static synthetic access$12(Lcom/com2us/wrapper/WrapperEventHandler;)[J
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->dragTime:[J

    return-object v0
.end method

.method static synthetic access$13(Lcom/com2us/wrapper/WrapperEventHandler;I)V
    .locals 0

    .prologue
    .line 22
    iput p1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->SpointID:I

    return-void
.end method

.method static synthetic access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->prevPoint:[[I

    return-object v0
.end method

.method static synthetic access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 17
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I
    .locals 1

    .prologue
    .line 23
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->PointerCountInGame:I

    return v0
.end method

.method static synthetic access$5(Lcom/com2us/wrapper/WrapperEventHandler;[I)V
    .locals 0

    .prologue
    .line 101
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->setIntoGameScreenRange([I)V

    return-void
.end method

.method static synthetic access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V
    .locals 0

    .prologue
    .line 23
    iput p1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->PointerCountInGame:I

    return-void
.end method

.method static synthetic access$7(Lcom/com2us/wrapper/WrapperEventHandler;[I)V
    .locals 0

    .prologue
    .line 84
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->setIntoRealScreenRange([I)V

    return-void
.end method

.method static synthetic access$8(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    return-object v0
.end method

.method static synthetic access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I
    .locals 1

    .prologue
    .line 22
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->SpointID:I

    return v0
.end method

.method public static getInstance()Lcom/com2us/wrapper/WrapperEventHandler;
    .locals 1

    .prologue
    .line 41
    sget-object v0, Lcom/com2us/wrapper/WrapperEventHandler;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    return-object v0
.end method

.method private setIntoGameScreenRange([I)V
    .locals 4
    .param p1, "Point"    # [I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 102
    aget v0, p1, v2

    if-gez v0, :cond_2

    .line 104
    aput v2, p1, v2

    .line 109
    :cond_0
    :goto_0
    aget v0, p1, v3

    if-gez v0, :cond_3

    .line 111
    aput v2, p1, v3

    .line 116
    :cond_1
    :goto_1
    return-void

    .line 105
    :cond_2
    aget v0, p1, v2

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenWidth()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 107
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenWidth()I

    move-result v0

    aput v0, p1, v2

    goto :goto_0

    .line 112
    :cond_3
    aget v0, p1, v3

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 114
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenHeight()I

    move-result v0

    aput v0, p1, v3

    goto :goto_1
.end method

.method private setIntoRealScreenRange([I)V
    .locals 4
    .param p1, "Point"    # [I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 85
    aget v0, p1, v2

    if-gez v0, :cond_2

    .line 87
    aput v2, p1, v2

    .line 92
    :cond_0
    :goto_0
    aget v0, p1, v3

    if-gez v0, :cond_3

    .line 94
    aput v2, p1, v3

    .line 99
    :cond_1
    :goto_1
    return-void

    .line 88
    :cond_2
    aget v0, p1, v2

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenWidth()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 90
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenWidth()I

    move-result v0

    aput v0, p1, v2

    goto :goto_0

    .line 95
    :cond_3
    aget v0, p1, v3

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 97
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenHeight()I

    move-result v0

    aput v0, p1, v3

    goto :goto_1
.end method


# virtual methods
.method public GetPointCount()I
    .locals 1

    .prologue
    .line 66
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CurrentPointerCount:I

    return v0
.end method

.method public ResetPointCount()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 68
    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CurrentPointerCount:I

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->PointerCountInGame:I

    return-void
.end method

.method public SetPointCount(I)V
    .locals 0
    .param p1, "_CurrentPointerCount"    # I

    .prologue
    .line 67
    iput p1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->CurrentPointerCount:I

    return-void
.end method

.method public getEvent()Lcom/com2us/wrapper/EventItem;
    .locals 2

    .prologue
    .line 372
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/EventItem;

    return-object v0
.end method

.method public getKeyDown(I)V
    .locals 4
    .param p1, "keyCode"    # I

    .prologue
    const/4 v3, -0x1

    .line 375
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    if-eqz v0, :cond_0

    .line 378
    :goto_0
    return-void

    .line 377
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/EventItem;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1, v3, v3}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getKeyUp(I)V
    .locals 4
    .param p1, "keyCode"    # I

    .prologue
    const/4 v3, -0x1

    .line 381
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    if-eqz v0, :cond_0

    .line 384
    :goto_0
    return-void

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    new-instance v1, Lcom/com2us/wrapper/EventItem;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1, v3, v3}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public initialize(Z)V
    .locals 3
    .param p1, "isMultiTouch"    # Z

    .prologue
    const/4 v1, 0x5

    const/4 v2, 0x2

    .line 47
    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    .line 48
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->singleTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;

    .line 49
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->singleTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_0

    .line 54
    iput v1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    .line 55
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->multiTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;

    .line 56
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->multiTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    .line 60
    :cond_0
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    filled-new-array {v0, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->Point:[[I

    .line 61
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    filled-new-array {v0, v2}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->prevPoint:[[I

    .line 62
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->prevStatus:[I

    .line 63
    iget v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->MAX_TOUCH_POINT:I

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->dragTime:[J

    .line 64
    return-void
.end method

.method public isEventEmpty()Z
    .locals 1

    .prologue
    .line 371
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 366
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    if-eqz v0, :cond_0

    .line 367
    const/4 v0, 0x1

    .line 368
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    invoke-virtual {v0, p1, p2}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public setHoldEvent(Z)V
    .locals 0
    .param p1, "_holdEvent"    # Z

    .prologue
    .line 69
    iput-boolean p1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    return-void
.end method

.method public setShowInputControls(Z)V
    .locals 1
    .param p1, "_isShowInputControls"    # Z

    .prologue
    .line 80
    iput-boolean p1, p0, Lcom/com2us/wrapper/WrapperEventHandler;->isShowInputControls:Z

    .line 81
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->isShowInputControls:Z

    iput-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    .line 82
    return-void
.end method

.method public setTouchListener(Z)V
    .locals 1
    .param p1, "isSingle"    # Z

    .prologue
    .line 390
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->singleTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;

    :goto_0
    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->touchListener:Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;

    .line 391
    return-void

    .line 390
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->multiTouchListener:Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;

    goto :goto_0
.end method

.method public setViewPortWay(I)V
    .locals 2
    .param p1, "_viewPortWay"    # I

    .prologue
    const/4 v1, 0x0

    .line 71
    packed-switch p1, :pswitch_data_0

    .line 78
    :goto_0
    return-void

    .line 72
    :pswitch_0
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay0;

    invoke-direct {v0, p0, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay0;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay0;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    goto :goto_0

    .line 73
    :pswitch_1
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay1;

    invoke-direct {v0, p0, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay1;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay1;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    goto :goto_0

    .line 74
    :pswitch_2
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;

    invoke-direct {v0, p0, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay2;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    goto :goto_0

    .line 75
    :pswitch_3
    new-instance v0, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay3;

    invoke-direct {v0, p0, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay3;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWay3;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->viewPortWay:Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    goto :goto_0

    .line 71
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
