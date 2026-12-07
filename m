Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB215606A33F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVVsFJXU
Received: by kanga.kvack.org (Postfix)
	id 2B9C06B05B8; Mon,  7 Dec 2026 09:19:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 269716B05BA; Mon,  7 Dec 2026 09:19:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 131D76B05BB; Mon,  7 Dec 2026 09:19:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 317D76B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9CF271A091C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:51 +0000 (UTC)
X-FDA: 85517395782.05.05A22E1
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	by imf31.hostedemail.com (Postfix) with ESMTP id BBD6520005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tVVsFJXU;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653189;
	b=5jyUFJ8OdF+HMYXrgvz4NgzCnwybFtlhB9ELeT7/apHX+6ifKR/AWlhpkJlisrg+rD5fS9
	XWmEPLL62iy6mGMjMr+jAmQvdzy9JbNeoiRZwvVumbS6P2Nlo0ADCmsqVdtEPfOWD1PVIw
	89J91nUmiAy9YV5vVzhaFwaUnjPTqKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1TRqJGPwVml7p+xVaBcidAAQ6OpvPS80ZI5osgHQ/QI=;
	b=YpHv6LgmUxtVc27opX+C5GgEuBe1xGdSv696U3y7qKAquZ4lKDpcJESYCM0bm5fHJMo2TA
	8m5IKodjIw1vHG1djjfiIs7SOipYJXfhriDQUSxQhKT3bkJTPXZqGDtXqzkvmJllyncuH6
	rFaBMfAUou/XQwkuREpCmns4BIdxg/4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tVVsFJXU;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86288992de5so2624998a34.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653189; x=1797257989; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TRqJGPwVml7p+xVaBcidAAQ6OpvPS80ZI5osgHQ/QI=;
        b=tVVsFJXUOw0PRItUo+svGn0vHgGz18/rF58hIP/KkST3siGw6c+Ywb9R2Bs8HSAq5l
         ysLVlQ9qILuOaiOWUTgs+9qM/YpDFt07jIYlGn/LKYWkq12kpMPrspgkBDLxNfuXHluc
         XTv+V9T29ftgmlndEI52Pnjc4FUDHUCC3DCjZHK7x32FhxirNScGtQihC42WIuiJInEI
         xUktavaA6VHOE6+SgEOXkrMLh/1VmItbXnnWED0UaTvTq0fhSuEEiolnCCRlrcLCLiUj
         kZ1o3X4pgf13xqHyhgvu9Jgk4wR3dcZgNPJrBnu1lP4bqS7xHbRLE2594WMWhkYmm2AU
         oOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653189; x=1797257989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1TRqJGPwVml7p+xVaBcidAAQ6OpvPS80ZI5osgHQ/QI=;
        b=AhXlqVHbw7SGUC4EoJVZVMuIQHiXfNWe3xvc8qFWRzaYtPst6ntrzBaxRpkaBfunmr
         9VTKcSHgT2amfivb0VgeEjB3qKGl3asMm8S80FPJt47bUV1vmVe03/iG0eL5S1AY0whv
         v265QkndMWBERme+EHFaO03TMH9CjTtN5D4nnGue/2FBM/zZoYD8DlHhudjEvQWROI0I
         V/FUFe8fpHQ/JKDpLySkd95KAue3csfayPYfevuLxsco2i/BwNZFDwzQ9676dBnhQWXT
         3oChlwlgmOhQiCG7pd2nnNp5HUyGhNSeTPcqFl3IT/3n+bMEzOE1O4hikDFHdSqxgidN
         qb2Q==
X-Forwarded-Encrypted: i=1; AL+hErHX9eogqAoSALFr/R3MDJPsRIMXRQLz3xUfabdzeqQOAXOneAmRTLl31xEq5YZSWlRCWu6mD7KiWg==@kvack.org
X-Gm-Message-State: APuU4Z9gJEEWP1MnfHvmBJLyxvOe/J6Z392LMK4gfWylK80uYSBLZuv2
	qATY0l7osHhgjlcPS/Clm5aCt/ZCdpalj6t7ztE8HRO0va+oY0Me9dXa
