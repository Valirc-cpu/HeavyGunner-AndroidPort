.class Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;
.super Ljava/lang/Object;
.source "AgreementUIActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

.field private final synthetic val$confirmText:Ljava/lang/String;

.field private final synthetic val$title:Ljava/lang/String;

.field private final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    iput-object p2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$url:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$confirmText:Ljava/lang/String;

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "paramView"    # Landroid/view/View;

    .prologue
    .line 474
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$title:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;->val$confirmText:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$4(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    return-void
.end method
