Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02E28606A331
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=odkeEwNc
Received: by kanga.kvack.org (Postfix)
	id BA28E6B00EF; Tue, 15 Dec 2026 02:53:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B77526B05B1; Tue, 15 Dec 2026 02:53:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB29D6B05B2; Tue, 15 Dec 2026 02:53:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7E1616B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:53:46 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EFCF0140609
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:53:45 +0000 (UTC)
X-FDA: 85545453210.26.C2DC93D
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	by imf11.hostedemail.com (Postfix) with ESMTP id BE44640009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:53:43 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=odkeEwNc;
	spf=pass (imf11.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.75 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797321224;
	b=Dkr/gAvCqfnqu2UteBPncQmbUDLB0MccvAkCVfjJadLMt7kKahng/6TfDRMn8nFm/paUnr
	O1o7ISa8x4YEOuK68c8ED31kO4uq4PEHIJeoBPxO8OeVD3ctrGkzNgWX9QTY0d8x8XfRyJ
	7QFkwRwQtV11EhAgDQsLY7zyUsL5rR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797321224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0gWDMJTxYRQkHfqb71K9Hovd0Y2PAIaUPPtwhwpsBlc=;
	b=ngCrqOZXFgXntebQ7tKnZEVY5hKv6qjIWPDPpLCEuPzRj/k6YxeTZXHkUC0MmRbTN8bMkv
	1dEPzXerm4wyPyqWuTeKlWFrnTQi28CxgdTlaPmnZByaOyu38q10eMgWerlpfvxUop8lNK
	mF+SJLOAUmSyxe782ND2rdN3caAIiJw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=odkeEwNc;
	spf=pass (imf11.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.75 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ob3MqchvpTnVtBCUE4qlu6tlHBPxzOATvUpK4cUcxtY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797321222; v=1; x=1797926022;
 b=odkeEwNcLl4N7w3UK9QVnwstYnUitWsJ9JT0UqVe2yvSpWQzmdgdCGUN30p/pRCuQK2jJtEI
 Ggx40Y+VyXpCIm4uEWUkUrGIgxv/qx8CsXY0Z1BCnISzwZQNJBkMLC9TvmEYOmlZ5LV00ADtJ3r
 MIqOdd7jrkU/ZyqyeeCNBDbk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1922fe11e020b72f;
	Tue, 15 Dec 2026 07:53:42 +0000
X-Mizu-Trace-ID: 1922fe11e020b72f
X-Migadu-Flow: FLOW_OUT
Message-ID: <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
Date: Tue, 15 Dec 2026 15:53:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range()
 installed
From: Hao Ge <hao.ge@linux.dev>
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev> <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev> <axp9dfB6gVAGu0UH@milan>
 <axrc9EENNEUQMr7m@milan> <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Content-Language: en-US
In-Reply-To: <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE44640009
X-Stat-Signature: 6dn6yfm66ors91r6z1n7trhsxccnhhfg
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797321223-472925
X-HE-Meta: U2FsdGVkX18OzsO88sNhEignkN2AyFKh1711n2BJOYyud08d2xPqnHo6MJNxFq642IBGdMqPdHnhjzdmdagf/dE7Q5F2nzY/k+2Pz1N+3k+pbXDijg2t4BVVf9AGiW9A00Omv8Da3vnFqebWgfqAlpwkwmz8KqN/+PurEjSvZwSJhaybrPvM5XJF9Feo77akLEMhE20C5r4lzaRzMP1sH+Y2bwXGIXf/WxMi41de95T9iK+8Kw5MnA46ge6wQWyOg/ZYRzxSsrua5oKCcnIfAoeREbmRMkbcbUNeTAfCGLCj6jck7fTKLShM0c6G2Xn64/hcUwUxPpGNfGjOLe9JHpZujEcDAeysdeoOH0gmksLaKo7qxSaxsGGOnKvaZm3F/AqyH3qc8FhaPppnsM7/vHrdTA65oMcdvLAU9Gmy37guBdYa887w09nCOo1CQIwsxHeOycExN8NvYjbWxJUdcRZJXbIt7hZYbVW0Jq2lOnXgdGCxYriLo7RZkTguGdJMYei2hiTDRCn3qRiO5QFMUNV2Vu1DcHSQ6OVMczYM9jGwos7h638NKyFUiZyqHTvdkTSNzj1rNx1Ngqdt2fsdAQwlwDg1ks2Y2VlkX8mzHvE0fES0zfQAIP80b939qVvWQaZK3HQJqBor7xGpAPf6w9IMEobOzu8ww7gDx/ssNpKBV6dksHMG37OccFo8gtnfJSwAJve9tyML+PW8asrf3qXYv1ENTDmKbN/t1aCQMtuo0FDNXQOm040R0gvrT09y83VDhBmXWXLVxWAuwf1QZ6eMByZ/wf93aQcZ7kjkVo+cwBwvMEOqB2N8PmA48sbPodGV5ASHSNL3tFYfSpCeQRXpugnPWJlYQS3Ffujz7kcCRl3F3lzMSUcYpNBX6qOYZGwv7i/BOlH4A2/VbfFnDJrBch9hNFnlIjw5Hl8D3JuI1S2LwkY5OlAYGN20m/2uTIZcXg3b50s13bC6Vl0
 eo+Zafc/
 b0nw5o4PlWFcDut4yj0ohj98S7CQz4eINZ2EuMO//koWB1hlowjzl0ITfDwTC6yH4XEE37/5OV5i19/vje7V/ec9CESKS4omd6Af37J933hppnWJ7BUDVSNz7FK/PMYnCuf/71Rfyys3Orrvx3rMhVO/k7nZx8icxg+BSV1mvfbVsDOQ+CYYPlVkrXJWbZCkebKHnRDKCpJ2X3NWwDNxdu1xWrG+Mzep8G738ZO6+R92XXPVW98nOuoC20WDA5LePG2PnffWrXUNnJkK11aX4hRkMWwssWNPGLt+s8dklWOgnUS7bH2oUCtS3M5SLi6dm0pFq+09a0rI/EPuyqGsPgf8ggEuuGmlXpV542OYaSelNxxkzHhaRIvhG43kN5l7DSNJ6F6foMjEjoaahg78mH2w/UTR5lXWKxf1dntRv1RBrhFs8D3KjM3IetPwZIOsRaPF+h+qDwZwdrBQafzhHxqDcVSbRSMgBvci/jA1BB2tx6J7BMXbNXrfvgBiY43ind2mEF6WBJf8e2XJb3V8wVMlTdHjPPhPNZSSlvemi1dnSr5tzCHBe9QMpgDT9kmNnw0mbH2ORDAsJvfIdsHcFguRcZ4qH2dsd/tVgx3m3MMotvZc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/11 14:26, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/11 01:10, Uladzislau Rezki wrote:
>> Hello, Hao.
>>>
>>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>>>>>  {
>>>>>> +	unsigned long mapped_end = addr;
>>>>>>  	int err;
>>>>>>  
>>>>>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>>  		return -EINVAL;
>>>>>>  
>>>>>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>>>>>> -				 ioremap_max_page_shift);
>>>>>> -	flush_cache_vmap(addr, end);
>>>>>> -	if (!err)
>>>>>> +				 ioremap_max_page_shift, &mapped_end);
>>>>>> +	if (err) {
>>>>>> +		/* Undo the part the walk installed before it failed. */
>>>>>> +		if (mapped_end > addr)
>>>>>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>>>>>
>>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
>>>>> without flushing? Since the mapping failed and should not have been
>>>>> used.
>>>>>
>>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
>>>>
>>>> Yes, the mapping failed and should not have been used. But we
>>>> cannot guarantee that nobody maps the same address with different
>>>> pages later and then accesses it. We do not flush the TLB when
>>>> mapping, so the stale entries stay wrong until somebody flushes
>>>> them.
>>>>
>>>> This is based on my limited understanding; I may well be wrong.
>>>>
>>> No problem, i also may be wrong.
>>>
>>> We have a reserved vmap address space, i.e. via allocator. If we
>>> fail to setup PTEs. Do you have a real example how, when and whom
>>> it can be reused?
> 
> Yes, back when I dug deep into vmalloc, I was already impressed
> by how well designed this whole vmap logic is. For the users
> that go through the allocator you are right, the lazy purge
> covers the reuse. But there is another kind of user: it takes
> its VA once and then manages it itself. alloc_tag is the
> example, let me show how it works.
> 
> At boot:
> 	vm_module_tags = execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
> 	module_tags.start_addr = (unsigned long)vm_module_tags->addr;
> 
> execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA window.
> 
> So the whole tag region is one vm_area, allocated once. It is never returned:
> there is no vfree() in its life at all, the area sits in the busy tree until reboot.
> 
> It grows on demand as modules load: module_tags.size tracks how far the reservations reached,
> vm_module_tags->nr_pages how far the mapping got.
> 
> For brevity, I'm not going into the code, just describing the concept.
> When a reservation extends past the mapped region, vm_module_tags_populate() needs to set up
> mappings for it.
> 
> vm_module_tags_populate
>     alloc_pages...
>         vmap_pages_range...
>             fail halfway
> 
> Even though alloc_tag disables further population when vmap_pages_range() fails, it will not
> attempt to call vmap_pages_range() again later. But some other module might adopt the same approach
> to manage its own memory region someday. If that module does not disable the feature after a
> vmap_pages_range() failure, a subsequent vmap_pages_range() call could trigger the issue I described.
> 
> So to sum up: callers may grow and shrink their privately reserved address range via vmap/vunmap,
> and we should do our best to support them.
> 
>>>
>> OK.
>>
>> <snip>
>> 5.10.2.3 Details of TLB Use
>> ===========================
>> ...
>> Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
>> address, even if that address is not used to access memory. For example, the processor may cache translations
>> required for prefetches and for accesses that result from speculative execution that would never actually occur in
>> the executed code path.
>> ...
>> <snip>
>>
>> So, TLB has to be flushed.
> 
> Right. make sense.
> 
> Let's think about how to fix the issue reported by Sashiko.

Sorry to keep coming back to this one.

I've thought about it some more and wanted to run one idea by you,
though I'm not fully sure it's the right one:

+void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
+                         bool can_resched)
+{
+
+       WARN_ON_ONCE(irqs_disabled());
+
+       flush_cache_vunmap(addr, end);
+       __vunmap_range_noflush(addr, end, can_resched);
+       flush_tlb_kernel_range(addr, end);
+}

My thinking is that the case the report describes isn't reachable anymore.
kvmalloc() bails out when irqs_disabled() since 693c2e04e3f1, and I couldn't
find another in-tree caller doing a gets here with IRQs off.

I'd appreciate your valuable feedback.

Thanks
Best Regards
Hao

> 
> Thanks
> Best Regards
> Hao
> 
>>
>> --
>> Uladzislau Rezki

