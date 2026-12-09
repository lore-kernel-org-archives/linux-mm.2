Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4378F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lRqwgi0P
Received: by kanga.kvack.org (Postfix)
	id 59E1C6B05BC; Wed,  9 Dec 2026 04:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 575736B05C2; Wed,  9 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B2BD6B05CE; Wed,  9 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2832E6B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:43:10 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10DD5A7D59
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:43:09 +0000 (UTC)
X-FDA: 85523956098.13.D74A006
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8C746A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:43:04 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lRqwgi0P;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809387;
	b=QLWX0L7Y5pr46Y8UPjvSjVESrniWLReYoWLMBQhHGPR92Ln08X4m/QccWRpuE/rD/JyLI0
	nnMBYzty7olT48rljuXi5pLk/N4TM2ZdWYpqCU472E6/0mXx9yv8gKG5bqpnlHI4fPxMig
	7izl0iFOeNvdAeYNFZeC9K7Xgxs+/fQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=UEakQmvokAQK7D7tfn30ObvvruxFjlCVMk1EEUp2ZXo=;
	b=zDa09Ezl8tZO0bDlfof8o3DOVajzhaU5emXbwKtlU2bh3HLQoQeLFdOZX1IM3CCvTh7HVT
	yLigTW2s6FOwMbPQeMSv5v5ewWbAg8UCGvgirHsgOM8yzUEd4vs8/pcsKGPxTE+X7Nxqtd
	fBvclUwKEnEJk3HhUplYQGc2b/wrqFY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lRqwgi0P;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf25.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796809381; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UEakQmvokAQK7D7tfn30ObvvruxFjlCVMk1EEUp2ZXo=;
	b=lRqwgi0P4DskEE/t8OHwDlYaiGU6x2zwkHQS83K73lunDHbNW+Dqh1sRc0LDgZkVYfzGRGwmktvCjEEE0oK/siBzxvZZrSZqHH21KlhhzbNGb2WJhOXB81mrgtfptrQR2O82Mvcv7AjDr0bAg8ZhLi4QUc8yOyv0EJPdT9UjfNw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGtMf9G_1796809376;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtMf9G_1796809376 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:42:59 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: david@kernel.org,
	hughd@google.com,
	ziy@nvidia.com
Cc: liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	ljs@kernel.org,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
Date: Wed,  9 Dec 2026 17:42:41 +0800
Message-ID: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8C746A000B
X-Stat-Signature: 38et5iqgpwphhe97sbrie7y49hm73yqw
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796809384-374195
X-HE-Meta: U2FsdGVkX1+hl80tlBMvNsy9fWCuIYJcxn6o+C+yU2QT22YSURcJjSbAPVYGs7ZYJt2/bwGbcVfYUlH2bR6zzEhi+0bcEvkYNWik1F/LxvcStmZdb/R4fkwGzV+D6hQvFVY+7tSLDPQeYrkNGjEaaH85+t8Ca0G6o+Gu7v0NXAf8qvw3XNE/P09PBZfYNjwkBrMmIoMmp16sUb9ADZsU70BNCQH3xWbg2jh7ZSu4pppNnZ2ZZKWA59O2/uVyitXIEQ8z4QNwqY6ZhXU1s2kEpbM7al9JjhtGFrKQg/XCfl8Uf+Hv0Bbct3y0S7aT/CKVA4MnBLtwz9huPCr6PNPpTVx5J29IB9bqAYxpL1rMGEDqrMvSTEjxcgzenJDwRnc1vbIxrYOeqvpsxYQtDYoOPYv9z4SReIfGeXu63+ZmkmPi5NVWDUDp+BldqEODzeGVoHPQZcylXtms1+HQEXxh7m5PD+Dq6o5sgxQPpspDswG1Z7qlHzFFTxToOSIN2hkbQTTti7GTmqijjdDCP+l/ki8JGQWgtjaT09PSImMpr2yBg4EEjpAK3ESm84h9KE3BXblSHFVWzPbogbZSg9qR8dClqGRiy1yIBDzSFlrxsapSSTQZPHgExPRsP1m8aqVYPib10gHDb600AsKlyXOGVjwJe5ZMzZhAI8CvSrV82rCc5YsDqvh8gWsFLBfYtii6VNFfGTXiMMEV1FGLyOIooFgVIyo8KUL8EP1l8MlfB6wo42Sd9OEAWvMxCljTnte3NVt3wiGtsaMF7EJO6aA4RYEI0xAI0vT4hZJSyCKF2ID/s3aU4IAtbFTZHFLyKWHYseKTBTM/62nJu5IuuKb1BtC1wDTPwbwRq7UC39emHy2vgnQ9B6NLZgKQHstLLCBLTF6S39SQ9UjETrOvH2NuhSHOiwvPZcCl6yf/vzKZBRobNNoHto8WBXY5xPR5IwDAXEsbKXZF5wPGroip0u+
 6tsUs+84
 AWdAiJHrzQdSAEPqVkmwnu/WUfS72Z+ojhCXTU+woA/3MT7n/DjujyNis/ZtXlOnKC/uclZ9yLL/9366MI3f5G/wCMnI1cWlhu2mtClLhxjXj1CJGtCScc8Z6w98Emv10lc3Tl2m43AJz1fC5ylx0On+f8qG9ny4xa/Y9Lp/hQBYALdGUdhrvTnUq6Z0LiT6SIM9Gu8O3BlJgQaMXWq1SSffIZLepJqc1Jg96UnaSvgGHom5YJVcjFFuNw3PgIBalbOkObMa2LNZQ5NOhjoERIbPq5ByY2lKavNUcrXx3OaL1bmDa2/qngF9q+qxBFXqA8EVgEZKjOJkNLuQDaqbGyQl6RxTWHIQfaXKFJSiiKQ6x28nT5u5wMC9nPT8G8MMp0/h9R2GE+5DnrySFo/kXZMaVw5lAzByIr8Aq7FcIJYmUatE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
