Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 472BA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5H3Ql1i
Received: by kanga.kvack.org (Postfix)
	id 7C2EE6B072B; Thu, 10 Dec 2026 02:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74D636B072D; Thu, 10 Dec 2026 02:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63BA66B072E; Thu, 10 Dec 2026 02:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DE8576B072B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:41:34 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 72B181C3FB5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:41:34 +0000 (UTC)
X-FDA: 85527278508.22.B467D86
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	by imf30.hostedemail.com (Postfix) with ESMTP id 36D6780002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:41:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X5H3Ql1i;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796888492;
	b=bTq46oexk3q2tS+mcCGykOuoxKuz/MLuuBT2pBMQolirsZvLSrQGbOLJ61KqCKmmMx4r8P
	tq22tWUeFxz/XC8DfbfCCmnkgaexfEK2A3cOM+ptZebXPhHuzrJuC74jHUfaJVRS91XEO0
	mUCMnnl6G+fOSxUlv4+irXUL6nioPvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796888492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WLQNbNr0i+iYrB6yk15L1H3IQKjIHwoXCcXKhH7y3GU=;
	b=zyEamGj3ZJEr+ulBt+t/vXOuK05DBh9KycyBQ7qwrr57K6hj9VI7E+9nA28Wf8NJFNUhvB
	cycnFpuKETWTAuwFogjpg8C34lN7Fp746i7FrlKPX7ZJifl9Wk7ImxlPxuSkL+8hXfSdzC
	rUaSyiigvc9bBXc222xylM8EqQGRSCM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X5H3Ql1i;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Y7Ecn6JpwIOYY4VQrjxfGEH0X2p7Cxb+3zUROr1W+Lc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888490; v=1; x=1797493290;
 b=X5H3Ql1iDa8ZGqHFYbaDsv3igqgnN+SXGygVDikNhVtRmmyY/TYcRfdh1ULqEwAe7XDUX/ly
 cSak9RONj8ax9jPppPODoe2v7SCK3UEq30dBbM5gASnBAJfkq0ksc5cieXXnGxZv1z+leu1M3LU
 Yu8fXbPRJJEuPiLz34wl1gm8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 84df1d3f82b4ec6c;
	Thu, 10 Dec 2026 07:41:30 +0000
X-Mizu-Trace-ID: 84df1d3f82b4ec6c
X-Migadu-Flow: FLOW_OUT
Message-ID: <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
Date: Thu, 10 Dec 2026 15:41:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range()
 installed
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
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axmSYSASzxsGQLou@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jghb68bpe4sp537au1f9hb5heewa3cg7
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 36D6780002
X-HE-Tag: 1796888491-369336
X-HE-Meta: U2FsdGVkX19BPhJ4sbnsIx1A4aRyK8CxHNMMS9mtKYjOdvmHk8HJJ+0LAuvKr9mgo/QHa2sQkzdh4QdiHbukLCJNoz/UixLwh1wJsJ77o7lHQeDgiCpHMZzywrbU08s/5HWGkNacjL38SxjwesbvmrGux55g6OgGBBwahqocG33LXxW7u4uq9zrmjZX5d+4+NUQcXsftQnxUgP5hL5r3O+15F+oF7mHOmFIcSOmwdrpxFDVPdEqLP+59epEnbI2OZ69qC2ZE/tIqJ2socbCEkCei+03gLlA2jwANjP8goWhWQsT2DXusNWMIgedS8lA//qhSsC6x1SvRfIZ3bMbHvRxC7kfCQBHy9mpRjEp6g0hyTYOLw37barXh4G/yudKmzCzE9TMz8II/a0bXsVI0pqT04GTccRUmYSZLyJbYlL5FcKaodq6/d5bruW8SgOo6356TVm0y/JlclNhfvc4dlME/0dsxUsRycPL86JIWPQvz7s9alGSU+1UfuKoyG602zPtm6dEy58aRc8Ef+/iEQLlAp7I2p73jT9sFpltkayqIWDuiYQOcKq+GZLxZfiTOwUq0HzGIKBhVRDlNrbs3zyed3hkuq2NgqXEHpGkxiVTND7k1pMygMkAfL/YsPtIdZrKge1PXF+6zLCb41iPyjMgQT4L+Cg3IluBDAGUttRiLONRzUNBm9uj7tWImPqwGb5Ipssi67/arMZuP2/NP/WMapRq2DQaGjeNa5Tct6CpzP/cYYIJQ6XgV9P3/DQFkYVGKTYV0fvMfL8hTUviwUXB5wYPHAqLXxDncmFYM5iyBZUQNgDEsAFgMEmMgYWVaydJP5rQT1GIFU7yXgweo1KqLK+vryR8K3c0gOh+o47H3EcvhjepmN6wlyLZCq5lu7Pj50nxWvibdQWoELWWLYgr4DrFhF/BozplpVb0L1SEWfzP1/qcTbV0uUq8JDznKThKvgzgF2hXu34lRa87
 kcZwdO/k
 j7nfjCLRbYTQbw9auHuFf/0Me3hYoIRNI3TFpKESuVgcMuVkiYxVUCKdPbBx8fVUZGJzh5iIeTagJq3i/m4AHaLfN+y6SnuuXPTLEojD4G/cSYYtfhra5rnriEOc92VvPe++0cp3hEMFmIccWmKNlrjMthdkn9LmxAy4fOlEomBWghGsL7WaorQY+mDVfqZhmE6G68v0uwTs3gjzkynSLnPyKzP4bg8BtjIE4y5Vju22XXx99BBC97WGNZoZ1Llms0WikXZ1MWrPfWC2vNVWHzVW+nwPE/ByKjXczhmFCuTvpV4ev7SLIJXYxqNR9SDoRzbXUXnxtpYWt5FvhWvqpT/RXI10PnLnUlFYpbp1XDH8NokkZJ7I5jXk6O6oVy6NL3ExTKQDXdn9UqrgVUO3xaxP9/IHA3/o67LWUyyZZNCA+YlTFGVO2vhP/An2+BPJbX/WnCXr5u5jjDnlcf3gcB8rw4S4QO/8eyHw9KIgAnwFWgFD7qlc79u/9hm9ZMdNmfRsX2LslNhqT2wdwXvv34nB4N+CQKWD5L4ZZz9rqhBe5dxUfPol1gfR00UL9p32y/TJAmm9GuFSKjLQV004AtvOIXSeYL2duziYxGrXbIfRM8kcLLuheabMUsP7K2La2c5fn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/10 01:39, Uladzislau Rezki wrote:
