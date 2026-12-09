.class Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;
.super Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;
.source "WrapperEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MultiTouchListener"
.end annotation


# instance fields
.field private final ACTION_POINTER_INDEX_MASK:I

.field private final CS_APP_EVENT_DRAG_EX:I

.field private final CS_APP_EVENT_RELEASE_TOUCH_EX:I

.field private final CS_APP_EVENT_TOUCH_EX:I

.field final synthetic this$0:Lcom/com2us/wrapper/WrapperEventHandler;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;)V
    .locals 1

    .prologue
    .line 250
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;)V

    .line 251
    const v0, -0x7ffffffc

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->CS_APP_EVENT_TOUCH_EX:I

    .line 252
    const v0, -0x7ffffffb

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->CS_APP_EVENT_DRAG_EX:I

    .line 253
    const v0, -0x7ffffffa

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->CS_APP_EVENT_RELEASE_TOUCH_EX:I

    .line 254
    const v0, 0xff00

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->ACTION_POINTER_INDEX_MASK:I

    return-void
.end method

.method private GetPointEx([ILandroid/view/MotionEvent;II)Z
    .locals 3
    .param p1, "Point"    # [I
    .param p2, "event"    # Landroid/view/MotionEvent;
    .param p3, "PointIndex"    # I
    .param p4, "PointID"    # I

    .prologue
    const/4 v2, 0x1

    .line 283
    const/4 v0, 0x0

    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    float-to-int v1, v1

    aput v1, p1, v0

    .line 284
    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    aput v0, p1, v2

    .line 285
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$7(Lcom/com2us/wrapper/WrapperEventHandler;[I)V

    .line 286
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$8(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    move-result-object v0

    invoke-virtual {v0, p1, v2, p4}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;->ApplyViewPort([IZI)Z

    move-result v0

    return v0
.end method

.method private MAKEWORD(II)I
    .locals 2
    .param p1, "a"    # I
    .param p2, "b"    # I

    .prologue
    const v1, 0xffff

    .line 289
    and-int v0, p1, v1

    shl-int/lit8 v0, v0, 0x10

    and-int/2addr v1, p2

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method protected innerOfGameScreenRangeAndTouchEvent([IZI)Z
    .locals 7
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    const v6, -0x7ffffffc

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 257
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v2

    aget v2, v2, p3

    const v3, -0x7ffffffa

    if-ne v2, v3, :cond_0

    .line 258
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v2

    aput v6, v2, p3

    .line 259
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v2

    aget-object v2, v2, p3

    aget v3, p1, v0

    aput v3, v2, v0

    .line 260
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v2

    aget-object v2, v2, p3

    aget v3, p1, v1

    aput v3, v2, v1

    .line 263
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v2

    new-instance v3, Lcom/com2us/wrapper/EventItem;

    add-int/lit8 v4, p3, 0x1

    aget v5, p1, v0

    aget v1, p1, v1

    invoke-direct {p0, v5, v1}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->MAKEWORD(II)I

    move-result v1

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    invoke-direct {v3, v6, v4, v1, v5}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 266
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 13
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 293
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    .line 294
    .local v3, "eventAction":I
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    .line 295
    .local v2, "PointerCount":I
    const v6, 0xff00

    and-int/2addr v6, v3

    shr-int/lit8 v1, v6, 0x8

    .line 296
    .local v1, "PointIndex":I
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6, v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 297
    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 298
    .local v0, "PointID":I
    and-int/lit16 v6, v3, 0xff

    packed-switch v6, :pswitch_data_0

    .line 361
    :cond_0
    :goto_0
    :pswitch_0
    const/4 v6, 0x1

    :goto_1
    return v6

    .line 302
    :pswitch_1
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$10(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    if-lt v0, v6, :cond_1

    .line 303
    const/4 v6, 0x1

    goto :goto_1

    .line 304
    :cond_1
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    invoke-direct {p0, v6, p2, v1, v0}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->GetPointEx([ILandroid/view/MotionEvent;II)Z

    move-result v6

    if-nez v6, :cond_2

    .line 305
    const/4 v6, 0x1

    goto :goto_1

    .line 307
    :cond_2
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v6

    const v7, -0x7ffffffc

    aput v7, v6, v0

    .line 308
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x0

    aget v8, v8, v9

    aput v8, v6, v7

    .line 309
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x1

    aget v8, v8, v9

    aput v8, v6, v7

    .line 314
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v6

    new-instance v7, Lcom/com2us/wrapper/EventItem;

    const v8, -0x7ffffffc

    add-int/lit8 v9, v0, 0x1

    iget-object v10, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v10}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v10

    aget-object v10, v10, v0

    const/4 v11, 0x0

    aget v10, v10, v11

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v11

    aget-object v11, v11, v0

    const/4 v12, 0x1

    aget v11, v11, v12

    invoke-direct {p0, v10, v11}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->MAKEWORD(II)I

    move-result v10

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 318
    :pswitch_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 319
    .local v4, "time":J
    const/4 v1, 0x0

    :goto_2
    if-ge v1, v2, :cond_0

    .line 320
    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 322
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$10(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    if-lt v0, v6, :cond_4

    .line 319
    :cond_3
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 324
    :cond_4
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    invoke-direct {p0, v6, p2, v1, v0}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->GetPointEx([ILandroid/view/MotionEvent;II)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 327
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$12(Lcom/com2us/wrapper/WrapperEventHandler;)[J

    move-result-object v6

    aget-wide v6, v6, v0

    sub-long v6, v4, v6

    const-wide/16 v8, 0x28

    cmp-long v6, v6, v8

    if-lez v6, :cond_3

    .line 328
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x0

    aget v6, v6, v7

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v7

    aget-object v7, v7, v0

    const/4 v8, 0x0

    aget v7, v7, v8

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v7, 0x2

    if-gt v6, v7, :cond_5

    .line 329
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x1

    aget v6, v6, v7

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v7

    aget-object v7, v7, v0

    const/4 v8, 0x1

    aget v7, v7, v8

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_3

    .line 330
    :cond_5
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$12(Lcom/com2us/wrapper/WrapperEventHandler;)[J

    move-result-object v6

    aput-wide v4, v6, v0

    .line 331
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v6

    const v7, -0x7ffffffb

    aput v7, v6, v0

    .line 332
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x0

    aget v8, v8, v9

    aput v8, v6, v7

    .line 333
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x1

    aget v8, v8, v9

    aput v8, v6, v7

    .line 336
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v6

    new-instance v7, Lcom/com2us/wrapper/EventItem;

    const v8, -0x7ffffffb

    add-int/lit8 v9, v0, 0x1

    iget-object v10, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v10}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v10

    aget-object v10, v10, v0

    const/4 v11, 0x0

    aget v10, v10, v11

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v11

    aget-object v11, v11, v0

    const/4 v12, 0x1

    aget v11, v11, v12

    invoke-direct {p0, v10, v11}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->MAKEWORD(II)I

    move-result v10

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    .line 344
    .end local v4    # "time":J
    :pswitch_3
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$10(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    if-lt v0, v6, :cond_6

    .line 345
    const/4 v6, 0x1

    goto/16 :goto_1

    .line 346
    :cond_6
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    invoke-direct {p0, v6, p2, v1, v0}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->GetPointEx([ILandroid/view/MotionEvent;II)Z

    move-result v6

    if-nez v6, :cond_7

    .line 347
    const/4 v6, 0x1

    goto/16 :goto_1

    .line 348
    :cond_7
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v6

    const v7, -0x7ffffffa

    aput v7, v6, v0

    .line 349
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x0

    aget v8, v8, v9

    aput v8, v6, v7

    .line 350
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    aget-object v6, v6, v0

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    aget-object v8, v8, v0

    const/4 v9, 0x1

    aget v8, v8, v9

    aput v8, v6, v7

    .line 353
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v6

    new-instance v7, Lcom/com2us/wrapper/EventItem;

    const v8, -0x7ffffffa

    add-int/lit8 v9, v0, 0x1

    iget-object v10, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v10}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v10

    aget-object v10, v10, v0

    const/4 v11, 0x0

    aget v10, v10, v11

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v11

    aget-object v11, v11, v0

    const/4 v12, 0x1

    aget v11, v11, v12

    invoke-direct {p0, v10, v11}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->MAKEWORD(II)I

    move-result v10

    iget-object v11, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 354
    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 355
    const/4 v6, 0x2

    if-ne v2, v6, :cond_0

    .line 356
    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    if-nez v1, :cond_8

    const/4 v6, 0x1

    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    :goto_4
    invoke-static {v7, v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$13(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    goto/16 :goto_0

    :cond_8
    const/4 v6, 0x0

    invoke-virtual {p2, v6}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    goto :goto_4

    .line 298
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method protected outOfGameScreenRangeAndReleaseEvent([IZI)Z
    .locals 7
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    const v6, -0x7ffffffa

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 270
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$5(Lcom/com2us/wrapper/WrapperEventHandler;[I)V

    .line 271
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aget v0, v0, p3

    const v1, -0x7ffffffc

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aget v0, v0, p3

    const v1, -0x7ffffffb

    if-ne v0, v1, :cond_1

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aput v6, v0, p3

    .line 273
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v0

    aget-object v0, v0, p3

    aget v1, p1, v5

    aput v1, v0, v5

    .line 274
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v0

    aget-object v0, v0, p3

    aget v1, p1, v4

    aput v1, v0, v4

    .line 276
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v0

    new-instance v1, Lcom/com2us/wrapper/EventItem;

    add-int/lit8 v2, p3, 0x1

    aget v3, p1, v5

    aget v4, p1, v4

    invoke-direct {p0, v3, v4}, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->MAKEWORD(II)I

    move-result v3

    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v4

    invoke-direct {v1, v6, v2, v3, v4}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 277
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$MultiTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 279
    :cond_1
    return v5
.end method
