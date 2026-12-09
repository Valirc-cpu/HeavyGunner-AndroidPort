.class Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$2;->this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 139
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$2;->this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;

    invoke-virtual {v0}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->finish()V

    .line 140
    return-void
.end method
