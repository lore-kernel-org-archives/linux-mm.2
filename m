Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D493606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qr//2Q+U
Received: by kanga.kvack.org (Postfix)
	id 69CBA6B05E1; Wed,  2 Dec 2026 01:17:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64E006B060B; Wed,  2 Dec 2026 01:17:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 563BD6B0618; Wed,  2 Dec 2026 01:17:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2CAB96B05E1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:52 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 21E23C01E2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:51 +0000 (UTC)
X-FDA: 85498037142.23.E15741A
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1150E120005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:48 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Qr//2Q+U";
	spf=pass (imf29.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.61 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192269;
	b=e5Rs1QPyaB9D40DZAFzYYBx946q7FU0S4ajmJlBTKJ2TpsVnPqfxidxDlhckmMEZhvFW6Q
	BVTqlz15FqDnU1N/wBYc9divEO30Ev4LiashtR/aOexv6NrLSOyvdYdgHzhw4puCbyiYPf
	0ulp5ZJGe6RICiEHNk1UxxS+4MuUfjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q/plvpAyCtTl9+f1u1Z5ckJ1R48EPAPSiuqZfnYDWbA=;
	b=JpO1ahyUWVlGPP9CYC1MQodg/5s1sjQsZwOaQfGxFAmieYypBG7xRQmc2/S96gZpg2J1O6
	gjTJ/FTHImdgHJbPK34kjY2/jtRcXwCBSKYSV3gXfMrmA7AX8jQi1eHBSAFY1j+Dvy7708
	Os74QnVwRnhUtCr5kbeHcufl5XkN0gM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Qr//2Q+U";
	spf=pass (imf29.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.61 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yvr31JZQuy2/vHMqm4Kxt/XmkWyEhVQP09rLHgKsiyo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796192267; v=1; x=1796797067;
 b=Qr//2Q+U/K0j5eXCmC6jF3Uxvlukt9AWrPkLh793hOh5yHMayQpKNgRGX1mjwrrFif4xo19Y
 8u40ev8bR/ub41IcrQHvq+/lzUdEmhB60J7uW7fno/sq3cXsxxHvhDdajQZyO/NyEHWojoR/x7h
 /GZ/YvSjp/R4w0qFJqnXmia0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 8e86ec9d46c83dcf;
	Wed, 02 Dec 2026 06:17:47 +0000
X-Mizu-Trace-ID: 8e86ec9d46c83dcf
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH 3/4] mm/mglru: split reset_ctrl_pos() into _update and _reset
Date: Wed,  2 Dec 2026 14:17:17 +0800
Message-ID: <20261202061720.284064-4-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202061720.284064-1-baoquan.he@linux.dev>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 1150E120005
X-Rspam-User:
X-Stat-Signature: fhmn9zdmzcqc5n6m5kuzawn67mdbyb3i
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PP_MIME_FAKE_ASCII_TEXT,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796192268-507671
X-HE-Meta: U2FsdGVkX18O6x3BL/Lsl6RfKM4PvPoeqeDABA2Q9/eaKHVNcmdsvbFya2exY3eMValxo+7RELNele/mUdp1FbwC6fwKOaQMPpE45MBbXbB4h9RZibr1MF+4keLWvkD6E2cxRtONkqoAjYyZV1fMWUt0AcqvKGNBZtgvR1WV0G/DSCFnqO5txqIUpTG+8WtOJ4tNo1dtqV0wK3JkEj0ojkxuAZ00oIQ4n5rO6n2POE07OiOYD+oKxehqFfw2gn0Qi5KtQ/Grp8yRLQHbeWP+uP+GUjWZMe6H9xfH+oUnTJylrJwCurKGdudMhWYYBsXQrtYrdu0bs6b+ddOQdr545oWKvTjy7HyqUqmX2CyNCvhG0hS5RcGsWxQo4aUkM3WfMkEh5Cac6Qy15OrApZSLjiT3KhLx0YC3jZ9T9MG+T6K9SMbQrAEBTcQbNQD/w/h4pGIuKPGwXqb4H7U940ilxax1jCAA1XNU0V/NDBQg7QJvS8iW40ISjTLmUgdNPG5IfIadpBvOrNLNUTgryayu0XNGjiMr7Rb9Xo2bp84fHrYHY2rvhVQUxbK95eOBlGFRzC//9Tx4Q++FNe7nO8w6ODL4H55zAjaHIYNCo9W6Stsy4gzfxfUW4mh/AaKRtfi0i+MNvRV4szrwBfoCBsMlwpOhI+3p0wBpv81fPB4OVfRIfu9zPr6Poy3ftDhH5Dq451AIX5E6o0YRytsEYDB9V2cQmPnSUJIvRJyBDclZoD+3GhZ1ReakGTnR/8g0d+gOTsqDbxerX2s9q2VKj/wwB3lOMBvr/df3qJ3jVsZaCX61QXHgGRHyAcD3VeDoq/fiJH5+NW/O9rFyavpIA7lhjJdh+RmmOA6aayQE3SVVMw/Tuof5Z7weR2/CW5Xvq0BZ1dUXv6cabehuBbEjDKG5UYHQk7rlhUF30sVMSqDtN3D0C+ee268wIXLSFmZ1X0BzFF0iwPw1CwCJluC2JZq
 8liZ7iKW
 s0KhOh9aEOe9VLbF8AKMGC7xilELTcmeOiFu2UE93FSDGfG4NVrdH8fN3xXjrqwJq2wrt9Fud1W6L1peYr/sWSus5Cyjxc4uVdmqtBKj8gtFH6jadTqeGgA9bh+MzDOMLYGy9B7M2Ge2K+0/XfUa4JbRwkkuG7V7hv+1FvlypNePcKieRJAFAoEzxE+YK3T6oLW6+7PAywR7WubEDmimczR/S4HXtCppzj4bnuM3u9OBWYCEVOITL2xJ5WyzsbVawdEPVWoJXkeHEKw0zZkzlq8LI+Ons8kfkkH5AYIfq0kGmJqhe7uocue/MY5UuidIicorX01tDse2aIHhl6FQwxCVx7Hf6jckQR+j/ihn5cMOhI9bBY/u1IeCWC6MgRAGvsBOxSQ6VUr8AYoKJbu+liu3LIUiMTbJWfUmk3zw4ijTpH5zTkmjmJwHpyoLTZOvy+9+bHx5LXaBJRbR8oxut3hhQT2bSAvenYlYVtg5456MhDrqOStvX0Qv4PNSCP45MVWsZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

The single function reset_ctrl_pos() handled two opposite operations
controlled by a boolean 'carryover' flag:

- carryover=true: fold retiring generation stats into the EMA,
  and optionally clear the slot (from inc_min_seq)
- carryover=false: clear the slot for a new generation
  (from inc_max_seq)

The boolean also controlled which seq to use (min_seq or max_seq+1)
and whether to early-return. This made the logic unnecessarily twisted.

Split it into two self-explanatory functions:

- lru_gen_update_ctrl(): fold stats into EMA when retiring an
  old generation; also clears the single history slot when
  NR_HIST_GENS==1.

- lru_gen_reset_ctrl(): clear the slot for the upcoming new
  generation; no-op when NR_HIST_GENS==1 since _update already
  handled it.

No functional change.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/vmscan.c | 76 +++++++++++++++++++++++++++++++++++------------------
 1 file changed, 50 insertions(+), 26 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ab5ba9997bd5..9211ffcdcea9 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3262,42 +3262,66 @@ static void __noipa read_ctrl_pos(struct lruvec *lruvec, int type, int tier_min,
 	}
 }
 
