Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1C1D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leYTUrXn
Received: by kanga.kvack.org (Postfix)
	id 4C3196B0621; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3658C6B0642; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22DE16B062F; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2DD96B0651
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:29 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6E9ADA7E0D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:29 +0000 (UTC)
X-FDA: 85499391978.20.98C8451
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id CF76B8000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=leYTUrXn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224527;
	b=644hz4Pl1DUYVA/kh2kdF6bim/u9fsyWEYKwJxUl+nZwnHinSRMmyeML4161CuV9Vfw8We
	i34v30EuxXOFKntDfl/CFqnPmGE6EvyLiwugPm5SG2S1AVhyXThOhEpS3I+k1YsLRKDTeO
	KhsFa7Jx/YeG/bJ3cqRwufF6dT/2h6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	b=36HbRvxO1izfB7147llU04A3At3J2PXpYVcPQczV4OZEze91UP7oN1XsCXiuwWGxWOoVIo
	Ko5u257/9coOfIRNcQlZHHZQHVRve6WoUQ9kXG3F3nSWCjZZ4IjWMfgv0kKB+Edw5juiVM
	aaAIBJuUs2xkAwet0So7IQOIZmvvwvc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=leYTUrXn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E15C6205A;
	Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070F41F00893;
	Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224527;
	bh=VWDJO4XEYr0A8bEu+4CfGEqGvMdquPeaYe6wD/R27YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=leYTUrXnc1nmH5Zh/vqXoKIn3Z7JC38fM6dZk6HmnRNa2tsbeHSXuJrp5Vi7khN7i
	 LC30l4F8NMu5bm92yho0aaG0eVbPDxagQAFV51DL2V8ntbTP+6cDzEtu/lwkKJ4Rq5
	 UKHSedLaWq2LOweGwpxCBBoGjt8V1drcKKOO272FQ45oBltsMYXKRMVVL8VGjPGyBi
	 98qycbZFZ7Ss7566ce8fobxfZg+dSA8EX8uLCGStCmQzjUw6dFuU3P75Ml9CDQuSKE
	 I41fp8zBerjarw2ywsRzRDHfozB3hxdIMaoiqFLL+zO0VQQoAWVPj8oUjJIZvP6xkZ
	 3sLZpsIP7Rmag==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Wed,  2 Dec 2026 07:15:16 -0800
Message-ID: <20261202151518.618069-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7su3km1nrsgn5fhx9446dwyz878tzrwf
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CF76B8000F
X-HE-Tag: 1796224527-681157
X-HE-Meta: U2FsdGVkX1/e9fFC9u+qCky2QNwI/uvUWGmVt/RJMk4qNojUl9iW0++bpq8usDLdO8+ql4mBh0dpuhP3aIOeX/U5HxcNXuxUX+EDOKfBu8IyH2BBZX4LNdzA43HIsyaR/jn+JxeH4ORhkN2NAAVlKQwlWgWRuTcc2HWeOviRMP/7XM7HCTpo0qWranwSX/o8nWQLfvTNajF5MUaTV1Ls6Cy/ouGkaHh82fsOXo0kBnExe1Ky187xajpzDB1quRmAesuYge9UuvT6NQM/ZYQvGgxp7cIOxAJVfPDC9lSYiLjhzibG26wF3vOFBxYMGGdnbqjYuqhatdHn9+VvF/3uTb/CPAXykknOQUcYLumzF4/IgMnNMskLugbxrAoX4iWQFC/QjTJ04MXzDaRAjKo7Zja6MUdEfqoACehPM9ZtIqQMYpARsLo+McvmPNudo9E5o7NaFGDCyYfimVR7uBvOZSTa9zhzebnSuKdXHyoBqwfDOKT0Bm9NIxck314KCe/nFFJ9V15fAWg39Fe7PPDh0SzojedmIkYwBvGUGrus+8KwLEG3hbHhNR4uF6182Boh2vaYT3ohZ15KD/WEz0yZR6iQ/cdDuTmf4CryVx93KeuOpsOU/ddFPeNJF1hrNfNwqGQD2dmVxCtfc42wbg25Z3bqXRDe+nc43LPmd2S9XLYx7o8uug31z2dPgKErBIQ6JkfYBxoQj22NkHSq05z1jvo0iilxWQ+6jEAutCDkP8OHz5OAtge1fYf0U363JJYlQnMW7+K40rc6Wad1Nzj6ke5EkqLw3Pt7AYoQvG/vvrKCFXTU6V+QgV+upUl6PCTOwiPWbS7PE61v2bQn/l/GEUta4wrrjql+wLrAZYKc66SN5TjAa8W5soMbzKnZo+sytsKmzMPMcIxw1GzlsNAjCqKrxB0DZJ6kpnsByM8P9IMUfPpTkDCqBZKqpMzhB48788nTi9e8/ENq4tUeLEV
 nvz7Pyl7
 wCErdgL7fTU+kSE1/fV0qEpq3sxG5B5/bejO/9YZzRqqH5d/VcZNyR05nb393GpPwKVN05UN6bueD/jiIbcOnK3cWPozD+Kr4BvX6CNRSI0kO59Y/2vyY4dDWbwdSksDLmV1s0KWu2fYztvCY0le4SGnrbzpp+D9gmH59xnQwcIpAyQUiSoTrz/F8UzKiyVkQlsEcOvRvuyqyWZktq0uuYuVzs3txTkNTsz2L+0G8KsG3eIAdHR53EMiu5Ie96TslvV+o3Cx4DlueWlvEr7vM19w6cqysHGM9fR6Bl7KaQ07xUHXzDu+pyL+QqejNiVtOFGO5Qa9FG0cuopRV4Nc6TdkP/sFcscIJiNfCLgYh1C2GhEDXytumuAtJzIUSqM/1t+TU6LLHDDZHvGwxfU1x8Kf2BCZZLUfYHHLAQ92kU8lP/i0WIl4WW94KMM4GdG4D14pMdoeQ8wwMDlZYnfKpMti2C9zeRTIa+gNVkuu8zJc7p7j/l/WqKQf2Mkp4zEhK7Bf/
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