> On Thu, Dec 03, 2026 at 05:27:25PM +0800, Hao Ge wrote:
>> vmap_page_range() maps a physical range for ioremap and arch setup
>> code. The walk may fail halfway, or the KMSAN metadata may fail
>> after the walk, and the PTEs installed so far stay behind. The
>> callers do not agree on who cleans it up. The ioremap
>> implementations free the vm_area, which unmaps the whole range,
>> and powerpc calls vunmap_range() itself. The arch setup code that
>> maps a fixed PCI_IOBASE range either ignores the return value or
>> has no vm_area to free, and leaves the PTEs in place.
>>
>> vmap_range_noflush() now takes a mapped_end argument that tracks
>> how far the walk got, and the error path undoes [addr, mapped_end),
>> never past the failure point. The PTEs above it were not installed
>> by this call and may be in use by somebody else, clearing them is
>> not up to the undo. If the walk completed and only the KMSAN
>> metadata failed, the whole range was installed by this call, and
>> all of it is undone.
>>
>> The flush_cache_vmap() also moves after the error check. Flushing
>> a half-installed mapping is pointless, and on UML it is worse,
>> flush_cache_vmap() there is flush_tlb_kernel_range(), which syncs
>> the PTEs into the host OS and would leave host mappings behind
>> for a range that was just freed again.
>>
>> The undo paths use the new vunmap_range_nokmsan() helper, which
>> flushes the cache, clears the PTEs and flushes the TLB, and leaves
>> the KMSAN metadata to the caller.
>>
>> All callers are sleepable, the teardown passes can_resched = true.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 72 ++++++++++++++++++++++++++++++++++++++++++++--------
>>  mm/vmalloc.h |  3 +++
>>  2 files changed, 64 insertions(+), 11 deletions(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index dcf3ddc0c6c0..0f2b50ad1a7d 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -188,7 +188,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	pmd_t *pmd;
>>  	unsigned long next;
>> @@ -203,12 +204,15 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_PMD_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask);
>>  		if (err)
>>  			break;
>> +		*mapped_end = next;
>>  	} while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>>  	return err;
>>  }
>> @@ -245,7 +249,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	pud_t *pud;
>>  	unsigned long next;
>> @@ -260,10 +265,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_PUD_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (pud++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -302,7 +309,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	p4d_t *p4d;
>>  	unsigned long next;
>> @@ -317,10 +325,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_P4D_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -329,7 +339,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift)
>> +			unsigned int max_page_shift, unsigned long *mapped_end)
>>  {
>>  	pgd_t *pgd;
>>  	unsigned long start;
>> @@ -346,11 +356,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  	BUG_ON(addr >= end);
>>  
>>  	start = addr;
>> +	*mapped_end = addr;
>>  	pgd = pgd_offset_k(addr);
>>  	do {
>>  		next = pgd_addr_end(addr, end);
>>  		err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
>> -					max_page_shift, &mask);
>> +					max_page_shift, &mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -364,6 +375,7 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>  {
>> +	unsigned long mapped_end = addr;
>>  	int err;
>>  
>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>  		return -EINVAL;
>>  
>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>> -				 ioremap_max_page_shift);
>> -	flush_cache_vmap(addr, end);
>> -	if (!err)
>> +				 ioremap_max_page_shift, &mapped_end);
>> +	if (err) {
>> +		/* Undo the part the walk installed before it failed. */
>> +		if (mapped_end > addr)
>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>
> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> without flushing? Since the mapping failed and should not have been
> used.
> 
> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?

Yes, the mapping failed and should not have been used. But we
cannot guarantee that nobody maps the same address with different
pages later and then accesses it. We do not flush the TLB when
mapping, so the stale entries stay wrong until somebody flushes
them.

This is based on my limited understanding; I may well be wrong.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

