.class Lcom/com2us/game/MainActivity$32;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_KEYBOARD_CAPITALIZATION(II)I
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$32;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$32;->val$handle:I

    .line 2189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 3

    .prologue
    .line 2191
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$32;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$32;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EditText;->getInputType()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    .line 2192
    .local v0, "beforeType":I
    and-int/lit8 v1, v0, 0xf

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 2208
    :goto_0
    monitor-exit p0

    return-void

    .line 2195
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/com2us/game/MainActivity$32;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$31(Lcom/com2us/game/MainActivity;)[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$32;->val$handle:I

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 2197
    :pswitch_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$32;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$32;->val$handle:I

    aget-object v1, v1, v2

    .line 2198
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/method/TextKeyListener;->getInputType()I

    move-result v2

    .line 2197
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2191
    .end local v0    # "beforeType":I
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 2201
    .restart local v0    # "beforeType":I
    :pswitch_1
    and-int/lit16 v0, v0, -0x7001

    .line 2203
    :try_start_2
    iget-object v1, p0, Lcom/com2us/game/MainActivity$32;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$32;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2195
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
