Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01038606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS7hs5su
Received: by kanga.kvack.org (Postfix)
	id 03C5B6B05B1; Fri,  4 Dec 2026 18:46:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F089F6B05B3; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0C6F6B05B5; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 900E86B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 11CC01405FD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:48 +0000 (UTC)
X-FDA: 85507938096.13.2C029A2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3D9D3100014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QS7hs5su;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796428006;
	b=hf7h/7qRGsI2pGTzb4noS+O1dENEdo/c5tpV5vB9KSvYJiv3ENRh5/4fPk5ftO2Sg7AvGg
	SoRcJ9up2OUqztQU41PH9t6hhod/qsV/lZ2FVPPl5vtiQZr11T4W201luwD/5YgoIa6K94
	RMW20ksFkeJDJNf23HXVQPO6I+92xf4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796428006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3D/FC1VA2afAwa5IoUdCxb6OYSVUQH5syZIVNb9ENtI=;
	b=PG5Dk4vYcIYkw+wuYg0L4YwCr9RGR+4SXRWt2fta5lp1hQFW/zdOK1JvOhEO9LC+NmoJxS
	5Ed6Tv3ln/2ZPRZ7snqiTgVK07sqiJ7flAXMurVVAhoGnZCTAMTczMnxhRRxOswjyzQBSe
	8S2G7adCSmZgJhLYmhEx9Blq2NJW1/E=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QS7hs5su;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D26D360CD4;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672071F00A06;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=3D/FC1VA2afAwa5IoUdCxb6OYSVUQH5syZIVNb9ENtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QS7hs5sut4pcGDqJIWtpdnidINCE5USJzYgsKERNXCDqOGbe37g79jkacPD7AySbO
	 Dn2M1YxELosQxeOw9A3JWuu/0vdzOzjIXIK5xL2E218hiv9QqJtMwIS19XEWBfG1E0
	 /zJmd+3IuxBtIWUK8hcir0JsyGSC4/WQEEXNqchQp4OZ9VxjizA4RFLJ43mCpym+8R
	 eHRTGph3mzfwhzoKmlwirkbI64C/S6e4hDgoHgvNFFV+BGpAsbkAX9Ts/INA1aOLyI
	 YCXaJNXGETfCNOMOSqbqK89ydq0cpxSqhnQLtOOluFupxhw+PBIN37V8uBazzGMDLt
	 SyR6rIOvLPE+g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Fri,  4 Dec 2026 15:46:34 -0800
Message-ID: <20261204234637.93274-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o83op53o61jiu48onidtxenc46p7fpxq
X-Rspam-User:
X-Rspamd-Queue-Id: 3D9D3100014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796428006-14116
X-HE-Meta: U2FsdGVkX1+V6bKk2Mi74Gye3SXS1mSToQcBGh3zyPRHnks/4yHGT1uXjZfUFxhq3P7ab9JWpH4IovndS9x6NyRLm+t4YG62jeLApl2fji+KkDb50B8mAhz0HtadwSRXZwoQrGst/LuDuvS+J83ypB5acyGlZAvNrfZRg5nRIkZoS20x5b70jJw9v3shbuF8Rr0IYQXtDz5o+CeeG5vW+ESOUyIp5MVr8Swc9rwOdSb4w3wFqNHi165z2hLTAR0Bu8ZxyuTTqdAw7aVsdS3udGaaYtc3AIUIe90tYHpscF4INMEIJi3mRbyyjMEDCtlIfo8v5f1SK3z1uPRjaAiq0nRD0HcwY8DGAhANz5/IN86qGnPk4YS4OiUELPLNDkA6oLNKB7nhNK9I9WyJkrBGTEi8qQ9Sije9JoSoIaEFoPwJQLHw2lw/JYbg0k68bR1d6rPczcB0hDh6yqSGhu2kOUTxnqJLEerJmNFw+76uOOOX4CRTrkrJ9b0sGH1xeJFhs1rbZFOBYHRHanLI8hpxcAitoPf9kuT6cvgCdB3r+Igtek0GSHQyCZ/LkK+YgG98YfC2Q8rntlOCj+6QdjV1bZ9otQUDtHxPLflvCQ6n2i6bQCx01S+jnh4aWIg5WzZ/NDglgGUsYp3oEoT2+Uk8zOdnIxvljo+pgc3dL/FK2GTzGflourF9Jw0hcuQSHvlBNF4PmuwDxDEjuqsFoIhpmds7HaWWOdtAmBtdallzVNKL1nyvF8yP+czYMWMIndzZg/fD3/MQIJAlEefZaHzoGyLW+uPEyryGIkhN/dRhfb9d6jtIQGi/zBqHcx0cI7c/oLzhZpTn5J2MbTTvddN9f2hq4HS5JMyx93tlLpLIvndIlfMvGkJxu6/L7bpu+Xv5cBx2WsnhwAmLonhrxyIDRcihrcw/mraqYzdAA0pmXATtwdIVnqUkVUpqQkAJnAYdDSGnjpD8PPQ/XdpmZL8
 23wMqKgG
 QL2HIA6Cx/c07XG7sJ7Ks/10T0WFqSHnR4hYpOSP5MdGdyeTdKqT/hwxQ3cfOZLW+Cwmi0hROVY2zw8BZq3C8JAbbnys4DoQqNBPdpxBEncDK12B++mjdaXf6tr4yvTdqizVEg6VWpN+ZINt7sV7weaT4C+t9Nw8P3Bwrixs7n1cxpS7uXL+2Nq284BxHDwm8JZJDPoN4IMA4YATLObUxrAp0HyemByRjoUSgXk3NdVtBHVxvvCPUoWeVT4oz9j5CXoQONQRJzkcNkb9dseMnuiYH5idOfUm8hgJUqIGhA5ciDLQrksJFYH1t89sownBMv1bxUZYWobOAZyRXzy2hRWp7RhOYqAKQEX6TAfKdq7SsJ6giKRdkyhinN+oesVai7dhZBY3hOlplxSDeB/+DE+eJNQSGJpwMyG3eBeqkGIAjIY1FwbGsf0oJV0iFjq6AOv1NMwZVE4CYOB9IZuDnPy4odq3bkwDwpWANY5VeC63Xffw6EQw3Os5bKom3pIqsp1gH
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
damon_target, to be able to apply core filters.

The node_eligible_mem_bp DAMOS quota goal type intentionally ignores
core filters.  Keep the behavior by splitting damos_access_pattern check
logic out of __damos_valid_target(), and call it from the quota goal
handling.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 47295ac44408..6dfa31cd2207 100644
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
@@ -2550,6 +2554,14 @@ static bool __damos_valid_target(struct damon_region *r, struct damos *s,
 		r->age <= s->pattern.max_age_region;
 }
 
+static bool __damos_valid_target(struct damon_region *r, struct damos *s,
+		struct damon_ctx *c, struct damon_target *t)
+{
+	if (!damos_access_pattern_eligible(r, s, c))
+		return false;
+	return !damos_core_filter_out(c, t, r, s);
+}
+
 /*
  * damos_quota_is_set() - Return if the given quota is actually set.
  * @quota:	The quota to check.
@@ -2563,9 +2575,9 @@ static bool damos_quota_is_set(struct damos_quota *quota)
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,9 +2908,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
-		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2957,7 +2966,7 @@ static void damon_do_apply_schemes(struct damon_ctx *c,
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3227,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3574,7 @@ static void damos_adjust_quota(struct damon_ctx *c, struct damos *s)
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

