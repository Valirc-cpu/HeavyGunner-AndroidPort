.class Lcom/com2us/hub/activity/do;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/do;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
