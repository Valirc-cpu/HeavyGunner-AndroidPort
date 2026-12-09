.class Lcom/com2us/game/MainActivity$8;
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
    iput-object p1, p0, Lcom/com2us/game/MainActivity$8;->this$0:Lcom/com2us/game/MainActivity;

    .line 1154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 1157
    iget-object v0, p0, Lcom/com2us/game/MainActivity$8;->this$0:Lcom/com2us/game/MainActivity;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lcom/com2us/game/MainActivity;->showDialog(I)V

    .line 1158
    return-void
.end method
