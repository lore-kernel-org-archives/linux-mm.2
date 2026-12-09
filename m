Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F889606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=agGfcYc+
Received: by kanga.kvack.org (Postfix)
	id D60D76B05B7; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D38196B05B9; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4E416B05BA; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 484946B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:47:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BC1D6C0146
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:31 +0000 (UTC)
X-FDA: 85523211102.14.E2DB4AE
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf26.hostedemail.com (Postfix) with ESMTP id D12A314000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:47:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=agGfcYc+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3YN0YawgKCN0RSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3YN0YawgKCN0RSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791649;
	b=2VVd/L8qT/pkyRey9iR+s2JBSMMweJZ8XXmxdYqXLreI8oj8jR5wvZIRX3i3+xRR2mGuDV
	AVS6hBWDqKPFFqk4HDVK52JS7kQnqqG4RNuqOdF1iNxDAEeFI1pvEveqp6xdg51SfwVi0h
	RUj9oeGKVah9w2oaRtB7J2tosDRPo6g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1D8/Cp7yL/QK0jSB3NzOpvkOUxO0JTvsEN1Jo0HcTT4=;
	b=UIVWesb5+NGMeXZrdbk0Ql1ugeWYADR9Ez02cOgVFU7TXYAAz1OMli2WwVg35emJAdhPTn
	etlW5N2QMmkowdnWZzlBBZSB04yInqCSnRVDsj+X6Q/Xau8B/td2riXdNOUxUHE7AT+4B2
	ro8lCD2CENhI6or8A+SDLvTmQKUfJMU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=agGfcYc+;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3YN0YawgKCN0RSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3YN0YawgKCN0RSDUDMRCFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--stevensd.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3875029077eso2063073eec.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791649; x=1797396449; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1D8/Cp7yL/QK0jSB3NzOpvkOUxO0JTvsEN1Jo0HcTT4=;
        b=agGfcYc+hGp7U5hf/SBe/Uoo/EvKg1X7uFli1KrFfCkZMsd6VqYXfLLCzBWNHr+o8x
         jS4heOqVyys6VDm6g9k6I6W0B3fCvzeGp97OGOzDHtDFx8zGXCUoXRThyaNlnmvKQNKc
         cgb43G1oAB05ZDHsU1VfIGkcjIVTnJIzK8YZFZqp8+06UN93+oZJQFYMl8Z6aathrp31
         S2PCE2KXnx0llXsWcUlj3grXher8htbsNzIHxHzjHmka/1vmqm4OpS4pd/GN6jI7jL58
         VInGVD8JcUtjSnPSIwyazbzmEM3UfI3TahjIftLF3I1aKwGe13wyJCfmiyj0RUQSf1gJ
         wOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791649; x=1797396449;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1D8/Cp7yL/QK0jSB3NzOpvkOUxO0JTvsEN1Jo0HcTT4=;
        b=xqrsbIIvNtmNqoLn0Gdo1tDVXKlwY0OsEVuoOXBeKlrklIbngJ4S3zy6RRwez+8mRl
         qHQqITicIawvtDZZBIIZ9Du58nGNGOwP6CBdonlU/0IaIBcOdpRjmVr+IRhCRzbhzfS0
         j5aV3jRqBb7gbqhVmguG9rtq5/7I0716exVlcax55SjSsP70jhgLOzmMwFK6fJ8j7wjB
         OM/sDfZRfzDp3B7mldW99GIkPJ7Pp+DeMVsfIo9Nzlh7auf52jfj7Jz3V29XxyQp5rVv
         rMd4k1OyGNXN0bm3BoToYSlkqp/l2bY9BYV//hL+DhSK1xTlkrEPVDhmIqnz7KgWhQUs
         NWdQ==
X-Forwarded-Encrypted: i=1; AL+hErFx88HzJKP7doZvH3QtBYGmAsuEdkG3gySXvHQKg3am6oz8M9HklouOoyUWVzp1qg0FwwWa0TNbXw==@kvack.org
X-Gm-Message-State: AB4q+uFM0bR7rVuvapb+2VxSN8YIcFjgCzOA8IWWwVAlg80DOI8xMK6U
	oPQNJL1+Gj34X6r1HypSSblPXK9+UAZw+QOkpsfwzrjobXGQRnWjQSFZ1ISTROqf58luvzpZavC
	tjMCHZ5XgEhpSEw==
X-Received: from dybmh37.prod.google.com ([2002:a05:7301:f25:b0:386:95bc:ec27])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:df47:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389bc31a0b9mr1553299eec.8.1796791648400;
 Tue, 08 Dec 2026 20:47:28 -0800 (PST)
