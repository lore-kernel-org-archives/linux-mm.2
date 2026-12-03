Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A09E6606A683
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpSNx0wO
Received: by kanga.kvack.org (Postfix)
	id 711336B05B7; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E78B6B05C5; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4217F6B05BA; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 159486B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 67CBC1A0495
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:32 +0000 (UTC)
X-FDA: 85503003264.19.BB1C753
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id B68E44000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DpSNx0wO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310510;
	b=jgzOrPPVvAu6tE9FMQjAiZoTamVZWec45H8zkq+nFLgnhE+i9cZCYj7uhEhgydKy98b+lI
	Ziyj2JiRlrXJi6kQw2Uim/hWNYMCpCAE88rXkX8urCw76Eu3Pv/bShme1fS7G6L/gdz1ZN
	rQZCCGPvu0OzNOQi/amjyb5tthtQb50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1vxT0VRPkxgDlpNauR/ptBq7q/zirl3Mg6GCIje+XIk=;
	b=dwE35bFbLzlrt3t8sfpYZkvHCehn7VkBvA0EZG5ShH3s6KWx5xbLnNN+NP11qR73ibP7Wa
	3yz/ddpmgE9/K1tWPzY4k80z+plOoFGYdENZUqnQDHENXT8QE5ep5MFfKFYQv3X+Djnlq5
	k4WPOwUuY5z17lCiJI0gDMPwmQozXCg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DpSNx0wO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1712444709;
	Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35B51F0089A;
	Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310510;
	bh=1vxT0VRPkxgDlpNauR/ptBq7q/zirl3Mg6GCIje+XIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DpSNx0wOvneibS4qwCCDrW5rje2yT/x2BQ/GHVZJpQxeZs62lUcjayZhumc1gdgA6
	 NpUt6XiRRzq8zAobXCo/wEPEyYN6QSI0gumQ5AlvKmewF4obGZ5ue6mieWXHDWGNiy
	 fQ2uj5Bg4hSSUSeDJiWuR9pmJXEKSZew7pX2MxTWS7QYjiWQDKg7oRqs/H10JoH/n2
	 3JvlwmxjNBS4nLxBIZQNa1zyx24w65R/u6eQiK6CAg6GF3+ZLcAbACgnfsViOZLRsR
	 5WoKmJpH54UbEDyBeWQAEbhW6cCJ7RgWIwQf6j20tx29Q+JhrWglSjdsPGAnF/4SO/
	 2ICboMJmSIlsg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Thu,  3 Dec 2026 07:08:18 -0800
