Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92E5F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCpb9EwK
Received: by kanga.kvack.org (Postfix)
	id 7E25B6B05B1; Thu,  3 Dec 2026 16:41:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7932E6B05B2; Thu,  3 Dec 2026 16:41:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A96F6B05B3; Thu,  3 Dec 2026 16:41:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFC056B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:41:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 51A991C23A2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:41:35 +0000 (UTC)
X-FDA: 85503993750.10.E214D2A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A3B634000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:41:33 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCpb9EwK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796334093;
	b=AJnfamM2YquytnLhduLG/vm84TEPZvGwnoJGdFEG/1KUhHtkA7ZUA2GLpi+/oucR0ctvjf
	G106Sg7AinHMnMcdTbG98d+Pa+6BSoLQ38K5Np9R26TEz2Rvn8UINg57zF1QEcKlBXIIOG
	IjS5ike3TNLkbv2hmLFIVWn5IKJ6f/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796334093;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MFfhDCma8aJfoC2GhUmvXRKbmiq85HkCov26pfEcuDY=;
	b=bFRqg/MSpMPRUobuIOAxz8V+5PS8plC9s9PAvkyyLbdHvZFmeZq6LfmjldgLysxwH9eg46
	qqIIZz3FHIC50EJ1qhGNnQ2/hUgptNe7tb5OoGn/bRmcH69dx1uu+WgXVxbpWHzp3G3HG2
	IH7oCrIyQxdI0RmvwpVfY9RZa5iQTdQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCpb9EwK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBBC460117;
	Thu,  3 Dec 2026 21:41:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28C71F000CE;
	Thu,  3 Dec 2026 21:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334092;
	bh=MFfhDCma8aJfoC2GhUmvXRKbmiq85HkCov26pfEcuDY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCpb9EwKclnGZB8nzwRCAPPVPVLPYheL0EEZ9tWsinfuXrjpeUks+Ab9D2vLa1N5J
	 f031SZJBXLKqGQJlHL1l1Zyvveq5mxuHlyzVYOm+Gx+f2FXPW+k/lFSVci+dBYoRox
	 lujM7BkvQmp+SHjPfB/wfIoeUpJzGG1guWS/ibpgPD7dpT5mqMpSs9fVgd5jcSLSaL
	 6+7ezK16u19AJKlR7jXD2wGEyC3qBHQ5hMDnwMRKVXG0cJ12q7LyefIXZas73mhRgb
	 e2wNH5jh/BoAF5fuuLrZ/41cyTPd7Hk8Z/5SMiHuiBhPBZpYhzLJ82we4LqCwUbyP2
	 WWOA1aumxss0w==
