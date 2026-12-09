.class Lcom/com2us/wrapper/module/Notice$2$1;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice$2;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/module/Notice$2;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$2$1;->this$1:Lcom/com2us/wrapper/module/Notice$2;

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 297
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice$2$1;->this$1:Lcom/com2us/wrapper/module/Notice$2;

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice$2;->access$0(Lcom/com2us/wrapper/module/Notice$2;)Lcom/com2us/wrapper/module/Notice;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/com2us/wrapper/module/Notice;->access$9(Lcom/com2us/wrapper/module/Notice;I)I

    move-result v0

    .line 298
    .local v0, "ret":I
    if-nez v0, :cond_0

    .line 299
    const-string v1, "Send To Server Open Success"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 304
    :goto_0
    return-void

    .line 302
    :cond_0
    const-string v1, "Send To Server Open Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    goto :goto_0
.end method
