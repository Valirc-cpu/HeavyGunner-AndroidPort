.class Lcom/com2us/wrapper/module/Notice$17$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$17;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$17;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    .line 1568
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 5
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    const/4 v3, 0x0

    .line 1603
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$69()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$15(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1604
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1605
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isAnimation = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1607
    const-string v1, "Rolling Timer Start"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1609
    :try_start_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$13()I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1614
    :goto_0
    return-void

    .line 1610
    :catch_0
    move-exception v0

    .line 1611
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1612
    const-string v1, "Rolling Timer Error"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 1599
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 5
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 1571
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1572
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isAnimation = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1574
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1596
    :goto_0
    return-void

    .line 1577
    :pswitch_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1581
    :pswitch_1
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1586
    :pswitch_2
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1591
    :pswitch_3
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$17$1;->this$1:Lcom/com2us/wrapper/module/Notice$17;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$17;->access$0(Lcom/com2us/wrapper/module/Notice$17;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1574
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
