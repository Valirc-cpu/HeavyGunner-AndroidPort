.class Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$NoticeView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/com2us/wrapper/module/Notice$NoticeView$2;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;->this$2:Lcom/com2us/wrapper/module/Notice$NoticeView$2;

    .line 1707
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v2, 0x1

    .line 1711
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;->this$2:Lcom/com2us/wrapper/module/Notice$NoticeView$2;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/com2us/wrapper/module/Notice;->access$9(Lcom/com2us/wrapper/module/Notice;I)I

    move-result v0

    .line 1712
    .local v0, "ret":I
    if-nez v0, :cond_1

    .line 1713
    const-string v1, "Send To Server Action Success"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1714
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;->this$2:Lcom/com2us/wrapper/module/Notice$NoticeView$2;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    .line 1715
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$21()I

    move-result v1

    if-eqz v1, :cond_0

    .line 1716
    new-instance v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    invoke-direct {v1, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$22(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    .line 1717
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v1

    const-string v2, "reward"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$21()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1718
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v1

    const-string v2, "rewardTime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1719
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    move-result-object v1

    invoke-virtual {v1, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 1726
    :cond_0
    :goto_0
    return-void

    .line 1723
    :cond_1
    const-string v1, "Send To Server Action Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1724
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;->this$2:Lcom/com2us/wrapper/module/Notice$NoticeView$2;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$NoticeView;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    const/4 v2, -0x4

    invoke-static {v1, v2}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    goto :goto_0
.end method
