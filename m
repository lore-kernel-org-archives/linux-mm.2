Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91189606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxfOoYj4
Received: by kanga.kvack.org (Postfix)
	id D83056B05C5; Thu,  3 Dec 2026 10:32:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5A576B05C8; Thu,  3 Dec 2026 10:32:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C70216B05C9; Thu,  3 Dec 2026 10:32:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 53BC66B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:32:27 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 330C7120784
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:26 +0000 (UTC)
X-FDA: 85503063492.16.E1C8B04
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 73A0CA001A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:32:24 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NxfOoYj4;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311944;
	b=D82pELTy5vdQX5gnsHq0k081bzkwLtSvhR2Sa0lT2rORLLHekPdKEHy7OWPf3ruzkA9cKt
	2K1YvB1feGgH7ksEr5gZNGKob5g5SCko0nW0YV2SbeQLVuTdkXsICvN2G5fN1uLVBy3BoT
	dENs7BEXjlR3OYHiTz/BbNwWFZe19lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=shZeQ+5SGxPcdoJ3Ig5FB37CU//UDdeDFUUPd8ML+wg=;
	b=K29IOifqFZh7a+29U5WWslyBbL+zbag2FMa3omDBHFLvD+MnS6iAq2StqI3aj9LFaKBnKl
	dm3bPu9U9rZ9/61dsZSI7TqJqnr9P0vT2D5WwqFWKf8iFk1TfurNiS46T8HdLfGuZtlkpG
	oXyNS1T6QmfccRcldcqRliQaYg8e85Q=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NxfOoYj4;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B16E741834;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7054B1F00893;
	Thu,  3 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311943;
	bh=shZeQ+5SGxPcdoJ3Ig5FB37CU//UDdeDFUUPd8ML+wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxfOoYj4lRTp1IGrGR8FfapyI/szdU/jL+N0icUeVD4WZMtHnl0ZuRVM4f3COHFWO
	 Z+u3BG6QdqtyqBBzs1txa7/84l3k56fwZjRaTPnH0nGqMLGRJL2YhoJI3P4KQQnS66
	 rCfqyPkpdgr6inTCpFQqxRfomWwnFFHGBNwHiBs6x/zy4hl7VaeMFbHcfo8Zqp8hzf
	 vVOdeLqK5cxG52h1p/cgqnymLkiYaeAA+YYqyQmLQFEbqOPEhWAArGSp/cGu00M1Z3
	 NAmME3D3iZFjdP50ziQgBSa57Y7bdZlpP2IblfXGwfaUM2jS0OoQsYVjyBvQ78WcLH
	 Qm5nKxgkV4Qog==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Arijit Desai <arijit.desai@crusoe.ai>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/2] mm/damon/reclaim: use age_ms filter for min_age
Date: Thu,  3 Dec 2026 07:32:14 -0800
Message-ID: <20261203153215.733163-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203153215.733163-1-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 73A0CA001A
X-Rspamd-Server: rspam03
X-Stat-Signature: 4s148gabka6grt6khmh31akun97ntx8j
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796311944-71686
X-HE-Meta: U2FsdGVkX1/DAHQ3DvWmJ7PE3kjUmxaOhIFGm3+fRl4izi8uF1rdFtcfeJJcoMGuKyAFFsQu+YBKu3IT1yLQq8vpd1tBlH6tZoObjwh98KW6DNM4BYNDmFyK+4HBHZD1mBDkGIpIMvPrVw3HQTOUHSFAEGS+egXLqN3OeLck9MyAH4Sw/UnRcQVVqF/qmWqac2ZEBWMi6U/xBZ23hZlsKTXIuFzf+7P03TlvvXiuP/FLk9PbtmRrsUc5ZxDslCc+ssMNE+dkhCMCzB27eUX5p52VaL3QrqtlTqoSlcJoMYqmOZOSvXyFTVI6EyC2tajTsJVR7Xy50bbshLvqtjhQDcvijEjMXisulrZ7NnLbROOgpGyacD2RxhutmG7xrrVUlfoYMhnO5/nHkY3EQdKX9DGe/SR9ppuANtITRgBnndZT4i/jHC2X7IbquZNRqs/+HXm6LUg0mh+K9U62z7/BDoByTVneXo0AIlG1mUM1vhlhqPM9NW1yZdVqLaa4w8nQXTfZKGu7xsxgcUAVjp7rhXyY3YNv+tNkHrBcpwKCk6Siw6LQ1kPePGp4Pfj/WOz6a2ZptlExZ31MAD1GohEYFdwXUQD/AqtV7arY31Ley09OFbj7uYNLVBJTuAyIuY8p+k7WaNSIAjDfp2tphhO11DwTHvnwp2bOLueOfYIjVQv3yc/uq7detRR8Mp49EPPRgLoooin86YCmspvS7vrA8IiBIxgsmcE1glpCj9HxncPnpJMuHQZPKGMg+2RB+6f5oHjcy/QRYROYrMEgPuPCnJb12BP7IMGBUwBuwyoRYN5KgMxpJZnncnrhcwMw8/HsIiMNaBXGs1PsnWGsT9ph1GgHJjR0BinHXbC+0UpUYaSXBXXM8TTwTQbqV7bCTzNQ/x98tcqNc2InaOF+SsiHJdqQkiDlKwpzoOwNc/eEBVDmP8fxVzPxFwrjtcco1kFsTsbcoE7X7vnxDdft6Nt
 tdZ7uyvY
 /H5MOlNM8cSJ3GeWzlXIFgryHJFijo43kgwpDNqIdUHUaCm/iw9SgGc3TFUyj6y9b+JiBRl/QNak5vz/Dor3K4fOAo1zIrlf6rOme7l3LMZlRJ0DQktU+n92R4F5xXszaE+1ZLVLj/ORx+7Pd0Tcp79fmy9anUZU/bGzQIoDxIyUZe67wXC1wL2CINuqYsorrV4U1UqNFAnpNQ4dhZSWc7AyjTe3pQFSpg6R/N52zMoAbqtgGQLnwkgPfzRRjflAkDT1CTP2p/sogW4fMXofJgBYIU1OyG0ejSs3+MUILVdb3qGwii32YljRdZNyFnut2BuDfBuJrk8dkvBWQqhMKIVRkrenmTFTnkzWRR3+SxjSXexBmBANCERygpWlRi7vYKspwoAgLB+7pQiEXGLIzKNHMpkxbiI3zlhuDN1CE2qyEaNAPKI0cWVg4+GQCSaDyQb0RWMc6QphFVpUqDUg4IOQ0R/mHyG0AFPBPO+u5W3BX6xfLepx+9ucubU5O/Bx/4fyA04tOl2Pi4IJqDyn7osv3Ztl2w05kkPFJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arijit Desai <arijit.desai@crusoe.ai>