options are testing-only configurations and shouldn't be exposed via the
shmem kernel command line. Instead, they can only be configured through
the top-level 'shmem_enabled' interface now.

So drop these debug options from the shmem kernel command line and update
the documentation to make this clear.

[1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
Note that this patch was split from a previous patchset [1], and renames
the parameter per Barry's suggestion.

[1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
---
 Documentation/admin-guide/mm/transhuge.rst |  4 ++--
 mm/shmem.c                                 | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..0a8265d1cb55 100644
--- a/Documentation/admin-guide/mm/transhuge.rst
+++ b/Documentation/admin-guide/mm/transhuge.rst
@@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
 Similarly to ``transparent_hugepage``, you can control the hugepage
 allocation policy for the internal shmem mount by using the kernel parameter
 ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
-seven valid policies for shmem (``always``, ``within_size``, ``advise``,
-``never``, ``deny``, and ``force``).
+four valid policies for shmem (``always``, ``within_size``, ``advise``,
+``never``).
 
 Similarly to ``transparent_hugepage_shmem``, you can control the default
 hugepage allocation policy for the tmpfs mount by using the kernel parameter
diff --git a/mm/shmem.c b/mm/shmem.c
index b40ab9dd3671..a233b18ab38d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
 	}
 }
 
-static int shmem_parse_huge(const char *str)
+static int shmem_parse_huge(const char *str, bool allow_deny_force)
 {
 	int huge;
 
@@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
 		huge = SHMEM_HUGE_WITHIN_SIZE;
 	else if (!strcmp(str, "advise"))
 		huge = SHMEM_HUGE_ADVISE;
-	else if (!strcmp(str, "deny"))
+	else if (!strcmp(str, "deny") && allow_deny_force)
 		huge = SHMEM_HUGE_DENY;
-	else if (!strcmp(str, "force"))
+	else if (!strcmp(str, "force") && allow_deny_force)
 		huge = SHMEM_HUGE_FORCE;
 	else
 		return -EINVAL;
@@ -5920,7 +5920,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
 	if (count && tmp[count - 1] == '\n')
 		tmp[count - 1] = '\0';
 
-	huge = shmem_parse_huge(tmp);
+	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
 	if (huge == -EINVAL)
 		return huge;
 
@@ -6047,7 +6047,7 @@ static int __init setup_transparent_hugepage_shmem(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge == -EINVAL) {
 		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
 		return huge;
@@ -6062,7 +6062,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 {
 	int huge;
 
-	huge = shmem_parse_huge(str);
+	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
 	if (huge < 0) {
 		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
 		return huge;
-- 
2.47.3


