.class public Lcom/dsh/qiang/CmdReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CmdReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 11
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 12
    if-nez p2, :cond_0

    return-void

    .line 13
    :cond_0
    const-string v0, "com.dsh.qiang.DUMP"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 14
    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz p1, :cond_3

    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    invoke-virtual {p1}, Lcom/dsh/qiang/GrabService;->dumpToFile()V

    goto :goto_0

    .line 15
    :cond_1
    const-string v0, "com.dsh.qiang.ON"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "on"

    const-string v2, "qiang"

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 16
    sput v3, Lcom/dsh/qiang/GrabService;->count:I

    .line 17
    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 18
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 p2, 0x1

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 19
    :cond_2
    const-string v0, "com.dsh.qiang.OFF"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 20
    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 21
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 23
    :cond_3
    :goto_0
    return-void
.end method
