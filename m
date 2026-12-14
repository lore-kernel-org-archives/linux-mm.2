Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 806E6606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj4hJjiw
Received: by kanga.kvack.org (Postfix)
	id A23836B05B2; Mon, 14 Dec 2026 05:54:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D4316B05B3; Mon, 14 Dec 2026 05:54:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89E356B05B5; Mon, 14 Dec 2026 05:54:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 585B46B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:54:00 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DC0C2160304
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:53:59 +0000 (UTC)
X-FDA: 85542278598.23.2968AE9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0D2FDA000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:53:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jj4hJjiw;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245638;
	b=yPLjsDCg3B6Fr3myRIbTss7XPdd9cExWlE7mmbxDX8d+z03VHNoMKW1jCVLpQ5ctDk/H7s
	me0q07l1edf+Bs8lFCxDi0hicTh4keTpf54P5GZ+q8eM27rbZxj4vNjrQEcBvqMLAI6no9
	94Y00RFvI1RezBOuG+152HjA2usbWL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rx8S0PtMH99eoTA/dHVqzD9DIXsXyF1GeDPQTcD+6C8=;
	b=vJvBKQtVUKb1DVjTikVnv7W0EyxVyD7s0bKxnZg5M/7xH+wPADw+tTHw3gwjDyGX9+aqOM
	8oHFxS40iweBrDgVZ6lVsvRH7CgD3BOF+7GCKoNwwgG1hFOSSiUldiaperjB//2XGaJOXg
	mA6PKBvtpL6f5u2WkfKGFTaAuTcw4sA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Jj4hJjiw;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D0C040744;
	Mon, 14 Dec 2026 10:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C281F00936;
	Mon, 14 Dec 2026 10:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245637;
	bh=rx8S0PtMH99eoTA/dHVqzD9DIXsXyF1GeDPQTcD+6C8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Jj4hJjiwYRs/EhuLGZ5DmZAXShSiH2AO6ML6Qt5DMTa6g5xpDIZV7jTaiwKH0oRjb
	 2W+3mq54ANu7ysHGXx5d26inplOf0/Of2aqXUswJ8Vjb6i5gWquTY1SxACoyBnJs+h
	 20vNQ4ceXWBE4FPgdtO5fnUsVSFq9+fGLZDxQUIHazFZIpGNTCCcDtqkvcCwQX7oR6
	 mE+COlQ7F2wJHcWa+icbHrHa8WhnTKZer4XEKVLmeH5mmj46SsWQLtBMw3aqb92RgW
	 XPHcrYFty5LHLrVYNh5guae2jMNwpk8ZbWcY2OCrAkgpUGnk3lE5HPmjgFi+V2grko
	 7rliHSoM+7xtg==
Message-ID: <6bc71590-f3b2-4117-b36a-e74d4609f20f@kernel.org>
Date: Mon, 14 Dec 2026 11:53:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: Jinjiang Tu <tujinjiang@huawei.com>, ying.huang@linux.alibaba.com,
 catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 akpm@linux-foundation.org, ryan.roberts@arm.com,
 andrew+kernel@donnellan.id.au, rmclure@linux.ibm.com,
 baolin.wang@linux.alibaba.com, kevin.brodsky@arm.com, tj@kernel.org,
 kas@kernel.org, anshuman.khandual@arm.com, linu.cherian@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Cc: wangkefeng.wang@huawei.com, sunnanyong@huawei.com
