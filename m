Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FA97606A327
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk5bINze
Received: by kanga.kvack.org (Postfix)
	id 091A56B05B2; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F37C66B05B3; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4DAD6B05B4; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C45136B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:30:09 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 459E7807CC
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:09 +0000 (UTC)
X-FDA: 85485972138.23.7FB1B0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id A1E1640009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wk5bINze;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905007;
	b=lTnXbqJrKGO7w4hQDrV03FKk2WJu7k7QphhRc61cANIxil+UYh/AF57yQKIlbyhjjlVu3g
	+uYioxqBT/dHCIq1o22T6b+PppHG+F0j/OE8qnvbgHcnU2fyMbI0EhUFR6tGuM3hE1mZwC
	xT143JAtumwg7JmX4Vs4lKYlfP+5Ew4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OecnIjLpjkWcHxe7KlobxBI4GMmD+2y+ni7R5B/HWA0=;
	b=eQ1y+WoL4nJoUhzXCm65Hi4g1FF+qYpHrR//9g9EuCGC/GXe+a/7Cbho1Wv30a0A/UQW1/
	wug0AM7TG7hBIAXuJtpbIAO77xPdxf/SPy+szlAfUgLI9Zgx8V7HHhMxc7muij5z+kjjWl
	Pu4PJL+kUGmVEU0bSH7TtRgT1A3Y2Js=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wk5bINze;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F19260D96;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F371F00898;
	Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=OecnIjLpjkWcHxe7KlobxBI4GMmD+2y+ni7R5B/HWA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wk5bINzej3ywfDH0xPWOY2hKn/vbqn030fn4q6m5hpHFqSYlrY9vfrfxbBLPTakBh
	 /iXb6V3TYKU9bpQ05n6LieLXv47JOP+BHpSVlkCvRhqv3dl3609wUE7WLmSvllinIh
	 sqVJAu5OxLaY9uaP7A6B4adR1yft1v/+vDsDhvsEgtVP6L/3vfsQsIYNB9fj046Hbb
	 Yhnvuvk4LOCoNGKQsXG2nOSpLn7rdffRz81UGXnuD3JSLgMyppYgnioeiBoH7HRow8
	 lukgp5svMf3FobvHkm8QWEFnLyvhlncT2F3EejC/x1+VAw5IkSIf/JmKMnvrP79IZZ
	 SDoxZ0Va6m1Hg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sat, 28 Nov 2026 14:29:55 -0800
