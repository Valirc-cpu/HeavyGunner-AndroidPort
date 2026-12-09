.class public Lcom/com2us/hub/activity/ActivityAccountEditBirthday;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;
    }
.end annotation


# instance fields
.field private a:I

.field a:Landroid/widget/TextView;

.field a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

.field private b:I

.field private c:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    const/16 v0, 0x7b2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:I

    iput v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->b:I

    iput v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->c:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:I

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->b:I

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->b:I

    return-void
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->c:I

    return v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->c:I

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnSave(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask$Status;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;Landroid/view/View;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday$AsyncTaskForAccountEdit;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public clickEditBirthday(Landroid/view/View;)V
    .locals 6

    new-instance v2, Lcom/com2us/hub/activity/b;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/b;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditBirthday;)V

    new-instance v0, Landroid/app/DatePickerDialog;

    iget v3, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:I

    iget v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->b:I

    add-int/lit8 v4, v1, -0x1

    iget v5, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->c:I

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    invoke-virtual {v0}, Landroid/app/DatePickerDialog;->show()V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/TabController;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_account_edit_birthday"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->setContentView(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.editText_Birthday"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Landroid/widget/TextView;

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->birthday:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:I

    const/4 v1, 0x5

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->b:I

    const/16 v1, 0x8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->c:I

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->a:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBirthday;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method