Message-ID: <sashiko-outbox-248708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:41:30 +0000
X-Rspamd-Queue-Id: A3B634000F
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam11
X-Stat-Signature: be5z1gobgt98k8xahy93zrt66pz76xcj
X-HE-Tag: 1796334093-418747
X-HE-Meta: U2FsdGVkX196OBEUC7zEy4Zh8gMAKguTodikVpsSLSSbKVd2/AM2POJopLZ6+M4mtJJiVHF3YcFbQCjopZb0UsMskR5be6MPWAyZGcOJTNVLtDYbsV30I21gkSryfVmWcJBt2DDPA4tYTE6rYnuEbHQKLynYHqAUyGWcO8VlnYmqMNdfowXDe4R+/TkjHs0SkrcfrnQZkV+Orn14dGSGJbiiDo6QugxMAJl5Ro67k+0GcJfFq1CtlnJi1KpcFBkjd3uvGup9Yn6KORQpz5OcN+HzpwkviAPZhQ79Yxz1Oom1+mng9UGFiYgP8u0pnNdYHo58+lMMvWoLxcv1qMSug11uMCl9SlbesQDcKkEdeu5xReBtbMVb7n3j5XSu9DayRk1651vHS+E//IAy5wtExe24kmNDahAcxQgDx29p58OLehxU+95gmnPZGHDAgIaxE2VDgbDkwW0lodhDV5S0Gp7Lymhua9mzn+0T92+JzV/huTqfWbTxmphEMie9ZKYPs/svUXK/ZUeK4rU0vsoD6KA8SL4AtRBLVGKG1CZHBW66A1IvgUzBr08c/glSJiBKPPfaBlaCaccn2I+zcMV81ivnMZ/r2fRHC9ZTovgishGsUDLBCIXa/GRIRARBtyMmAU7xNkW5GWegkd1u99RTd7dvX5N1kMqiKTieHJlTau+O3sh6QkYfmCZc8RNDA0tc3uUm69ICqhLoL1zRqpMYA2+gzv3rWY8a663Ru5iMDa2hN7bD3ZOc4RI8oCY49ptUPrZZZZ2XEa3pmfa3YCzeZBy5yqJuRHMyqko69HtKFv5s88EgNE1VA2Cvj5VOBZ47vZAN+rPHeRX4g0taNMhzUgIiPypP9a6BghVKv5uA93zOmOwZ/qoz+W9vP/xyJygTdKNvd/eCujHi3MSAjrvHbNUKAfX/PhqPtNp7zEgNSOKf7NX5YdltzxII2iU/VIIn2tThgdGbjAxTWBSMhw5
 JVbZhAuA
 tHi1crbuOrkdnWuSIz1ASLlAvxpOQESunJpdlxm113SUZgDgGrwOVBVnB3QQ6uH0vbFXnGhwKScrjFsyseDAeGuxQsUs8Uw7Tlk+MFYbR31AR8ZfIAoX1f1DNoiHWke+f8KyvhFWVBbWhYgLt2sRYqF2fknmR26noVRBL6EskoHJpVu9boF56CAzlxZWuNExjcNIyiTaWhf6lPS/KergRfmUD6PT7/5e+ukH837jgUVpDE+ZF6yCBhK3+RoibiDFqp7srTBt2TDaCM9Y8FLJ0ZyGK6h8j1qpApzkbsT0U+QtWonGtX/BRU+k3o2W2ZUMeLT94L1+H1CYgxhI5gJooigpMeJv9YR5V1XcIn/g5ZkqQKdwAbdRmUsWSkzohyamFB0Y4ro7GK+yueH5VVHT/vtAxYCjwmkRH66gEtM48tWVt9FrIwxtu9c8xaSOSSB2PJ9KZcSmW+Wv5huNKmU6WF+rYdkaArhcNmBE0wCRID3Fx1vbgyit8BTodLwlK701rfb9lZwZmXMC/MTvhM+RkcPt624VHQWbQ0ipLZON8tjBPKDIdNLH4ps/Nl9WDsVn68gk7PB+r39m0rwE6a82Rj7Ui2g4t6p/uS+6hFPu3f6hJmRLP/AkCXCLPd9gkL0fSWVGi9M2KxUUpKzDjWo2ZKXZ5UadismDtU3BUF3av73VxmoOzYCLfwQci6PiUgELej5Zbe8sroglyT4qhMfVOuYvBZkAOm7qnXG8SDhftFBSgm6sybLEkzpUTX598fOcE5v+6Yd0BjjHw2ezjrsse3a5f93XXAbfUfimAPzGdzzpG4iFP8AagXfaacPFdL6UQ4wqjNOvlGMjitNGgxHdt8ZktlnIFKF8ZWWTUg+LqhyuTwUWWSqWYSTd5COxtRV1XYiTsmKuy9R0I5Hhe4wG3BuxJFgADressfmN+vIlehEet0vzneTog7lsB/3RP91sDk6oHjtqabGB4Y+JkN5bcB47rBUHC
 tCFfIXee
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: __split_huge_pmd_locked() re-enables IRQs under
  flush_dcache_mmap_lock()
- [Medium] mm/huge_memory: calling folio_mark_accessed_vma() on non-LRU
  DAX folios
--

commit 10c876791c125736457511bf876f07949b94e3a5
Author: Kairui Song <kasong@tencent.com>

mm/huge_memory: mark folio as accessed more accurately on split

