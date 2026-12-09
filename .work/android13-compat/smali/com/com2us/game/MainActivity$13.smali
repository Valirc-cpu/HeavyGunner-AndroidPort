.class Lcom/com2us/game/MainActivity$13;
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$13;->this$0:Lcom/com2us/game/MainActivity;

    .line 1242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 1245
    iget-object v0, p0, Lcom/com2us/game/MainActivity$13;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v0}, Lcom/com2us/game/MainActivity;->access$8(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v0

    .line 1246
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperJinterface;->callNativeDownloadProcess()V

    .line 1247
    return-void
.end method
