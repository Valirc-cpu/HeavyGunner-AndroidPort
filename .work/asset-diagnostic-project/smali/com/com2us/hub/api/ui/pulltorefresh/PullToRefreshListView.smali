.class public Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;
.super Landroid/widget/ListView;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;,
        Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;
    }
.end annotation


# static fields
.field private static final a:I = 0x1

.field private static final a:Ljava/lang/String; = "PullToRefreshListView"

.field private static final b:I = 0x2

.field private static final c:I = 0x3

.field private static final d:I = 0x4


# instance fields
.field private a:Landroid/view/LayoutInflater;

.field private a:Landroid/view/animation/RotateAnimation;

.field private a:Landroid/widget/AbsListView$OnScrollListener;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/ProgressBar;

.field private a:Landroid/widget/RelativeLayout;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;

.field private b:Landroid/view/animation/RotateAnimation;

.field private b:Landroid/widget/TextView;

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    return v0
.end method

.method private a()V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getPaddingLeft()I

    move-result v1

    iget v2, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->h:I

    iget-object v3, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getPaddingRight()I

    move-result v3

    iget-object v4, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v4}, Landroid/widget/RelativeLayout;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 14

    const-wide/16 v12, 0xfa

    const/4 v1, 0x0

    const/high16 v2, -0x3ccc0000    # -180.0f

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v3, 0x1

    new-instance v0, Landroid/view/animation/RotateAnimation;

    move v5, v3

    move v6, v4

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/animation/RotateAnimation;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/animation/RotateAnimation;

    new-instance v5, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v5}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v5}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v12, v13}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v3}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    new-instance v5, Landroid/view/animation/RotateAnimation;

    move v6, v2

    move v7, v1

    move v8, v3

    move v9, v4

    move v10, v3

    move v11, v4

    invoke-direct/range {v5 .. v11}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    iput-object v5, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/view/animation/RotateAnimation;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/view/animation/RotateAnimation;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v12, v13}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v3}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/LayoutInflater;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/LayoutInflater;

    const-string v1, "R.layout.pull_to_refresh_header"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    const-string v1, "R.id.pull_to_refresh_text"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    const-string v1, "R.id.pull_to_refresh_image"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    const-string v1, "R.id.pull_to_refresh_progress"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    const-string v1, "R.id.pull_to_refresh_updated_at"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setMinimumHeight(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;-><init>(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getPaddingTop()I

    move-result v0

    iput v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->h:I

    iput v3, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->addHeaderView(Landroid/view/View;)V

    invoke-super {p0, p0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-direct {p0, v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Landroid/view/View;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    return-void
.end method

.method private a(Landroid/view/MotionEvent;)V
    .locals 10

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v5

    :try_start_0
    const-class v0, Landroid/view/MotionEvent;

    const-string v3, "getPointerCount"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2

    move-result v0

    move v1, v0

    :goto_0
    move v4, v2

    :goto_1
    if-lt v4, v5, :cond_0

    return-void

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "unexpected "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    move-exception v0

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "unexpected "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_2
    if-lt v3, v1, :cond_1

    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    const/4 v6, 0x3

    if-ne v0, v6, :cond_3

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->isVerticalFadingEdgeEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setVerticalScrollBarEnabled(Z)V

    :cond_2
    :try_start_1
    const-class v0, Landroid/view/MotionEvent;

    const-string v6, "getHistoricalY"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    const/4 v8, 0x1

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->intValue()I
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_6

    move-result v0

    :goto_3
    iget v6, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->i:I

    sub-int/2addr v0, v6

    iget v6, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    sub-int/2addr v0, v6

    int-to-double v6, v0

    const-wide v8, 0x3ffb333333333333L    # 1.7

    div-double/2addr v6, v8

    double-to-int v0, v6

    iget-object v6, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    iget-object v7, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v7}, Landroid/widget/RelativeLayout;->getPaddingLeft()I

    move-result v7

    iget-object v8, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v8}, Landroid/widget/RelativeLayout;->getPaddingRight()I

    move-result v8

    iget-object v9, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v9}, Landroid/widget/RelativeLayout;->getPaddingBottom()I

    move-result v9

    invoke-virtual {v6, v7, v0, v8, v9}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    :cond_3
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :catch_3
    move-exception v0

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result v0

    float-to-int v0, v0

    goto :goto_3

    :catch_4
    move-exception v0

    throw v0

    :catch_5
    move-exception v0

    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "unexpected "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v2

    goto :goto_3

    :catch_6
    move-exception v0

    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "unexpected "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v2

    goto :goto_3

    :catch_7
    move-exception v0

    goto/16 :goto_0
.end method

.method private a(Landroid/view/View;)V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    :cond_0
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v3, v3, v1}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v1

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v0, :cond_1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    :goto_0
    invoke-virtual {p1, v1, v0}, Landroid/view/View;->measure(II)V

    return-void

    :cond_1
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    goto :goto_0
.end method