This commit replaces folio_set_referenced() with
folio_mark_accessed_vma() when splitting young file-backed huge PUD and
PMD mappings in __split_huge_pud_locked() and __split_huge_pmd_locked().

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 415df65c14bdc..e9f9b924e08b1 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_=
struct *vma, pud_t *pud,
> =20
>  	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
>  		folio_mark_dirty(folio);
> -	if (!folio_test_referenced(folio) && pud_young(old_pud))
> -		folio_set_referenced(folio);
> +	if (pud_young(old_pud))
> +		folio_mark_accessed_vma(folio, vma);
>  	folio_remove_rmap_pud(folio, page, vma);
>  	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
>  		-HPAGE_PUD_NR);

[Severity: Medium]
Should __split_huge_pud_locked() call folio_mark_accessed_vma() on
non-LRU ZONE_DEVICE DAX folios?  __split_huge_pud_locked() only reaches
this path when vma_is_dax(vma) is true, and __split_huge_pmd_locked()
below also reaches it for dev_dax and fsdax PMD folios.

Because DAX folios are never on the LRU or in cpu_fbatches.lru_add,
PG_lru and PG_active stay clear.  Under classic LRU, repeated young
splits (such as madvise(MADV_DONTNEED) on a sub-PUD range followed by
re-faulting) alternate between setting PG_referenced and activating.

On every second split, folio_mark_accessed() calls
__lru_cache_activate_folio(), which takes local_lock(&cpu_fbatches.lock)
under ptl to scan cpu_fbatches.lru_add, clears PG_referenced again, and
calls workingset_activation().

When mem_cgroup_disabled() is true, workingset_activation() adds
HPAGE_PUD_NR (or HPAGE_PMD_NR) to pgdat->__lruvec.nonresident_age,
skewing refault-distance calculations for real page-cache and swap
folios.  Skipping it for ZONE_DEVICE folios would avoid this.

[ ... ]

> @@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_=
struct *vma, pmd_t *pmd,
>  			folio =3D page_folio(page);
>  			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
>  				folio_mark_dirty(folio);
> -			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
> -				folio_set_referenced(folio);
> +			if (pmd_young(old_pmd))
> +				folio_mark_accessed_vma(folio, vma);
>  			folio_remove_rmap_pmd(folio, page, vma);
>  			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
>  			folio_put(folio);

[Severity: Medium]
Can folio_mark_accessed_vma() re-enable local IRQs while
flush_dcache_mmap_lock() holds mapping->i_pages.xa_lock?

On 32-bit ARM with CONFIG_ARM_LPAE and CONFIG_TRANSPARENT_HUGEPAGE,
flush_dcache_mmap_lock() is xa_lock_irq(&mapping->i_pages).  When
munmap() splits a file-backed THP VMA at a non-PMD-aligned address,
__split_vma() calls vma_prepare() and then vma_adjust_trans_huge().

On !CONFIG_SMP with classic LRU, if the folio is already PG_referenced,
inactive, and on the LRU, folio_mark_accessed() calls UP
folio_activate(), which unconditionally re-enables IRQs:

__split_vma()
  vma_prepare()
    xa_lock_irq(&mapping->i_pages)
  vma_adjust_trans_huge()
    ...
      __split_huge_pmd_locked()
        folio_mark_accessed_vma()
          folio_activate()
            lruvec_unlock_irq()       <-- IRQs re-enabled
  <hardirq>
    folio_end_writeback()
      __folio_end_writeback()
        xa_lock_irqsave(&mapping->i_pages, ...)  <-- deadlock

At this commit, MGLRU also hits this on both SMP and UP via
spin_unlock_irq() in folio_inc_lru_refs(), though commit "mm/mglru:
make folio_inc_lru_refs lruvec lockless" removes that lock later.

Re-enabling IRQs before vma_complete() breaks the IRQ-exclusion
invariant of mapping->i_pages.xa_lock, risking a deadlock under
CONFIG_DEBUG_SPINLOCK or concurrent access to mapping->i_pages and
mapping->i_mmap from hardirq context.

Using folio_lruvec_lock_irqsave() and lruvec_unlock_irqrestore() in UP
folio_activate() would keep IRQs disabled across the split.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D16

