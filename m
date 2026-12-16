Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D2FB606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=KERKs+LE
Received: by kanga.kvack.org (Postfix)
	id 715556B05BC; Wed, 16 Dec 2026 03:48:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E61C6B05BD; Wed, 16 Dec 2026 03:48:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FC056B05BE; Wed, 16 Dec 2026 03:48:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D9FB6B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:48:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1C05F4097C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:48:00 +0000 (UTC)
X-FDA: 85549218720.03.A883D7E
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7DDA41C0016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:47:56 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=KERKs+LE;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410878;
	b=LYvuiMJuj+O+OJq49BjkMEGua0vsRYMIcGJyWmPhPby+yuC/wTZo/4qKRwZerRmPouNBQr
	OExmhT3j4Mn6Kq6PVrJHezx5ZSWAomaVWOv5pd6ceMfdIluYhk3EtVBSnuTpyalG2Yfnob
	Z+foXZdlwKX5nP6ACGeqMzenlAwoHJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rnI8M/ykkn2YD5oD0fGjS1dM8GWYFgJwNaXtUH0tFRs=;
	b=sMAhwnpVbvY5Xug+/gKRf2c91B5YxDzHOG8teBvC2ibavVIj/GcbFarTzKhTwTvk6I/W6D
	K61hGnFkLqr70oXp5VpcNNfBrppv4+/oqBUZ4S1kiZ9AR4zVQj5GkiWk0cV1KU3NTenk3u
	QZANXdqRCovWsIx7S07VCVL2CXNuSUM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=KERKs+LE;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410866; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rnI8M/ykkn2YD5oD0fGjS1dM8GWYFgJwNaXtUH0tFRs=;
 b=KERKs+LEKtXHVBE3dd3v0/hD+5Oq24dQuNHz88kV4GvwbHE/uAqS2JgL4J4FG4vQ5bwddu
 jHkJgZJHMU+VWkx1VfU6IyK2RGba2xvgys3JRSBsko6jCuRCA5OHiHwvkLvticuk1RkXzG
 x7tYhB6Pm6rYQZxVMP5xUdWkvdMlsQ8ckSEfLfqksHeW+aC3+TmZ0eGgyandmI5EYdDuVi
 K7QMLEsz2VImGatld0u6dZ23qs5gPI+voliJNGSYsOG8dhZNcRuFulI1iI+j4WbSJQjuhF
 SvtWwHy4B7Q9wLwjPSc7bq91MSg2akUEA6nzgFI2YRQgmo5Z0RAODiFLqNxQiw==
Content-Transfer-Encoding: 7bit
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-Id: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Sashiko" <sashiko-bot@kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:47:12 +0800
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Lms-Return-Path: <lba+26b225030+5b6d4b+kvack.org+liuxiang.277@bytedance.com>
Subject: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during boosted reclaim
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
X-Stat-Signature: wb8yd34a1krikphc9c6nhohfyu7zo45j
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7DDA41C0016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797410876-754271
X-HE-Meta: U2FsdGVkX19Mb6+WhA96XvLiOYUX4hcGQm0nfVc0JpRZX6w/79n/m9OAIC+4CnoxSCC4oxr65GwajfKBghnF3iNCHaFQS88F7Jz/VLkCKzQZQClTBGIYPNNdUA6UFB43TPCC2aXuhZ6v1Up5qTQDxyC/z9B7JdQzHAR+0PFFyyon0JQMZZyqVbOAx/bvqqGcuXNS73oNexFJ+LxlAD+RGakXkqmiIma3RPwKcBiNEFc8ABSW7ZMwqNSoMtLOEEz0FctVShb/yFG17Mr4VrNzPvVZjOhN/kRVsqOHJ0I9WE7vLHj6ZNt8wv4mlU98ctPtANkTAa0gk0cywKEaY5xfpl543U0ogAaDeD092ck/tD7tc3ZY6ywwo3roQWIOMD/83RLiVQl1PlYVvNmhzQfFk3akOV1qo26yv+CKyTb0TDZxjtW5Lj3idRoT88AX0VWeUklmq5EJ7D6+sJ9fAATtvyGH77Nf6OYW7LRkUmUV1c8JHAVOVgv+5uy6ZWJzeW/ZPxA1lyaWxnVcy8YbSwbVV+jGmQaTpw5syNoK6DgKvV5WYezBoJIPrfoUPA0t5ICpCRbM4O/Eq8yLeL2r8PdDedcvfqscBM7/tqUeaWd0MNYAWWYHrBAsFUj9zk6u3bvXiGIiBqA1bHBh8+Fa5g56uTsvq7qxQPJOy+GgdTLztskz00t053G1tBMgQhVe+JAmOfZ0HASANlrwm6+qruyBqXNS7wjPaUylcMgK0XIm07kYQ9NjvEVE0LlT/uZUEQ2k2ApkbGuEyN4JTOf0fWvxKa+DaFhF+WO9mHsVt+p1Yq4U4bgkc+MUjuGGXbFl+hvyl/OG+9dkVHiwgukpnJrzumbEcUFa0hU7Y+GdsZkuz3KSdyhU9EwaT4uk67ads6fUXG1wU5d1gG3Ufw5NORBbDMzp0UzxXVJte4XqoArtktoCBBMQtLjs7sv+jTizBsCqUx53dapj0jCKrFwHfsm
 QWk+0Jlg
 3+OtFYzKj81dHc/bb0JXxbiAIeRaYKw5HpE5pwnhtfgvrU5uyRYn1/3eeSycfFr2Id99bZFfXQVz5opyQdg7Smgb06lG0iIFXWQ4/kxPGliSCPP/AKCwUcFbtLjGERBDxiizGM56mgZLxka76+S1scoySwywQ+DufTJB7vJxYpD2XsbPu2N9OkmAjOXxECa1w3Cqx/xEZRkpcnvCfa15P6LWZlWkmVo014a6LFgAKS4a0oES2k31+iikPVm4WptzFHuFUEG0qnDX64o56N2eiPBUJ2H+qqzeHQlL0VltliHIRNLN40feecfl7+Lvg3paJVFh05Ek5YqJi6PBqZSpVRzCQ4+ju/RRzaIggtrjCz8TQY30gRFwj4bZrwtD81edq+xw2pJPlxcNJF8TqDi3nByjGtuIDtl3vsWhghjzYaIpRTE3J5sUJiBLFNtUCAaFvrcgp0+pDmsGgEFqetF6fIYuJeXajmSY26IpFYSjgQnWOdZKdjv1G8R8cSDEqmBk+CDZfwpSsi8Sl4ebvYjDIYigI1q+PW6XXBKWY+34giwPCt9X3aLZ8+e9wntdR7Nh3QimHCzQmcsZmBuBQNeNmLKgECN7a2HX3muZPEKdUTDMNcNI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation"), lru_gen_age_node() returned early when
