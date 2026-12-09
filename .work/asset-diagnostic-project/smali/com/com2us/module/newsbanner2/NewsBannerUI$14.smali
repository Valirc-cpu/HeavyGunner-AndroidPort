.class Lcom/com2us/module/newsbanner2/NewsBannerUI$14;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->createWebViewDialog(Ljava/lang/String;)V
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
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$14;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 836
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$14;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$25(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 837
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$14;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$25(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->resume()V

    .line 838
    :cond_0
    return-void
.end method
