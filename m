Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EB51606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW08CxhQ
Received: by kanga.kvack.org (Postfix)
	id 019E76B05C1; Sun, 29 Nov 2026 14:02:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F33F66B05C2; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFADC6B05C4; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AEFE26B05C2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 55B811C4285
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:05 +0000 (UTC)
X-FDA: 85489076610.30.FF96C61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id B46A118001B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VW08CxhQ;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978923;
	b=ktIwKCJ9z/OzSzHpgu+p9Er70czKVAvxG+GPFjtxxYLmsynlNqELHEExhG4J6ELFQOdK21
	Rwh1oh9OtudQtE6gqcRmp1LznnP7ysPXfceXelw3aeL2XgHEgzFFETsF9tD4paMzGVIWDX
	Czzi1vKvB+t8HvRJcfcAwf+qK/+CH58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MVqGE/Tsr4KDf7mJxXv6p28d+Or2CzyglhUOvnH8Ziw=;
	b=YKT8QMSd8wfXt8kpQOqULiuIzm4ebT8pvYfCd3bsIkgrFpKj/6bbiIJTvygsiUL8WR9nIY
	hjp3ptiNNJ5yyg96NWujkWOuClkvjurHOt1gx2lq8QqjgkdqWTM8VV6dliotLnHu991Aj8
	I6Cg5iwxrXjyf49NMPF1J6Co+6+Y5vs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VW08CxhQ;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51738605CD;
	Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A731F00899;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978923;
	bh=MVqGE/Tsr4KDf7mJxXv6p28d+Or2CzyglhUOvnH8Ziw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VW08CxhQJyzQzXjaOxZmDujHKBFOBXEi7GkKqaZ/JXICL1RTh4IOz07lBqfCq4gZ4
	 jTfWt1jOQKPHwG4jVUPm+EUkvQCISRsvGDRUV/hrgE5R/QpXXEbC7AK5sSf7SF1Vzp
	 vFzdb8FgISJRDYiQy4ymi8UE6MLUZ0507075nyhfLuqb4CDHf3sMwjNa2uktUmZy06
	 4C+yco+z8bn4+F/e9VxXDceQyZeHBfCF7EqqCmF3ynQUlaocZxjqwSqM2G+tQjztQf
	 5I8fgHad7XL7ga2iXc6I5dIamR3u4FegtJe5Iv3ms1jNh/90dQSV6WSu/w5o/4YOMR
	 5jX5l39W30yew==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sun, 29 Nov 2026 11:01:50 -0800
Message-ID: <20261129190152.89889-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B46A118001B
X-Stat-Signature: 4kkz7d7cyyoyi9tssnwe5dnrfwzh9hjc
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795978923-326776
X-HE-Meta: U2FsdGVkX1/ZcPzjRg7IZ1P3c0pM1p4naK2obtsx2weZDNYWiVa7C6x2b4IhxqtON46H+2ykGDyDsNACyz/RJIW4v29vAG0xBVIBMsGebBEuQ/G3CZkptmYePcqt6QsysW0O4cSdX/UXqXool6E7k3H0T5BxW5WNtnWYK+O46jx8DZQ8wU8TR0my5K8/vvWxncp7BTr+KTow9IUYt2C2d7HdEH8cFHUjzFT0dp0+IUb9fLQ5HhBLLAUsZBPAv7C5/TFGRtty5dQSE1Tl9tMbL0h7ycfvzU7OXMsuZXkSZtAheEWnwJunbWnnyOqBeuWFY2Fbkt61MHNuzMjySPP+Ujoa5CmkkJkN2zJAUEyRmje2xHYz86b+W0Co5ytMUjpeDMxfd7T+bEygP3tnfY4vV/ljGNSffvhH0x+nkOQVOT7/OZs6dxj2ROV/bB+CHJjdQYdwh0eKg92xXDZq7B2cWdXYrUxbUl88NFhQLHnuzjqqeT/NnNupIm4W6UHpeEV+Ekm2wX3K6jVYCYXxyxZVj4+Ia4vAvNiS495tij1QTVrwtnohobpzcljgvobvXbPld1awkPA+SNyCg9gbycJAHA2Awouc5twTF6ky60oLATKFqK+CWciznfcSUy76xpGqz/rxkPR8RiqZHcf5lFjDguEwQuKWVyW4h/uXFgwFmu0jXV9xGfEslUhErn6MJDGnj2kwwvulv6nTcEkKwCY3j4bzKDZ+bvOoiz9bFXMDB2di2YNa6KgVS1HidDl9hZeMQuts594xxDI8MfNgdABDJksi1ewCCyMU2gTQeGt6jWXyFm++aZfb2mtVx87FdKMpMDIp31bXQDiZPGl3XSpKwEluwprtszh1sC9xZulvAkv0S353hhjv9WtQjXcETHiJ7iFJ3ZKtkqtrWBdEXYdkf8QwCmTMXWTB55D03jqgNTSQ5u8qtQdk33QjU1ysScgWbzyIXIqPOhI/9P5m6iK
 Eis0Mw9M
 b9xULmEDB303y72Kdn2WEd+75ezmLjQgdymnKIgTxnBFrbwlPw7qhc2x11Y/KeUst6k4cI7wfgCxgxiUOCI2Ic4EIq5CxTUE+Px5PDYNwfAHxBTgBfX/pOukQSlAtPBA2BesALhJ0aFN6N2kEzZFEneeAuT73RiRXToK7YoY67sOCwUxCbPPsq+EhZON49XZyGpfQCz8s0/UR1W8hE8Lur0B2EJf0evoleDmsQsSpKEWp9pSTobS+UlX57bvmF8RNIEaJzHp4mSVKGuq6PpDng5xaDp2o9dK3NiNEZi4G6P64Hg7sYKJ4KC/TgjN4BnXN7EHRsq3vsJma7anseG5A2UczDXfQiNpKXkIHJOFVHU/YBL+8l2ARM/ma31n1/zrFJ0ClP3ErC+BMiokAR7xgiQNiqjHGHR1RzVGhXZubURnI3D1BRLMM91lMcu699KpAmmWec87kKrwFzCj97WGAl5Bl0ed2zy3gD7r7HTSl4E3FZX8UbvX//U3pLrqR0t/xWDTWGcSKAmNRWobiuCUF6tg9hNxZ7rfxVr6KYjxFwKG5Mnn2uzPfEKh+qImwlxwTDtvC8YiOxU2wLWEcjQOfHFmZsYzcB/w9roSb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update kdamond state file read handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index e0ddf4ed5dbb..5a91a1c3e438 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2309,6 +2309,8 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 			struct damon_sysfs_kdamond, kobj);
 	struct damon_ctx *ctx;
 	bool running = false;
+	enum damon_sysfs_cmd cmd;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
@@ -2319,9 +2321,15 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 
 	mutex_unlock(&damon_sysfs_lock);
 
-	return sysfs_emit(buf, "%s\n", running ?
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_ON] :
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_OFF]);
+	cmd = running ? DAMON_SYSFS_CMD_ON : DAMON_SYSFS_CMD_OFF;
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (cmd_name->cmd == cmd)
+			return sysfs_emit(buf, "%s\n", cmd_name->name);
+	}
+	return -EINVAL;
 }
 
 static int damon_sysfs_set_attrs(struct damon_ctx *ctx,
-- 
2.47.3

