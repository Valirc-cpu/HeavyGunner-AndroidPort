.class Lcom/com2us/game/MainActivity$33;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_SECURE(IZ)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$handle:I

.field private final synthetic val$isPassword:Z


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;IZ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    iput-boolean p3, p0, Lcom/com2us/game/MainActivity$33;->val$isPassword:Z

    .line 2225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 6

    .prologue
    const/16 v5, 0x80

    const/4 v4, 0x1

    .line 2227
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    .line 2228
    .local v0, "beforeType":I
    iget-boolean v2, p0, Lcom/com2us/game/MainActivity$33;->val$isPassword:Z

    if-eqz v2, :cond_2

    .line 2229
    and-int/lit16 v2, v0, 0x80

    if-eq v2, v5, :cond_1

    .line 2232
    and-int/lit8 v2, v0, 0xf

    if-ne v2, v4, :cond_0

    .line 2233
    and-int/lit16 v2, v0, 0xff0

    if-nez v2, :cond_0

    .line 2234
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$17(Lcom/com2us/game/MainActivity;Z)V

    .line 2237
    :cond_0
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    iget v3, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_KEYBOARD_TYPE(II)I

    .line 2239
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/widget/EditText;->getInputType()I

    move-result v1

    .line 2241
    .local v1, "normalType":I
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    aget-object v2, v2, v3

    .line 2242
    or-int/lit16 v3, v1, 0x80

    .line 2241
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2255
    .end local v1    # "normalType":I
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 2245
    :cond_2
    and-int/lit16 v2, v0, 0x80

    if-ne v2, v5, :cond_1

    .line 2248
    and-int/lit8 v2, v0, 0xf

    if-ne v2, v4, :cond_3

    .line 2249
    and-int/lit16 v2, v0, 0xff0

    if-nez v2, :cond_3

    .line 2250
    :try_start_1
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$17(Lcom/com2us/game/MainActivity;Z)V

    .line 2251
    :cond_3
    iget-object v2, p0, Lcom/com2us/game/MainActivity$33;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$33;->val$handle:I

    aget-object v2, v2, v3

    .line 2252
    and-int/lit16 v3, v0, -0x81

    .line 2251
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2227
    .end local v0    # "beforeType":I
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method
