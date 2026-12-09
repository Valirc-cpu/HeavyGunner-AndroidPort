.class public Lcom/com2us/hub/activity/ActivityJoinAdditional;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/os/Handler;

.field a:Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;

.field private a:Lcom/com2us/hub/activity/CountryFlagAdapter;

.field private a:Lcom/com2us/hub/api/resource/User;

.field private a:Ljava/lang/String;

.field private a:[Ljava/lang/String;

.field private b:I

.field private b:Ljava/lang/String;

.field private c:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;

    const/16 v0, 0x7b2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    iput v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    iput v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/activity/CountryFlagAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/api/resource/User;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/api/resource/User;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    return-object v0
.end method

.method private a()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "user"

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->finish()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    return-void
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    return v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public chooseBirth(Landroid/view/View;)V
    .locals 6

    new-instance v2, Lcom/com2us/hub/activity/dw;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/dw;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    new-instance v0, Landroid/app/DatePickerDialog;

    iget v3, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    iget v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    add-int/lit8 v4, v1, -0x1

    iget v5, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    invoke-virtual {v0}, Landroid/app/DatePickerDialog;->show()V

    return-void
.end method

.method public chooseRegion(Landroid/view/View;)V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setEnabled(Z)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Country"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    new-instance v2, Lcom/com2us/hub/activity/du;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/du;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    new-instance v2, Lcom/com2us/hub/activity/dv;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/dv;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Landroid/os/Handler;

    invoke-static {v1, v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setDismissMessage(Landroid/os/Message;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getIndexByCountryname(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public clickBtnCancel(Landroid/view/View;)V
    .locals 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "R.string.HUB_JOIN_ADDITIONAL_MODAL_WARNING_SUBJECT"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "R.string.HUB_JOIN_ADDITIONAL_MODAL_WARNING_CONTENTS"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "R.string.HUB_JOIN_ADDITIONAL_MODAL_WARNING_NO"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/dx;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/dx;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "R.string.HUB_JOIN_ADDITIONAL_MODAL_WARNING_YES"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/dy;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/dy;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public clickBtnSave(Landroid/view/View;)V
    .locals 7

    const-string v0, "R.id.radioBtnGroup_gender"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    const-string v1, "U"

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v2, "M"

    :cond_0
    :goto_0
    const-string v0, "R.id.editText_phonenumber"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    const-string v0, "%4d-%02d-%02d"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v6, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    const/4 v4, 0x1

    iget v6, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    const/4 v4, 0x2

    iget v6, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->doJoinWithAdditionalInfo(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    return-void

    :cond_1
    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v2, "F"

    goto :goto_0

    :cond_2
    const-string v2, "U"

    goto :goto_0
.end method

.method public doJoinWithAdditionalInfo(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;Landroid/view/View;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v3

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v4

    aput-object v1, v0, v4

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v5

    aput-object v1, v0, v5

    const/4 v1, 0x4

    aput-object p2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/4 v0, 0x0

    return-object v0
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->clickBtnCancel(Landroid/view/View;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    const/4 v8, 0x0

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_join_additional"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->setContentView(I)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "joinInfo"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    new-instance v0, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/User;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v8

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v1, v1, v6

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\ud310\ub2e8\uac12 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v2, v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    aget-object v0, v0, v7

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "mj"

    const-string v1, "\uc704\uc5d0\uac83\uc73c\ub85c \uc124\uc815"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x7b2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    iput v5, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    iput v5, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    :goto_0
    :try_start_0
    invoke-static {p0}, Lcom/com2us/hub/util/Util;->getDeviceCountryCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryNameWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    const-string v0, "R.id.imageView_nationImage"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "R.id.editText_Region"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.editText_phonenumber"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryCallingCodeWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.editText_Birth"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "%2d.%2d.%4d"

    new-array v2, v7, [Ljava/lang/Object;

    iget v3, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    iget v3, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    iget v3, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/com2us/hub/activity/CountryFlagAdapter;

    const-string v1, "R.layout.hub_item_country_flag"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getArrayCountryname_SortedByCountryname()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/CountryFlagAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Lcom/com2us/hub/activity/CountryFlagAdapter;

    new-instance v0, Lcom/com2us/hub/activity/dt;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/dt;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:Landroid/os/Handler;

    return-void

    :cond_0
    const-string v0, "mj"

    const-string v1, "\uc544\ub798\uac83\uc73c\ub85c \uc124\uc815"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x5265c00

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v1

    iput v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:I

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b:I

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c:I

    goto/16 :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_1
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 5

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a:[Ljava/lang/String;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/com2us/hub/activity/dz;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/com2us/hub/activity/dz;-><init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method
