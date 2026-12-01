Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACDEC606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxnnnX5c
Received: by kanga.kvack.org (Postfix)
	id 02D126B05D8; Tue,  1 Dec 2026 09:53:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F20936B05DA; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E119C6B05DB; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C20876B05D8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4AD98C0F2B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:14 +0000 (UTC)
X-FDA: 85495707108.14.22B202B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id A73AAC000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YxnnnX5c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796136792;
	b=vHHHsgi2Y0VBJPIjCSIX1mILHfnnZbDCzOQsqxr5gcKzZvPOpe76Ssz17vMEQswj3HmnqH
	FwYC1zSy24H6CD4KHF2OIr4o+TfSSw8tLwnslw4Pppij0X3sD+uotkyjnovLM9U1w4NWyI
	YkR0hjJhSIdnd2hWEoLLM2qBKUipDBg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796136792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	b=hxzTSg7vhKHkZJ4Z0f5tlt26VzHOYmMP6VSIXSj9AwFDoS4bBE3UWKn/+w9EIeUlxW5VbD
	eR7ZVOBUsQ8AObs3NVcnbdM/bXMjFfzjf8j8m/ZRVX+H+M31YRc1q/MAshTl/NKPZ/MlLm
	YhC+ygwSW+XNsglmwww1ZolK+BdhPOg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YxnnnX5c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 430B8625C9;
	Tue,  1 Dec 2026 14:53:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DDB1F00931;
	Tue,  1 Dec 2026 14:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136791;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxnnnX5cn2KETVYRofDBGYpGMnxAMVkM7hykpWeoTFvf5lMUuD25ZtZausndERzGx
	 6o48kyENYtFHVSq1w/EPSBq8N6dvcv0A4MtQJh63o/H+hLbQtlsRN/wcpmNj9K5HfY
	 Ehxp7CN+IlI7CUo1vW1g3Cz2LDHAcHmtq15O0I+uLTaRBS1Z9uqQwWSi9tNNZ/wRmp
	 8Rgdjh3x7vgzTV3YN6vPeQd/AilgQjgOPNw73p8bVtOIi+I/jpYgkZwiZYgSs16EnU
	 7CzvuyaVDVNoti8/rTWL8kViPI4JBqTUH+mxKbskdLUaPRrhNr1oQngpdK3sp8lqn4
	 iFn/VJ/VxA0dw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Tue,  1 Dec 2026 06:53:00 -0800
