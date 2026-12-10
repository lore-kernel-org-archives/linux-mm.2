Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 560E5606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT
Received: by kanga.kvack.org (Postfix)
	id E92C36B071F; Thu, 10 Dec 2026 02:18:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E446F6B0721; Thu, 10 Dec 2026 02:18:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0B906B0722; Thu, 10 Dec 2026 02:18:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A85C6B071F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:18:25 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0E931A814B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:18:25 +0000 (UTC)
X-FDA: 85527220170.30.9FA27A2
Received: from mta1.migadu.com (out-129.mta1.migadu.com [95.215.58.129])
	by imf19.hostedemail.com (Postfix) with ESMTP id 61D3F1A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:18:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ThU8H9FT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.129 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887103;
	b=XjcUUQBMtcLktYBlmx7r7wyfFki5Ah99AF0rNzw4lIqkX0lz1g2fY10uOL1/9Cj56rXNBs
	HY4Ita/vusoIdaBMOJ1TpJZE07kRRMNJ/qEYmmbiiJ5Ipw+RYERqBOYu9OhBIiDfBvczdU
	LCwZIhnMOwq/Jj5qQcYcu8bZU+hcxSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oGNEruStR4G3LX2VL4DkPS5XsS90NX5kS9UCmdj/rlo=;
	b=Zk2vOCktEIB4oqmnQN0+VdRKAmC6m2NgKvB0Ih4Mvb3bwDovhG+U7QUcZTa55PLrUE83i7
	JFxm7i6QMFNMtDB4y8czI9p6ZRBG3MtlzTbYRGxHMGsCFbmRUPDUM6W3CwHHG0n5UPzd3d
	9GB0Ejy8DPId/R/kmKJ1DaKT4aJURXc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ThU8H9FT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.129 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PYmAyqyPRFQfrO/XAqV94Am8rNNzMmsomYG899b/n2w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887098; v=1; x=1797491898;
 b=ThU8H9FTnUNqg4MnWrvPu60eQwi3lK9I8YPypOzelY0cbCwBjvbITbhhPfZi8ewH3PxEda0k
 S2cWZhA0lUIlSRZ0V61FrRzyU3BD+WqIpmhp8Yr2Ttz3I1/6tFkjiVu7muCPokk9ZqRjGs1U7K9
 M4q6RoWzn8qjIcnJzJif3Nug=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ba70d2869575fa7d;
	Thu, 10 Dec 2026 07:18:18 +0000
X-Mizu-Trace-ID: ba70d2869575fa7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <405ea098-b9c7-4c8c-98c9-fd864c5398ca@linux.dev>
Date: Thu, 10 Dec 2026 15:18:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Alexander Potapenko <glider@google.com>,
 Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-3-hao.ge@linux.dev>
 <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8he3rdpajxdj1is87qkcchdx1ctowrht
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 61D3F1A000C
X-HE-Tag: 1796887101-477510
X-HE-Meta: U2FsdGVkX190e/zjFF8OZxJy4H5HN/97CSINDrVSFmBSwQU1C3AAvroHayIdc42qfnR4dPk7ANBRvPeOpin2HDHx4sRKbCKlbkqCzlBhhKqHEfh6SR9ndOkum4cexPGmS6bLf04qQnj9+K9c2IBsLZvlleDyaBkCq3dlVZY0lxwDechw5McFrgGP4QDecrDcCjd92Ng5s4s1ajh+WXpwwh/PlpbvzN0nzLl/FyU7xRS+tYkRp6s2gBWwgw1UIOJeSWr7x5f6qU0FDMKQjgIrhWWOGHMO+YNejhCzL1cdHpwDKYSTI5XNRP1kLICmS4QepTKDgYzyJjFwGI1VrRokupkcQCp9q/xgV+XBvOFrwf5KddWQLfEjUSNOZXfaBbr/UjQcfp4pQrxbSKS9iud5k3hlJfkyqGmH84lNiEV6uYw1PbHW/V5cl8tk6XC271wDqWTLYPJSPpryx+BT/u5CouQvuxCktlj9rFg5SpZ+e2HF8l0ULmwnw+l1klHB19Kb2rbBhj21l6EdrlpruIsJIZXhGKl6xP+Lky+GmXChOX7xQNyhlOZAMSNXDBQtBRXYu9esgq9la7JhTGqx/IVJuBpmG1MJEiv/b19heGrS8L3P05RNom2qUCLWvTPxxK6Nd4YE0oYBUzYfFmnhyHRix40gPv+HG2pfUxqvEM9WsgaZ9cR29UOxqCs/XRSzVcpQLWPpeLMzibybXn1l5Cho45LKho8I73v/w8TW38BZ7quTPrmU3pireJfWsSHjMdPg3ElXKlIFu2zq8l81AN788+PDuRw5rVvBbmLWJ/A8KLmXYJY73PtsbU+NoWAEamTR+X6/4nXpUh9yBY1DvR/eZ+tiU0biowPZB+ZWfBzI9HJJYj2dFL9K+AzOJT0RI5zuwKa1RP73/H14To++0jo2hSh9MJfDVPU4VuWQ1/S3IBj5J7Jleo1ZZaC/44J341hdF5B9/lii6IwDZI0xoF7
 jRpwe9wE
 l7AJ9Xt7CYp/3cG5WaYTYyseGeogaYA/g+ZlZyvT3iNsTDwwMGp015Tx7oprWvwRFdni8OsBN5jvaJ5NTonVNvdf7j8rFvW/XPSMo7Rl9L68X7DFOLkgLmtjHiwHBYJN6xDvea+HWZbjLxR8M5h0ANCxitTr0smGrMcoGbcBTfyUMSKAv16JkmrnOLGf12P29x5WkoecJZ74R+JWm/sTLLaJVlXiuy/NJPZHGxi5qYdOmNp49TBAZyRvG88egflYmruaBKaKyhOppwTuNxibtfimRPMWz1AlM8yg5k3ZTSqSG6Al/8ADxrXT8GJUJKiX9N2Ow5Nhb+mLKeUF9Juw6l+FY3KPRf+gPMi2QKVVN/tjoK3nVbiA6sGee0TEUhMdqx/7Ir9giD4y4K0oZR/oNDM8YvNWAdfurfc2T2pQiP8ahd6Ue0vGil8X+Qax6/vc0DOgbgaQVVLUFYYR8Rdd72Z9zeMtE8RVXshJ58CILKKmtT7D6/icVA3jL3QYsNV+/X5vP86HhHHbKSeG2RDIynbw2p0K/Z688OyeG3pi3tgfvOnhHGrbZ77fENPniZuHZc0348DI3zfdbqT9OqHc+a6LWrElclWlJAUolr8yfc5w6BftUmxOOfvScMXnQKjFe3kGB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander and Suren