X-Gm-Gg: AZFdTZfzcg+qnAb/U67nnuebzdlET8JoWm/HC2lRysTJ84Jy+U7MdgXB0+cQH3hnfsE
	udunuhXMXoKXC+FBLgUxyDfXhwx42jbs9QumEw02u9eknyc/HD23ThiogGZqzy+8egJXJKJb2uy
	wRGp8CzzEWHBNchbrLEBg+l5o5Yg75+iGmALkIKqzz7wEW5UOVQApv6kMVPiQamG/44FIwFvE9g
	KmrFqVmBpvxtchRlqND74MJlFxLUfKw/5CeiQpGmWtt76BgUTbk2Bit9x9aMJduJr/81+56L9c9
	4Y7Zr29TZ7ipoDraWSQdicEQr19rt3TzLDTgoV6Tx0LomivTuL5zSzfhBY03homg07xRAPi1C9e
	Jm1weRrroqYqTPKoddEaXlNP/ibvPags9fK/+VvmghZ5TaBK01VCwBkFCzWJ6VO1Rp7KSpYeG3F
	SMA5lB/HBfErvGhvPUgoSdgzHXY3Khr+9CQ3Vfpb4+v2XR4+V9PVvkGblcuYDhdtt+xvHNp31UV
	rPBgJdBTex9l9lWKvxB442g1cM3zZcswrSWGjcduAGhChkEPIVahhd0qKTR4MCu4VVX/Jw2viHB
	RVueyiAUzfYR7l0EM77oF/6lrPkzoi4vXWFNhk8T0GBHNpDiqD2hpd4H/AjOa1Fp4oKTGSzp3dE
	NRb3qrg==
X-Received: by 2002:a05:6830:43a0:b0:862:cac9:8ed5 with SMTP id 46e09a7af769-863f8911f16mr7286474a34.2.1796653188548;
        Mon, 07 Dec 2026 06:19:48 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f83316c2sm10980142a34.20.2026.12.07.06.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:48 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 3/7] mm/page_counter: make page_counter_try_charge() stock-aware
Date: Mon,  7 Dec 2026 06:19:36 -0800
Message-ID: <20261207141943.3506310-4-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BBD6520005
X-Rspamd-Server: rspam03
X-Stat-Signature: 4jyt4ofyxiy7t3tf7aeyqeh5xh8mtzxa
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796653189-78657
X-HE-Meta: U2FsdGVkX1/vomdsYb9fvngrAW72GfdogoesFYBs1KduX/70aIeQ04uCo5UAUIqmrLRWdV3P3JDDga++b6PJF9lwm5nemcIygHQVj1fmnzebnW2krpXOlNN2LTJO8MkRXbeA9NdQqrgLz0ccTGZ1YGJrJwdsxl5Jt+0MgbxY4B3qFHhT9AHshubNfvpGckZsvLPgpZ9oe3q24kyTq5it+1s2AI54E6U9JETRSeEYQU3Rr+OsPh0fbbyX74JqO+/ZkU2eLb5Ox4ahVPoX00s2H5BbAOrazHZ2eCu3f4QZkJyepa0FmZgp3ryAMKKPH5qVo32I5s6j3Mq87O1cRHJ3ItSLq1u2zBpIZTjxoEZG1LU8Jh63kgyhfsYuoZNh5mn14QPqcQkOtAntOMCLKkQP8IkKxGGHeSv9A/DZ8P787norKPeKM40x+8ZsENotUpBqP6/S0R16aZj4+lQO0mT4RmcGshuYxYBtCmNiIvgKNx8EOaZ9YLhzIFoJfIfWH6c2g0tnuZxvb59LlLR+nQutpna+D4KQN409AV4+qdu0mlMSRklaelUweIPmP4CjDRVEbEyLvcVTCgRKAR1oEHp39xparlvYiZradrJjN7Aw4caRtI2+rIrWAWwT+Q4maSMCcPYj8AMf1wvDwZ14lrj4QtNiuYPUJW5wWrxhWm+nReX77fFQ5+Hc+6Gc/8t5n/viErFu9IdniIvPOyVWdhZ0lh5c51RTNVxfcjdXAXJmDFTYN0LIF+mqDDCzpHDeIktUScIhlOlbh90WYXos+AF0ZkziAnMF7ESe5y/22qzgkvLcYdYOmsQpqsjjTgXSDKYyBvf50JYQVsrMyCMWlLvfQMJQawg4oMQ5GOaqaNUeQ7Zqy4sK3ftLlrzNSl3aTL0AN6imdZ4lfholXrJAxxr8kjcghOSe+iHRtT9qap63M54JF3m7iKkElsH4hQKqYyyw2B7Ta7RkjNeyj/nAlvH
 KrjmNfoX
 YiBdkncznVwCUpOksjAGwdk8BPZZTMb5Vr82qv+KwdG9B5YnES+2tQ4/3upWHlS3/HLxTSu+FckZ14Po1OiDvXMkb4M27a8HUy08g9KTz8ppspsDHV7JZhMh0szhw2//eyRzXJmuCNqNR5a25Yepoj+Ur1J2/adHQSvcG4rf3YV/yqKICOh6YI3DdNpvnJ1d2b0xw35JCVZdHOUxAs65xRgSygcGQkoGHnunxXb7X/G7705xRHFrxF40xOIRVy5UyKgB6yu3YNbp1WOMUiFP8IU7Y2/Dw49yjIMJTcq29E4SjaqCvv3kGPnKHHOIptGORO4Zjvh4bPp9WEqbsMKqvrPYN7qr3LoSjCD6s6ATQLtUL9U78dKzYD6H5wAo/IAhgwBW9YggpnZeOdUig78TKEZKxlX3yoKqUBBTp4xSFSFUXxAEWAkBYt5BpbqYmA7cxUoZV3cHcPsfCVrE8GfQ9Ked7ifhyA+8dpeB7GRrdiDNSmlUDd/lksEeWYmCjbQa8DR5CozHAtBqaCvDMTgTYmzu4QmmIpjvD5QjLC/2IcXo2e0HbeT+sMlDU4fliTDtlcjFOVRBD6MvLMBM5/Sn2YV1iaEa2oITm4yAjq2KgeRflQGU/mAso2i4cJZtRNzvF/HfcEvzHGZjQGiypfw5VO6XMBp58RDMwZl2xZI2BNkslqFR2hopjNsJ4ufiC4LeyTmGKHfDB4tI2qWKAMh5kJLpx96zoZ6zi7KjoZSwVLC98FqfIekxHAAZW6iHUNuMKPJ8Jb4toXqnYNF4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make page_counter_try_charge() consume stock transparently to callers
