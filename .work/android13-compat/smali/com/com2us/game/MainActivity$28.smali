.class Lcom/com2us/game/MainActivity$28;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_FRAME(I[I)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$fFrame:[I

.field private final synthetic val$handle:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;I[I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    iput-object p3, p0, Lcom/com2us/game/MainActivity$28;->val$fFrame:[I

    .line 2048
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 5

    .prologue
    .line 2050
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->val$fFrame:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    aput v2, v0, v1

    .line 2051
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->val$fFrame:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    aput v2, v0, v1

    .line 2052
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v0, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->val$fFrame:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    aput v2, v0, v1

    .line 2053
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v0, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->val$fFrame:[I

    const/4 v3, 0x3

    aget v2, v2, v3

    aput v2, v0, v1

    .line 2055
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v0

    iget v1, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 2056
    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v2, v2, v3

    const/4 v3, 0x1

    aget v2, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 2055
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 2057
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v1, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v1, v1, v2

    .line 2058
    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v2, v2, v3

    const/4 v3, 0x2

    aget v2, v2, v3

    .line 2057
    invoke-static {v0, v1, v2}, Lcom/com2us/game/MainActivity;->access$21(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V

    .line 2059
    iget-object v0, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v1, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v1, v1, v2

    .line 2060
    iget-object v2, p0, Lcom/com2us/game/MainActivity$28;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$28;->val$handle:I

    aget-object v2, v2, v3

    const/4 v3, 0x3

    aget v2, v2, v3

    .line 2059
    invoke-static {v0, v1, v2}, Lcom/com2us/game/MainActivity;->access$22(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2061
    monitor-exit p0

    return-void

    .line 2050
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
