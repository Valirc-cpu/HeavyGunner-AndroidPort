.class Lcom/com2us/game/MainActivity$6;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$edit:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$6;->this$0:Lcom/com2us/game/MainActivity;

    iput-object p2, p0, Lcom/com2us/game/MainActivity$6;->val$edit:Landroid/widget/EditText;

    .line 812
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 815
    const-wide/16 v2, 0x1f4

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 819
    :goto_0
    sget-object v2, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 820
    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 819
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 821
    .local v0, "IMM":Landroid/view/inputmethod/InputMethodManager;
    iget-object v2, p0, Lcom/com2us/game/MainActivity$6;->val$edit:Landroid/widget/EditText;

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 822
    return-void

    .line 816
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :catch_0
    move-exception v1

    .line 817
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