while preserving the same semantics as try_charge_memcg's greedy
charge attempt, refill, and !allow_spinning special case.

page_counter_try_charge gets two new parameters, may_batch and
nr_charged.

may_batch is intended to preserve the behavior of !allow_spinning
scenarios in try_charge_memcg, where the goal is to charge as quickly
as possible, without evicting other stock slots or making a greedy
charge to refill the stock.

nr_charged is used to reflect the size of the successful hierarchy
charge, preserving the existing batch-based memory.high accounting
for current->memcg_nr_pages_over_high. As with refill_stock() today,
the full charge is reported even if the excess is later uncharged
because the stock could not accept it. This only affects memory.high
throttling heuristics and never fails a charge.

So this preserves the existing accounting heuristic. Accounting for
credits returned by refill would be a separate behavioral change which
may be addressed in a future follow-up.

As of this patch, no page_counter has stock yet, so there are no
functional changes intended.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  4 +-
 kernel/cgroup/dmem.c         |  2 +-
 mm/hugetlb_cgroup.c          |  2 +-
 mm/memcontrol-v1.c           |  3 +-
 mm/memcontrol.c              |  8 ++--
 mm/page_counter.c            | 85 +++++++++++++++++++++++++++++++-----
 6 files changed, 86 insertions(+), 18 deletions(-)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index cf627c5090093..58532259e7f59 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -98,8 +98,8 @@ long page_counter_margin(const struct page_counter *counter);
 void page_counter_cancel(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail);
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged);
 void page_counter_refill_stock(struct page_counter *counter,
 			       unsigned long nr_pages);
 void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
index d49ed5d4a9237..dd325e9413fb5 100644
--- a/kernel/cgroup/dmem.c
+++ b/kernel/cgroup/dmem.c
@@ -736,7 +736,7 @@ int dmem_cgroup_try_charge(struct dmem_cgroup_region *region, u64 size,
 		goto err;
 	}
 
