Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EAEE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mSLUKp6f
Received: by kanga.kvack.org (Postfix)
	id 002576B05B2; Sun, 13 Dec 2026 22:27:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1A866B05B4; Sun, 13 Dec 2026 22:27:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E57A46B05B5; Sun, 13 Dec 2026 22:27:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B25AC6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:27:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1D260160195
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:27:38 +0000 (UTC)
X-FDA: 85541153796.30.89564AD
Received: from mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	by imf19.hostedemail.com (Postfix) with ESMTP id E2F261A000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:27:35 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mSLUKp6f;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.82 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797218856;
	b=VEaFieKAEL1pYfzDiyExvrTw0+ykzXyma3MHpYV5AwzHaTu3L0qpw+dI1enJOiOUhMzMBR
	uLvNCGfgTBfNz9+COyttGu/rdgVWWXRNAckJhbccFy/+Qp0CRc/N1dXl917zUxoFBOOxY3
	x5lcNK/+JYRMe/RB036DvlF7hak1deo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797218856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3gUhFpaWC7EMVUO8bCYjK/wNGTW85X63EPiMnrs7Rf0=;
	b=aB6ttunLT5gziVd0sjPPbZ6MWyjFAWtx8MDDaYXIBcg6K7Oc3CUKf63EtrWaNDnga8qHcI
	lUw33BmyCiyf81VoseAH2A4KSIl/xNv05NzjpYiDxtqoOiBJYMX2Pvzyk6fYR4uZ7JVkk2
	0D6FOdhzJm6KNe0peivBO2WqnwXx4ig=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mSLUKp6f;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.82 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=EvepCEsvt1fVsRAVkvAkG8IlMHWQerpZ/yG6nZM1y6E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797218854; v=1; x=1797823654;
 b=mSLUKp6fkFOdVNCpH+xat9vHj/GEMCpWZLVzrNCEoWbx94LTpDSVGrF9S17ikkGVbwrI/fq8
 O4EUEAoWeoD2EnehKTXhH6FAu8kS1iWKIR2d0nq8iNiPStUjV1q+E4AudX6gyI+LSUmMecVBNTY
 mdcAUgWkRS6Rks+MTlHfT0+w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e5f8be65b9fa4115;
	Mon, 14 Dec 2026 03:27:34 +0000
X-Mizu-Trace-ID: e5f8be65b9fa4115
X-Migadu-Flow: FLOW_OUT
Message-ID: <33242199-e948-433e-98f3-df1282aae31b@linux.dev>
Date: Mon, 14 Dec 2026 11:27:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
 baoquan.he@linux.dev, hannes@cmpxchg.org, harry@kernel.org,
 liam@infradead.org, linux-mm@kvack.org, mason@kernel.org, mhocko@suse.com,
 mkoutny@suse.com, muchun.song@linux.dev, roman.gushchin@linux.dev,
 rppt@kernel.org, shakeel.butt@linux.dev, tj@kernel.org, vbabka@kernel.org,
 weixugc@google.com, yuanchu@google.com, ridong.chen@linux.dev,
 kunwu.chan@gmail.com
