###### Class org.eukaryot.sonic3air.IntentReceiverActivity (org.eukaryot.sonic3air.IntentReceiverActivity)
.class public Lorg/eukaryot/sonic3air/IntentReceiverActivity;
.super Landroid/app/Activity;
.source "IntentReceiverActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IntentReceiverActivity create with intent: Type = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Data = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "oxygen"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    sget-object p1, Lorg/eukaryot/sonic3air/GameActivity;->instance:Lorg/eukaryot/sonic3air/GameActivity;

    if-nez p1, :cond_57

    .line 32
    :try_start_32
    const-string p1, "org.eukaryot.sonic3air.GameActivity"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 33
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 34
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    invoke-virtual {p0, v0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_53
    .catch Ljava/lang/ClassNotFoundException; {:try_start_32 .. :try_end_53} :catch_53

    .line 40
    :catch_53
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->finish()V

    return-void

    .line 44
    :cond_57
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->onGameActivityReady()V

    .line 46
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 47
    const-string v0, "Sonic 3 A.I.R. file handler"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 48
    const-string v0, "Passed file to Sonic 3 A.I.R.\nPress OK to switch back to the game."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 49
    new-instance v0, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;

    invoke-direct {v0, p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;-><init>(Lorg/eukaryot/sonic3air/IntentReceiverActivity;)V

    const-string v1, "Ok"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v0, 0x1

    .line 67
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 68
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public onGameActivityReady()V
    .registers 3

    .line 17
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 18
    invoke-virtual {p0}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eukaryot/sonic3air/GameActivity;->openRomUri(Landroid/net/Uri;Landroid/content/ContentResolver;)Z

    return-void
.end method

###### Class org.eukaryot.sonic3air.IntentReceiverActivity.AnonymousClass1 (org.eukaryot.sonic3air.IntentReceiverActivity$1)
.class Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;
.super Ljava/lang/Object;
.source "IntentReceiverActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eukaryot/sonic3air/IntentReceiverActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eukaryot/sonic3air/IntentReceiverActivity;


# direct methods
.method constructor <init>(Lorg/eukaryot/sonic3air/IntentReceiverActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;->this$0:Lorg/eukaryot/sonic3air/IntentReceiverActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 54
    const-string p1, "org.eukaryot.sonic3air.GameActivity"

    .line 57
    :try_start_2
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 58
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;->this$0:Lorg/eukaryot/sonic3air/IntentReceiverActivity;

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    iget-object p1, p0, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;->this$0:Lorg/eukaryot/sonic3air/IntentReceiverActivity;

    invoke-virtual {p1, p2}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_12
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_12} :catch_12

    .line 64
    :catch_12
    iget-object p1, p0, Lorg/eukaryot/sonic3air/IntentReceiverActivity$1;->this$0:Lorg/eukaryot/sonic3air/IntentReceiverActivity;

    invoke-virtual {p1}, Lorg/eukaryot/sonic3air/IntentReceiverActivity;->finish()V

    return-void
.end method
