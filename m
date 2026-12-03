Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16FC3606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W6u2S+Rn
Received: by kanga.kvack.org (Postfix)
	id 2150D6B05B8; Thu,  3 Dec 2026 08:00:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C5296B05BA; Thu,  3 Dec 2026 08:00:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B57E6B05BB; Thu,  3 Dec 2026 08:00:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D98526B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:00:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7D39E1C3D90
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:00:44 +0000 (UTC)
X-FDA: 85502681208.08.E0C0613
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	by imf13.hostedemail.com (Postfix) with ESMTP id 270092000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:00:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W6u2S+Rn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796302842;
	b=z+/M1N2d9HtpWkNxLgPGchs6W1m2uBeb43U4xm8mQcDIUCTk0bkQpls+U51w8yvpxJWpqn
	Epidro+oZJWqePw18y5GQJmoycB8fZKzXWnur/fyR1LGS+EAm9Fhe+klBnG8ZCUkqHYEOV
	m0FMUe/jgUys5NkWDYGQYG/0cyrccE8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796302842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1zav2tsWK1RACeeqoPAbRdFHzAX6xygqCU7XNF2amJ0=;
	b=SIiLMkR0EVTK0sMZr/MUmIFNWFQTBztTWshAWUDA5RLCcPHXH6WhTkMB75LDWGxo+o7BS1
	uFeyWn8Srw4NNRCHNdDPh7R6avcMHMfTCy1l1Ck5bn8FkfHJkag6EUiOQNHEtuns0+LfNC
	eQqCrjeN0pcRiEvjiP0kXRkAavc7Ia4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W6u2S+Rn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6ENR+qaBLcyKyLk3r5eej1yBKZWOpXYvpn4gACI5ujM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796302840; v=1; x=1796907640;
 b=W6u2S+Rnvt90XxQ1dBfXyV+h15sNvmGboc2075RKt+9V56fJDrZGVpIKKwcwfhgRVqXSMLJs
 M18I1OIwbeEM++WJvvq8BOPsKGlAtY2mDmSOZZD8IDns+GCIwrzgxlpU2O+927aErf3Q75ylvO9
 5etKF94m82AHyL/oHlzyARmQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 936803bbff5e718a;
	Thu, 03 Dec 2026 13:00:36 +0000
X-Mizu-Trace-ID: 936803bbff5e718a
X-Migadu-Flow: FLOW_OUT
Message-ID: <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
Date: Thu, 3 Dec 2026 21:00:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 02/11] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
References: <20261116071325.263682-1-hao.ge@linux.dev>
 <20261116071325.263682-3-hao.ge@linux.dev>
 <CAJuCfpHOZS6mp_no3wKmU3-S4HKspnbriUw8Mwtxf3nmw0-pfw@mail.gmail.com>
 <CAJuCfpFv=sCeib+SDWJNW6oqbNnhT+m3YjnfKh8jNkquzuYORg@mail.gmail.com>
 <793d63ff-c48b-431d-8a2a-4044feb45721@linux.dev>
 <81b05a10-1b20-4132-8cc6-c71b88f21414@linux.dev>
 <b63bc354-0f29-49fb-84ec-313bf4283360@linux.dev>
