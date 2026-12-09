.class Lcom/com2us/game/MainActivity$34;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_FOCUS(IZ)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$handle:I

.field private final synthetic val$isFocused:Z


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;ZI)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    iput-boolean p2, p0, Lcom/com2us/game/MainActivity$34;->val$isFocused:Z

    iput p3, p0, Lcom/com2us/game/MainActivity$34;->val$handle:I

    .line 2267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 3

    .prologue
    .line 2269
    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lcom/com2us/game/MainActivity$34;->val$isFocused:Z

    if-eqz v1, :cond_1

    .line 2270
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$34;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2271
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$34;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 2272
    sget-object v1, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 2273
    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2272
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2274
    .local v0, "IMM":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$34;->val$handle:I

    aget-object v1, v1, v2

    .line 2275
    const/4 v2, 0x2

    .line 2274
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2287
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 2278
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v1

    iget v2, p0, Lcom/com2us/game/MainActivity$34;->val$handle:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2279
    sget-object v1, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 2280
    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2279
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2282
    .restart local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$27(Lcom/com2us/game/MainActivity;)Landroid/opengl/GLSurfaceView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    .line 2283
    const/4 v2, 0x0

    .line 2281
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 2284
    iget-object v1, p0, Lcom/com2us/game/MainActivity$34;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$27(Lcom/com2us/game/MainActivity;)Landroid/opengl/GLSurfaceView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->requestFocus()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2269
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method
