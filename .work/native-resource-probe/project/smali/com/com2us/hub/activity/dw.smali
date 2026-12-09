.class Lcom/com2us/hub/activity/dw;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoinAdditional;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDateSet(Landroid/widget/DatePicker;III)V
    .locals 5

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p2, p3, p4}, Ljava/util/Calendar;->set(III)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0, p2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    add-int/lit8 v1, p3, 0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0, p4}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c(Lcom/com2us/hub/activity/ActivityJoinAdditional;I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-string v1, "R.id.editText_Birth"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "%2d.%2d.%4d"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/com2us/hub/activity/dw;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->c(Lcom/com2us/hub/activity/ActivityJoinAdditional;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method
