Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CDA0606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKwRpxjh
Received: by kanga.kvack.org (Postfix)
	id B12746B05B2; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA2896B05B3; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 82A2C6B05B3; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17A066B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A0AAF402CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:47 +0000 (UTC)
X-FDA: 85507938054.24.16125C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 038D22000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jKwRpxjh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796428006;
	b=WJS2ATGEFMkgIQvW4+FXVTp1Oi1gOMWvM5xTo0QQ0UNOGmHlPvho6GydvyWlMOVzxqUXvx
	MpEr6wN+hX3zmRfkmxYb9nCjLpWOTW6wdXtzj+bm2bZeRwKQwdX0d6IFILP+KyGWLEgZbF
	qDilEdyG2DnLyMhKkaWakXxvvvo/Z9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796428006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	b=pcfEOOm89rzs+aed141ZR2U2dyJSGSpeKyLopJW+UtolhA7Wsq4wzR/2M1ksichbRzk7D8
	zPMwsFD45TcZgzXDtbIiNpP01ptT0FF4UP5fN43DuCMUG3m0a9o5MrqwT7V5q5qL5sgazl
	TEXPaux20nMfe6R2moA6npzhofMu4I0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jKwRpxjh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8908561172;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE031F00A11;
	Fri,  4 Dec 2026 23:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKwRpxjhUPEBeAhEWUUecEqg5pMofXdELDO6Re55kzNy4FG2BfLBiYlfYm4qthG7u
	 L8hRQaCTL7iW9nVPF6byaMnnHsh42aFFYamsaU4Q6KK71dl8HBq3z5WnDcWZ9E/HOv
	 +ZbxGPC31e3iwO8U4GiKvUNFDI9h4mfw8g7yhbS+ZsMlxO9mSyhhzBaSyK4Y09ZMww
	 zqZwwIhaAzuXXsrtE5KKctKQHdjx4p2aFnVklKJtn+x/UyCEMwOWRyd8rPZ3tNb0x+
	 9dk+ZKrxDuseUTRBkqks0ZdQ6Pe7QbwiXFFUI+VU2Y3Unx7KXc2qveuWamI/TsxPV/
	 WLwhfpbuI4dOw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Fri,  4 Dec 2026 15:46:33 -0800
Message-ID: <20261204234637.93274-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hny5f9d7hetk8yciz4o1itt81byhgsm8
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 038D22000B
X-HE-Tag: 1796428005-143098
X-HE-Meta: U2FsdGVkX1+mqmicpWMnxxv2W99tyfXmDWn8dxIxIeyayzAqnflJVFpigjBtTvhWdUWu5VTRAG6+XGZX4iDBkaSoLM1FNWKN+gld2hGnTd+/+EkWynl0ms+JNyCQ5iyCZTpT32ML7/WLZGZRzcjcKXrRMYja0hthAoJiTLUddA97XZpV0t3edfU3lkaFfwjWkvp8N7yoyt7HM6md2PcwsgHFsfPrhhNYIWE1q+VwQL6z/rjDoOlMC5q8I6JMRAg1ZHjxl7iZOLSbnCw7x+prZ96NBM1CPn8Waz85pF3b2wn1t8h00O20jxYc4emePmrfrKyw3xVrw6ZI+l7kIBwiHKYkgGAJpDYng6Ope3BuwpyYBzr+EG1pqFKs1cy3CfCh7XvxbBDWWi8dorJnsyefwNlCQJmk1fOkwTB4D/7spjDwneN3V9Wgb7Ve+tF47xBTgemGRbabXMt6QEXut63yQWCwLSGyigR7Di5UeywUu0kpQlmLBSQn0moJ3GP/0JOkQ41kfRSB3Up8o9TC6VpO1spSvaYpF8dcRatE0c6k0lYsgXdHc4o0uolQA6i3X8puoxrrUPWEN0N80YhptKtOIzy95fHlbj0ZreGsXm+Qkm8WUsl0u18pRu9rG9K6iEI8KBAPeSVRtdtvMTTrK8Oq7sSIWAY0H4agWs8YXny65++NCi8O1EdLsFMGrtgNmaJXopHpG7w5HNyLV1TjZpLgSl55VuO7Rb1JyYPo1FlKdwes5F49M2+k8uUvVeecb9HmWHTbONrP6gQiG7tGJOxQh5CSiC/WHPoP1L2N5Xb6Z6F2hZqyhfQikxJHa/eHMslkTI4HuwY139DjzvRaxKl14WB1la3fH8tOLBRPoWDttnvIT/hYWaovFd1cqTJoIhUPUuRT5rXCymrLVj3PKkywjguNB1wExGVtsqXCnE+dAJyliDqBVZubQeU1MLEo5oO3y8ucE1zq7oAqQ0C4OQ0
 8YAbkELW
 TT1z+4gPoXRzvrbTliQflDqjP/cFy4mhCAwqAr5ypLUqVUHao5rCTfiFmnDaFC3E7REbxy3ZiDj6qjpBCmwf6qGo07tGoPI4ODd33BRIHESNZtd8ZErk61y4hMSpV9djtWmbSvQPGtDpSy+r85O7WrpVefzazzZLpY+UZYA9mLoTMiLPLfFQR9qltRHdgNscqk/1NxacTuNgJseN3T6WayviZgMKrqMMnJg9oEdxNRArehKU1W9p1eMu61nyJGtFfnvaueKmmGBVXj0qb7FyKt47PAhenXORnhorr05fK0TwZU6wzIVyVUdlUBC5nkhpX4mlSkyTMw0cYqkMSmfwprzwjtVF7fR6ayFiXS50gqmObllB6+0NsCkw20IGdP2MMN5jFolRhJHAEi7SWvTVWVBDdeLduealvLR3WYWoHCO8U2RsrhWV8hVSlIvwXIsCrtqtRmkN1El/eKUjv5mVMd6AU7NL0a0I6GF7HpeK60tiB6cZQrQYDkhi+LQ7KZipEdpzJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two kunit tests that were introduced by commit 1c3352282063
