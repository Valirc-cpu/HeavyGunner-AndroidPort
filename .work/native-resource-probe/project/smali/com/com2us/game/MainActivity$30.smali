.class Lcom/com2us/game/MainActivity$30;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_BACK_COLOR(II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$handle:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$30;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$30;->val$handle:I

    .line 2082
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 3

    .prologue
    .line 2084
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$30;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$30;->val$handle:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/com2us/game/MainActivity$30;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$29(Lcom/com2us/game/MainActivity;)[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$30;->val$handle:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2085
    monitor-exit p0

    return-void

    .line 2084
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