Message-ID: <20261201145302.91868-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eckjjqh7qomximuko4skh7z68i3p77xu
X-Rspamd-Queue-Id: A73AAC000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796136792-817734
X-HE-Meta: U2FsdGVkX18nce5jsAp4ccjLlMqzlKWzHssgDOFINZ1A6cqkpIXdCHM3QFY9XYlLr/Hh24xKbef8hy+w15rb3x4ZYD4zXfhMQzbDbrNDnGarg+2TNURcZ9lafzxN/ufMPnAtH0RHZFbHEqHtJkvEwGLNiPFX6aQ8NWi7KgoY164XxxNZxzgM3c+Yw0JGObt27//svut98E2Sf/GvDWq9z8i3HVtK3VeNWvFVW1TYWCDrsW0ZxsZcXTJArSPrM6wH5kdVXYFagMI6hnASSeXskP07MIQYGRYFPYaCIGrlNNmxxZQjemoZxUfISCqGo2/4Fs+VtYj5Elf/GCQz4M/wuCjlzh9i8jwnblEew7gzgHkQuk5JO5nqOBTdQulZHLnB8f4Rf6SSBR+ciUy95Ho4AR4Eh/rUWHtPEqsDorMUB2d/l1VBYj25da5sd3DbdH4EwDGi6/ic1bPIgBv1HGNcvhC5o1Hi3UzSdX3oq3by9nnL+exEnQXtEaQjaIm+CqjpJdXM78trJyVS9LrpFDzWgSZbHRhHWIpHKYz/NhIs4bVrc3MuNdD6WRs3MzIDBucYJHEAVhuD4rFao8fj6ryYGVEEA8/GGMzQ3FuRZZLrzWcynH5q/bjYMWnZw7EuPRgLFGhOunZZko5MBLiDMRc5p3rRgoMur7WfqN6pO7k7KpE9KU2dO+YwwO8XdpxJEGT66t/H0GS/8jaI6vE5Rb/zRpbRv9mQTzpFGV2C8nfU+UDGKW4BNcNG3xC+IITVRW/MveGrtqj+MUzEiqx1vtn6ZEnYQkjLCGyug+8p1UTMHFjDZKngekLOa9eiXS9YIvuiIhuqZGj2jZRP6XRNvxDfn8g2ZNg534lhCXK87tpzkT5H2kAgL76a9zDYbRNGZSXZlP1Wh5/1TbomhU178ntRMW+d0Ucr/M1W0iytkv0w44WGcc4fT7IpTMQxqYS90kBXqRctB5dDFyZqpXNcmd0
 WVzF6uJH
 adIZW0FpKqOlqpytqVaDnqAns6qNDGFXwPxdUXyxE4JA8Y1Iojju7B2zLPelQ6/vEu2xVjM/jqLqREb6v3NbXpyJhEu03leXeSh+yT7vFN+NX4kZbB/STCQ/viOlbD8qyXvNt5Lq3JCWq/IGjYLGbRMEFfSdc5NmdJ6a0ZoUZ9DmmfguP5vcoQJueh8qEBU3kBFUOaHncLy+KJNHQ2BOqoALGHu+fIiBTpIdSBdnJaXOsMusBNPKhTYuMV1GmOlaSGBSXQGaBVwC2GsnzioYmLzYrQhidmlB6XYILxgjWveqQ4dKweVbdapkziCrrSbOC7LfZzP9fYTxnB7qV+LzlSmDr1Uld23P30z+mPX8dqNMH9Xun/zOLKjip1To/69qK9vbJQ+XzXd7paWKoWII8/JT1KPO50IPuI4hwtMP+Hvu9WEZjW5PVyQ1dl2sThAcETOfcL0YxMAecj4JQr09xdMm2CzJnHYQK901+TQE0GDqEMyYNWHGcfBNvlGzhB3oYyYm8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS access pattern is the primary target region selection method.  It
uses DAMOS core filters as only secondary filters.  Hence DAMOS core
filters are applied in damos_apply_scheme() and damos_adjust_quota().

There is no real reason to keep filters as secondary class.  The
multiple places for core filters application only make it duplicated and
easy to make mistakes.  Also, users can distinguish target regions based
on probe_hits using only core filters.  In the attributes only
monitoring mode, core filters become the primary target region selection
method for this reason.

Treat DAMOS core filter as the primary method.  Handle it in a single
place, __damos_valid_target(), which is handling the DAMOS access
pattern.  Update __damos_valid_target() to receive damon_ctx, to allow
it access to core filters.

One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
will be aware of the core filters.  It is a sort of behavioral change.
But it is hard to imagine users who really depend on the old behavior.
The new behavior is rather more intuitive in my opinion.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..6345cbc60bfb 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2535,12 +2535,20 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	damon_set_attrs(c, &new_attrs);
 }
 
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
 static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+		struct damon_ctx *c, struct damon_target *t)
 {
 	unsigned long sz;
-	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
+	unsigned int nr_accesses;
+
+	if (damos_core_filter_out(c, t, r, s))
+		return false;
 
+	nr_accesses = damon_nr_accesses_mvsum(r, c);
 	sz = damon_sz_region(r);
 	return s->pattern.min_sz_region <= sz &&
 		sz <= s->pattern.max_sz_region &&
@@ -2563,9 +2571,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,8 +2904,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
@@ -2957,7 +2963,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3571,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
 			(DAMOS_MAX_SCORE + 1));
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
-			if (!__damos_valid_target(r, s, c))
-				continue;
-			if (damos_core_filter_out(c, t, r, s))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 			score = c->ops.get_scheme_score(c, r, s);
 			c->regions_score_histogram[score] +=
-- 
2.47.3

