.class Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread$1;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread$1;->this$1:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 638
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread$1;->this$1:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;)Lcom/com2us/module/newsbanner2/NewsBannerUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeTab()V

    .line 639
    return-void
.end method
