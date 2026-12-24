Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFBF0606A320
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W4imQsYV
Received: by kanga.kvack.org (Postfix)
	id A0BAD6B00EF; Thu, 24 Dec 2026 03:29:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BB836B05B0; Thu, 24 Dec 2026 03:29:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85ECA6B05B4; Thu, 24 Dec 2026 03:29:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1AE3E6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:29:33 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 831A31A0B41
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:29:32 +0000 (UTC)
X-FDA: 85578202584.19.FA19327
Received: from out-146.mta1.migadu.com (out-146.mta1.migadu.com [95.215.58.146])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6CCB180002
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:29:30 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W4imQsYV;
	spf=pass (imf02.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.146 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798100971;
	b=tUjx/OTcP04Omm4qRWzIlBMfIYiWtnxGssEJinABKtE9Uyi7Jkl5f8uLTIoVsQefFvwh/y
	/yX18k9I0YUcDKx6SZSW9bPmfhU8CEz6YWx6o11xebGqdzKX8/E5LIrq4TxtGKhml4Tqi7
	3j+6PlIoqHjt+VIlkc3DyW9TNlidJeQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798100971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=y+ZYznJm4sudoUIpVh2OQAZTKFMSGusu3LDLK0PvXUk=;
	b=o9qfeYsV6rLnjuqPAgjWRvY5CC3QWCMz6afIzOHlJzIofqPjWBv/vgm43sb8RWRuLBWbCX
	k2P1VEbjjmTT1IjsDcWSEH+iCm8WKyAC9ECGw/QPBOeATZ0pzqVC1Gb/pcZSWsSnerQpIp
	3myINf8Es6DVL+7h/kSx5p0Yk95UmOI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W4imQsYV;
	spf=pass (imf02.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.146 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Q3WawLkyg0OCwOL1GnU8lz6slDqzgmgAyVyB0K23xEw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798100968; v=1; x=1798705768;
 b=W4imQsYV+DKQUGht9aDQrvmiiBT7bJa21p2J08kWgbhvctOZWmlFu2+B/ylFvsB8JCR+GSRl
 NiO7kNSOgPwSco92C1SNV0AejES2fDefmRZdI1rhFv6p+p3YUgzAYCTfx0cUecXHZQDyVuYh9mD
 L7exFlz1fmnQZaHTuearXQeU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5658fce3cb0dfd56;
	Thu, 24 Dec 2026 08:29:28 +0000
X-Mizu-Trace-ID: 5658fce3cb0dfd56
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Koichiro Den <koichiro.den@canonical.com>,
	Yuanchu Xie <yuanchu@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH] mm: vmscan: hardcode MIN_LRU_BATCH in evict_folio_lists()
Date: Thu, 24 Dec 2026 16:29:01 +0800
Message-ID: <20261224082902.65005-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6CCB180002
X-Rspam-User:
X-Stat-Signature: u95o4db5kd5b9tj6wp8cug61h9zzity6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798100970-206347
X-HE-Meta: U2FsdGVkX1/4u3Vp7mdTHyXBoj8xdu4YuYEslAXlcf0c08WGZ/M5Y9xOyuILX3Obc6HnARgTa01OKd8Yt/PfeuayRJzE3bHqyciw8BZgA9TZSafBx7ar3IcefSW7cnD2cOnNbEB7RYSA7yGS/9fNcJpztLNEQ+vCKW3Az4uAsYyWWQnaav1z5REvX43fwzLIUDkVBsB0jSLXn7slglqEexV3Ru+vCWY3YN/kfVZlzC/FL0XbvN9jzQYEMOOT7BZaFqaG7sTHLfrpk5fEuW3nO4lTmb6cMf37BXPNDMZ/5tfiV+0YZs4ED5sd48UzU/UB6Ha8Kb0Cu8jwcKXgbUgLF3GusdzqjbfPsrWe5964HJOYSvwW1F+Vu8SCF9DuWP0X//lQJ/wn34CztLL051U2vx7442IIUgJetsq9l5C0wX0+XjC+04P7zpqL7MxZ+HEuXGl4D7veJXjNhF6wHtStgou/eT0FlmqbzGLp7jqEO7JumfT5L/HUhPkc5Or4sjAe1jUWZCACc7JPsGsMg5jiutHKcqx4by3mPv876w/B8Kpfed9edFnTbkwAW+GzWOxJqrHtsrkg4kaIH6XyHAdE59F1bGal/N2JA8HHz1JRRFSz2Q9o9EBNjUsJ2n/OI/WsdK3BqJXpN+pCdaAoHELhzuljAQs9db7EZcjHp3nlhxI2io5fYdgoqJniQVLMWzWEf7pUP66OqlSmpAHaDjFEYit0T795i7+aVNYNOPuXyXLIsv4QUhhWWfilSgB/AqSK+42ncBE+LIylozMTvDWPsFryozScWUJ3riaeLbOWHbm45aBFZU6qVnwsEiZB7WyFWt+qUiV1FvVRt9IWkjCw55BQAPH6ss90BLAohuffacokKz+cpzW01XJNpTgOtAfzAZRH9xkPKUzBwtJdATRrhzptgeKV7SRLrMopqndA//FOrVg0JCo2XZQ9Ec5b6KqPwngOtOA9J9SxpxYp/GH
 d396hIvF
 7jVVCpaYUziV6JCFqPZtgTgYQgFuoZBzNoBXkGA4MWSyCOAnPEOwMEB6a9Y1cr8yjjrrz+Y5JyHJN+tw+U4oozPOn0r3XosDMFuXstgvu/A4k+/oRiXRTkmNfwQwayDKMGXunuK2efh+oc9GdYZ790DrXN81jOhSjDqNNjyO8zNAyHkMPtyP8gdRT7/Ca3Q/+Yac4um8iZp1z2KajgEhnsds8TzUc7Y0d6K4dV4AS4IpBbP3FqOTSt+tp/CzCgJC6UegZOBtzF3lhYcOsxnJeS24tJ0TrpW1BmDXSJcBM6Eq6Ay4OepDyfBlhnn485iNPQTAN4Az8JfKACu9y5X1MdIXnd8ErzxeQauPg4/GnNncUeiEeoGgTZEe5pV5shyCmghGpKHkKxb4lpZFa8e3epuvEOo9qCA1u5aaiEwQ59WqbYScRVPsMjH3X30bKppPss9fmL+DLH3ktE6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

run_eviction() passed MAX_LRU_BATCH (4096 pages) while
try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages), allowing the
debugfs lru_gen interface to hold the LRU lock for up to 64x longer
per scan pass and overshoot nr_to_reclaim before the outer loop checks
progress.