Message-ID: <20261128222959.585723-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rqzdcpn8uczzwsxur83khhqtncfesia7
X-Rspamd-Queue-Id: A1E1640009
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795905007-279551
X-HE-Meta: U2FsdGVkX1+UZyGbzXuIhZqv8l4xZbC/jmDxFy1NZt60HHdOBzQQ6NKKVGqZtaPL9EuOA7DszRv3+T6DXvvyJb5yspOlwYipUYRRdRRP6mT8NrFTyITwAKBi4AcK4l1i7SP6+ypcHOawmMhQxVYpnTdk9F3DxMlj6tXpvjJU+ocIEoU5s/cKIfdHt+d4mZFNhzVqM7jhO02Cu+CJYIgK/nB1wPlJsUeBodU1t7K4WDbTLrwEW1zH6YZArhgztm9hZv1DBLxXu6xFRGHgJMVNAulVzBtDbJ3UqQyf3oeb7dxvwBV6LONAUEl1ePiwELPsOso9hjibYeWZZrXkklVgTfzIlZrzUJNEgcdEuWtwT1vR69dT8oLik20fENlrrKIM37e8WWH8Clo79Mg6JIYmdHeDNhz5/gLZl5tcyDzZs3jOReJ27pCXZjlxRUcU7h7h0xUpcSwgNrAvmGofF2Md/5qPHUnrQZs4V5pSDa0Sqwr6Vfe47Ahtap37ReNG3mtCw+L8cDvym1lZrh6mg2zpjmQSrggcHtrT+VnA2tR1wfdBphCRn3NfsMIie3LbBgKfxJ9mSqG2oxHzvTYiYyW4FRTodJ+nmIYGWraRU99s3VqHSHRDR8epmwbaKmyIlXuPxoRBO85WuGSlK8ltBjTsryau7O1y+X7qZHceB9cOzRISsc2nZ5SM3+j5Z8MLARpVG+BdokFoWmg4s75QiXIwchZVYZEMw3AVWg++D8mF/hFJ8QcXI/GK27ofTK0sQrLpeUmHe5wLzDmuL7UEv9tsIOGTqM0PWca5iSMPfdK/qwK31n6FifTHOYx/BqP6CVWkpY35DXl5onDhVV1Xq8fgPa8FDokj+QsxB1Rk/2Kl25sliqRLoPqtA5lbd1h8U7/Uzkf5VhmoTh+yOHVUlCLdUgH6kMq5/vcrK0dKdJU01MFc59qRg5ePLC8Wu4df+IE8ha+FbqmeIdASOT957KD
 JUbgDpFQ
 blYD4pvMv+fBjcuQqEnm0ugwpso5LATVyXFxJyU1qoEa4z7woy+ouhA0jkmebQVQDIJ9Wmo8oiYbpjP4/NWGZgTDjWmGjY2Kxcyt6nONwrQuLVLeXJwVDpTmx5app6dcvs1LUzj7I+ncW61MdAk6m2p/CMbTLBYH3mvGGoseg+qB3ag+cNOWu1LFPw27/4CVUpyoGkgXo9t9xU6HiMbuGDaRtZMMnAyP8QhYFypgMcIE9RMdh0F1BY5XFvyIQ/t6OtQD/aLjOfOzj9MqLv3OGQWaJjskXXqvrUqxfYz8jWj1PknjjeQCfsGdFoV/hl9ZHrkIw4rW1DTS6rQid2Hf8qESoYLQ0qhc3TA5KP4WUXAZr9VrAC6AGMxz6WTgkM3mUN7pJWaVGT9kk/zIZUDMLJg1OaDyHyfpgbFfIBra1btUJFbuXrkOguYTJ8jSBVtKuX1r8R2Y8S+2MFo6B3X6LwGRHirhQ1wN+hHhnAkX/XkYbO5FKwIV862LJwDygQEgiCojrKvjYhoHXUdV49l/w+FXHrNN5QEAzKs3x0GHtsfPjrefQfWuqlU+Brrw/M9L3x33Zx86BKKrU7t6WwUtfQFs8r2KiZBQGieZa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define a new struct for kdamond state file user input handling.  The
struct explains what user inputs are for what kdamond commands  Define
an array of the structs for all existing inputs.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0049aac6ab97..c76063b703a4 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2254,6 +2254,54 @@ static const char * const damon_sysfs_cmd_strs[] = {
 	"update_tuned_intervals",
 };
 
+struct damon_sysfs_cmd_name {
+	enum damon_sysfs_cmd cmd;
+	char *name;
+};
+
+static const struct damon_sysfs_cmd_name damon_sysfs_cmd_names[] = {
+	{
+		.cmd = DAMON_SYSFS_CMD_ON,
+		.name = "on",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_OFF,
+		.name = "off",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT,
+		.name = "commit",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT_SCHEMES_QUOTA_GOALS,
+		.name = "commit_schemes_quota_goals",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_STATS,
+		.name = "update_schemes_stats",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_BYTES,
+		.name = "update_schemes_tried_bytes",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_REGIONS,
+		.name = "update_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_CLEAR_SCHEMES_TRIED_REGIONS,
+		.name = "clear_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_EFFECTIVE_QUOTAS,
+		.name = "update_schemes_effective_quotas",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
+		.name = "update_tuned_intervals",
+	},
+};
+
 static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 		char *buf)
 {
-- 
2.47.3