Thanks a lot for both of your guidance. I've learned a lot.

On 2026/12/10 00:59, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:27 AM Hao Ge <hao.ge@linux.dev> wrote:
> 
> Hi Hao,
> 
> To confirm Suren's reply on the v5 thread, skipping the metadata TLB
> flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
> intentional. Vmalloc shadow/origin pages are permanent per-page
> metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
> flushes both metadata ranges at map time.
> (FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
> flush when ioremap reuses a lazily freed vmalloc VA after a small
> INVLPG purge; feel free to send a separate follow-up patch for that if
> you'd like, no need to add it to this series.)
>

Sorry Suren, my bad. I just realized I missed replying to your insightful mail.

I've done a walkthrough of the KMSAN code. I can confirm this is the
case. KMSAN reserves and binds shadow and origin pages for each page
once the buddy system takes over memory management. These pages are
not managed by the buddy allocator, so they are neither allocated
nor reclaimed. The allocator hooks just zero or poison their
contents in sync with allocation and freeing of the corresponding
page, and since the buddy allocator never hands these pages out, no
other code can ever own them.

Back to our vmalloc example, when we call vmalloc, we map the
underlying physical pages into the corresponding virtual address
range. Likewise, we also reserve shadow and origin address space
for the vmalloc region, and we use kmsan_vmap_pages_range_noflush()
to map the shadow and origin address ranges for the vmalloc virtual
range onto the shadow and origin physical pages of those underlying
pages.

I also tried to think of the worst case here. After vfree, the
underlying page goes back to the buddy allocator, somebody else
gets it and uses it through the linear map. We clear the metadata
PTEs together with the main ones, but we do not flush the metadata
TLB, so some CPU may still hold the old translations for the
shadow/origin VAs. Now if a driver has a use-after-free and reads
the freed vmalloc range on that CPU, its shadow lookup goes
through the old translation and lands on the metadata pages of
that page. Those pages are still the metadata of the same page,
they are just serving the new owner now, so the load is just a
misread. This does not affect subsequent UAF behaviour.

So for KMSAN, flushing the TLB at reuse time is acceptable and safe from my
perspective.

Thanks again to both of you for helping me sort this out.

Regarding the fix for kmsan_ioremap_page_range(), I'd be glad to
take it. It's a good chance to solidify what I've just learned,
but I'll get to it only after I wrap up my current patches.

>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
>> the origin pages. If the second mapping fails, the first one is left
>> mapped, and the callers do not roll it back. The next vmap of the
>> same metadata range hits the stale PTEs again and fails with a
>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>>
>> Undo the shadow mapping on that error path and flush the cache and the
>> TLB for the shadow range.  The mapping may still be cached even though
>> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
>> the cache flush to happen before the page table change and the TLB
>> flush after it.
>>
>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
>> Cc: stable@vger.kernel.org
> 
> We need to consistently CC stable on all the dependencies.
> I think it actually makes little sense for these patches, as KMSAN is
> a debugging tool, but feel free to keep the CC.

I will drop the Cc: stable tag in the next version.

> 
>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> With the stable tag sorted out:
> 
> Acked-by: Alexander Potapenko <glider@google.com>

Thanks.

Thanks to you and Suren for helping me work through the KMSAN logic.
I benefited a lot from this discussion.

Thanks
Best Regards
Hao


