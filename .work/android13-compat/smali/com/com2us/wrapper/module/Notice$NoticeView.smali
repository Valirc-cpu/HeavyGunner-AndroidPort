.class Lcom/com2us/wrapper/module/Notice$NoticeView;
.super Landroid/widget/ImageView;
.source "Notice.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/module/Notice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NoticeView"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method public constructor <init>(Lcom/com2us/wrapper/module/Notice;Landroid/content/Context;Landroid/graphics/Bitmap;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "img"    # Landroid/graphics/Bitmap;

    .prologue
    .line 1652
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1653
    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1654
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-super {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1655
    invoke-super {p0, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1657
    invoke-virtual {p0, p0}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1658
    return-void
.end method

.method public constructor <init>(Lcom/com2us/wrapper/module/Notice;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "imgName"    # Ljava/lang/String;

    .prologue
    .line 1644
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1645
    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1646
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-super {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1647
    invoke-static {p3}, Lcom/com2us/wrapper/module/Notice;->access$15(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1649
    invoke-virtual {p0, p0}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1650
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;
    .locals 1

    .prologue
    .line 1642
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1663
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1748
    :cond_0
    :goto_0
    return-void

    .line 1679
    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v0

    if-eq p1, v0, :cond_2

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$17(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 1680
    :cond_2
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$0(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1682
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1683
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$NoticeView$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$NoticeView$1;-><init>(Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$4(Ljava/lang/Thread;)V

    .line 1689
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$5()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1690
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$6(Lcom/com2us/wrapper/module/Notice;)V

    goto :goto_0

    .line 1694
    :cond_3
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1695
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$8(Lcom/com2us/wrapper/module/Notice;)V

    .line 1696
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$18(Lcom/com2us/wrapper/module/Notice;)V

    goto :goto_0

    .line 1700
    :cond_4
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$19(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 1701
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/wrapper/module/Notice$NoticeView$2;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$NoticeView$2;-><init>(Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
