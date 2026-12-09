.class Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CloseBannerThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field private thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 3

    .prologue
    .line 616
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 617
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "CloseBannerThread"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    .line 618
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CloseBannerThread-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 619
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;)Lcom/com2us/module/newsbanner2/NewsBannerUI;
    .locals 1

    .prologue
    .line 612
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    return-object v0
.end method


# virtual methods
.method public interrupt()V
    .locals 1

    .prologue
    .line 625
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 626
    return-void
.end method

.method public run()V
    .locals 5

    .prologue
    .line 630
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[NewsBannerUI]"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : start"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 632
    :try_start_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    iget-wide v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->visibleTimeAfterAutoShow:J

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 633
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$1(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread$1;

    invoke-direct {v2, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread$1;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 645
    :goto_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[NewsBannerUI]"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : end"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 646
    return-void

    .line 641
    :catch_0
    move-exception v0

    .line 642
    .local v0, "e":Ljava/lang/InterruptedException;
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[NewsBannerUI][CloseBannerThread]"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public start()V
    .locals 1

    .prologue
    .line 622
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 623
    return-void
.end method
