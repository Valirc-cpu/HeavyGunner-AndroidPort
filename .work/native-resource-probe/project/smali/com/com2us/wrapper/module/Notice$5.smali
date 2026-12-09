.class Lcom/com2us/wrapper/module/Notice$5;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->showNotice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;
    .locals 1

    .prologue
    .line 587
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 591
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 593
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$0(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 594
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1, v7}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 595
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$31()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$15(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 598
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$32(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 706
    :goto_0
    return-void

    .line 600
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 602
    const/4 v0, 0x0

    .line 603
    .local v0, "inFromStart":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 626
    :goto_1
    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 627
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    .line 628
    invoke-virtual {v0, v7}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 629
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 630
    new-instance v1, Lcom/com2us/wrapper/module/Notice$5$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$5$1;-><init>(Lcom/com2us/wrapper/module/Notice$5;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 704
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 705
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    .line 606
    :pswitch_0
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "inFromStart":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$39()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2, v6, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 607
    .restart local v0    # "inFromStart":Landroid/view/animation/Animation;
    goto :goto_1

    .line 610
    :pswitch_1
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "inFromStart":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v1

    neg-int v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$39()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2, v6, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 611
    .restart local v0    # "inFromStart":Landroid/view/animation/Animation;
    goto :goto_1

    .line 615
    :pswitch_2
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "inFromStart":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v1

    neg-int v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$41()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-direct {v0, v6, v6, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 616
    .restart local v0    # "inFromStart":Landroid/view/animation/Animation;
    goto :goto_1

    .line 620
    :pswitch_3
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "inFromStart":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$41()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v6, v6, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 621
    .restart local v0    # "inFromStart":Landroid/view/animation/Animation;
    goto/16 :goto_1

    .line 603
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method
