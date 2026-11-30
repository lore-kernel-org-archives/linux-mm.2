Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12830606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mygDiwdL
Received: by kanga.kvack.org (Postfix)
	id CF37D6B05B3; Mon, 30 Nov 2026 10:22:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCB3D6B05B4; Mon, 30 Nov 2026 10:22:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE0BC6B05B5; Mon, 30 Nov 2026 10:22:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8CFB56B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:22:53 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1B6D940B01
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:53 +0000 (UTC)
X-FDA: 85492153026.15.58B5D1D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7244140011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mygDiwdL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052171;
	b=2cxe5FYvK6G2Vyl05UppxB+eAshmMKgCNjwPn5FBgbxCKukgMbllb7jXG8arKqv2ujt3km
	QYjpPkQXuU5QQKI19vvL8oG6ofj77Fb+S8yJBuNCmmgSSkNWTpjjXq0ZOYR8JlX7HlepRA
	67SUemIx+jDASB4feDNhOKqLF5KQ4yE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	b=VjQid4Kcfm7U6QGco4BesUZIs9eoH1J978KKT8VMv4oTzEX95htoEUlFBzn9qsSS3EpIg0
	DxjKV4BbTnJ1nZJ8JD/Jik+mAce5EBl5bX3cDmeKF0i5vsZ5Ki8d7tQ81Swi5sLq//IeXN
	BmfeiPcYThDJIBR5YKoI6BCHb1copPs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mygDiwdL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1544A60D67;
	Mon, 30 Nov 2026 15:22:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991A91F0089C;
	Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052170;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mygDiwdLVjoyk1+a76g7P5mG7FaKg33Ak6eHbt2CBxL30QK4PaJxUnwTExgSTiG5+
	 xkIjepg+vEu1Fkrhnln8iU2rhV/1+o+aSLk9jvH+L9oqRPk6ikyftFdmLGN9PCKn5Y
	 QUFMAlBmrJl20Qqa5l+kYoYdPG3wk/AyVUlTSVOB1v7RNZ8Zyzf8PU7+qNJRp0iRGA
	 h0nwWAqi+lsMX0QjnoYDHXn5XxBcUl6z1Jperl88WVy4r+WY4E6kZyVb6j5QBUs0AI
	 opC+M+/DtFd85etcv/ELtx1LnkJggD7pKB+xKNXrBlx5e9Tc1Yn4QCtmzSzUbZRwNc
	 T8Dipe5HtXnMA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Mon, 30 Nov 2026 07:22:40 -0800
Message-ID: <20261130152242.90137-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130152242.90137-1-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7244140011
X-Stat-Signature: 3jguh11qz9rhxd6z74446f4ohxqforz8
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796052171-195576
X-HE-Meta: U2FsdGVkX19UEDAv7dtUBW7BeFrfxd4zSa6FPhP2ixBITXzYBoMcYHJfGqgH4KB7zug/nl7BvNgQu6qr7gAYdJdrolf4+l3fLAk5n5aXVfd/RX5sRVEZcCl23quI69Wdto3jjZVLwvxdE5UuzvGhfVy/bdqdQ16VGlMEIg1nHzx2a0H+dC5+ETcOwTLXc38lMxF9ZNhqKKOWEPZeRI9ORfOgc2+o5wHMf3DZKZOFOKSkRu7Zn9s8QaHOpXmmnJgO4Q7b3RRHRq4pLDbzOZrZ/xykxPgPvlVzFk5tFyr84dthuBFDfdJxAWz8LoeN9Q2UYeNMu3br0FQP+XRLzUVeD99TUV/pPaxbbckOymrcuxQxge3Z9LZYaX+Jh/dSvLJvZf1io7VSeKESn2usLr/4bPFAGhiNJiE123bH3lv0rQ+Bjxk/zHX23odUkhE7woCKSdnQX0SLxeh0LACcM8cX09+Vk64dR113SiWx2O+Kd0obGagnKD3QvihRzRWC3WdekACfDPF/xw3vgeESV6gycb1Y/QmCWjT+tygPCAsqEHQwngAAvs4XKyhs9c1CMVkkmt1uoFTFv+MO5m1HrN4oiWSvReF5B0X2wUxvn2Fv6kbXIQqYhAhKcEaOWJ8KjS9c2ESr/w8o7StUoPc4550py0tOgc9D0x1WqLOYnInuTDLEHlAPuZiPR/HEB18fwRr5MxFaX2NBDG1YsFh8WW2xKeAxd/VBrr+/azT9IhgkIm7u4lVXPuOr36shb3ywZUe4G9gjYsge6gKrv8DqHGBa3tMtqoowQET7wOhjYoLzq6DZ2QV4P9U6uE+KSelpJs99hADY/juq5vFWb1EuqMJUZXMxHDwZTINx49OEd2IXlM0aC6pkN6LyQEX0FtA7wBEF5QapjX6TJ5KIXrC+oQ1/JaNO3f1onlPZOQyaBKn+cMsz+EJK4V+uzZSu67tWzzvQFV1BycxhrWeu1aLFRDF
 gB1KmZS0
 GAeji0Fw4Q9sniYTaXckXu72pnGv2psE4x/jugOGgINfRSoLswX/KpAaPsiMelnRUMCG4uDr9WQS1QVVKSsGln8dsYfwtUuXH6ntSqg0c11jk0HHbeS5rER8KMfgxpYMSgzPdDuIxkd26DORP667mjl/ZBEqbegmjh+hjQkEQJuozYQ/yFS4JAUOSKjv5S+tOAXbXLnLXY62zVXtLsNPrt/+gEje5Yzp+2RCWH77ZQN+5IcRyygli1iKtcPC6bKCRZPMGduNxG/eUOMBbM40Z4lWij4VDe7K0febtYg8MdhB0XuF/+Idybod96UeN/Ipn58j1WyTgWWEUyJXCJM/hSKKAOJuYKDW4k6AIq7puTF6us7/gnxgqU+o7yqtz8GreVCpEskvVJTnkFgN6foV2MSyB1sTJ/Bay+GMrnzJFo+1TE/SoG3jhYAg4TXyc+KskP4EtGT8A6FUUJlTRnVQ0LKVaXcwz8laq4syeSIFatsRccjYUOwJD1zHW1RfovDKtWGPo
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

