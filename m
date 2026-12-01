Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8565D606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbmJPcBl
Received: by kanga.kvack.org (Postfix)
	id AB5526B05D7; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8CA06B05D8; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92D326B05DA; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6213A6B05D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:53:14 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9A5BAA09B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:13 +0000 (UTC)
X-FDA: 85495707066.02.6469DFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id EFF1C100014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:11 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YbmJPcBl;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796136792;
	b=VrTLVFrhZ07xAJD/UxTH+WTTkoofJ9TYKH0CTnXfl5MIWspgzduB1VcQOLFTnX1kOVvvdT
	ZMZSGyxa7h4Gdu5L6zytrr93PA5YdPTZtc9SlMf5ZMSKHRJLSRo2DcVqo93yjih8EjKCPV
	fWeOpSuZBLeZr8RfCk91wtpdhKspP9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796136792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	b=cjpD+0dAj36k6qTFz3HRjZY1mdt5QQM83sUKKKFhtcWXIlq505Ltg4w91xpsh+0jPipktg
	Mwv4LPJ7F07OXa9aX0H8vW8FxDkItp7iQUwl697RCe3yeBUOBHAz3OKIElPHbEFBruIZjw
	5U7kITi/9X35//d879+G/tm7zmCtlUY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YbmJPcBl;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84BCA625A7;
	Tue,  1 Dec 2026 14:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD531F00923;
	Tue,  1 Dec 2026 14:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136791;
	bh=p8mC3iVE0L7Pq6W3wkZBouRz3rzuWHGN3texZdMyHeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YbmJPcBlYpGU09EJwmWnr4NGFihRfPGj0AVw5W56eFGKq9sG0FglUrQfVLGKOrDBA
	 JO9jgztFew3Bd2G+UtRpUfXHVXxnVvI0t1uHhJIBi9XuC2dMztihZgq0bXQMgb2OB1
	 eaae+CRQGSQv4NVW+Xecbi6s3NOZ4yeU6BNuxP+LBAMHjgUaSdGskypAR0X4xEUh2T
	 tmVq/2spKA10LGTx8ifG0e96o7Untype2eAWMimaFUMV5mhMN/3C772aTSkG8Rw8nt
	 U/SaP86pBJ92OXZ/XDm5MxMRAcMU00GcqvhrVRX/HurKNjkRF32Pam3IW15pKhClK2
	 CUgbC0k6sBGQg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Tue,  1 Dec 2026 06:52:59 -0800
Message-ID: <20261201145302.91868-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: EFF1C100014
X-Stat-Signature: ae64u53f19ygccrdbbd5rx8aggnrcipu
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796136791-563968
X-HE-Meta: U2FsdGVkX1+MyUhNvAj1lTC9Uvv58CghVpN9vNEiKS5XgdhgYYq+47T98/gD5JUVrfNw4A3Sqfqhyy1zOEoxqH7YajhqhRm6wmZv7Or9L3C+qN4tSEhj7aoDzOgskuemxUWoGV207AmeyxajSv2+iqh4MwUf43Y/covTXUs6GMwqyAC1FVQtCy8w2My1YW5A1pqFUJjWAIpUT9JFLAepZdmrXb0pkSLdRdi7uE6TG2WfuXgXSYLNNmA0ot7Dqrm7ufygm9NH7qCmwzD5xBvomXrK29/V9/z38ngc6lEyzDyAj49A07wPRla4V0X0vLxZWprVj6efYjzI8V2cNdJi1Ruzo5lolJEGNvXF+jPaIA+wqto7/0ecRhAGQv+j3HWYvcAHdimyCXfayeSigktYBbywtbUPmG95HhDVUlXycK3ircnr/7ULMm0o7oY+b5FMu+2yWwweiYq/CSq4SWRzKGiX6OyN9Hr5XSBv+RrEnhLc3Nw0n5vHfHmZJY/EZQDbp3fvKPUSBo4iiDRrc44tfV7f2zYRlxpuRYAItByBu54L2A9BXhtJNVVDk92a3gCrZnhEOseDReKu3kvwvTrr100TStqR+AhMKv+RtuH2GvQCMHOGPCrfQU1oA/n+UYvwMqHOW8aUnozYRNQcxlgA9jWtHePoEuA2rFPh55TBbjyjuzTv71fl2GWgab2MsnDVXf2FMZwV9wmrUgNoDRWNB++tX1cpFZg/xSeGT+xtsEEO2T5JmT6801ejivo9R2788yCI5wJhz0pTv/GIyiDqbDXSsK5yzgFnp6rrBNG2Q39ccb8GA98+TwAugdpt4DmaMym3DGZ18E6i65tR4BcyiPHyAwEwf8pyE8Uxt1WqmFqXscs3NqQQU7kbPQwzMzL847kUqAyuZ3/0+yXJ3Tc/ap35ucuP9SAUYNvWUzjK4xSdBn4iTuScvXN107PSPJ4sdUy/niIfzdrh7LCHi/t
 6DCvIE1F
 XR+7xJvgt6/+WnKF/DGPQryfFVQeUQqZmD5kLyJzdgcj3yRNUELS+w+RNZC41bFxIjCq+ppilUhwh1fcNIAdSSRT3wgbtnPY0uK/+9pYgmglCYJ90t+knB6thvQPLPSGuQr7qRj+boJHrgkZ4sh4UnmX5dJDzbDW7LLexqKrnwDlzV81HtZUkgb5XPxHSnk7YOH069qUORnAwqUVaPG7pDKJC5JfMJIRQ2HY6KWtJdkT97M2mv6Acbvkr9YTU/yu1jPjTkMDndaWpJcWoPRos0XuCPn+sRB1189yFN4MO0oxAphF3zZo/50XV/smWmdqSMRKFp9L/JTLV5oK2B/Cxz0OKznSRwsWezOkMPqju6zytpt+/beFsCY59B7dqFh4G6/q2c0JBneXvKhyXxwtuUTSiP59EhZ95PbLAdAFlrErRieGpcgwjt8Yu7SfNcZb6J3CeMekR0R3yuZSR780OAzf2zvflqIA7j4IhPMvkuukxLh3FU5exFCp3MTsrTf0FtlxL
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

