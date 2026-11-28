Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D13A606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqGSanx9
Received: by kanga.kvack.org (Postfix)
	id 227B66B05B4; Sat, 28 Nov 2026 17:30:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15A146B05B8; Sat, 28 Nov 2026 17:30:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06B7C6B05B9; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 961BE6B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0D9FE140771
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:10 +0000 (UTC)
X-FDA: 85485972180.30.FEDF159
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7089A1C0006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kqGSanx9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905008;
	b=eX7BRu5pQRBW5SXZoNAAs7qzQj8xxmY2zlkpGUev5JYSPN5xiRHiDtmWw3OvMZgYuGUxIf
	fLmVKTsjYyOxsvoZn+EqlEElWDOsww0rhGniB+gEueiijgjXWGpMJEWvhIYIEPnbqsJyIU
	fqtrKnCEFQA4i8qCHWxTgPo+XEqQDks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+PzoQaClTRKvaoqAR+38jIYz5NmM0W9T3iYd+0Kzvrs=;
	b=y6Ljguq1B+yLOaHnov+EXaCex2gasoK6L/kxAquETUaQrFlORUeFX6Ha1jhvLg+khdYTZy
	22FCJEFMkVrn7qo4RnkTQtLdL/5yoozk03lI7oadAnf4uaMndAUNq5kHIy8Xdapo1WWYoY
	HlWdZ2belNBHkmy1o3ONwGAlcQxrcoI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kqGSanx9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6287042E87;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9351F00893;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=+PzoQaClTRKvaoqAR+38jIYz5NmM0W9T3iYd+0Kzvrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqGSanx9eBv0rir5rpBelRjCMqzTDaJeBQmtvamryj2BgK0Zjhvd8VQ2euA6JtBL5
	 JI0ddPLASp0LI6OUYFGJRm4LxpywynQh8WOB4MQrZPWmBLnDVuvUEn89YjhTuXt8MZ
	 an5YN0f7vQZnx/XoH+W+hIhbnuCYBa1RkF12BDLZx9dUgUF6c0iJ/Ngk+aVgkOtF9+
	 TzoUQNVQDJuGs35lfJ+b55ZKam331faNF/fDGKYC9ssrKHFBYWOyY7LlbPDV0hDuP5
	 RigU//YW0Pzq7jr8lyfUN5TY3myIwGbdrlwLmLlX3VgaRaWMeH66CLa4TH9LXhWafg
	 hnFYdEARYDDOA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sat, 28 Nov 2026 14:29:56 -0800
Message-ID: <20261128222959.585723-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 7089A1C0006
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6kq8agitb9ooyry9fitnm1q5zjyxwst6
X-HE-Tag: 1795905008-17735
X-HE-Meta: U2FsdGVkX19hTmgLKjNZaTdOwbd0vTILbHHhg79DakRYIXQQiVdC8FZrw3GQAlZ/5UvWdcqao6sqwKRXMNJ4cPROxiVnG0KL847eftfHUc8Ef91O5WZMT4+9Z9+TCNg4E1CJ5/5q2+z5DYfU2Z4xjcWSAGmUKhprxSAzmWpw7O7MEwdHA/rlVxEagT7H/Dgk+srp7Ml9+37kKFy7P8q6/jHpD+eIjL3Ee4PK0te6tYtnIbjsy2vBNlKTfLkDg1h1+CdDze/OkSGeucIcGmIa17CJzETmFRfjOmw5TB7AITQlbGzOfPUA4RNFd3XutfCMYJle+qVs6Lk3FwJ7+3ArSuluP2Cluu5j0gCNajiq7y7LBec3moROrQEdIYi4R3M+7Q9nMMCbjxGlr0HFUopQH4dDyUWr861X08Xdst0PCpR9X6/Km/rawnne//tOijOriHYM9m68idQXqxAUbGKQ0gN34SV6ur25PF/uHHj/QNUYXU5V8McoZx3T8GgKa04NaAzP0vJSJ9NT0M4aHISBL0GY76tuI5q3umKf3xa/mInJUR75qiQTGZCouVhfIA5TEdW1KLV+AR8C41Bn1qt7kSG5Odl9j9AawBif734Yy+3yyFGIvsf7M5m6knJJ+v54UhesyRSkfgJ30Vb/Q8JH24I+vupQ4hrDtNNEmfwzVPXoOoeoJfNcnRz5wjXdre3GHFj+donTsqc76So7k1p6TZZMHT4O+3sr2tJJXeq3NmCld0igNAAs9sFReJKV4q4HM8QbYQq5llZ275fw/ehC0tddZnU8oyy8zejICxWbnIoAjLhp3Yn/AuyQbPj/qJ3m9E/FcCSiYJC+8v85qdRLzsFXC5Lqfyi6P5wgwwdmGWf8me8E58W3Fq7Tk6Vcm0jidvVgvccvZpdxJhbMSfblwd3pza3kwoT6WAT4o+FDj1xpEi1pdLOVIMsL6873wqby6sFVujfX3tM4diZYIaN
 UsdpIImH
 qiTBaAVtcDiGGm7Iw/1bnsoJyCipU2Qv2nathuTVGMiljiux28CF+f6hj34fC0Q0qlhrvPtG1Sws+aPqGM6Qps1hf0CQdUM38QO9PpNc1/tNAjvpvdoZJy3i541lgSgldBmfpTCZCZUo91Efe6dk00uNvV0kIO2qHQL+aKiSopZuHntnDV+U9893fTAofxUp8dgJyQyixkRONaWcq4fmznvK/T1WsZf5qZee8EmmjXVPDXK4d028zfixjvWV8XrkTVPlGUOmb+LV46lk31rvIW+lcOoksEOXo9Ww2Mu7yXr37vu5ysUE+e6EelrYO3J/MwXT4pQ2ILEFqc2IVc+K6Kar9vsB7UQDvtqd95Jae3MWCkd6ZUoi5xHzyrobDbU2HAjWkC2r8Ii0Y229GQEHQu2f3zJa3LWM08k2NqYWSfpEMGYT0s39kUBdmUMWOTekadTta3TfYpgVnrlHs56szOoeMrWcwKKC1hVjWspgbQJWebpSj8tpwPPOUB1bKGeZg2fpFt+X4GCLTSo5RTQPkGCEmtPCDWazyCgAZc+OUt7w4qG2ytNr4N/JZ9L2JwP+VgP591U7lkQ1PnLZJ8EIjyC/VOwfOckc7Aika
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update kdamond state file write handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_strs.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index c76063b703a4..e0ddf4ed5dbb 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2848,14 +2848,17 @@ static ssize_t state_store(struct kobject *kobj, struct kobj_attribute *attr,
 {
 	struct damon_sysfs_kdamond *kdamond = container_of(kobj,
 			struct damon_sysfs_kdamond, kobj);
-	enum damon_sysfs_cmd cmd;
 	ssize_t ret = -EINVAL;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
-	for (cmd = 0; cmd < NR_DAMON_SYSFS_CMDS; cmd++) {
-		if (sysfs_streq(buf, damon_sysfs_cmd_strs[cmd])) {
-			ret = damon_sysfs_handle_cmd(cmd, kdamond);
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (sysfs_streq(buf, cmd_name->name)) {
+			ret = damon_sysfs_handle_cmd(cmd_name->cmd, kdamond);
 			break;
 		}
 	}
-- 
2.47.3

