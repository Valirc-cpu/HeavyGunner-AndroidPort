.class Lcom/com2us/hub/activity/dc;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dc;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void
.end method
