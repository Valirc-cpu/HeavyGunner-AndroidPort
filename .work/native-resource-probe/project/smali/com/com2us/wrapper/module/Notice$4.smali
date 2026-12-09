.class Lcom/com2us/wrapper/module/Notice$4;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->initializeNoticeEx(IIIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;

.field private final synthetic val$bannerHeight:I

.field private final synthetic val$bannerOrientation:I

.field private final synthetic val$bannerWidth:I


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;III)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    iput p2, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerOrientation:I

    iput p3, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerWidth:I

    iput p4, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerHeight:I

    .line 518
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 522
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    iget v1, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerOrientation:I

    iget v2, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerWidth:I

    iget v3, p0, Lcom/com2us/wrapper/module/Notice$4;->val$bannerHeight:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/wrapper/module/Notice;->setLotate(III)V

    .line 524
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-virtual {v0}, Lcom/com2us/wrapper/module/Notice;->destroyNotice()V

    .line 525
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$26(Lcom/com2us/wrapper/module/Notice;)V

    .line 526
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$27(Lcom/com2us/wrapper/module/Notice;)V

    .line 527
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$8(Lcom/com2us/wrapper/module/Notice;)V

    .line 528
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$28()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 529
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$20(Lcom/com2us/wrapper/module/Notice;I)V

    .line 531
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$4;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$29(Lcom/com2us/wrapper/module/Notice;)V

    .line 532
    return-void
.end method
