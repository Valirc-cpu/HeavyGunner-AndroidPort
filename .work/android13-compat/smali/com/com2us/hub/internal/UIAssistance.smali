.class public Lcom/com2us/hub/internal/UIAssistance;
.super Ljava/lang/Object;


# static fields
.field private static a:Landroid/app/Dialog;

.field private static a:Landroid/app/ProgressDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    sput-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static closeDialog()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public static dismissProgressDialog()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static openDialog(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x1

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/Dialog;

    const-string v1, "R.style.HubLoading"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    sput-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    new-instance v1, Lcom/com2us/hub/internal/c;

    invoke-direct {v1}, Lcom/com2us/hub/internal/c;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    const-string v1, "R.layout.hub_native_loader"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    const-string v1, "R.id.hub_progress"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.drawable.hub_native_loader_progress"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 1

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    new-instance v0, Lcom/com2us/hub/internal/b;

    invoke-direct {v0}, Lcom/com2us/hub/internal/b;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/ProgressDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    sput-object p0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    sget-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/internal/UIAssistance;->a:Landroid/app/ProgressDialog;

    goto :goto_0
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x0

    new-instance v0, Landroid/widget/Toast;

    invoke-direct {v0, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/Toast;->setGravity(III)V

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
