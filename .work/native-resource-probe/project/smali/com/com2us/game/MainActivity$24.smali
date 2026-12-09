.class Lcom/com2us/game/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicDestroyTextInput(I)I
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    .line 1948
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 5

    .prologue
    .line 1950
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$15(Lcom/com2us/game/MainActivity;)[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 1951
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$19(Lcom/com2us/game/MainActivity;)[[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 1952
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v2, v2, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1953
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v2, v2, v3

    .line 1954
    iget-object v3, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$26(Lcom/com2us/game/MainActivity;)[Landroid/text/TextWatcher;

    move-result-object v3

    iget v4, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1955
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v2, v2, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1956
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$26(Lcom/com2us/game/MainActivity;)[Landroid/text/TextWatcher;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 1957
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v2, v2, v3

    iget-object v3, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v3

    iget v4, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1958
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    const v3, 0x7f0b00c7

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 1959
    .local v1, "layout":Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1960
    sget-object v2, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 1961
    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1960
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1962
    .local v0, "IMM":Landroid/view/inputmethod/InputMethodManager;
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$27(Lcom/com2us/game/MainActivity;)Landroid/opengl/GLSurfaceView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    .line 1963
    const/4 v3, 0x0

    .line 1962
    invoke-virtual {v0, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1964
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$27(Lcom/com2us/game/MainActivity;)Landroid/opengl/GLSurfaceView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->requestFocus()Z

    .line 1965
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 1966
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput-object v4, v2, v3

    .line 1967
    iget-object v2, p0, Lcom/com2us/game/MainActivity$24;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$12(Lcom/com2us/game/MainActivity;)[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$24;->val$handle:I

    const/4 v4, 0x0

    aput v4, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1968
    monitor-exit p0

    return-void

    .line 1950
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    .end local v1    # "layout":Landroid/widget/FrameLayout;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method
