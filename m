Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAAA7606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjN4R5Qh
Received: by kanga.kvack.org (Postfix)
	id C8F466B062F; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C66EC6B0642; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA36E6B0651; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 909696B062F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B2452120359
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:29 +0000 (UTC)
X-FDA: 85499391978.01.9D87BA4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0C51C40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mjN4R5Qh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224528;
	b=sAf/3KCmhq2xJHU4fiKJxY1Fm/p8LHgxlfcTJfTARIteATE7pHTTkiXJ6a3UnEv3Wug8+l
	2d0NKud1pvf27Qt6VcgdJbeFibNcM3qjBovNamFn6vu8TphCOeWP4u1WxDHYTKHwg9hQNV
	fvcNnE074aSk8fNkjEIHzC4U0rNIt9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224528;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	b=VnjBb731PWvKJeTBZycJBMA0B1/9K/yu5DW6Sz+su58yb/RhEEfFqF3DIWxVyIuPZ0HUQo
	K8c6fqlRme0hj44zNXQpNXrXVHpRcw9mykmzbWskKDaxOkd8RWesbM1S6czwDaomsSwYeD
	VwvDc7ISSRwLHsbMHab5P9NjS37ZPk4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mjN4R5Qh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F337D4061E;
	Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2CF1F000C1;
	Wed,  2 Dec 2026 15:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224526;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mjN4R5Qh7EM0L4Vzx5xcnxikUtJ8//YhMSsWn+PP68hd8MdDNJivtcrrk9fz7jEzc
	 9E6awZ8VqwVthcR+GE3rfywFQ34jVyvXuyWX1Fxzrk1Kk69UCyIZ/t4ae4rHrmrAdm
	 zyeGvUALmx8K8gYbE/lBdGgSvs6yh00sDUUIDqC+pOcUMDMkrgY5yJcPS1Uv1lM1xP
	 8ao80cmfcYKI0WXlCu7rZba2XvNyqotjsKWk7PtUWxWMSfUmwLqzNPv3yqWe32NDAs
	 rdtaMqVuc3wE3RuK7d4fRjWqbdg4KaqHDCahYMBIlkeoU0oKFNPjjs2w/dwUp68btR
	 nfiDLOvZNUeMw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Wed,  2 Dec 2026 07:15:15 -0800
Message-ID: <20261202151518.618069-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7qq9oj933h9ajghh8axqdjca9zknnjsj
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0C51C40010
X-HE-Tag: 1796224527-857758
X-HE-Meta: U2FsdGVkX19RbnYSVFJVEIkpCo0bEfQW9BaY4qhZUZdXpY9ndsrzaYZomd470bT6LE1PSlvwikpAXkRAOOhugFx/1qIkrTDPt+HA+wtIC2P5S4Cu+UBhpzQP03I9YvHQ0BtlxO9Xhj0etLK2OiLwr2TcSf2r3TZsndoY2s/OpfefiJyh7UyEHZ4DQ8RA0lAIXJCdYxY62bJahZZiGVAnc4AFs9CkYTygE+bb90IjR+U6zqx1dvgvxpS+5c6DLbLYbqBvMmXRiZj4IrmOVHm59Tt4/U7NXyn8e+JHzq8hHeowJxrnYy/kvnW0yeSUyvm1BosU7iNVhGYP19oO3pqdx33wSOomlVEUL6drSUx9iUEthj+p7/ebObzPeHaq/iSYB0HqX54UX8rmLnGeDOiFBf8a2WFKstiwid53TP/fEqP2dpFr03g9JBMJc8WID5GxMp1Yc5UGQOgTr6Gn6YnhwzBqTnAKD4+0SODgYYn3/o6I0gxw7EgGHmaNxECrLmt076lJzdqtPwE9SppY5leZZeYdANwINT8KtOmsTf+B4XkpC7G5qMgq3nKdehGHGo/FMT2cyCoXY2rmtLgLL0g8/vLnfwk8/ZmMj9QAsN28iZfReR7WPrqMLgqjz8PyjmTs3pDX46GyIoMJJR1BY0AmqkgleYr81uAJjzsi+T/8ghSxZD/J+owU184cQuvWZdDnj1vw+SvfykSARn5sl/NJsw0mWrKaZ3ydn7dNEMmbmGcKpl6pvj1+aTBiVhVX8KEENDr79fwgDpmSviDjjylVNDGTvS9ef4WALJYlValfugVoJv7WgCeD9zl786lRVP6k47Xmp1ZwR2/pGYOKNY3yyll+v78jeEmdJnOqOgR2/DVHLoLelc4tpyGeBbgrZ/EJUeMTKvru9+N4z1W029NFMb6iEoK+u3T5u3Vpq+dCdcEjmbVI//7KbBa6v4ONFBx7J9wjpDrYS19tIDMLxGU
 0NrZTFwb
 eIugQO4Ob24FhbnF3c/dkSVlOPXKSThfMhkgzdyx3PgoBemmerDbbQrc+nBpKikVex8m2Ej/VpRbJAMEHHi3EbxzKPylti82MgWU5g4KjhIKvJ8NRVwMhyngFpEnMzLRgNSHUNFnL+MHagUqi/YUbFbuwuwMxNT8gZKMkgK+GFxUjIdRzUxDfIJqEOt3NWzck+B5C0c1l9SMp+4/ISdIqhUOIwqPRvjkl8Nx0awbyx2G7OJjYHeTGhs2L+rlU2CauOkWwZbyCNZeISeUjQSdOPfjCSYcOOyeVrM9dUr6SkW96C5GGtxAKmUL2i6/NXwaIdMdChwyxv1xH6g7z4LE7MScQWOnaOiZD0N4TXUP0vYbo4QX3eQWnX5dVdwcdScDNxeBJUaG2T2pBF8oJVY07KewBylcV6fTngi6eXDrezBmjIdDonIRLofeq34+I5AWcMTz3dBz3KqD3z+DTl1XWVBF+A9dZZBOvMaEHjNAW5x+L9gA2AKit9nm5g9ENRC+U1tJW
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

