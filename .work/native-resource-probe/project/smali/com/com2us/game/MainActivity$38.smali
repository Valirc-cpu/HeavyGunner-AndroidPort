.class Lcom/com2us/game/MainActivity$38;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->setEditTextInputType(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$38;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$38;->val$type:I

    .line 2486
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 4

    .prologue
    .line 2488
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/com2us/game/MainActivity$38;->this$0:Lcom/com2us/game/MainActivity;

    const v3, 0x7f0b00ca

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 2489
    .local v0, "edit":Landroid/widget/EditText;
    iget-object v2, p0, Lcom/com2us/game/MainActivity$38;->this$0:Lcom/com2us/game/MainActivity;

    const v3, 0x7f0b00c9

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2491
    .local v1, "textView":Landroid/widget/TextView;
    iget v2, p0, Lcom/com2us/game/MainActivity$38;->val$type:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    packed-switch v2, :pswitch_data_0

    .line 2502
    :goto_0
    monitor-exit p0

    return-void

    .line 2493
    :pswitch_0
    const/16 v2, 0x41

    :try_start_1
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 2495
    const v2, 0x7f090101

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2488
    .end local v0    # "edit":Landroid/widget/EditText;
    .end local v1    # "textView":Landroid/widget/TextView;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 2498
    .restart local v0    # "edit":Landroid/widget/EditText;
    .restart local v1    # "textView":Landroid/widget/TextView;
    :pswitch_1
    const/4 v2, 0x2

    :try_start_2
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 2499
    const v2, 0x7f090100

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2491
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
