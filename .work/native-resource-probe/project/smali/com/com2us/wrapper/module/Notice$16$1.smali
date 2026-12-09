.class Lcom/com2us/wrapper/module/Notice$16$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$16;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$16;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    .line 1479
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 5
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 1490
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$31()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$15(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1493
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1517
    :goto_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1518
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isAnimation = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1519
    return-void

    .line 1496
    :pswitch_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v3

    neg-int v3, v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1501
    :pswitch_1
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v1

    neg-int v1, v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0

    .line 1506
    :pswitch_2
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v2

    neg-int v2, v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto/16 :goto_0

    .line 1511
    :pswitch_3
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v4

    neg-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto/16 :goto_0

    .line 1493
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

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 1487
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 1482
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$42(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1483
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isAnimation = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$16$1;->this$1:Lcom/com2us/wrapper/module/Notice$16;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$16;->access$0(Lcom/com2us/wrapper/module/Notice$16;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1484
    return-void
.end method