-	if (!page_counter_try_charge(&pool->cnt, size, &fail)) {
+	if (!page_counter_try_charge(&pool->cnt, size, &fail, false, NULL)) {
 		if (ret_limit_pool) {
 			*ret_limit_pool = container_of(fail, struct dmem_cgroup_pool_state, cnt);
 			css_get(&(*ret_limit_pool)->cs->css);
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad417571..e92bff5e641fc 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -320,7 +320,7 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 
 	if (!page_counter_try_charge(
 		    __hugetlb_cgroup_counter_from_cgroup(h_cg, idx, rsvd),
-		    nr_pages, &counter)) {
+		    nr_pages, &counter, false, NULL)) {
 		ret = -ENOMEM;
 		hugetlb_event(h_cg, idx, HUGETLB_MAX);
 		css_put(&h_cg->css);
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f2868885071..a146e54c6f9f7 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -2193,7 +2193,8 @@ bool memcg1_charge_skmem(struct mem_cgroup *memcg, unsigned int nr_pages,
 {
 	struct page_counter *fail;
 
-	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail)) {
+	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail,
+				    false, NULL)) {
 		memcg->tcpmem_pressure = 0;
 		return true;
 	}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 47747e3c96610..49a379f04eaa1 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2860,13 +2860,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter, false,
+				     NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
 		goto reclaim;
 	}
 
-	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+	if (page_counter_try_charge(&memcg->memory, batch, &counter, false, NULL))
 		goto done_restock;
 
 	if (do_memsw_account())
@@ -6091,7 +6092,8 @@ int __mem_cgroup_try_charge_swap(struct folio *folio)
 		private_id = mem_cgroup_private_id_get(memcg, nr_pages);
 
 		if (!mem_cgroup_private_id_is_root(private_id) &&
-		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter)) {
+		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter,
+					     false, NULL)) {
 			memcg_memory_event(memcg, MEMCG_SWAP_MAX);
 			memcg_memory_event(memcg, MEMCG_SWAP_FAIL);
 			mem_cgroup_private_id_put(private_id, nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 70d76689e3212..e1feb2bd1e225 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -154,23 +154,79 @@ static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
 	css_put(counter->stock_css);
 }
 
+/*
+ * Consume the cached charge if enough nr_pages are present, otherwise return
+ * failure. Also return failure for charge requests larger than
+ * PAGE_COUNTER_STOCK_BATCH or if the local lock is already taken.
+ */
+static bool page_counter_consume_stock(struct page_counter *counter,
+				       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	u8 stock_pages;
+	bool ret = false;
+	int i;
+
+	if (!stock || unlikely(nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+			       !local_trylock(&stock->lock)))
+		return false;
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		struct page_counter *cached = pcp_stock->cached[i];
+
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i];
+		if (unlikely(stock_pages < nr_pages))
+			break;
+
+		stock_pages -= nr_pages;
+		WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+		if (unlikely(!stock_pages)) {
+			WRITE_ONCE(pcp_stock->cached[i], NULL);
+			css_put(counter->stock_css);
+		}
+		ret = true;
+		break;
+	}
+	local_unlock(&stock->lock);
+
+	return ret;
+}
+
 /**
- * page_counter_try_charge - try to hierarchically charge pages
+ * page_counter_try_charge - try to hierarchically charge pages using stock
  * @counter: counter
- * @nr_pages: number of pages to charge
- * @fail: points first counter to hit its limit, if any
+ * @nr_pages: number of pages requested
+ * @fail: points to the first counter to hit its limit, if any
+ * @may_batch: whether a stock miss may trigger a batch charge
+ * @nr_charged: optional; set to the hierarchy charge size on success
  *
- * Returns %true on success, or %false and @fail if the counter or one
- * of its ancestors has hit its configured limit.
+ * Return: %true if the request was satisfied. A failed batch charge may update
+ * @fail before an exact retry succeeds.
  */
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail)
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged)
 {
+	unsigned long charge = nr_pages;
 	struct page_counter *c;
 	bool protection = track_protection(counter);
 	bool track_failcnt = counter->track_failcnt;
 
+	if (READ_ONCE(counter->stock) && may_batch)
+		charge = max(nr_pages, PAGE_COUNTER_STOCK_BATCH);
+
+retry:
+	if (page_counter_consume_stock(counter, nr_pages)) {
+		if (nr_charged)
+			*nr_charged = 0;
+		return true;
+	}
+
 	for (c = counter; c; c = c->parent) {
 		long new;
 		/*
@@ -187,9 +243,9 @@ bool page_counter_try_charge(struct page_counter *counter,
 		 * we either see the new limit or the setter sees the
 		 * counter has changed and retries.
 		 */
-		new = atomic_long_add_return(nr_pages, &c->usage);
+		new = atomic_long_add_return(charge, &c->usage);
 		if (new > c->max) {
-			atomic_long_sub(nr_pages, &c->usage);
+			atomic_long_sub(charge, &c->usage);
 			/*
 			 * This is racy, but we can live with some
 			 * inaccuracy in the failcnt which is only used
@@ -210,11 +266,20 @@ bool page_counter_try_charge(struct page_counter *counter,
 				WRITE_ONCE(c->watermark, new);
 		}
 	}
+	if (charge > nr_pages)
+		page_counter_refill_stock(counter, charge - nr_pages);
+	if (nr_charged)
+		*nr_charged = charge;
 	return true;
 
 failed:
 	for (c = counter; c != *fail; c = c->parent)
-		page_counter_cancel(c, nr_pages);
+		page_counter_cancel(c, charge);
+
+	if (charge > nr_pages) {
+		charge = nr_pages;
+		goto retry;
+	}
 
 	return false;
 }
-- 
2.53.1-Meta