Date: Tue, 08 Dec 2026 20:47:10 -0800
In-Reply-To: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791644; l=5088;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=lmdFuB+Gf1gv9kss9YjcE4CO1/JTriPom3sY4Dn7tfI=; b=exJKohaQrl9Vpg7VhAEdjIB2SA484sAXNrbbGYkMMnUlZS0kjBGYcNGdadotZXgYFGMRXlx3W
 VYSBT6Ag/1aBwf5acpnYUV7LuJVnKccBThIR7HTDCy1Tj9qGGcS9SaV
X-Mailer: b4 0.14.3
Message-ID: <20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@google.com>
Subject: [PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is observed
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org
Cc: Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>, 
	David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: a8y43nuo4fnmdiirb76hp4ja8juafxnq
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D12A314000C
X-HE-Tag: 1796791649-944076
X-HE-Meta: U2FsdGVkX1/o2m/e7JOTFTbqWRCRUm0rcv4gfmSvHr++7ieIG3F7sxJchGLMjbi5UHNf8TEwV0x+/74S+jFh00tuPbo7I5nSb4Js+LeyjIlyutXDuBfayDWt5eLDr9x1Isd3o9fb1clG2bJF3OYjEnYMV8yDY2KS5TmCw/IO5C5H7BG3Oi/X4VMRMsKLyM3U08rOObf+zZgp6CDeGMNAj4zgrYLJhPJtPU7LcFt6YLhUQ4QhjiGnboPZ69n5d+d3jizv/rfrp34aY3wPd4QKSzEebuy2v5YEgldYM0NgN2IpCMJbhXCQc/fcp0KIuhLOJ4X46gPLUYObLCZ1Khb3nv6uA7Jtt85u6xu1+OEgc7a06crNIj5HtkfLMmK21scvORdPNE/84cidtA0ydPPxH4IJdrC1vVaaHyl4U1miiz1fJBCifVPnbLrpkDNNNCx8xtGC/kH20NXlWjGNiVh8KrIRBPG/M3u+b9g4+MoUeJuMKkBKGq8P5ZEtqxUbevyI70kdGa7irwJU/MkcMJ4db8K3vmbufRn9AXRXoVeDaDNxtO5utkN4KPHAQV3COtWzYbqdvoC/zaYtXvDEyklnRJy0YOR+BDlo3XyWtRRIJcXeTCqI1aQFVKrK5scPJiRtfZ/5V03esWMc4ytGrr1o4SZImJTDzS1vhnT/whe4tP4QUBSdpKCachCwxYdo3sONfBkGZz50FYCX+19EjlhKUWvEpWgWTQEJ0LRhglrkMrOe0t4pBmviA/JuMrhG2UaKRZl6LSW/IAM5goZxIy1OWJYqAQQq0iKVz3KAj1F1Lkjf9pn1EAJ6UvUrQNev8yqUPm/NMjFjztCRVzHEmd1gly/kT/Y77Z2bEjwRV4qR2yj53mQc4AfCLfincH8GsCoYLCXaXuozQPUvLoUyBuuEFnk/SA51RzKUtbC+UixTAlLj07vQkxplpPy2alX0h+dxWCIY3MXPxwBaM0tY4EG
 INDrQZGA
 grW35Nvp3mBPrS9k2Bx9k0HxOCzdxk1T9sEg5KK+domOI0n1uVY1l1ItPb1XSR+cqj3c75Ji7dlHoKkjrtfU3BfiWO3WonPfcPogxUG6x0IHpmv7S0DYISoXbr09u2TGunZanU7L4aQFLA5DGorJEo1p2MCZyVwJHfob16a3i+qCqMPTJrZHsKkjLTzevwWfbzFMCQTfSk22ZCCOONGVpq46+jxgXWeUpNWbO4DaSxVrD+2b39l6gbgjD5lwe8fDPH8WYrq1KdjNzfSE2rQUAq8hgQ2HZpM6szYTqoWge2zeAFRjObVS4FFUV+Z4AoqjikryXbwDHDHLRLuYefpHE3X5DPelE4g7PkSxEHXRO21SiXXui0HZJ3eLYANkEwjmca11xh4dwOpMY/56Oe3Y9RkQnwQH8smyp2duB+pG454YauuvJnYe+8xFxEMuEluhwIlqLcxi17d7fOZ18B4iqsOFOAFpF3bLOpW1oaKYNmlW8MeKnyabAqATw1cZDrYPBGF86cUFbEw+HvOJYOMPAfCl7sA6nLeqLRDsquZFNRiwYLxOrPeI5Zl5uplQQBB1WurMaVvgENt9D0Ts5GtTrR6a0LaXZidr+I95A4R0nLAr/c/ScgOjA2LqnJlS2XDNsOiEE5P85aeC/7amPkEpA06UbKCYmbT1M8tLLz0BtB+S59yC8ZMnGZjYyvjXDyq49YzNDalFv0AK7HhH/qt1rnuWycH5/Fp9/H0puOr4gBEH28MVAYmeBldP+H38kANEGYvFkbTLe7T7Jru+u/g8zuvyHig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make all threads which observe aging try to rotate the memcg to the
young LRU generation, instead of waiting for the thread which finished
try_to_inc_max_seq() to do the rotation. This prevents a memcg with
MIN_NR_GENS gens from sitting as the last memcg in a memcg generation
and stalling reclaim until the thread that aged it finishes executing
inc_max_seq().

This raises an issue where two threads concurrently reclaiming from the
last memcg in generation gen could rotate it into gen + 1 and then
immediately into gen + 2. The double rotation issue is not a new
problem, but it does become significantly more frequent. To fix it, tie
memcg rotation operations to the memcg lru generation which produced
them and skip operations originating from stale memcg lru generations.

Signed-off-by: David Stevens <stevensd@google.com>
---
 mm/vmscan.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..a2b267f0c4a4 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4757,7 +4757,7 @@ static void lru_gen_del_memcg(struct lru_gen_memcg *memcg_lru,
 	hlist_nulls_del_init_rcu(&lrugen->list);
 }
 
-static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op)
+static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op, unsigned long src_seq)
 {
 	int seg;
 	int old, new;
@@ -4767,6 +4767,9 @@ static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op)
 
 	spin_lock_irqsave(&pgdat->memcg_lru.lock, flags);
 
