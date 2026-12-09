.class Lcom/com2us/wrapper/module/Notice$NoticeView$2;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$NoticeView;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$NoticeView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;

    .line 1701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)Lcom/com2us/wrapper/module/Notice$NoticeView;
    .locals 1

    .prologue
    .line 1701
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 1707
    :try_start_0
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;

    invoke-direct {v3, p0}, Lcom/com2us/wrapper/module/Notice$NoticeView$2$1;-><init>(Lcom/com2us/wrapper/module/Notice$NoticeView$2;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$10(Ljava/lang/Thread;)V

    .line 1728
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$11()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 1730
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$24()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1731
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$24()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "http"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1732
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "http://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$24()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$25(Ljava/lang/String;)V

    .line 1733
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$24()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1734
    .local v1, "marketIntent":Landroid/content/Intent;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1741
    .end local v1    # "marketIntent":Landroid/content/Intent;
    :cond_1
    :goto_0
    return-void

    .line 1737
    :catch_0
    move-exception v0

    .line 1738
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "ACTION_VIEW Failed"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1739
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$NoticeView$2;->this$1:Lcom/com2us/wrapper/module/Notice$NoticeView;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice$NoticeView;->access$0(Lcom/com2us/wrapper/module/Notice$NoticeView;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v2

    const/4 v3, -0x2

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    goto :goto_0
.end method
