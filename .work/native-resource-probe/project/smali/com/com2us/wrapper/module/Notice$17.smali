.class Lcom/com2us/wrapper/module/Notice$17;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->animationIn()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1530
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;
    .locals 1

    .prologue
    .line 1530
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 1535
    const/4 v0, 0x0

    .line 1537
    .local v0, "in":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1564
    :goto_0
    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 1565
    invoke-virtual {v0, v7}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    .line 1566
    invoke-virtual {v0, v7}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 1567
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 1568
    new-instance v1, Lcom/com2us/wrapper/module/Notice$17$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$17$1;-><init>(Lcom/com2us/wrapper/module/Notice$17;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 1616
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1617
    return-void

    .line 1540
    :pswitch_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v4

    neg-int v4, v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1541
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "in":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v6, v6, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1542
    .restart local v0    # "in":Landroid/view/animation/Animation;
    goto :goto_0

    .line 1545
    :pswitch_1
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v2

    neg-int v2, v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1546
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "in":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v1, v6, v6, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1547
    .restart local v0    # "in":Landroid/view/animation/Animation;
    goto :goto_0

    .line 1551
    :pswitch_2
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v3

    neg-int v3, v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1552
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "in":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-direct {v0, v6, v6, v1, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1553
    .restart local v0    # "in":Landroid/view/animation/Animation;
    goto/16 :goto_0

    .line 1557
    :pswitch_3
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v5

    neg-int v5, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1558
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .end local v0    # "in":Landroid/view/animation/Animation;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v6, v6, v1, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1559
    .restart local v0    # "in":Landroid/view/animation/Animation;
    goto/16 :goto_0

    .line 1537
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
