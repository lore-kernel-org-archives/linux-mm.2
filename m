Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18416606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YPlyqs9a
Received: by kanga.kvack.org (Postfix)
	id 745976B0991; Thu, 10 Dec 2026 16:13:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71CFA6B0993; Thu, 10 Dec 2026 16:13:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 635B96B0994; Thu, 10 Dec 2026 16:13:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B3386B0991
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:13:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BD2E2A78C5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:13:25 +0000 (UTC)
X-FDA: 85529324370.30.0F3DD41
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf28.hostedemail.com (Postfix) with ESMTP id B9CD0C0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:13:23 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=YPlyqs9a;
	spf=pass (imf28.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796937204;
	b=gPMxOuarcxW4d/Z723kEslvpnNajdGCp/W3mX+OqJE+f+wduPkChdS+tuLgZXLZNNmWlR/
	vI8nyqcYZhgFne3flcDfmf358M57geKGIxqXUhmKnjCH/Cme699UphduB/R0mPP+lD3zI2
	chAcfE64AkGwQjzUkitVQc3PA/YTlto=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796937204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qVVWzJQoesGO8G9i+OTbESYAZXsBGM55M73ZtR7XurE=;
	b=4r1KFkwAwhQ/2Bn4d4cVFTnyXu3iVg6aGlTBE/6C1xEOjsq8Sdo889SUgEWS8mFbFQziyK
	zw3GIy2wSFZfMxQqqwHlXrNkE0Jid1Rajs69/iWof0/vRnKt7sThm22Eic72cPnhLqoyga
	oM0Y61O2xY/b77dLVOb2rAsEhdfwUqY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=YPlyqs9a;
	spf=pass (imf28.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:From:Reply-To;
	bh=qVVWzJQoesGO8G9i+OTbESYAZXsBGM55M73ZtR7XurE=; t=1796937203; x=2112297203; 
	b=YPlyqs9aQSdJD+Luy5pQFVUac2oEu/tgvCQc3YQO1NkA2YIKlffRG9jE+E17c/iJsnXU69xdj6n
	QcctjQibiqKif4j2AzwhYsxjx8spTmVMdlTKx0TUOPAXINqVLM2KTVCu8ouFkW0vFfB9NGJfJXztE
	cwDdnV98YEkLNiyzWop0MXVic98RqM8iIOnk0mHOgqxn/uV3yH7/OVFmu+IwI6khq30ciitONk8O2
	KJIdh/KJxhLW7CUwWG/R+CBqiNWuzj5GyuDRpdnIWH/prNkF16WHRo8A8IBTKzN9QNhP/PID8e5ww
	SwiSupc465oL/hcd95y2YrN1ZR5o+9H7hu7w==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xblRt-00000004bD6-0bxR;
	Thu, 10 Dec 2026 22:13:09 +0100
Date: Thu, 10 Dec 2026 18:13:00 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org,
	kernel-dev@igalia.com
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than
 SWAPFILE_CLUSTER
Message-ID: <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br>
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
 <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B9CD0C0013
X-Stat-Signature: b3udwutjrdquow7gtpd4piu4oiz4dcya
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796937203-526077
X-HE-Meta: U2FsdGVkX1/m5ZbOSyfjdVYIv8D38eaw5mJXp7VUHk5isn8Xmx6DnrBgIgllLn35HG+IGHjoWJ4tQqnzqFiNDmA3oU0uvFTrQ5gNSYq05LrrM2A3oW+MEAxWBzGLCsoN+1+/T9MvzTM0e+hk52TT/HL4nNVBzMdCDXIxeFyMI3Eke8/DkXkIgsVqoMx56ZYPCVbJXoNGFf0q0VbK8vpIOki6LVJXOnLyI9FWY1WR9sgzRbDUYMPrq9EVFzUxqCRtFKLiDfJ3qjHto0U5A3Q3q4Kx0cnmqR4ka+2iawxGR4wy6UVFPd8GmP3vDptua6MsvnnFoJlZjZ7b3ec7fxaKNUt0K0lpbr5mNpLtzS4/P8LY/rKmCyWEkqbEM1yKcTqmVA7V7gNXPMK2fu9A/m3uZON85veKFtURSi173uuQz8Hz9uM7kP5aod7QMP6e6ldD2LvRG7ArqyCqDzfNe0PQ+WBFcPU4dO5bRIoqoP/LnE3hQpXdb0To1WQQvoDPt3fII3RRWY2Qo4+lE9qVQQVGdi4s6UnEKWT+wftchVS7MTqz/9cGYYQak+VqoQVIZ3Be0lUUipBI1H5CTXwe65oMvQJ9y4pH6Fkn6w4FEZgyRPO6korq2oW7qtgJloImJ7J61VAnBE4vdtpuF9/dHYuEVTGFzSB7hydttV/EVQWOQ2TdEozbtQwgYdIrjiH49gOXwbBc3dY2ZKGQBRVIF6uu2g4VmG3EbZFdxlUkYXvOYg3MXa/fFemHywIiIk+tJDSkJEs17NM6B1R/YSpOxmv9BIn21/IVHE2/IqzGbSc1upSM0Bv89H1VwLufTLpDFkLURRS9SbTXK7UTF/YnH1nlmg/B7TsBl0nWh7BE9iBj+PcwcYdyDi866nzBlHBxrXcanw48yVEocaFtoOsWE8453i7MprT64nfJNP1IGgk+mEyJbxmE0g0/ooFvXdgyf26/ziC6G3VHPCrSB3wq9Fz
 IPurE4B/
 bqIcWaY9Q3WDBpLWVivvOVozUUJGoWRth4yXFNGHYIyKCsIQ9JRchojFLY4YiMUn6qWbNS0ugwGtPzkYOczCcx9hkHSmmYElL0JF34cX6p0h9cQcR4FPzmU+TuD/wuIhB6DkKGYg5SizAWrqN97ADRzTHKbyeraIe93rYfjnwV8mdNDps3NGdKHlZn/2nv5TrM7ngWAQxynOZGcMu++8kpJRxIxjcFRvp7Sqg5aEajU/nIlJCqh7iHn9IpPpx/i0vjorzL/ldK+fPwr6il9thlu3VwJje7fA2GYiOqHyxTEDZwPksmxiLInpvp/k3p4AHQlf9e/NyxCNQKvgxkgeLYutLHs7H8ByIH8oi39xlGTVPv0z2V+wUhx3c4Cz2Icd1ZWlNnOIwfSVaSrriNo2AJQNEejANeWmiVUtPJbc+nDtC0ZDa90VxHd2QGMHs8Vs+h7yxXlSnm3mlSr81DTMWp6SoWkYfcv+UQKm1JqqHQwEmRiavvSfz6QB7YhLxjTxFySKZZ0pDsxusrHVTeOUIxGns/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:18:51AM +0800, Barry Song wrote:
> On Thu, Dec 10, 2026 at 3:37 AM Thadeu Lima de Souza Cascardo
> <cascardo@igalia.com> wrote:
> >
> > On certain platforms where CONFIG_THP_SWAP is disabled and PMDs are larger
> > than 256 pages, as is the case on 32-bit non-PAE x86, an order larger than
> > SWAPFILE_CLUSTER may be requested at swapin_sync during page fault.
> >
> > This will trigger a WARNING and the fault will not be resolved, leading to
> > continuous page faults until the process is killed.
> >
> > Do not allow any order above SWAPFILE_CLUSTER size. That will stop the
> > WARNING and the fault loop.
> >
> > [   51.828467] ------------[ cut here ]------------
> > [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> > [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
> > [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
> > [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> > [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00 00 000
> > [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> > [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> > [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
> > [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> > [   51.832762] Call Trace:
> > [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> > [   51.832762]  swapin_sync+0x5b/0xc0
> > [   51.832762]  do_swap_page+0x223/0x12f0
> > [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> > [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> > [   51.832762]  handle_mm_fault+0x790/0x16c0
> > [   51.832762]  exc_page_fault+0x35d/0x7b0
> > [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> > [   51.832762]  ? __common_interrupt+0x44/0xd0
> > [   51.832762]  ? doublefault_shim+0x160/0x160
> > [   51.832762]  handle_exception+0x12f/0x12f
> > [   51.832762] EIP: 0x4f2278
> > [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45 f4 997
> > [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> > [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> > [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
> > [   51.836781]  ? doublefault_shim+0x160/0x160
> > [   51.836781] ---[ end trace 0000000000000000 ]---
> > [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> > [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> >
> > Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
> > Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> > ---
> 
> I wonder if we should just do the following. With THP_SWAP disabled,
> we are unlikely to have opportunities to swap in large folios.
> Checking for contiguous swap slots on every swap-in seems like
> unnecessary overhead.
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long
> thp_swapin_suitable_orders(struct swap_info_struct *si,
>         pte_t *pte;
>         int order;
> 
> +       if (!IS_ENABLED(CONFIG_THP_SWAP))
> +               return 0;
> +
>         /*
>          * If uffd is active for the vma we need per-page fault fidelity to
>          * maintain the uffd semantics.
> 
> >  mm/memory.c | 2 +-
> >  mm/swap.h   | 7 +++++--
> >  2 files changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/mm/memory.c b/mm/memory.c
> > index 124b816b066c..174de2a7269a 100644
> > --- a/mm/memory.c
> > +++ b/mm/memory.c
> > @@ -4889,7 +4889,7 @@ static inline unsigned long thp_swap_suitable_orders(pgoff_t swp_offset,
> >                 order = next_order(&orders, order);
> >         }
> >
> > -       return orders;
> > +       return (orders & SWAPFILE_CLUSTER_ORDERS_MASK);
> 
> As explained above, I don't think we need to try at all. In your
> test case, you happen to be able to swap in a large folio, but
> this is very unlikely in real-world workloads with THP_SWAP
> disabled, where each 4KB page is swapped out individually.
> 
> However, does this bug also occur with THP_SWAP enabled?
> 

I could not reproduce it with THP_SWAP enabled. thp_swapin_suitable_orders
calls thp_vma_allowable_orders with BIT(PMD_ORDER) - 1, and
SWAPFILE_CLUSTER is HPAGE_PMD_NR, so everything works out fine.

I wonder if we decide for some reason to make SWAPFILE_CLUSTER smaller than
PMD size in certain configurations that we would need to mask orders like
that.

Even though swap out on non-THP_SWAP is done on individual pages, those may
be split large folios and may end up picking adjacent slots, which would
the allow for large folios swapin. I can't tell how likely fragmentation is
such that it would be unlikely to get adjacent slots, but on a freshly
booted machine, I was able to reproduce such large folios swap in, hence
how I could reproduce the issue here.

Thanks.
Cascardo.


> >  }
> >
> >  static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
> > diff --git a/mm/swap.h b/mm/swap.h
> > index d488a69c2809..4ae8d6e90428 100644
> > --- a/mm/swap.h
> > +++ b/mm/swap.h
> > @@ -29,13 +29,16 @@ struct swap_io_ctx;
> >                                           SWAP_CACHE_PFN_BITS) > SWAP_COUNT_MIN_BITS)
> >
> >  #ifdef CONFIG_THP_SWAP
> > -#define SWAPFILE_CLUSTER       HPAGE_PMD_NR
> > +#define SWAPFILE_CLUSTER_ORDER HPAGE_PMD_ORDER
> >  #define swap_entry_order(order)        (order)
> >  #else
> > -#define SWAPFILE_CLUSTER       256
> > +#define SWAPFILE_CLUSTER_ORDER 8
> >  #define swap_entry_order(order)        0
> >  #endif
> >
> > +#define SWAPFILE_CLUSTER (1 << SWAPFILE_CLUSTER_ORDER)
> > +#define SWAPFILE_CLUSTER_ORDERS_MASK GENMASK(SWAPFILE_CLUSTER_ORDER, 0)
> > +
> >  extern struct swap_info_struct *swap_info[];
> >
> 
> Thanks,
> Barry