References: <20261213223658.36553-1-baohua@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213223658.36553-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: str8ybhqgcdytjzcfhutaoaeg6gpoigz
X-Rspamd-Queue-Id: E2F261A000D
X-HE-Tag: 1797218855-888797
X-HE-Meta: U2FsdGVkX19NV9akOxiKOtjDPvLqJBMtSjlYowFw2yOhXYl897ZVybbkaJHBdjpGndoo8FTHCdMSic1/LLCGe+QLoATSceLKZiOUAYy2Kwe9ydERNgdLyX2EnnlYRaWzu29dJx74LtBDXurm5pFviaI8VlLQ8XWzlRB9Wp62HKJzZ1Zz5KDPvuXC4iO6I3/mvDD/UmMFrTaw3J5x5lVbLJpLrDRYD045BsLqge6J2Dxc+DWaM/9nvOpChwcRS4pnM/S4lswqh7hzXu5nhH5467/yZbUT1KsrILa39XsRg2GCxnvntzdXuFZcRQMhGKEkSN/UbnD7ASwPvJOJnXL3kujz1Euo7xOLNROS1vu8EvbUyyPsUSAndNUvfLRACAUxEH9hEMQmZxPY8QbGzOXQWnT20cZaNa+cIZ2Dynb81BYC7XVIRILwGjRy3KBAHk4W3geQlmtyBNZ+RzixKdiWnekR0nlexZ9GEOsfNGoe3LP2l2auA1HBLFHyQeaNZk/Dt++sfvpIiAyJ+AHOq3gCy6JCTYj3hoaaNflfkbQ4WMvtmjLImNpq/Hvj2BWEWYZvn78MTypRJPZOtVISkg3852mYXKRPWPSNuVQOKdDTAdop7l50Mo+UoE8kRwvrC2mO7kM2KmzHi0AvAfWJAySI1bbth0aSfph8XiYF8mMxZLJ87tdQrqjZAgWSEjzJ6hZ45+z21xeaS9jteN5EsrCrjWheVKvVW0wKJYOsuQnHSRkoeAgiMJG6LOv3oogcD80+Kmnayu7a9zRvEOdxc1kFDTIv4f0daop5vz3zEbqsbdw1yDg2yJJzK12rbrJoiai0CCL5i5b9pJRF2gPdJa4sS1kC8NYh/kSjc4lXQmrcJBiC3KQ+UhJrfiGudkSPTjjE5AY2+yIIVcxgyLkf6PXz7YYDLjr1DD8jRDXehp4982gq9wukgRZBfZLaBrEIJr5spBCbdj+HnCMNRZIxPmP
 Yeqf5woe
 hh0F8AYIWNmqBN9M1q0UBX7Z/p1Bg3NezgsPc/ug1UwdlgtjTj5iYabwEEe7yTH5E7wqYWlDp0uzPvCHXO0EhCR2xY0kFGn7SC9cftFQZlMKVESEZR1lrGakpz0pgxHJjlJ/nzpjI9bKXqHPuJkZcsMMGCJxy/t97HCpjZ3OvFQCXi+IOTbmM7JF7uuoWjs1W3rkbxW1PRjXnp7lY7SBxWmDRDXgElqMa0pqKtVgEEsu5W3I2NWU5+czj8CDVyK07jCDwGi8Mw2g+xHJDGRju5KVkD+KAsIrida9CwGzNyTp1WyyaDqZFWwP6yxCnxb8JfqLlFuyNww7FLbLvDg9XLOAdWervrNraq2BVuD5RXbv+Qz9LMu3HlE+vdeChJTtTmJBlA6IOhiTRY8wH/8NX8fzux2eQpmQbwg+bCNJ8nVafUrU3T6KCkI1pu8xhk6FEqzQJO4mQsOVQbgKa4LRXYgiSRnE2n5VlYW/ZadETiM0fS0IQ5xIQGf36/Io1KjTTekMzgVjkWOCN5GtCOoaCVs7hmpu/DR834XSkMj7xQ19RYbuGjB0LFQzZhb/kGme4xaU8S+Iylak5epNguE42KA+E/cRoDUq55QRfxguZH4p8KuCG+nOKEcIB8G03tgzvc8VvTKa6YPX2KOXK1s7Y1v0RyUSTCTdS7Ye13+siOhmE1RYS8SCYoq9V7Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 6:36 AM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With MGLRU, steady reclaim from a parent memcg can livelock the