Content-Language: en-US
In-Reply-To: <b63bc354-0f29-49fb-84ec-313bf4283360@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: hs4ucgaqw17xx5is4k3qzc8qi9y8xr3z
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 270092000E
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796302841-433521
X-HE-Meta: U2FsdGVkX1/MOroom7yi7/FVmqFtCNor1ozAkalnh1yxSf5X3vdWxzmg6Ov4eMHu70OVJzPVfLQnn9MVgvGSdhLn4277Q+8y/Y9UB1QqpWJ4Wu+f2CC925yUqT2V31N2vBeDFs3TD2FEgOWYTEm3pvm9BZxnsgi7nangXegocA4TFd8Vw9Z0rPMQXM0IZX/2C1vApmZCdUuKz3w1Wf7XxL5EJpcMVF61MJgepBan42WHsNkShsvJhbJbvXJyzZc7xsx7Z9x5oVN8nQX6GLnqQPOecC5BH5GvBWUUBnG+BhvXua/ExnKzn81WCSwCVHdF7YcsGH8yjHGTMVmBecJjzW751QPs+0gtK1zpWbEmv2FkbwWmhRS+jhwqRmXapcpzUUC3sOFmxpNyFmMlG/W2BxmFxLb01KSBqU8kH3cQsDSI7sjfW563fvU8vlEXRGDZp8e1SarUA1JnhDb6HTztpf82gMX2WqliaL6Vf3SvbIqCLiGFVE8Tnkp2EhV8kBSyQctjL2sj2rirXtrj7Xbe3vs/CVPxnNYlqVKYGYr2Q5u2MsE+KSbL3TEdZX6myGNK1T7Awpm9VBtg4PCJp4T25D+jJJqadImWX0xjUCjcPS086VjV21i25g7IgTDrZ1CQ79A+RzTNjz4iFBV1Q/BJV1WBbhqK76i2V4pWht3/8sP8+DcBHKyoFuLzvkH4aUq5cJYLVF3VjCbZdn5Mkew7txlHoVQTzKIbEzytUQO4Ua4CbNp/A3FWaHj9I412htzhgr9eK3N8ZcvPkESBfTRhjBdWTZ6jRDr+EnfCoLdrOZ5lQbzeDONYsqAdg011CxIaUosBizxH1YbHm8L6h0RWGfFNydSge/eThjncJa8h1ynzPmj2B8nZCtPNQcOwWD+oI8YJpwvTNV4uJ0qPrOoTcUhUojRsJewOAmmQmLrG1dOoLY6RxECt6MTtdYeGhDV3AW1E46xoEAoOWwJSgf1
 1V4Mp6f1
 WjOXUAdEJayahMMjEGJk7MDK3nEEFPKSEA9GcJ9wxpPcjKFk+kNc3JT7ZY08oKBX88IIIKJXMV9WCM0Oi74Z7GIX3YrfiqGE+nz9MjTOIMpr+SzJ32zxkfpOLxrprLhIu3FyAB8XxzYYHG7BZbOEvMyWJWnNSaxYIElDlDCWaYdvFdmkZbV82sTc+BsQLWVgaLMcgdFHyABcQJqr6A9cGBA+5dQpJL0FrikcGzPmrM5yTS0zVxm1E662dPdqEBkPKeaQ2utGGkg4Q7jWZzXYg6203fke5tEXZ9I5xW2v73/nhS8E5avlEhu49utpvnEPjSM+CPlTpI5bWpbFvg97kPqQNxJol5N4Ob7UqYLfOwk/hdPlPXTnD8OTNpczSZWoXFwoZV9dkKApVHohnh6CjXwH6lV8SqI3C60asKOY+uSfW334UMgQNWoyfWjYtLv4Teps5g8ILW4gF6VYe17tAyCqKnROzIZfgWDu7Tg65X1Xw5Kao1EufjkIuG4tDbglTPKqPQsdEbnCcZLusk88xKA5qve3eOiW5f2W8kMaD/chzlsfEWmlPgPYxufplrgEJtyR9Z9xey41M14b3T3LPRz+FcgHmZLNvetPE2uTRTXVhA9+JvhLcijaQLWAqJtFW01wb/s3CrhUoUDcA2GkY7IvDZmXLwInTsulRGlZM5S2q9y35DBvT+YftULD8lauDIiWNYYlKW5OKQsJjv20WOsAQ9GVDI0DlAJi0DWDUEweNYH2jHq7Vfnf4Sg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/11/25 16:20, Hao Ge wrote:
> Hi Suren
> 
> 
> On 2026/11/23 18:15, Hao Ge wrote:
>>
>>
>> On 2026/11/23 16:12, Hao Ge wrote:
>>> Hi Suren
>>>
>>> On 2026/11/21 05:49, Suren Baghdasaryan wrote:
>>>> On Fri, Nov 20, 2026 at 9:14 PM Suren Baghdasaryan <surenb@google.com> wrote:
>>>>>
>>>>> On Mon, Nov 16, 2026 at 7:13 AM Hao Ge <hao.ge@linux.dev> wrote:
>>>>>>
>>>>>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
>>>>>> the origin pages. If the second mapping fails, the first one is left
>>>>>> mapped, and the callers do not roll it back. The next vmap of the
>>>>>> same metadata range hits the stale PTEs again and fails with a
>>>>>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>>>>>>
>>>>>> Undo the shadow mapping on that error path, the same way
>>>>>> kmsan_ioremap_page_range() cleans up after a partial failure.
>>>>>> __vunmap_range_noflush() only clears the PTEs; nothing has touched
>>>>>> the shadow mapping, so no TLB flush is needed.
>>>>
>>>> After a second thought, kmsan_ioremap_page_range() does not skip TLB
>>>> flushing. __vunmap_range_noflush() comment at
>>>> https://elixir.bootlin.com/linux/v7.4-rc1/source/mm/vmalloc.c#L497
>>>> says:
>>>>
>>>> The caller is responsible for calling flush_cache_vmap() before
>>>> calling this function, and flush_tlb_kernel_range after it has
>>>> returned successfully ...". There are no mentions of guarantees that
>>>> mapped PTEs require explicit access to be cached. Please double-check
>>>> if this is safe.
>>>
>>> That's a subtle detail. I've looked up the relevant documentation.
>>> You are right, and my "no TLB flush is needed" was wrong.
>>>
>>> The Arm "Learn the architecture" AArch64 memory management guide says it
>>> in "TLBs and Changing translations":
>>>
>>> https://support.arm.com/documentation/101811/0106/TLBs-and-Changing-translations
>>>
>>> If you change a translation table entry, or the controls that affect how entries
>>> are interpreted, then you need to invalidate the affected entries in the TLB. If
>>> you do not invalidate those entries, then the processor might continue to use the
>>> old translation.
>>>
>>> The undo changes the shadow PTEs, so the TLB has to be invalidated.
>>>
>>> I also checked the Arm Architecture Reference Manual:
>>> https://support.arm.com/documentation/ddi0487/md/-Part-D-The-AArch64-System-Level-Architecture/-Chapter-D8-The-AArch64-Virtual-Memory-System-Architecture/-D8-16-Translation-Lookaside-Buffers
>>> rule R SQBCS:
>>>
>>> If a stage of translation is enabled for a translation regime that is not out-of-context,
>>> any translation table entry for that stage that does not cause a Translation fault,
>>> an Address size fault, or an Access flag fault is permitted to be cached in a TLB or
>>> intermediate TLB caching structure as the result of an explicit or speculative access.
>>>
>>> So it may already be cached by speculative access even if there was no explicit access.
>>>
>>> For the kernel side,  Documentation/core-api/cachetlb.rst
>>> https://elixir.bootlin.com/linux/v7.4-rc1/source/Documentation/core-api/cachetlb.rst
>>> says that The "TLB" is abstracted under Linux as something the cpu uses to cache
>>> virtual-->physical address translations obtained from the software page tables.
>>> Meaning that if the software page tables change, it is possible for stale translations
>>> to exist in this "TLB" cache. Therefore when software page table changes occur, the kernel will
>>> invoke one of the following flush methods _after_ the page table changes occur:
>>>
>>> The condition there is the page table change, not whether the range was accessed.
>>>
>>> Likewise, I believe flush_cache_vmap() is also required.
>>> The sequence in cachetlb.rst is
>>> flush_cache_range()
>>> change_range_of_page_tables()
>>> flush_tlb_range()
>>> so the cache flush has to happen before the unmap.
>>> This is exactly the contract that the __vunmap_range_noflush() comment you quoted spells out,
>>> the caller is responsible for calling flush_cache_vmap() before the call and flush_tlb_kernel_range()
>>> after it.
>>>
>>> The code will do:
>>>
>>> --- a/mm/kmsan/shadow.c
>>> +++ b/mm/kmsan/shadow.c
>>> @@ -258,6 +258,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
>>>                                             o_pages, page_shift);
>>>         kmsan_leave_runtime();
>>>         if (mapped) {
>>> +               /* Undo the shadow mapping set up above. */
>>> +               flush_cache_vmap(shadow_start, shadow_end);
>>
>> Sorry, this should be flush_cache_vunmap.
>>
>>> +               kmsan_enter_runtime();
>>> +               __vunmap_range_noflush(shadow_start, shadow_end,
>>> +                                      gfpflags_allow_blocking(gfp_mask));
>>> +               kmsan_leave_runtime();
>>> +               flush_tlb_kernel_range(shadow_start, shadow_end);
>>>                 err = mapped;
>>>                 goto ret;
>>>         }
>>>
>>> Thanks a lot for catching this, I learned quite a bit about the TLB
>>> along the way. 
>>>
> 
> Let's revisit this. Unless I'm missing something, the unmap counterpart,
> kmsan_vunmap_range_noflush(), appears to be missing its TLB flush.
> 
> Taking vmalloc as the example:
> 
> vmalloc
>     __vmalloc_area_node()
>         vmap_pages_range()
>             vmap_pages_range_noflush()
>                 kmsan_vmap_pages_range_noflush()
> 		    installs the shadow/origin and flushes
> 		    their TLB at the tail /* flushed */
> 
> vfree
>     remove_vm_area
>         free_unmap_vmap_area
>             vunmap_range_noflush /*shadow/origin PTEs cleared,
> 				   no TLB flush */
>             free_vmap_area_noflush() /* area -> lazy list
> 
>     ... later, when the lazy list is settled: 
>     __purge_vmap_area_lazy
>         flush_tlb_kernel_range(start, end);
>         /* no shadow/origin tlb flush */
> 
> So unlike the normal paths, KMSAN performs the TLB flush when the range
> is reused and re-mapped, rather than flushing it immediately after unmap.
> 
> I'm not sure this is safe. Reading the documentation, this should not be safe,
> perhaps I have misinterpreted the documentation.
> If this was intentional, maybe a TLB flush is not required here, but if so I would
> expect it in the purge instead, together with the main range. After all, vmalloc is
> frequently called, and lazy TLB flushing is an existing optimization for vmalloc.

