.class Lcom/com2us/game/MainActivity$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$align:I

.field private final synthetic val$handle:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$27;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$27;->val$handle:I

    iput p3, p0, Lcom/com2us/game/MainActivity$27;->val$align:I

    .line 2018
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 3

    .prologue
    .line 2020
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$27;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$27;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EditText;->getGravity()I

    move-result v0

    .line 2021
    .local v0, "beforeGravity":I
    and-int/lit8 v0, v0, -0x71

    .line 2022
    iget v1, p0, Lcom/com2us/game/MainActivity$27;->val$align:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    packed-switch v1, :pswitch_data_0

    .line 2036
    :goto_0
    monitor-exit p0

    return-void

    .line 2024
    :pswitch_0
    :try_start_1
    iget-object v1, p0, Lcom/com2us/game/MainActivity$27;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$27;->val$handle:I

    aget-object v1, v1, v2

    .line 2025
    or-int/lit8 v2, v0, 0x30

    .line 2024
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2020
    .end local v0    # "beforeGravity":I
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 2028
    .restart local v0    # "beforeGravity":I
    :pswitch_1
    :try_start_2
    iget-object v1, p0, Lcom/com2us/game/MainActivity$27;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$27;->val$handle:I

    aget-object v1, v1, v2

    .line 2029
    or-int/lit8 v2, v0, 0x50

    .line 2028
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_0

    .line 2032
    :pswitch_2
    iget-object v1, p0, Lcom/com2us/game/MainActivity$27;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$27;->val$handle:I

    aget-object v1, v1, v2

    .line 2033
    or-int/lit8 v2, v0, 0x10

    .line 2032
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2022
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