> offlining of a child and stall other cgroup operations behind
> cgroup_mutex.
> 
> Reparenting splices each list of the child onto the same gen of the
> parent, so the parent needs MAX_NR_GENS generations.
> memcg_reparent_objcgs() runs under cgroup_mutex, ages the parent before
> it takes the lru_locks, and starts over if the parent has fewer
> generations once they are held. Nothing bounds that, and the aging
> itself lets evict_folios() drop empty old generations again:
> 
>      memcg_reparent_objcgs()             evict_folios()
>      =======================             ==============
>      retry:
>      max_lru_gen_memcg(parent)
>        nr_gens == MAX_NR_GENS
>                                          lruvec_lock_irq(parent)
>                                          try_to_inc_min_seq()
>                                            nr_gens < MAX_NR_GENS
>                                          lruvec_unlock_irq(parent)
>      reparent_locks()
>      recheck_lru_gen_max_memcg(parent)
>        fails
>      reparent_unlocks()
>      goto retry
> 
> With commit 9436a736a148 ("mm: mglru: splice all generations when
> reparenting a memcg"), all generations are spliced regardless of
> min_seq and max_seq. In addition, lruvec_evictable_size() now accounts
> for all generations [1].
> 
> There is therefore no need to force the parent to have MAX_NR_GENS
> generations before reparenting.

Good news!

> 
> Although some reparented folios may initially reside outside the
> parent's [min_seq, max_seq] range, they are still accounted for as
> evictable pages and will become eligible for reclaim as subsequent
> aging advances max_seq.

Got it, and that seems acceptable.

> 
> Remove the forced aging and the associated retry loop. lru_gen_seq_show()

Nice.

> may occasionally fail to reflect folios outside [min_seq, max_seq],
> but this is a pre-existing issue with reparenting. There is no need
> for debugfs to always reflect the instantaneous state of the LRU
> generations, as aging is inherently dynamic.
> 
> Adjust lru_gen_imbalanced() to also account for folios reparented
> into generations beyond max_seq. This allows aging to correct the
> hotness of reparented folios when necessary and avoids potentially
> undercounting folios in the parent memcg after reparenting.
> 
> With the help of ChatGPT, Barry developed a stress test [2] that
> creates a three-level memcg hierarchy (a -> b -> c). Each memcg
> is populated with both anonymous and file-backed folios and is
> subject to a memory limit.
> 
> ~/reparent # ./reparent 10000
> MGLRU memcg reparent stress test
> Root: /sys/fs/cgroup/mglru-reparent-76
> Loops: 10000
> Anon per worker: 8 MB
> File per worker: 8 MB
> Memory limit per memcg: 10 MB
> 
> Iteration 1:
>    a: current=10004 KB, swap=23744 KB, anon=832 KB, file=8208 KB
>    b: current=9640 KB, swap=15620 KB, anon=764 KB, file=8196 KB
>    c: current=9084 KB, swap=7700 KB, anon=492 KB, file=8192 KB
>    Reparenting c -> b ...
>    Reparenting b -> a ...
>    c -> b: 13.608 ms, b -> a: 4.758 ms, a -> root: 4.564 ms
>    pgscan_anon:  7059
>    pgscan_file:  8431
>    pgsteal_anon: 6052
>    pgsteal_file: 4475
>    Max latency: 13.608 / 4.758 / 4.564 ms
> ...
> 
> The test repeatedly exercises multi-level memcg reparenting under
> concurrent reclaim. No issues have been observed after running
> many iterations.
> 
> [1] https://lore.kernel.org/linux-mm/20261129143759.96221-2-baohua@kernel.org/
> [2] https://github.com/21cnbao/mglru_testcases/blob/main/reparent.c
> 
> Fixes: f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of dying memory cgroup for LRU folios")
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
> v1 -> v2:
> - Adjust lru_gen_imbalanced() to facilitate aging after reparenting
> - Drop an outdated comment as pointed out by Sashiko
> v1 link:
> https://lore.kernel.org/all/20261213002133.71858-1-baohua@kernel.org/
> 
> The patch was originally proposed by Chris and passed on to Kairui
> and Barry by David. Barry then reworked the patch based on recent
> MGLRU changes in mm-new:
> - Drop the requirement for the parent to have MAX_NR_GENS generations
>    instead of moving min_seq backwards as in Chris's original patch.
> - Update the commit message accordingly.
> - Develop a stress test with the help of ChatGPT to exercise
>    repeated multi-level memcg reparenting under concurrent reclaim.
>    The test creates a three-level memcg hierarchy (a -> b -> c),
>    with both anonymous and file-backed folios in each memcg and
>    memory limits imposed at all three levels.
> 
>   include/linux/mmzone.h | 11 -----
>   mm/memcontrol.c        |  9 -----
>   mm/vmscan.c            | 91 +++++++-----------------------------------
>   3 files changed, 14 insertions(+), 97 deletions(-)
> 

LGTM.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


