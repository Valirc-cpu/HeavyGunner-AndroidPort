.class Lcom/com2us/hub/activity/dl;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/dk;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dk;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dl;->a:Lcom/com2us/hub/activity/dk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dl;->a:Lcom/com2us/hub/activity/dk;

    invoke-static {v0}, Lcom/com2us/hub/activity/dk;->a(Lcom/com2us/hub/activity/dk;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    return-void
.end method