.method private b()V
    .locals 3

    const/16 v2, 0x8

    const/4 v1, 0x1

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v1, :cond_0

    iput v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    invoke-direct {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/TextView;

    const-string v1, "R.string.pull_to_refresh_tap_label"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const-string v1, "R.drawable.ic_pulltorefresh_arrow"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setSelection(I)V

    return-void
.end method

.method public onRefresh()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;

    invoke-interface {v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;->onRefresh()V

    :cond_0
    return-void
.end method

.method public onRefreshComplete()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBottom()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->invalidateViews()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setSelection(I)V

    :cond_0
    return-void
.end method

.method public onRefreshComplete(Ljava/lang/CharSequence;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setLastUpdated(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->onRefreshComplete()V

    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 5

    const/4 v1, 0x4

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v2, 0x1

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->e:I

    if-ne v0, v2, :cond_6

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v1, :cond_6

    if-nez p2, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBottom()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    add-int/lit8 v1, v1, 0x14

    if-gt v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getTop()I

    move-result v0

    if-ltz v0, :cond_3

    :cond_0
    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v4, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/TextView;

    const-string v1, "R.string.pull_to_refresh_release_label"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    iput v4, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/AbsListView$OnScrollListener;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/widget/AbsListView$OnScrollListener;->onScroll(Landroid/widget/AbsListView;III)V

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBottom()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    add-int/lit8 v1, v1, 0x14

    if-ge v0, v1, :cond_1

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/TextView;

    const-string v1, "R.string.pull_to_refresh_pull_label"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/view/animation/RotateAnimation;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_4
    iput v3, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-direct {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b()V

    goto :goto_0

    :cond_6
    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->e:I

    if-ne v0, v3, :cond_1

    if-nez p2, :cond_1

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v1, :cond_1

    invoke-virtual {p0, v2}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setSelection(I)V

    goto :goto_0
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    iput p2, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->e:I

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/AbsListView$OnScrollListener;

    invoke-interface {v0, p1, p2}, Landroid/widget/AbsListView$OnScrollListener;->onScrollStateChanged(Landroid/widget/AbsListView;I)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v3, 0x4

    const/4 v2, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    :pswitch_0
    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->isVerticalScrollBarEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setVerticalScrollBarEnabled(Z)V

    :cond_1
    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBottom()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    if-gt v0, v1, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getTop()I

    move-result v0

    if-ltz v0, :cond_3

    :cond_2
    iget v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    iput v3, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->prepareForRefresh()V

    invoke-virtual {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->onRefresh()V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBottom()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->g:I

    if-lt v0, v1, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getTop()I

    move-result v0

    if-gez v0, :cond_0

    :cond_4
    invoke-direct {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b()V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setSelection(I)V

    goto :goto_0

    :pswitch_1
    iput v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->i:I

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Landroid/view/MotionEvent;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public prepareForRefresh()V
    .locals 2

    invoke-direct {p0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/TextView;

    const-string v1, "R.string.pull_to_refresh_refreshing_label"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const/4 v0, 0x4

    iput v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->f:I

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->setSelection(I)V

    return-void
.end method

.method public setLastUpdated(Ljava/lang/CharSequence;)V
    .locals 2

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->b:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method public setOnRefreshListener(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$OnRefreshListener;

    return-void
.end method

.method public setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a:Landroid/widget/AbsListView$OnScrollListener;

    return-void
.end method