Both callers now use the same batch limit, so drop the max_batch
parameter and hardcode MIN_LRU_BATCH inside evict_folio_lists().  The
outer while loop in run_eviction() iterates until nr_to_reclaim is
satisfied, so total reclaim throughput is unchanged.

Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for memcg when MGLRU is enabled")
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/vmscan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..1163102fae92 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5461,7 +5461,7 @@ static bool should_abort_scan(struct lruvec *lruvec, struct scan_control *sc)
 
 static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 			     struct scan_control *sc, int swappiness,
-			     unsigned long max_batch, bool *drained)
+			     bool *drained)
 {
 	int type;
 	unsigned long batch, scanned, total_scanned = 0;
@@ -5474,7 +5474,7 @@ static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 		if (!nr_to_scan[type])
 			continue;
 
-		batch = min(nr_to_scan[type], max_batch);
+		batch = min(nr_to_scan[type], MIN_LRU_BATCH);
 		scanned = evict_folios(batch, lruvec, sc, type, swappiness);
 
 		if (drained && !scanned)
@@ -5530,7 +5530,7 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 			break;
 		}
 
-		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH, &drained);
+		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, &drained);
 
 		if (should_abort_scan(lruvec, sc))
 			break;
@@ -6213,7 +6213,7 @@ static int run_eviction(struct lruvec *lruvec, unsigned long seq, struct scan_co
 		lru_gen_balance_scan(lruvec, sc, swappiness,
 				     nr_to_reclaim - sc->nr_reclaimed, nr_to_scan);
 
-		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BATCH, NULL))
+		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, NULL))
 			return 0;
 
 		cond_resched();
-- 
2.53.0


