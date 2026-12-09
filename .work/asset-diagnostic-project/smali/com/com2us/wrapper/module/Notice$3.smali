.class Lcom/com2us/wrapper/module/Notice$3;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->initializeNotice(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;

.field private final synthetic val$orientation:I


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    iput p2, p0, Lcom/com2us/wrapper/module/Notice$3;->val$orientation:I

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 421
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    iget v1, p0, Lcom/com2us/wrapper/module/Notice$3;->val$orientation:I

    invoke-virtual {v0, v1, v2, v2}, Lcom/com2us/wrapper/module/Notice;->setLotate(III)V

    .line 423
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->destroyNotice()V

    .line 424
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$26(Lcom/com2us/wrapper/module/Notice;)V

    .line 425
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$27(Lcom/com2us/wrapper/module/Notice;)V

    .line 426
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$8(Lcom/com2us/wrapper/module/Notice;)V

    .line 427
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$28()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v2}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    .line 430
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$3;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$29(Lcom/com2us/wrapper/module/Notice;)V

    .line 431
    return-void
.end method
