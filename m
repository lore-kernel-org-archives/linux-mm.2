Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A963606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U30CG7gP
Received: by kanga.kvack.org (Postfix)
	id 5F82F6B05B8; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 580986B05B7; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 384EE6B05BC; Thu,  3 Dec 2026 10:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B653D6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 50148120775
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:32 +0000 (UTC)
X-FDA: 85503003264.21.4779577
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 93FC080019
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U30CG7gP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310510;
	b=3a3X4W4cXMm6jAOq8iHV3PHH5vC+ON6NV128W5+nNCo7m6Cqk/9lQ/m2MYPAA1JlTIJ/Ho
	1MxuRhlw+X/VyHt7z7PEexy5uWyP6w+9SmWDQo/+reu9FkPDDcfwr2C6dg5rW4h85s54sT
	9H+ly1wdewPuJpQfrbwscfpjbJ6fEUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	b=AjHbCJLAylZ3Lr72NUk3KOP4JRTSV+KXiy/bSbB6ka6YKKlX0XuhAD5mAF2gJQJOCZAzQJ
	j/p5aXJkmswhhVbZK87duoPIfVJ91SeAvQPfrJzAsPEZVmiv0aAelfRcffpygzmJufld7B
	Jh1FzmITGlcX/JiLG+/27sT/w8EvCDI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U30CG7gP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C835143A81;
	Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6747E1F00896;
	Thu,  3 Dec 2026 15:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310509;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U30CG7gP3IEkHMJIDnTV/L19ghnuizieEagBuqrQFSLZcCV3iOCRnqt/fcS15isrx
	 D7qNAyKtnOYAygmBQ9vPDqqDzL30OKIdhtjxM2nQ1yoEUiIfc/9cEvQ2yAL/sdLO6+
	 RJET7UWW/8z38ksgwbB9YMzlW5RnMbBUuD3lqJo4l7Si68xQptbC5EaRYbn2d6T3zo
	 BJ1RidpQc1vzVm2D2Y9gpLgjUDcA2FeZx3VlyBM7dFvLJ+LiabLpZG4d1/1nUdItiW
	 4qSrIXJpRBafFjFPqrjTZYRLG4zJNudhavW8h2PsySnaLXH2fLw/IyUd38k55DpNTD
	 6n6Wmts5clWDw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v2 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Thu,  3 Dec 2026 07:08:17 -0800
Message-ID: <20261203150821.730276-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203150821.730276-1-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: z8tb51de6fcj7kmhj3d7qeqzbqusxqx7
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 93FC080019
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796310510-581259
X-HE-Meta: U2FsdGVkX1/jb8hJIhU5bNoxWiWjvD7L2kvOk/3NTvenxRBWAJMP+v3slDtjsWxy9JxWAnLa6umlHAx8a9fz8nVagvbvMfGa6sCvVeQmSH26OMIXO8r7oBcF4V5GjGUOoTZO4IGlwBbThjpeVZo4lvbM5SLS6GX5zSlVmXP+VjtcuiYstFWAIIIbF3NSxjw054pKJ4kt2aYhzsCHVmbmTLgCW9cq48iKgVCfnG3WtMXZtehMMlorirVAuXxeSnA/2ErauIN7+jaOKidSduSFssqb3+8mK+iAJ4ai5hpIPDtMWOHJWUcW8/HhtE78L6RVOFZ0wXnioYri24sxMkW4lCFp+rka98i67CFgNMay+kwMla/pXQtB5ss+DY67rt6B8e9i0FaeAj425FO++Q1OqmQYsjsvgaU2rCvKtciccRbSJWCmGD1iKybrb6R+mslBbSoZY0I6UyDvGeDXnMZGfklnxlUDEOJWCLUDDmQl9Nkzy2nAhvvpGt+KEBO4u6KypjRH0Aus/WCginXRKUVn4FgseM8NcJLfKZ0oZlvamRjxAtel5bu9akAWQ13E8g07DA/XG/SwDEpAnmv07fMOdRMqupxbUeWcJUcopZ/Ljvw0sBgG7hAX2ZIrQUTrtbvTm1EbLmonnNXCtJOhMn4VFEvvOZtNO3q7TlumYOQ7Lt86Tvfs9nyZel2Zp1SiMk3ojZ1SXErNXOKQfST7WtCTOSwygmsS5+4ZOmI9iDQy78y5ApQ0LxRz1vykC2Rieme/GGcTI6papYDoBDahCedZX7UA352pF5TtYklCUmi+3Y+ni8P5qBOtg4yGE1STUTiMGupeU45q7T0DEGTz1VL8Y3U0hippKqA6LiFI26vrVnNtmC/JPP5DbyCfRj54b2wiGhLWB8IvDtBn5KzVOyCSXpywMPcNThiXbZwk5OSXficmxj6ABvom/khdjP9fCj/jGGr9ZQGQzJxBIp/nl4g
 gX8yyTLM
 4NdjkpwkQayyd7SvJwGzPvLNkSCDkLmtAOQ9RWt5D+GcCtUgHrkq8RsyGwV5oJOVt4gn+27zEFJP/vCAuTXRYgPy9ulBGltsGf6/po6jJtEPwFyBQf6lR+emBkja+YC/NQ/0ZgjHGzq8Rpsylz4KHf/WfU5wtLlG4BQryoGr7c8hFiQgiMBSCrbeCa4EUAcxxxwgnDB2D/oWqsIam4deehrMGV0up8PCPiwUiK2C59TX92PEd4As4A9KIfNfkpqa+m24xFcEVE62EZaHP/+lt8LUQWajTojM3C9a2ik88dW7rFSTMv6K2Q+sWCXCeffT6ZR3q6ChgVcXbnF/cyF0pnJOUdfKpfhw9T5bcVX6ujruMRIJGcH5efw3fqKz9wRRxZ0gQ+pP+H+9IwErS10MDJRT8tmUQp66WjbAIxl6fOJp0W+lwBX1JhBcBHuPblupyuZFWIQjbFGqyPHONrzA98UnCa/UZG8KFYW7e1cpeRVx1v7e2zerxbnfJ+OKOCYUnBAo+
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