References: <20261214064307.465223-1-tujinjiang@huawei.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214064307.465223-1-tujinjiang@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3di5ujad6491twdx6r9di8r1aryn3wx1
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0D2FDA000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797245637-71147
X-HE-Meta: U2FsdGVkX19YKVuOKEhmQ9wUTYynA1OQwCA9mvdcx/hZDNA8SjgEpKKjglhv3cX9xnA/I84Ic6cwzsRtTyI/53RnVoxaD1I4c5y9ONWDg9vpuLIIG1Mm4Xj7QgxzhiYCTYha45MviV4bVf/WMgDmsdiN9Jo1ymcjyJpoCRdoTcAEXV4bI/BfbhWp9sNRKeEzWXWjspGzJa4NNHsBF1dvCzpfT2f13gCbNRFEg9XwPLBoKzAJHbZoDqRyty9Kt1bQd/gzRWd21NDDUiaZpkSjSUzWh8nTsGNWdR47ar4P1ZDx8jGt2mInlQQS5V0Z3Yx6x/ZKGnqPW3OQTICJWuuKpHwh1n+KcOI0KmBvg2snYLV+XonJ7yujt4X6W/K5aGkcIV24aKYuRVPYDZgOrJhjzjXUd+0xkydsHmO3ip4DvESdP3mXjg9cChVxuClsMOR6lzAgiHFLuLaCaW4wWp+rNPAUBu8X2jqPH47KAknitaieGxVcIVtWSLdWMA4hpwYe5OaDmUMpem+eL7tzJkSZiA2BUL3CIyhmFQeJ392k0DGP+OFIvAECRG7ZUSUYIrqjc66Y90c3NYkGEuXtOc1YD3fQByfqWjmw3MrgPHP4ASLRlbZaY62m3rm+OhXnatzVqFs8Zp4mIsj3m7TREMufFBli3KloUXvPRH6HqJtHmStiMHrRmcc6yoa4QZ11KY1AIYnsgIyOE+6OXUX21ESAl7oO25OxvIJhtWLU/iZ9RVBPYiQV/5v8VpsieLG8pi/bnmA7RgbnefNBrW/RXr1Zbuy5CnHBZx/0cC2oKknXNjN86tneRlg+b8GJfMrM79qvB2R70S5IGwSlwKmgI0cprqo3LQtvkH/luI575ps3lts5Xm+P0Szmkhe/WNlua2P8dDanMywBzht9tE6X4oJ83WlGsEREhziRCHfde0KVh92U/i0kWtphLZb+ytQbRQNtpPS0U/khAzAjDTm43IG
 jf3PMQu7
 +89Zkg/S840Fmms5OWjsbB+qpNF7BOQRkiVxFFK5RnOmRDqXE2Ek5okr1yt9j49XhQJHBiyvu9xg3j6cd/LHV3zKe7YDFsMrK6DYqB/e/s+AkLAUjGPUncmvDn/BdvClFEHUMoEV5ZshxIAVTQUOh/jiwJ4R0U3M2lVtLs/Qe2e1J9wG/7Zxy+1+AjtU4n/543+S4JMgaapsW0VHJ20RH/AdVl4whDVk8Up5LdDwpPZUeKNsN0K/rv5M6/aOzr8mEmBgcytANyAdOOIZ34Ff+wZ6R5wkZAPugtzXM6GfGtXYTJE/tHb14d7Nb1r1Ow91S5NMt+jE14QWEQJflprtgiGDpqdzzTS2k3duC7wE8xLfSc+Yhnb9WJEAQFPNLnVPDfA6OunBn4+XpBl/zN4UsSO3h8hQM/rmqQtModiF+heox2HuiXzxAl3CRbgo0Ti0OxOwGy5/Bk6Z77IgkcUmELgTjF9KKVRZgEseunTA562i0SLMxhmlwpp1gw0VEHWz8sLbiFpYxNfx4oBIt4b5oi+r3IfalEW8cjkKTYfe5GCuaOjRx8sT4q+QP8icDHOTRxT4cYfoquPUEGgB+GmkVucFUmiQyWJ9MoVFfRFN/uXKaH+Yy8Lek9FfK1ZrehR5as1bUiRNFh8PwhZg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 07:43, Jinjiang Tu wrote:
> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
> the PMD containing vmf->address, but it may actually flush the TLB of the
> nearby PMD as well.
> 
> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
> rounds the start down and rounds the end up to the stride, so the flush
> covers two PMDs whenever the address is not PMD-aligned.
> 
> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
> so the flush covers only the PMD that contains the faulting address.
> 
> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
> ---
>  arch/arm64/include/asm/pgtable.h | 2 +-
>  mm/memory.c                      | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> index a474c9fb485a..5e2abdb2f370 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>  	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>  
>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
> -	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
> +	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
>  			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>  
>  #ifdef CONFIG_ARM64_PA_BITS_52
> diff --git a/mm/memory.c b/mm/memory.c
> index 7d09749c2676..981265266eaa 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>  			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>  						     vmf->pte);
>  		else
> -			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
> +			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>  							 vmf->pmd);

Yeah, it makes sense to pas the PMD address to a PMD helper IMHO

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

