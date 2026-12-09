.class Lcom/com2us/wrapper/module/Notice$5$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$5;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$5;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    .line 630
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$5$1;)Lcom/com2us/wrapper/module/Notice$5;
    .locals 1

    .prologue
    .line 630
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 8
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 643
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 666
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v6}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 667
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$5$1$1;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$5$1$1;-><init>(Lcom/com2us/wrapper/module/Notice$5$1;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$4(Ljava/lang/Thread;)V

    .line 673
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$5()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 674
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v6}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 675
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "newsButtonWidth : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$39()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 676
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "newsButtonHeight : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$41()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 677
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bannerLayoutWidth : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 678
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bannerLayoutHeight : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 679
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "screenWidth : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$43()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 680
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "screenHeight : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$44()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 682
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$45()I

    move-result v1

    if-nez v1, :cond_0

    .line 683
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v7}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 684
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$5$1$2;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$5$1$2;-><init>(Lcom/com2us/wrapper/module/Notice$5$1;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$4(Ljava/lang/Thread;)V

    .line 690
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$5()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 691
    invoke-static {v7}, Lcom/com2us/wrapper/module/Notice;->access$46(I)V

    .line 692
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$18(Lcom/com2us/wrapper/module/Notice;)V

    .line 693
    const-string v1, "Show Timer Start"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 695
    :try_start_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$48()I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 701
    :cond_0
    :goto_1
    return-void

    .line 646
    :pswitch_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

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

    goto/16 :goto_0

    .line 650
    :pswitch_1
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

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

    goto/16 :goto_0

    .line 655
    :pswitch_2
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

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

    goto/16 :goto_0

    .line 660
    :pswitch_3
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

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

    goto/16 :goto_0

    .line 696
    :catch_0
    move-exception v0

    .line 697
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 698
    const-string v1, "Show Timer Error"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 643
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

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 639
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 633
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 635
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$5$1;->this$1:Lcom/com2us/wrapper/module/Notice$5;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$5;->access$0(Lcom/com2us/wrapper/module/Notice$5;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 636
    return-void
.end method