sc->priority == DEF_PRIORITY.  Because boosted reclaim exits after the
first pass (at DEF_PRIORITY) when no pages are reclaimed,
lru_gen_age_node() never ran its min_ttl OOM check during boosted
reclaim.  That commit removed the early return so that protection is
always calculated on the first pass, inadvertently exposing boosted
reclaim to the min_ttl OOM check.

In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
only when pgdat_balanced() is already true (if the node is actually
imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
reclaim).  For boosted reclaim, balance_pgdat() clears both
sc->may_writepage and sc->may_swap before calling kswapd_age_node().
Immediately afterward, lru_gen_shrink_node() bails out via:

	if (!sc->may_writepage || !sc->may_unmap)
		goto done;

without scanning any memcg, and balance_pgdat() breaks out of the loop
because no pages were reclaimed for the boost.

However, because lru_gen_age_node() still runs with sc->may_swap == 0,
get_swappiness() returns 0 and all anonymous folios are ignored.  As
also described in the Sashiko bug report:

  "Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0)
  on an already-balanced node, balance_pgdat() clears sc.may_writepage
  and sc.may_swap.  Unlike lru_gen_shrink_node(), which skips reclaim
  when !sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still
  runs with sc->may_swap == 0 (forcing swappiness to 0 and ignoring
  anonymous pages) and sc->priority == DEF_PRIORITY."

When min_ttl_ms is enabled on an anon-heavy workload with very few
evictable file folios, kswapd can trigger a false OOM even though the
node is already above WMARK_HIGH, swap space is available, and no
shrinking will take place.  Note that capping priority at
DEF_PRIORITY / 2 (64 pages per memcg) alone does not prevent this when
evictable file folios are below 64 pages.

In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
< 64 file pages, ~172 MiB free (well above the ~10 MiB high watermark),
and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
boosted reclaim even with patch 2 applied.  With this patch, 11 boosted
rounds returned early without walking memcgs or invoking OOM.

Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
and avoids a wasted cgroup traversal.  Skipping
mem_cgroup_calculate_protection() here is safe because
lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
shrink_one() under these flags, and non-kswapd reclaimers calculate
protection themselves in shrink_one().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
Cc: <stable@vger.kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fc8153cadeec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4557,6 +4557,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 
 	VM_WARN_ON_ONCE(!current_is_kswapd());
 
+	/*
+	 * lru_gen_shrink_node() bails out immediately in this case, so skip
+	 * both the cgroup walk and the min_ttl OOM check.
+	 */
+	if (!sc->may_writepage || !sc->may_unmap)
+		return;
+
 	set_initial_priority(pgdat, sc);
 
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
-- 
2.20.1

