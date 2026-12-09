.class Lcom/com2us/module/push/Push$3;
.super Ljava/lang/Object;
.source "Push.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/Push;->sendCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$cbPushID:I

.field private final synthetic val$cbremainPushCallback:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .prologue
    .line 1
    iput p1, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    iput p2, p0, Lcom/com2us/module/push/Push$3;->val$cbremainPushCallback:I

    .line 404
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const v3, 0x186a0

    .line 407
    const-string v0, "send glView Callback"

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 408
    iget v0, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    const v1, 0x2dc6c0

    if-le v0, v1, :cond_0

    .line 409
    invoke-static {}, Lcom/com2us/module/push/Push;->access$2()I

    move-result v0

    const/4 v1, 0x2

    iget v2, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    rem-int/2addr v2, v3

    iget v3, p0, Lcom/com2us/module/push/Push$3;->val$cbremainPushCallback:I

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/module/push/Push;->jniPushCallback(IIII)V

    .line 415
    :goto_0
    return-void

    .line 410
    :cond_0
    iget v0, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    const v1, 0xf4240

    if-le v0, v1, :cond_1

    .line 411
    invoke-static {}, Lcom/com2us/module/push/Push;->access$2()I

    move-result v0

    const/4 v1, 0x1

    iget v2, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    rem-int/2addr v2, v3

    iget v3, p0, Lcom/com2us/module/push/Push$3;->val$cbremainPushCallback:I

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/module/push/Push;->jniPushCallback(IIII)V

    goto :goto_0

    .line 413
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received PushID Error. : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/com2us/module/push/Push$3;->val$cbPushID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    goto :goto_0
.end method
