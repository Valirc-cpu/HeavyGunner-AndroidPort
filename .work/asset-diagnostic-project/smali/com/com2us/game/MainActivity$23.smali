.class Lcom/com2us/game/MainActivity$23;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicCreateTextInput(IIIIII)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$cb:I

.field private final synthetic val$fh:I

.field private final synthetic val$fw:I

.field private final synthetic val$fx:I

.field private final synthetic val$fy:I

.field private final synthetic val$index:I

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;IIIIIII)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    iput p3, p0, Lcom/com2us/game/MainActivity$23;->val$fx:I

    iput p4, p0, Lcom/com2us/game/MainActivity$23;->val$fy:I

    iput p5, p0, Lcom/com2us/game/MainActivity$23;->val$fw:I

    iput p6, p0, Lcom/com2us/game/MainActivity$23;->val$fh:I

    iput p7, p0, Lcom/com2us/game/MainActivity$23;->val$type:I

    iput p8, p0, Lcom/com2us/game/MainActivity$23;->val$cb:I

    .line 1896
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 1899
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    const/4 v3, 0x4

    new-array v3, v3, [I

    aput-object v3, v1, v2

    .line 1900
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$fx:I

    aput v3, v1, v2

    .line 1901
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$fy:I

    aput v3, v1, v2

    .line 1902
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$fw:I

    aput v3, v1, v2

    .line 1903
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x3

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$fh:I

    aput v3, v1, v2

    .line 1905
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    new-instance v3, Landroid/widget/FrameLayout;

    sget-object v4, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    aput-object v3, v1, v2

    .line 1906
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    .line 1907
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1908
    const/4 v3, -0x1

    .line 1909
    const/4 v4, -0x1

    .line 1907
    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1910
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    new-instance v3, Landroid/widget/EditText;

    sget-object v4, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    aput-object v3, v1, v2

    .line 1911
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    .line 1912
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1913
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1915
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 1916
    iget-object v3, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v3

    iget v4, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget v3, v3, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1915
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1917
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1918
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    iget-object v3, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v3

    iget v4, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v3, v3, v4

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-static {v1, v2, v3}, Lcom/com2us/game/MainActivity;->access$21(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V

    .line 1919
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    .line 1920
    iget-object v3, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v3

    iget v4, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v3, v3, v4

    const/4 v4, 0x3

    aget v3, v3, v4

    .line 1919
    invoke-static {v1, v2, v3}, Lcom/com2us/game/MainActivity;->access$22(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V

    .line 1921
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    const v2, 0x7f0b00c7

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 1922
    .local v0, "layout":Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1924
    iget v1, p0, Lcom/com2us/game/MainActivity$23;->val$type:I

    if-nez v1, :cond_1

    .line 1925
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 1932
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$12(Lcom/com2us/game/MainActivity;)[I

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$cb:I

    aput v3, v1, v2

    .line 1934
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    invoke-static {v1, v2, v3}, Lcom/com2us/game/MainActivity;->access$23(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V

    .line 1935
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    invoke-static {v1, v2, v3}, Lcom/com2us/game/MainActivity;->access$24(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V

    .line 1936
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v2, v2, v3

    iget v3, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    invoke-static {v1, v2, v3}, Lcom/com2us/game/MainActivity;->access$25(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1937
    monitor-exit p0

    return-void

    .line 1927
    :cond_1
    :try_start_1
    iget v1, p0, Lcom/com2us/game/MainActivity$23;->val$type:I

    if-ne v1, v6, :cond_0

    .line 1928
    iget-object v1, p0, Lcom/com2us/game/MainActivity$23;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$23;->val$index:I

    aget-object v1, v1, v2

    const v2, 0x20001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1899
    .end local v0    # "layout":Landroid/widget/FrameLayout;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method