-static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
+/*
+ * Fold the retiring generation's controller statistics into the running
+ * exponential moving average. Called when evicting an old generation
+ * (from inc_min_seq and try_to_inc_min_seq).
+ *
+ * With NR_HIST_GENS==1, the single slot must also be cleared for reuse.
+ */
+static void lru_gen_update_ctrl(struct lruvec *lruvec, int type)
 {
-	int hist, tier;
+	int tier;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
-	bool clear = carryover ? NR_HIST_GENS == 1 : NR_HIST_GENS > 1;
-	unsigned long seq = carryover ? lrugen->min_seq[type] : lrugen->max_seq + 1;
+	int hist_idx = lru_hist_from_seq(lrugen->min_seq[type]);
 
 	lockdep_assert_held(&lruvec->lru_lock);
 
-	if (!carryover && !clear)
-		return;
-
-	hist = lru_hist_from_seq(seq);
-
 	for (tier = 0; tier < MAX_NR_TIERS; tier++) {
-		if (carryover) {
-			unsigned long sum;
+		unsigned long sum;
 
-			sum = lrugen->avg_refaulted[type][tier] +
-			      atomic_long_read(&lrugen->refaulted[hist][type][tier]);
-			WRITE_ONCE(lrugen->avg_refaulted[type][tier], sum / 2);
+		sum = lrugen->avg_refaulted[type][tier] +
+		      atomic_long_read(&lrugen->refaulted[hist_idx][type][tier]);
+		WRITE_ONCE(lrugen->avg_refaulted[type][tier], sum / 2);
 
-			sum = lrugen->avg_total[type][tier] +
-			      lrugen->protected[hist][type][tier] +
-			      atomic_long_read(&lrugen->evicted[hist][type][tier]);
-			WRITE_ONCE(lrugen->avg_total[type][tier], sum / 2);
-		}
+		sum = lrugen->avg_total[type][tier] +
+		      lrugen->protected[hist_idx][type][tier] +
+		      atomic_long_read(&lrugen->evicted[hist_idx][type][tier]);
+		WRITE_ONCE(lrugen->avg_total[type][tier], sum / 2);
 
-		if (clear) {
-			atomic_long_set(&lrugen->refaulted[hist][type][tier], 0);
-			atomic_long_set(&lrugen->evicted[hist][type][tier], 0);
-			WRITE_ONCE(lrugen->protected[hist][type][tier], 0);
+		if (NR_HIST_GENS == 1) {
+			atomic_long_set(&lrugen->refaulted[hist_idx][type][tier], 0);
+			atomic_long_set(&lrugen->evicted[hist_idx][type][tier], 0);
+			WRITE_ONCE(lrugen->protected[hist_idx][type][tier], 0);
 		}
 	}
 }
 
+/*
+ * Clear the controller statistics slot for the upcoming new generation.
+ * Called when opening a new generation (from inc_max_seq).
+ *
+ * With NR_HIST_GENS==1, there is nothing to do — the single slot was
+ * already cleared by lru_gen_update_ctrl().
+ */
+static void lru_gen_reset_ctrl(struct lruvec *lruvec, int type)
+{
+	int tier;
+	struct lru_gen_folio *lrugen = &lruvec->lrugen;
+	int hist_idx = lru_hist_from_seq(lrugen->max_seq + 1);
+
+	lockdep_assert_held(&lruvec->lru_lock);
+
+	if (NR_HIST_GENS == 1)
+		return;
+
+	for (tier = 0; tier < MAX_NR_TIERS; tier++) {
+		atomic_long_set(&lrugen->refaulted[hist_idx][type][tier], 0);
+		atomic_long_set(&lrugen->evicted[hist_idx][type][tier], 0);
+		WRITE_ONCE(lrugen->protected[hist_idx][type][tier], 0);
+	}
+}
+
 static bool should_reclaim(struct ctrl_pos *sp, struct ctrl_pos *pv)
 {
 	/*
@@ -4045,7 +4069,7 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 			return false;
 	}
 advance:
-	reset_ctrl_pos(lruvec, type, true);
+	lru_gen_update_ctrl(lruvec, type);
 	WRITE_ONCE(lrugen->min_seq[type], lrugen->min_seq[type] + 1);
 
 	return true;
@@ -4111,7 +4135,7 @@ static void try_to_inc_min_seq(struct lruvec *lruvec, int swappiness)
 		if (min_seq[type] <= lrugen->min_seq[type])
 			continue;
 
-		reset_ctrl_pos(lruvec, type, true);
+		lru_gen_update_ctrl(lruvec, type);
 		WRITE_ONCE(lrugen->min_seq[type], min_seq[type]);
 	}
 }
@@ -4170,7 +4194,7 @@ static bool inc_max_seq(struct lruvec *lruvec, unsigned long seq, int swappiness
 	}
 
 	for (type = 0; type < ANON_AND_FILE; type++)
-		reset_ctrl_pos(lruvec, type, false);
+		lru_gen_reset_ctrl(lruvec, type);
 
 	WRITE_ONCE(lrugen->timestamps[next], jiffies);
 	/* make sure preceding modifications appear */
-- 
2.52.0


