Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2DDE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XBXT1kbz
Received: by kanga.kvack.org (Postfix)
	id 3C4226B05FE; Wed,  9 Dec 2026 20:37:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34D286B05FF; Wed,  9 Dec 2026 20:37:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 262A76B0600; Wed,  9 Dec 2026 20:37:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EFDCE6B05FE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:37:02 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 80FD2A03AF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:37:02 +0000 (UTC)
X-FDA: 85526359884.30.22F00A0
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6D7D04000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:37:00 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=XBXT1kbz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf27.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866621;
	b=TeQdyKlnQ3F+CfE75PGP5B3aHjvw7ew9tIK6kCaPhB272ghlAJX28LGO/Ar0zGawRpsel7
	Cgkxsuuj5IYWKcOK4UNuMPCRB5qemvsYYiuK/EnVonSbqwzFgjx/ny+3mY4c8P9ztOb0Sq
	VVl0xgsz/YH5iYM03kj5F5qbHNjL7mA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n+Fq5fRCFa0gJ6f0LOhYNfmVViDDJSrbcjal+J+dfJE=;
	b=nEvRluVWvfdjWJ9fZmjWNPK0lcY7XqoI4B5YS+umkYCita0ET42PopbfCQGOBZa2Tmb9m1
	2oFdfKVLphSeaM/GhjQwb4PGzKrWJPoCRt6gHX4SE4RWBCXOTYFiWw4xR8+J4NAcnBFFAM
	lAaGG3JmLLbrLt+oDZJCgdQyPb4mERM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=XBXT1kbz;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf27.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866618; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=n+Fq5fRCFa0gJ6f0LOhYNfmVViDDJSrbcjal+J+dfJE=;
	b=XBXT1kbzSZ7J72xfuknJzp8sYguvPE2ZtUUEkRHmjRkfLSxPomqCRRyL0TKbEdXAVJFtHelBhNeOSQtKOBymLB902I2g0WIGjsvIQO+mhAE4LKH/2Y1WUBIG7wPnmKVT7ljOiR69PD1oaENcgVCHQgLnDyzl3bTREB3tidyBzhE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxuqa_1796866615;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxuqa_1796866615 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:57 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Thu, 10 Dec 2026 09:36:37 +0800
Message-ID: <cd088ce7ce71bd97cda5b81aea6d3a730b127220.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: sxr34pyp678dnbhdb3etd1hjq9ph71a3
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6D7D04000F
X-HE-Tag: 1796866620-271998
X-HE-Meta: U2FsdGVkX1/Pza1EWRP3oVS48wqMRS33kOO6Ry35JcR4XUsCs4v4BGnMOsilF3Y4DL8eOckQgh7nABPJpH4toDqDd7oB/Hfu+hzDTogsVROJVcA7s7x1mnXyYwt+6zaWNWqaqK058r3vV+1krgQT6zvNCfNV+ohe25R8X1HTn2e8vDAY7+OB3MHhVRqKtrj21GOChd0/jVaQgFkN+jGKZCBCAMpvOOVkvsYM5/GFdoIz91Edoof0CyFxuTXVGxR5mPcSS/5Fv+O1ywK5n6AsjO47azG7b101wNFJdJudXfMXL4zbdKHkPuJZvnZ00Xxj3VNugFttLpWjpYQPv8asL2yqDPXR2fQMDs+V5MpLaUdWper8ZC+qBLQxACoGw+XG53hOaSP7ht3YwofizDa0ryLJ+CFgUieC4Fbri6HeeLVOw2P2Ul5ikR4WE5Pmp4u8hjF+0UYPcD6Ktz9k3CnV9PHIAtKNNT9nvEoIeqXt3Hw8Cj4+Ckh6rJEt/a6jqLp/LrSGfLcsi0U0GeQS0V+Lx1V1N2bWe/lMYr+IY5Woq8uAyMD9N4lyOyWsIZvapTDOPuL3VNPGaOgE5YEYBbtMukNwnWIc3WBLBySDZ3LD5Ocd3uvCEWkl3ObOplgJ4yMuQQ0kdYngnca2Ldl5gHQ/Or23JJcooXnSXa/PMOqlhS6lhCXrg9Y1b0Jj8D/OCCNldU4iMb3/pOIS2QTLAlkHtGxKQS+sj0MYN0PfaVqc8k5x0E0zTcdLshr2AGvkQKsFPBHiqYb8F8Qle4rkOa9uAPmVIY2teARt1QdEClU+zyweuqLfNriYCT++k8B0HIV8yBO2sQn36VCQEHJNhPoGPcGbQZPJElSfvQK8Ayz+Gktd8ymZU+tEX66ItZVhnXBeGcxljDUDJErm7HxpPOJST1ORnblgH6PFydh+lz2G9ISxtIGp9ZGtONwfBXUGS8gXBJZiYkl81CkgS05Q+Gs
 iy1v2zLN
 re+Xx7qgWgv/HtSb/2mRANhqudlBVuANqDq7jhCOx/lQ242YcO54XDb059o6qAq/LQ4F8yuS1LLS4YPgTmm3QczB/LxZ+7wk5nd9jwIYG/1rabQ+HpoN66+pN8CM+q7gVqWiureYpRrtI4kXXz1HMBz1sH/Blyqa6yct8+fB9sYXJrxPJD39cG89VtXAbpmIfptZupNRlTJX/5/k2xxNwrE5CAtdiEpsZRtXGiTA2k9K+b9+SXfVBb+my2azAAVnJsmZOputsXDnAQAnRPO9+uG1oGvQQ0YrliiRzUoMjgJVC+oCwz8fMvr8T1cdzk5ZQoVL1LhpE+iir/mLbtzIwAv7gI1uUT6BEXt9MictILDxilL/kKpC3dbm+rTLEMpktyDxOmHinaLeLe7Gj3zXExPSga9AyUvqcbv3mrxxeWGhW1mLe0HnYhWZHX2a+6mc4vpISo70mcCNtm2mCJIoGjDPahLBqQJrFBlNPz6z/uy4hO3A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bare casefold mount option leaves param->string NULL. Computing
param->string + 5 is undefined even though latest_version skips parsing
and the resulting pointer is never dereferenced.

Compute version_str only for explicit versions, after validating the
utf8- prefix. This also avoids forming an out-of-bounds pointer for short
invalid strings. Keep the default version and error handling unchanged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ed476476-bdd1-4542-9007-787ae8acfd65
Fixes: 58e55efd6c72 ("tmpfs: Add casefold lookup support")
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index e469ead6f860..61e95d32b769 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4925,16 +4925,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
 	struct shmem_options *ctx = fc->fs_private;
 	int version = UTF8_LATEST;
 	struct unicode_map *encoding;
-	char *version_str = param->string + 5;
 
 	if (ctx->encoding)
 		return invalfc(fc, "casefold parameter cannot be specified twice\n");
 
 	if (!latest_version) {
+		char *version_str;
+
 		if (strncmp(param->string, "utf8-", 5))
 			return invalfc(fc, "Only UTF-8 encodings are supported "
 				       "in the format: utf8-<version number>");
 
+		version_str = param->string + 5;
 		version = utf8_parse_version(version_str);
 		if (version < 0)
 			return invalfc(fc, "Invalid UTF-8 version: %s", version_str);
-- 
2.47.3


