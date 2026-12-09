.class Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;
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
    name = "BannerRollingThread"
.end annotation


# instance fields
.field private lived:Z

.field lock:Ljava/lang/Object;

.field private paused:Z

.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 910
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 902
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    .line 903
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    .line 905
    iput-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->paused:Z

    .line 906
    iput-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    .line 911
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 912
    .local v0, "date":Ljava/util/Date;
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    .line 913
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BannerRollingThread-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 914
    return-void
.end method


# virtual methods
.method public interupt()V
    .locals 1

    .prologue
    .line 941
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    .line 942
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 944
    return-void
.end method

.method public isAlive()Z
    .locals 1

    .prologue
    .line 946
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    return v0
.end method

.method public isInterrupted()Z
    .locals 1

    .prologue
    .line 949
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 3

    .prologue
    .line 932
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NewsBannerUI][BannerRollingThread][pause]"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 933
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 934
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->paused:Z

    .line 933
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 936
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 938
    return-void

    .line 933
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public resume()V
    .locals 4

    .prologue
    .line 919
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[NewsBannerUI][BannerRollingThread][resume]"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 920
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 921
    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->paused:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 923
    :try_start_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 920
    :goto_0
    :try_start_2
    monitor-exit v2

    .line 929
    return-void

    .line 924
    :catch_0
    move-exception v0

    .line 925
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 920
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 6

    .prologue
    .line 954
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[NewsBannerUI][BannerRollingThread]start-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 955
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    .line 956
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    if-nez v2, :cond_1

    .line 979
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[NewsBannerUI][BannerRollingThread]end-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 983
    return-void

    .line 957
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 960
    :try_start_0
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 961
    :try_start_1
    iget-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->paused:Z

    if-eqz v2, :cond_2

    .line 963
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 960
    :cond_2
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 966
    :try_start_2
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    iget v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->rollingPeriod:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 974
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget v4, v3, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    array-length v3, v3

    rem-int v3, v4, v3

    iput v3, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    .line 975
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    invoke-static {v2, v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$2(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V

    .line 957
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 960
    :catchall_0
    move-exception v2

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    .line 967
    :catch_0
    move-exception v0

    .line 970
    .local v0, "e":Ljava/lang/InterruptedException;
    iget-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->lived:Z

    if-nez v2, :cond_3

    goto :goto_0
.end method

.method public start()V
    .locals 1

    .prologue
    .line 916
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 917
    return-void
.end method
