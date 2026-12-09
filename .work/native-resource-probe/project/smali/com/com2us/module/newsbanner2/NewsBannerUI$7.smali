.class Lcom/com2us/module/newsbanner2/NewsBannerUI$7;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    .line 367
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0, v7}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$6(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V

    .line 368
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    const/4 v1, 0x2

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$7(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v5}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$8(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v6}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$9(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/graphics/Bitmap;)V

    invoke-static {v0, v1, v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$10(Lcom/com2us/module/newsbanner2/NewsBannerUI;ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V

    .line 370
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 371
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 372
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$11(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$12(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V

    .line 374
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$13(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBanner;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    invoke-virtual {v0, v7, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    .line 375
    return-void
.end method