("mm/damon/tests/core-kunit: test the size charged for a filter-trimmed
region"), damos_test_apply_scheme_filter{ed_sz,_sz_unchanged}(), are
arguably doing duplicated tests.  Those are testing core filter
functionality in damos_apply_scheme(), only because the filters are
applied in damos_apply_scheme().  But the core filter functionality is
already tested by damos_test_filter_out().  Remove the duplicated tests.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/tests/core-kunit.h | 210 ------------------------------------
 1 file changed, 210 deletions(-)

diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 73c3bd6a9612..e7cef4792923 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -2007,214 +2007,6 @@ static unsigned long damos_test_apply_scheme_stub(struct damon_ctx *c,
 	return 0;
 }
 
-static void damos_test_apply_scheme_filtered_sz(struct kunit *test)
-{
-	struct damos_access_pattern pattern = {
-		.min_sz_region = 0,
-		.max_sz_region = ULONG_MAX,
-		.min_nr_accesses = 0,
-		.max_nr_accesses = UINT_MAX,
-		.min_age_region = 0,
-		.max_age_region = UINT_MAX,
-	};
-	unsigned long min_sz = DAMON_MIN_REGION_SZ;
-	struct damos_watermarks wmarks = {};
-	struct damos_quota quota = {};
-	struct damon_ctx *c;
-	struct damon_target *t;
-	struct damon_region *r;
-	struct damos_filter *f;
-	struct damos *s;
-
-	c = damon_new_ctx();
-	if (!c)
-		kunit_skip(test, "ctx alloc fail");
-	c->ops.apply_scheme = damos_test_apply_scheme_stub;
-
-	s = damon_new_scheme(&pattern, DAMOS_STAT, 0, &quota, &wmarks,
-			NUMA_NO_NODE);
-	if (!s) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "scheme alloc fail");
-	}
-	damon_add_scheme(c, s);
-
-	t = damon_new_target();
-	if (!t) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "target alloc fail");
-	}
-	damon_add_target(c, t);
-
-	f = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz,
-		.end = 8 * min_sz
-	};
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-
-	/* reject filter, region starting before the range */
-	r = damon_new_region(0, 4 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 2);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	if (damon_nr_regions(t) != 2)
-		goto out;
-	damon_destroy_region(damon_next_region(r), t);
-	damon_destroy_region(r, t);
-	s->stat = (struct damos_stat){};
-
-	/* allow filter, region starting inside the range */
-	f->allow = true;
-	damos_set_filters_default_reject(s);
-	r = damon_new_region(2 * min_sz, 10 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 2);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 8 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 6 * min_sz);
-
-out:
-	damon_destroy_ctx(c);
-}
-
-static void damos_test_apply_scheme_filter_sz_unchanged(struct kunit *test)
-{
-	struct damos_access_pattern pattern = {
-		.min_sz_region = 0,
-		.max_sz_region = ULONG_MAX,
-		.min_nr_accesses = 0,
-		.max_nr_accesses = UINT_MAX,
-		.min_age_region = 0,
-		.max_age_region = UINT_MAX,
-	};
-	unsigned long min_sz = DAMON_MIN_REGION_SZ;
-	struct damos_watermarks wmarks = {};
-	struct damos_quota quota = {};
-	struct damos_filter *f, *f2;
-	struct damon_ctx *c;
-	struct damon_target *t;
-	struct damon_region *r;
-	struct damos *s;
-
-	c = damon_new_ctx();
-	if (!c)
-		kunit_skip(test, "ctx alloc fail");
-	c->ops.apply_scheme = damos_test_apply_scheme_stub;
-
-	s = damon_new_scheme(&pattern, DAMOS_STAT, 0, &quota, &wmarks,
-			NUMA_NO_NODE);
-	if (!s) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "scheme alloc fail");
-	}
-	damon_add_scheme(c, s);
-
-	t = damon_new_target();
-	if (!t) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "target alloc fail");
-	}
-	damon_add_target(c, t);
-
-	f = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz, .end = 8 * min_sz};
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-
-	/* wholly inside a reject range: not counted at all */
-	r = damon_new_region(4 * min_sz, 6 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, s->stat.nr_tried, 0);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 0);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 1);
-
-	/* wholly inside an allow range: counted whole, not split */
-	f->allow = true;
-	damos_set_filters_default_reject(s);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 1);
-
-	/* two filters, each trimming: the size left after both is counted */
-	damon_destroy_region(r, t);
-	s->stat = (struct damos_stat){};
-	f->allow = false;
-	f->addr_range = (struct damon_addr_range){
-		.start = 4 * min_sz, .end = 12 * min_sz};
-	f2 = damos_new_filter(DAMOS_FILTER_TYPE_ADDR, true, false);
-	if (!f2) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f2->addr_range = (struct damon_addr_range){
-		.start = 2 * min_sz, .end = 3 * min_sz};
-	damos_add_filter(s, f2);
-	damos_set_filters_default_reject(s);
-
-	r = damon_new_region(0, 8 * min_sz);
-	if (!r) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "region alloc fail");
-	}
-	damon_add_region(r, t);
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 3);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	/* a core filter that never splits: counted whole */
-	damos_destroy_filter(f2);
-	damos_destroy_filter(f);
-	f = damos_new_filter(DAMOS_FILTER_TYPE_TARGET, true, true);
-	if (!f) {
-		damon_destroy_ctx(c);
-		kunit_skip(test, "filter alloc fail");
-	}
-	f->target_idx = 0;
-	damos_add_filter(s, f);
-	damos_set_filters_default_reject(s);
-	s->stat = (struct damos_stat){};
-
-	damos_apply_scheme(c, t, r, s);
-	KUNIT_EXPECT_EQ(test, damon_nr_regions(t), 3);
-	KUNIT_EXPECT_EQ(test, r->ar.end, 2 * min_sz);
-	KUNIT_EXPECT_EQ(test, s->stat.sz_tried, 2 * min_sz);
-
-	damon_destroy_ctx(c);
-}
-
 static void damos_test_apply_scheme_quota_sz(struct kunit *test)
 {
 	struct damos_access_pattern pattern = {
@@ -2780,8 +2572,6 @@ static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
 	KUNIT_CASE(damos_test_filter_out),
-	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
-	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
 	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
 	KUNIT_CASE(damon_test_feed_loop_next_input),
 	KUNIT_CASE(damon_test_set_filters_default_reject),
-- 
2.47.3