Update this point. While the logic is shown here, this change is not present in v6.
I originally expected this to be relatively straightforward, so I've spent the past
few days working on it. The code change is not large.

However, I've noticed one subtle detail about the x86 TLB.

static void init_flush_tlb_info(struct flush_tlb_info *info,
				struct mm_struct *mm,
				unsigned long start, unsigned long end,
				unsigned int stride_shift, bool freed_tables,
				u64 new_tlb_gen)
{
	/*
	 * If the number of flushes is so large that a full flush
	 * would be faster, do a full flush.
	 */
	if ((end - start) >> stride_shift > tlb_single_page_flush_ceiling) {
		start	= 0;
		end	= TLB_FLUSH_ALL;
	}

	info->start		= start;
	info->end		= end;
	info->mm		= mm;
	info->stride_shift	= stride_shift;
	info->freed_tables	= freed_tables;
	info->new_tlb_gen	= new_tlb_gen;
	info->initiating_cpu	= smp_processor_id();
	info->trim_cpumask	= 0;
}

On x86, when we call flush_tlb_kernel_range, a full TLB flush will be performed
if the range exceeds tlb_single_page_flush_ceiling (which defaults to 33).

void kmsan_flush_tlb_range(unsigned long start, unsigned long end)
{

	flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end));
	flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end));
}

@@ -2447,6 +2448,7 @@ static bool __purge_vmap_area_lazy(unsigned long start, unsigned long end,

        if (nr_purge_nodes > 0) {
                flush_tlb_kernel_range(start, end);
		kmsan_flush_tlb_range(start, end);

If the lazy region being purged actually exceeds 33 pages, we will end up issuing three consecutive
full TLB flushes, two of which are unnecessary. I still need to think about how to optimize this,
so I will defer this part for now.

That said, it has been a really good learning process for me.

Thanks
Best Regards
Hao

> 
> Would you mind taking a look at this concern, or letting me know who I could ask?
> This would be a good opportunity for me to brush up on my TLB knowledge, and I would
> greatly appreciate your input.
> 
> Thanks
> Best Regards
> Hao
> 
>>> Thanks
>>> Best Regards
>>> Hao
>>>>
>>>>>>
>>>>>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
>>>>>> Cc: stable@vger.kernel.org
>>>>>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
>>>>>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>>>>>
>>>>> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
>>>>>
>>>>>> ---
>>>>>>  mm/kmsan/shadow.c | 5 +++++
>>>>>>  1 file changed, 5 insertions(+)
>>>>>>
>>>>>> diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
>>>>>> index 0c88d89bf0d6..212449db34a1 100644
>>>>>> --- a/mm/kmsan/shadow.c
>>>>>> +++ b/mm/kmsan/shadow.c
>>>>>> @@ -258,6 +258,11 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
>>>>>>                                             o_pages, page_shift);
>>>>>>         kmsan_leave_runtime();
>>>>>>         if (mapped) {
>>>>>> +               /* Undo the shadow mapping set up above. */
>>>>>> +               kmsan_enter_runtime();
>>>>>> +               __vunmap_range_noflush(shadow_start, shadow_end,
>>>>>> +                                      gfpflags_allow_blocking(gfp_mask));
>>>>>> +               kmsan_leave_runtime();
>>>>>>                 err = mapped;
>>>>>>                 goto ret;
>>>>>>         }
>>>>>> --
>>>>>> 2.25.1
>>>>>>

