.class Lcom/com2us/game/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$9;->this$0:Lcom/com2us/game/MainActivity;

    .line 1169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 1172
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 1173
    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1174
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetActiveWifi()C

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1175
    iget-object v0, p0, Lcom/com2us/game/MainActivity$9;->this$0:Lcom/com2us/game/MainActivity;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Lcom/com2us/game/MainActivity;->showDialog(I)V

    .line 1181
    :goto_0
    return-void

    .line 1177
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity$9;->this$0:Lcom/com2us/game/MainActivity;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/com2us/game/MainActivity;->showDialog(I)V

    goto :goto_0

    .line 1179
    :cond_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity$9;->this$0:Lcom/com2us/game/MainActivity;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/com2us/game/MainActivity;->showDialog(I)V

    goto :goto_0
.end method
