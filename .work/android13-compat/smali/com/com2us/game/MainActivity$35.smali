.class Lcom/com2us/game/MainActivity$35;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_TEXT_SIZE(II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$handle:I

.field private final synthetic val$size:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$35;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$35;->val$handle:I

    iput p3, p0, Lcom/com2us/game/MainActivity$35;->val$size:I

    .line 2299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 3

    .prologue
    .line 2301
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$35;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$35;->val$handle:I

    aget-object v0, v0, v1

    .line 2302
    const/4 v1, 0x0

    iget v2, p0, Lcom/com2us/game/MainActivity$35;->val$size:I

    int-to-float v2, v2

    .line 2301
    invoke-virtual {v0, v1, v2}, Landroid/widget/EditText;->setTextSize(IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2303
    monitor-exit p0

    return-void

    .line 2301
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