DAMON_RECLAIM converts its min_age parameter (in microseconds) into
DAMOS min_age_region, which is in aggregation intervals, once when the
parameters are applied.  When autotune_monitoring_intervals is enabled,
the conversion uses the initial 100 ms aggregation interval, but the
auto-tuning soon grows the interval.  The region age threshold therefore
stays at the same number of aggregation intervals while each interval
becomes much longer.  For the default min_age of 120 seconds, the
threshold becomes 1,200 aggregation intervals, which is about 2.5 hours
once the aggregation interval grows to about 7.5 seconds.  As a result,
DAMON_RECLAIM reclaims almost nothing [1] in that setup.

Use a DAMOS_FILTER_TYPE_AGE_MS filter that rejects regions younger than
min_age instead, and set min_age_region to zero.  The filter compares
the region age converted with the current aggregation interval, so it
stays correct while the intervals change.  For fixed intervals, the
behavior is unchanged.  Regions rejected by the filter are not charged
to the quota and do not count as tried regions.

Keep accepting any min_age, as before.  If min_age is smaller than a
millisecond, add no filter, so every region is old enough.

Tested on a 16 vCPU / 62 GiB VM with a cold anonymous buffer plus 1 GiB
of hot anonymous memory, autotune_monitoring_intervals=Y, min_age=120 s
and watermarks forced active:

  kernel     cold buffer  10 min result
  unpatched  8 GiB        no region tried, nothing paged out
  unpatched  48 GiB       no region tried, nothing paged out
  patched    48 GiB       nothing paged out before 181 s, then
                          steady pageout (~1 GiB swapped out by
                          600 s, limited by the time quota)

The same age_ms filter based min_age was also tested with a DAMOS
pageout scheme set up via the DAMON sysfs interface, on a vLLM CPU
inference workload (3B model, 32 concurrent users, intervals
auto-tuning, min_age 120 s, 4 runs per setup).  Compared to no DAMON,
it reduced the vLLM worker's resident memory by about 1.8 GiB (of
18.4 GiB), at a cost of 0.2% output throughput and 0.3% inter-token
latency.  With the classic LRU instead of MGLRU, it reduced 1.55 GiB at
0.1% throughput and 0.1% latency cost.  The same scheme with min_age
converted to aggregation intervals once, as DAMON_RECLAIM does now,
reduced only 0.06 GiB.

[1] https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org

Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai
- Add a context to the initial issue sharing link.
- Drop verbose comment.
- Collect R-b: from SJ.
- Rebase to the latet mm-new.

 mm/damon/reclaim.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/mm/damon/reclaim.c b/mm/damon/reclaim.c
index a84cea070ec7..cb259391cd49 100644
--- a/mm/damon/reclaim.c
+++ b/mm/damon/reclaim.c
@@ -164,7 +164,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_reclaim_stat,
 static struct damon_ctx *ctx;
 static struct damon_target *target;
 
-static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
+static struct damos *damon_reclaim_new_scheme(void)
 {
 	struct damos_access_pattern pattern = {
 		/* Find regions having PAGE_SIZE or larger size */
@@ -173,8 +173,8 @@ static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
 		/* and not accessed at all */
 		.min_nr_accesses = 0,
 		.max_nr_accesses = 0,
-		/* for min_age or more micro-seconds */
-		.min_age_region = min_age / aggr_interval,
+		/* min_age is applied via a DAMOS_FILTER_TYPE_AGE_MS filter */
+		.min_age_region = 0,
 		.max_age_region = UINT_MAX,
 	};
 
@@ -227,7 +227,7 @@ static int damon_reclaim_apply_parameters(void)
 		goto out;
 
 	err = -ENOMEM;
-	scheme = damon_reclaim_new_scheme(attrs.aggr_interval);
+	scheme = damon_reclaim_new_scheme();
 	if (!scheme)
 		goto out;
 	damon_set_schemes(param_ctx, &scheme, 1);
@@ -249,6 +249,16 @@ static int damon_reclaim_apply_parameters(void)
 		damos_add_quota_goal(&scheme->quota, goal);
 	}
 
+	if (min_age >= USEC_PER_MSEC) {
+		filter = damos_new_filter(DAMOS_FILTER_TYPE_AGE_MS, true,
+				false);
+		if (!filter)
+			goto out;
+		filter->range_min = 0;
+		filter->range_max = min_age / USEC_PER_MSEC - 1;
+		damos_add_filter(scheme, filter);
+	}
+
 	if (skip_anon) {
 		filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, false);
 		if (!filter)
-- 
2.47.3

