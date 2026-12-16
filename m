Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEB69606A336
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D/Ujm1Vh
Received: by kanga.kvack.org (Postfix)
	id 928CC6B0654; Wed, 16 Dec 2026 15:14:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DA2C6B0655; Wed, 16 Dec 2026 15:14:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C8F96B0656; Wed, 16 Dec 2026 15:14:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0DA186B0654
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:14:50 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9991DA028F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:14:49 +0000 (UTC)
X-FDA: 85550949498.30.2542C4E
Received: from mta1.migadu.com (out-159.mta1.migadu.com [95.215.58.159])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4CD91180004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:14:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="D/Ujm1Vh";
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.159 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452087;
	b=tVmwPJeYzR7E7pU1kwAgbV7nrkSNZgMJwx1odytLWi8waQtw0rdFjZ0O8i4q+kdnppZm1v
	4Cgwwua7QEcqTyCWjJuWBNALZeqoEXe0NJZLD5LWdZktuVDfj2lSo4jXcF2nZgJWdIp0Se
	K+jGNIdlsI09vNrksEaWHUL3I8J7lEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452087;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fXjbDe5CR3IBB+MSxeLU4/6C8OW4bmlrbUc9dhi1kWY=;
	b=aAqhi/amRFBdMWocRo/9ZaeK8VoCIhLGGe9LwuBm0VIJf53w/4TblN5UCGXHIpgNQ8YmmH
	N+b32nNld8KB/LlAuMTTAznChA7EWSldtBEMf2HxJ0Pxtaj7qNFt0e9NbpSbhEK9yRs6fz
	wGYPUMuqdOHQEEvJqxYl4E1PpmYsLGM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="D/Ujm1Vh";
	spf=pass (imf16.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.159 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=nZpsSn9tkEu5QTu/cE5YpuNVIw5yednLifPY+gBWp84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797452085; v=1; x=1798056885;
 b=D/Ujm1Vh/eptJ8HL7ujdsdAnYd0NNINafeo8pl47J4F2MQ2BFqEGn/DB8zTypBijBIeO99ya
 HhceSlHIyFMz80LgStsHxemswTjfM3eDC5WwN0eNF0dLUe0Pyl27Hhv225A+CeaWusaJnkwxtLL
 wX4LRDRLEt+4R6Mt56g97u84=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id f8893902ff9a8dcc;
	Wed, 16 Dec 2026 20:14:45 +0000
X-Mizu-Trace-ID: f8893902ff9a8dcc
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Wed, 16 Dec 2026 12:14:40 -0800
Message-ID: <20261216201442.3233098-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4CD91180004
X-Stat-Signature: 6rmbheoq9qtz4jc57h1jt89o3p1xizue
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797452087-561773
X-HE-Meta: U2FsdGVkX196g/ugU4NMGlV/lmotFIO8qUYBejI/oK7pGiFhhprvm2mzFCOU8ZiZByjydSp0+NkUF7fYUFMMxmt7ymlAI8GgcRCf8CyMuF64wM1T12rLB31cw9flnfG9uiRGWfwHcBL0UV8fYyXFv0qGxkgWD7Z0tBJjOwIGCsHRLlz0D5cF+393SRSvX3OOnBEAQbhhyWSKlQyjVuMav3l7Pyz6vGsgYtRTKsTDRc25GyQb/ZkBLIjEYSklFR73Ygpxh5y6hvc/qbo9UY65XfqQ6gsVil2jmQsOIUavPblMeFNXScvdZjzDaToc1KOFCN469EA67SmogKrRpotti7qxbnLNgXaB9HBD7PlICu3dWAKCJp5f3J2g3yEjPS9U/E3d2CzFbG+5A4s+7HnKyeDc7/2cCU4DpOZKQ4bxdgt5EoX4pVuFOcieGqmsL7ElMbBBGxfyTGCLRUZzTdO8+pbIBK17D4nd8hNNjsbNNEXKdEh/1BgQGPivaih1vTQbLikDBcIbTm4R79e8rzqtQMGY7UoYO1bNX9wPvyWUx0a5PNJyQ85JWG1YrfNgrXxx5QHjXnTnbM8I3B8zgJgRQv1QtwCuwvYAfpcRM2TevRMwF/xFS64Mg6eDuu2HQ03nqT9Z7OPFPqnHS82/gcKVTyViTsWM9yMur16D8GNSQUsFVf2tOMyPbTTn02m2T8EdH5wKhQZX/d5zdMcZ4pjIxfbL8/Q33q9wjDOJnOdRNaiMF2bFxsBvRGJVTuG5OIcTfeNBswpu+pwADo60XCzLTkkp6YusayWe+FJryDx6XhZS0exDIbCTP49Z+vNAHycIYxdwd89SRX18aAxpss0OeUO9HNRFYldo5tofkTrugRfCEx5tGa4TI7eArBH8nWdSq0hXTlQTxtEz2N/VYUl0JbJyzonDUJe6myOoMP4qMVmiVZnmHlCEZw8W80Yj8cu0dw004e+o3XTHmXazB/7
 f3Lg9d5t
 eUnKhCb4/CYMJhl3g+AuAri39lmnEWB76yqUUEP8qBL5QWqkCG/R5gLMlmtI45F4Xr2WytW3IGheHdhwOkr0J0muHorKM+Eng/kC0qtvrKb5wJE0yZiG7ADDBuGZesQ/wcOreE7KGnHRIaYohxB8sOLlnqYzSHHBeKXwPN9QD0mUkF8pAb01htmOZSjP7dA1rbfvM4bKm4AB4e64L0grKGEWuemabj6GhlhzWv8wdiIZ1H9bXsDAJfX1recjE3AuZIG/BB75iCRSBr0flPMq0EDVwdLBCaDpRmdGwOJOGsV1h6ehIfFcDfB9B5SsO1+0OKhXu639ENY7BTWPlOFXBH31HfRkA9qhbgMQTgKoqO6qi+tm8Sot4M7emgsUu4JmwnxlixFvL3aWHEJRTlXSHqWrbw5rdQYZJfbD0vzBXVid/twN0KrDz87NtbrK7XW7LmpfoU4KScdBYTQBTyUJR5uWDw4lahnSoYa3HGctiofyXiy73/UMqwfPG0zLj7JMvPMWL4F05gxpbuOgwe7K5JUUeBMq/f8EV37Xj4BFvzbE/QNtVggIZlTbuSV7QcaQihofAfGjZyqcHzu4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 10:11:05 +0100 Alexandre Ghiti <alexghiti@meta.com> wrote:

> Hi Usama,
> 
> On Mon, Dec 7, 2026 at 10:07 PM Usama Arif <usama.arif@linux.dev> wrote:
> >
> > >
> > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > synchronous devices") made the allocator take free clusters before
> > nonfull ones on non-synchronous devices, so that the slots of a reclaim
> > batch are contiguous and their writes can be merged.
> >
> > With zswap, swapout normally doesn't write to the device, so there is
> > nothing to merge. But slots still pin metadata: a cluster keeps its
> > swap and memcg tables until all 512 of its slots are free, and the
> > zswap xarray needs a node for every 64-slot range with an entry.
> > Preferring free clusters spreads long-lived entries across the device,
> > so the metadata grows with the device size rather than with the amount
> > of swapped memory.
> >
> > On a Meta production host with a 256G swapfile behind zswap, replaying
> > two hours of swap slot allocations and frees with free-first populates
> > more than twice as many clusters as nonfull-first, ~180M of extra
> > metadata, and it is still taking fresh clusters at the end. Left
> > running, it would populate the whole swapfile, for 640M of swap tables
> > alone.
> >
> > Let's treat zswap like a synchronous device and fill nonfull clusters
> > first when it is enabled. Discard devices keep spreading their writes.
> > The cost is that pages zswap still sends to the device, on a rejected
> > store or on writeback, may merge less well.
> >
> > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > entries, free-first ends up with all 384 clusters populated; with this
> > patch, 129 are, against the 122 needed.
> >
> > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > per allocation attempt. Otherwise, a toggle between the two checks in
> > cluster_alloc_swap_entry() could skip the free list entirely.
> > ---
> >  mm/swapfile.c | 21 +++++++++++++++------
> >  1 file changed, 15 insertions(+), 6 deletions(-)
> >
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index d59fa82208620a..76cae521135cee 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
> >
> >  /*
> >   * Prefer a new cluster over a nonfull one if the device needs discard, to
> > - * spread out the writes, or if it is not synchronous, to keep the slots
> > - * of a swapout batch contiguous so that its writes can be merged.
> > + * spread out the writes, or if swapout writes directly to an asynchronous
> > + * backing device, to keep the slots of a swapout batch contiguous so that its
> > + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
> > + * rather than submitting contiguous device writes, so reuse nonfull clusters
> > + * first to avoid fragmenting swap tables and zswap XArray nodes across the
> > + * entire swapfile.
> >   */
> >  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> >  {
> > -       return (si->flags & SWP_PAGE_DISCARD) ||
> > -              !(si->flags & SWP_SYNCHRONOUS_IO);
> > +       if (si->flags & SWP_PAGE_DISCARD)
> > +               return true;
> > +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> > +               return false;
> > +       return true;
> >  }
> >
> >  /* Try use a new cluster for current CPU and allocate from it. */
> > @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >         struct swap_cluster_info *ci;
> >         unsigned int order = likely(folio) ? folio_order(folio) : 0;
> >         unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
> > +       bool prefer_free;
> >
> >         /*
> >          * Swapfile is not block device so unable
> > @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >         }
> >
> >  new_cluster:
> > -       if (swap_prefer_free_cluster(si)) {
> > +       prefer_free = swap_prefer_free_cluster(si);
> > +       if (prefer_free) {
> >                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
> >                 if (found)
> >                         goto done;
> > @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >                         goto done;
> >         }
> >
> > -       if (!swap_prefer_free_cluster(si)) {
> > +       if (!prefer_free) {
> >                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
> >                 if (found)
> >                         goto done;
> > --
> > 2.53.1-Meta
> >
> >
> 
>   For the record, Nhat suggested the same thing on my patch [1], and I
>   measured it at the time but never posted the results. That's why my
>   patch kept free-first for zswap: when the shrinker is enabled, most
>   stored pages end up on the device anyway, written to the slots
>   allocated at swapout, and nonfull-first regresses the workload under
>   iocost.
> 
>   The test runs mysql/sysbench in a 256M memcg, with zswap and its
>   shrinker enabled (it wrote back ~90% of the stored pages) and iocost
>   on an NVMe swap partition. Nonfull-first relative to free-first, 5
>   runs each:
> 
>     throughput                              -3%
>     p95 latency                             +10%
>     iocost wait                             +9%
>     device write requests per transaction   +8%
>     device read requests per transaction    +13%
>     pages per write request                 -8%
>     pages per read request                  -12%


Thanks for the numbers. Your cgroup has writeback enabled and the pool
isn't full, what the current version does is fill nonfull clusters
first even though the shrinker writes most of those pages back.

I could reproduce it in a VM, with a DB-like stand-in for sysbench in a
256M memcg, the shrinker writing back ~90% of stored pages, and iocost
on an emulated NVMe. How much it costs depends on how full swap is. At
25% used, nonfull-first needed 1% more write requests and lost about 1%
of throughput. Once swap was more than half full, so that every swapin
frees its slot, it needed 14% more write requests and 6% more read
requests, and lost 6% of throughput (1-4% with iocost off, depending on
how busy the device was). The memcg size didn't make it smaller: 1G to
4G memcgs at the same overcommit gave the same results as 256M. How
full was swap in your runs?

I plan to keep free-first while the shrinker is enabled for the next
revision. In the same VM it is indistinguishable from free-first.
With the shrinker off and nothing written back, it still keeps the
populated clusters at the minimum (254 vs 2445 with free-first), at no cost.

> 
>   [1] https://lore.kernel.org/linux-mm/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
> 
>   Thanks,
> 
>   Alex
> 

