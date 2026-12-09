.class Lcom/com2us/module/newsbanner2/NewsBannerUI$13;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->onBannerClicked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field private final synthetic val$linkUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->val$linkUrl:Ljava/lang/String;

    .line 768
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 773
    packed-switch p2, :pswitch_data_0

    .line 799
    :goto_0
    return-void

    .line 777
    :pswitch_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkType:Ljava/lang/String;

    const-string v2, "web"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 778
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->val$linkUrl:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$24(Lcom/com2us/module/newsbanner2/NewsBannerUI;Ljava/lang/String;)V

    .line 787
    :goto_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$13(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBanner;

    move-result-object v1

    const/4 v2, 0x2

    .line 788
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    .line 787
    invoke-virtual {v1, v2, v3}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    goto :goto_0

    .line 782
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 783
    .local v0, "marketIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$1(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 793
    .end local v0    # "marketIntent":Landroid/content/Intent;
    :pswitch_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$25(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 794
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$25(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->resume()V

    .line 795
    :cond_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$13(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBanner;

    move-result-object v1

    const/4 v2, -0x5

    invoke-virtual {v1, v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    goto :goto_0

    .line 773
    nop

    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