Message-ID: <20261203150821.730276-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B68E44000E
X-Stat-Signature: roxmytwucwge6uzrpqantrksbggaex6w
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796310510-107639
X-HE-Meta: U2FsdGVkX19QzQtUBMzUdtctTVXqUCV8IApRw8biRIYwHCCS53OJcmeNaGeBY3QrCV5rWQcv4VL/n+PCin6jfK681mRJqff5X2E44EBc3GQF9Szzw+4uoDYwK11G31ZNg1BBWD9NDUH1l2vp95WgejFqYPVAUJoPQL/U8+0eZPXCtxbRBrs3lEYHXmGAKPjxdqkxMfKwcnYrnoZHAfkX4gY6goQ5z7m3wVzPwONH1X9pb/6BjNKISWu00N4sa3uYzEP1mCXFkOrpljisklzo0sFANO3SDa4aIO4r/tp4nI1PXr/5q5AAl3I1BFjGo4TrUk/QwERoFz34VbF2DN5f68gadiaeKA+OitCYPubOsT7HadBQ5h5eDQFDKRoUybpqIgnTcoRvEMf3pA9I2m4Bmd5N4L1ndrCEi/DLiNA05a5grEcngF3CHTs3wV66ShIENrVX39WfPLvIPeRZtge2H0j5OoxbVRscWTAHoNBd9WXMPsB3cCBLe5SGpokBQ4hdpZPgpP9/aWkXEDwMnOHvOqQ/O0N1wsXgI5pzIZ/Pw7GqsDlhJhV36BFpOWgoBtWkZx8lRys9eTEVR3VeJ3NQoKh4/3M9z4RMNvgZz+QlM+Z+zcqde/+g/YFjyqTh5FsAwY3U/Np8c1Ca1WdHfP6JFpwU3w85dHl2LvoPoVyjuU6xP1cItULUn4Y4BxhODWAi63rKrMsbpF39X/mxcINSL9vRnkKBgM7kqPlEQYMXwBGPdZGye7Bei3EIeHYxD3iGmh+vjrNWC18eg8Wo4hTyVwnLzMhBrSxeEQlnipDAvXybfPRLCdLCH1UEv21HS79QRGSJDeDjfx0oo1BjVZry9cWAFglt0WvGzmCcP6D1kt09iGSdKV3sIVkAj0AlMiXAfzuPWbvxXrMG8F3jBvJg4+UBcXFqIvpz/RpgZW3bIhZCBqcOKP6Pqek09a6Ouxa2AtRZHnHjjbJCfaQAbS8
 lARIoAdT
 MhdcWID48TzUjpw0bqJ4hCpVk1gzL15LLHIWInmuJUu0EejzfQHgDPEQqDpWf5OIpyeI7FWAsBXob7tmHue1k2QGA1ZBptzC3Z4qsoxg6oD9cbdaWDg8sjSofY0NabL8yoDUwGy/ksMIiruwXbMlENrOzuV+gvBBCHVCAUwbCvcHIVnVlbprBQOUdcWwbMM++xGLWb67/+fuvKuzrhV1oHbEZppiwgGHfVrs0BRS6MBgZMU9Olw/sC99S0rCuaPRyZ4ouS5s5OP1NrHt2A3O/Yb8xRjSGQhRv6xWJ2cqhZ3dEzgBb6xf1tG5pdlox0f7BtGrQ8I3IU1F2qULInlK1lpgYdH0Fe6cyZdRj4na2HiLqwbMbe4Go7IxuYTlGlANOgye8fSD+Iz9ixfYkpp7dBVCLP73e76qh6Y2AvCSpU0s4yG6S3jFpE5nf9c03oPWzpZfF0K93dxi+aLCz+i9etrxNernS5nyFcJpBer/GKnUfwxcac6QHRN8FNQgrQC8cW++b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS uses damos_access_pattern as the primary target region selection
method.  Meanwhile, DAMOS core filters are used as a secondary method.
The filters are applied when needed, in addition to damos access pattern
check.

There is no real reason to keep filters as secondary class.  DAMOS core
filters are effectively applied on every place that damos_acces_pattern
is applied.  The node_eligible_mem_bp DAMOS quota goal type handling is
the only one exception.  Having DAMOS core filters handling in multiple
places only makes it easy to add mistakes.  Also, probe_hits_wsum DAMOS
core filter type is the only method to specify DAMOS target regions with
probe_hits.  For this reason, core filters become the primary target
region selection method in the attributes only monitoring mode.

Treat DAMOS core filter as the primary method.  Handle core filters and
damos_access_pattern together in the central region selection function,
__damos_valid_target().  Update __damos_valid_target() to receive
damon_ctx, to allow it access to core filters.

The node_eligible_mem_bp DAMOS quota goal type intentionally ignores
core filters.  Keep the behavior by splitting damos_access_pattern check
logic out of __damos_valid_target(), and call it from the quota goal
handling.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 2766ebec0150..b0e9325e032b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2535,8 +2535,12 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	damon_set_attrs(c, &new_attrs);
 }
 
-static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
+static bool damos_access_pattern_eligible(struct damon_region *r,
+		struct damos *s, struct damon_ctx *c)
 {
 	unsigned long sz;
 	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
@@ -2550,6 +2554,15 @@ static bool __damos_valid_target(struct damon_region *r, struct damos *s,
 		r->age <= s->pattern.max_age_region;
 }
 
+static bool __damos_valid_target(struct damon_region *r, struct damos *s,
+		struct damon_ctx *c, struct damon_target *t)
+{
+	if (damos_core_filter_out(c, t, r, s))
+		return false;
+
+	return damos_access_pattern_eligible(r, s, c);
+}
+
 /*
  * damos_quota_is_set() - Return if the given quota is actually set.
  * @quota:	The quota to check.
@@ -2563,9 +2576,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,8 +2909,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
@@ -2957,7 +2968,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3229,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3576,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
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

