.class Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;
.super Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;
.source "WrapperEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SingleTouchListener"
.end annotation


# instance fields
.field private final CS_APP_EVENT_DRAG:I

.field private final CS_APP_EVENT_RELEASE_TOUCH:I

.field private final CS_APP_EVENT_TOUCH:I

.field final synthetic this$0:Lcom/com2us/wrapper/WrapperEventHandler;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperEventHandler;)V
    .locals 1

    .prologue
    .line 168
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;-><init>(Lcom/com2us/wrapper/WrapperEventHandler;Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;)V

    .line 169
    const v0, -0x7fffffff

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->CS_APP_EVENT_TOUCH:I

    .line 170
    const v0, -0x7ffffffe

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->CS_APP_EVENT_DRAG:I

    .line 171
    const v0, -0x7ffffffd

    iput v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->CS_APP_EVENT_RELEASE_TOUCH:I

    return-void
.end method

.method private GetPoint([ILandroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "Point"    # [I
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x0

    .line 200
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    aput v0, p1, v2

    .line 201
    const/4 v0, 0x1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    aput v1, p1, v0

    .line 202
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$7(Lcom/com2us/wrapper/WrapperEventHandler;[I)V

    .line 203
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$8(Lcom/com2us/wrapper/WrapperEventHandler;)Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v1

    invoke-virtual {v0, p1, v2, v1}, Lcom/com2us/wrapper/WrapperEventHandler$ViewPortWayBase;->ApplyViewPort([IZI)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected innerOfGameScreenRangeAndTouchEvent([IZI)Z
    .locals 7
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    const v6, -0x7fffffff

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 174
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v2

    aget v2, v2, p3

    const v3, -0x7ffffffd

    if-ne v2, v3, :cond_0

    .line 175
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v2

    aput v6, v2, p3

    .line 176
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v2

    aget-object v2, v2, p3

    aget v3, p1, v0

    aput v3, v2, v0

    .line 177
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v2

    aget-object v2, v2, p3

    aget v3, p1, v1

    aput v3, v2, v1

    .line 180
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v2

    new-instance v3, Lcom/com2us/wrapper/EventItem;

    aget v4, p1, v0

    aget v1, p1, v1

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    invoke-direct {v3, v6, v4, v1, v5}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 183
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
    const v12, -0x7ffffffe

    const v9, -0x7fffffff

    const/4 v8, 0x2

    const/4 v11, 0x0

    const/4 v10, 0x1

    .line 207
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    .line 208
    .local v1, "eventAction":I
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 210
    .local v0, "PointerCount":I
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4, v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 211
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$10(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    if-lt v4, v5, :cond_1

    .line 246
    :cond_0
    :goto_0
    return v10

    .line 213
    :cond_1
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    invoke-direct {p0, v4, p2}, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->GetPoint([ILandroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 216
    if-nez v1, :cond_2

    .line 217
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aput v9, v4, v5

    .line 218
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v11

    aput v5, v4, v11

    .line 219
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v10

    aput v5, v4, v10

    .line 222
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v4

    new-instance v5, Lcom/com2us/wrapper/EventItem;

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v7

    aget-object v6, v6, v7

    aget v6, v6, v11

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v7

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v8

    aget-object v7, v7, v8

    aget v7, v7, v10

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v8

    invoke-direct {v5, v9, v6, v7, v8}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v4, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 223
    :cond_2
    if-ne v1, v8, :cond_4

    .line 225
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 226
    .local v2, "time":J
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$12(Lcom/com2us/wrapper/WrapperEventHandler;)[J

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-wide v4, v4, v5

    sub-long v4, v2, v4

    const-wide/16 v6, 0x28

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    .line 227
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    aget v4, v4, v11

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v11

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-gt v4, v8, :cond_3

    .line 228
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    aget v4, v4, v10

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v10

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-le v4, v8, :cond_0

    .line 229
    :cond_3
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$12(Lcom/com2us/wrapper/WrapperEventHandler;)[J

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aput-wide v2, v4, v5

    .line 230
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aput v12, v4, v5

    .line 231
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v11

    aput v5, v4, v11

    .line 232
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v10

    aput v5, v4, v10

    .line 234
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v4

    new-instance v5, Lcom/com2us/wrapper/EventItem;

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v6

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v7

    aget-object v6, v6, v7

    aget v6, v6, v11

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v7

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v8

    aget-object v7, v7, v8

    aget v7, v7, v10

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v8

    invoke-direct {v5, v12, v6, v7, v8}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v4, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 237
    .end local v2    # "time":J
    :cond_4
    if-ne v1, v10, :cond_0

    .line 238
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    const v6, -0x7ffffffd

    aput v6, v4, v5

    .line 239
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v11

    aput v5, v4, v11

    .line 240
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v6}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v6

    aget-object v5, v5, v6

    aget v5, v5, v10

    aput v5, v4, v10

    .line 242
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v4

    new-instance v5, Lcom/com2us/wrapper/EventItem;

    const v6, -0x7ffffffd

    iget-object v7, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v7}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v7

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v8

    aget-object v7, v7, v8

    aget v7, v7, v11

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperEventHandler;->access$11(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperEventHandler;->access$9(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v9

    aget-object v8, v8, v9

    aget v8, v8, v10

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v9

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v4, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 243
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-static {v4, v5}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 244
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4, v11}, Lcom/com2us/wrapper/WrapperEventHandler;->access$13(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    goto/16 :goto_0
.end method

.method protected outOfGameScreenRangeAndReleaseEvent([IZI)Z
    .locals 7
    .param p1, "Point"    # [I
    .param p2, "isMultiTouchEvent"    # Z
    .param p3, "PointID"    # I

    .prologue
    const v6, -0x7ffffffd

    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 187
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$5(Lcom/com2us/wrapper/WrapperEventHandler;[I)V

    .line 188
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aget v0, v0, p3

    const v1, -0x7fffffff

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aget v0, v0, p3

    const v1, -0x7ffffffe

    if-ne v0, v1, :cond_1

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$1(Lcom/com2us/wrapper/WrapperEventHandler;)[I

    move-result-object v0

    aput v6, v0, p3

    .line 190
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v0

    aget-object v0, v0, p3

    aget v1, p1, v5

    aput v1, v0, v5

    .line 191
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$2(Lcom/com2us/wrapper/WrapperEventHandler;)[[I

    move-result-object v0

    aget-object v0, v0, p3

    aget v1, p1, v3

    aput v1, v0, v3

    .line 193
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$3(Lcom/com2us/wrapper/WrapperEventHandler;)Ljava/util/Vector;

    move-result-object v0

    new-instance v1, Lcom/com2us/wrapper/EventItem;

    aget v2, p1, v5

    aget v3, p1, v3

    iget-object v4, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v4

    invoke-direct {v1, v6, v2, v3, v4}, Lcom/com2us/wrapper/EventItem;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperEventHandler$SingleTouchListener;->this$0:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->access$4(Lcom/com2us/wrapper/WrapperEventHandler;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->access$6(Lcom/com2us/wrapper/WrapperEventHandler;I)V

    .line 196
    :cond_1
    return v5
.end method
