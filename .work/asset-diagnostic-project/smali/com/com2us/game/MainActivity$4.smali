.class Lcom/com2us/game/MainActivity$4;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->onPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    .line 739
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x3

    .line 742
    const-wide/16 v1, 0x190

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 746
    :goto_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$0(Lcom/com2us/game/MainActivity;)Landroid/media/AudioManager;

    move-result-object v2

    .line 747
    invoke-virtual {v2, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    .line 746
    invoke-static {v1, v2}, Lcom/com2us/game/MainActivity;->access$1(Lcom/com2us/game/MainActivity;I)V

    .line 748
    iget-object v1, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$0(Lcom/com2us/game/MainActivity;)Landroid/media/AudioManager;

    move-result-object v1

    .line 749
    iget-object v2, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$2(Lcom/com2us/game/MainActivity;)I

    move-result v2

    const/4 v3, 0x0

    .line 748
    invoke-virtual {v1, v4, v2, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 750
    iget-object v1, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$3(Lcom/com2us/game/MainActivity;)Landroid/hardware/SensorManager;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/game/MainActivity$4;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$4(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/GyroManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 751
    return-void

    .line 743
    :catch_0
    move-exception v0

    .line 744
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