+	if (src_seq != pgdat->memcg_lru.seq)
+		goto unlock;
+
 	VM_WARN_ON_ONCE(hlist_nulls_unhashed(&lruvec->lrugen.list));
 
 	seg = 0;
@@ -5555,7 +5558,7 @@ static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	unsigned long nr[ANON_AND_FILE];
-	bool need_rotate = false, should_age = false, retried = false;
+	bool should_age = false, retried = false;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	/*
@@ -5586,10 +5589,8 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 		unsigned long new_seq;
 		long scanned;
 
-		if (mem_cgroup_below_min(sc->target_mem_cgroup, memcg)) {
-			need_rotate = true;
-			break;
-		}
+		if (mem_cgroup_below_min(sc->target_mem_cgroup, memcg))
+			return true;
 
 		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH, &drained);
 
@@ -5612,8 +5613,7 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 		allow_drained_age &= !do_drained_age;
 		if (do_drained_age || should_run_aging(lruvec, new_seq, sc, swappiness)) {
 			trace_mm_mglru_aging(lruvec, sc, swappiness);
-			if (try_to_inc_max_seq(lruvec, new_seq, swappiness, false))
-				need_rotate = true;
+			try_to_inc_max_seq(lruvec, new_seq, swappiness, false);
 			should_age = true;
 		}
 
@@ -5627,7 +5627,7 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 		cond_resched();
 	}
 
-	return need_rotate;
+	return should_age;
 }
 
 static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
@@ -5687,8 +5687,9 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	struct lru_gen_folio *lrugen;
 	struct mem_cgroup *memcg;
 	struct hlist_nulls_node *pos;
+	unsigned long memcg_lru_seq = READ_ONCE(pgdat->memcg_lru.seq);
 
-	gen = get_memcg_gen(READ_ONCE(pgdat->memcg_lru.seq));
+	gen = get_memcg_gen(memcg_lru_seq);
 	bin = first_bin = get_random_u32_below(MEMCG_NR_BINS);
 restart:
 	/* Yield between bins/retries that contain only skipped entries. */
@@ -5701,7 +5702,7 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 
 	hlist_nulls_for_each_entry_rcu(lrugen, pos, &pgdat->memcg_lru.fifo[gen][bin], list) {
 		if (op) {
-			lru_gen_rotate_memcg(lruvec, op);
+			lru_gen_rotate_memcg(lruvec, op, memcg_lru_seq);
 			op = 0;
 		}
 
@@ -5741,7 +5742,7 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	rcu_read_unlock();
 
 	if (op)
-		lru_gen_rotate_memcg(lruvec, op);
+		lru_gen_rotate_memcg(lruvec, op, memcg_lru_seq);
 
 	mem_cgroup_put(memcg);
 
@@ -5760,6 +5761,8 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 
 static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
+	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
+	unsigned long memcg_lru_seq = READ_ONCE(pgdat->memcg_lru.seq);
 	struct blk_plug plug;
 
 	VM_WARN_ON_ONCE(root_reclaim(sc));
@@ -5772,7 +5775,7 @@ static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc
 	set_mm_walk(NULL, sc->proactive);
 
 	if (try_to_shrink_lruvec(lruvec, sc))
-		lru_gen_rotate_memcg(lruvec, MEMCG_LRU_YOUNG);
+		lru_gen_rotate_memcg(lruvec, MEMCG_LRU_YOUNG, memcg_lru_seq);
 
 	clear_mm_walk();
 

-- 
2.56.1.987.g2ec0ab4260-goog


