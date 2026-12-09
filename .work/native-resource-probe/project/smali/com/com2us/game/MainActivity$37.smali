.class Lcom/com2us/game/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_RETURN_KEY_TYPE(II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$fType:I

.field private final synthetic val$handle:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$37;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$37;->val$fType:I

    iput p3, p0, Lcom/com2us/game/MainActivity$37;->val$handle:I

    .line 2333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 2

    .prologue
    .line 2335
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/com2us/game/MainActivity$37;->val$fType:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    packed-switch v0, :pswitch_data_0

    .line 2356
    :goto_0
    :pswitch_0
    monitor-exit p0

    return-void

    .line 2337
    :pswitch_1
    :try_start_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity$37;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$37;->val$handle:I

    aget-object v0, v0, v1

    const v1, 0x10000002

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2335
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 2341
    :pswitch_2
    :try_start_2
    iget-object v0, p0, Lcom/com2us/game/MainActivity$37;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$37;->val$handle:I

    aget-object v0, v0, v1

    const v1, 0x10000006

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    goto :goto_0

    .line 2345
    :pswitch_3
    iget-object v0, p0, Lcom/com2us/game/MainActivity$37;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$37;->val$handle:I

    aget-object v0, v0, v1

    const v1, 0x10000004

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    goto :goto_0

    .line 2349
    :pswitch_4
    iget-object v0, p0, Lcom/com2us/game/MainActivity$37;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$37;->val$handle:I

    aget-object v0, v0, v1

    const v1, 0x10000005

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2335
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method
