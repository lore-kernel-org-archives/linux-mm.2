Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D4E4606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZ8xExRq
Received: by kanga.kvack.org (Postfix)
	id 3F1736B00EF; Mon, 14 Dec 2026 04:30:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37E336B05B1; Mon, 14 Dec 2026 04:30:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2432E6B05B2; Mon, 14 Dec 2026 04:30:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F25A86B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:30:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 82C3E1402CB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:30:42 +0000 (UTC)
X-FDA: 85542068724.25.82D2DB6
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6CCFB120012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:30:40 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=RZ8xExRq;
	spf=pass (imf29.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797240640;
	b=034kwL4EErIAExKH1fBR8lLY/elsneefwyZKbx+xx4NFWJYkwJmBQuz4UYo3U6EUcHkxjm
	gyUC89Rs5MAxJLd53aV1cN9cMcxua4pg0ebidDQCBOZb0c/DDRucqx2Iz+I2qY5J+p9hDo
	AohLPP9AL7m0Dzs9CBF35UL/F0I2790=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797240640;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XdsQo4rr6sBkCiEkDbJNpv74N3PS7/RjyAxcEUcXd7M=;
	b=wYjGF+b20GmfiG5aY2+/D7zjgCd7Ctrc8iJrlsKbNzbObfDTQ24wKH7YJyD6l+3yBbH5aa
	TYmDAOeAS/A1h6aJcVp+YVSZuK6YxncdhqYRSEIbSQ7EmwiscksbbzREHZKP4iAh57GuJp
	OoIcwloRCYyGe2MLtrpMsIg5kstwvAg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=RZ8xExRq;
	spf=pass (imf29.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8B85A1476;
	Mon, 14 Dec 2026 01:30:36 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 226D43F632;
	Mon, 14 Dec 2026 01:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797240639; bh=NNNawiWCIHi41Jlrg7mJzZ3y5S2mfuiM6a2gTy3A98Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RZ8xExRqM1wbShzXQ0TaN6BpwEfgVy8NQVreLaGhOms0XoqBWAacMvL8fG1sLdZmO
	 HvpKfKnQBwCqayS+/6Uee78O5gD5KS2VLyOTXP/9zPPPQ0fcJ0bFAN2mX+uexwcRHR
	 svHpj0ol+w5Z4NZ2bWVJPEhzvLLFGRQP+Ucf7z2A=
Message-ID: <bc12a70b-9ca6-4f44-bfd6-4b5e385d6186@arm.com>
Date: Mon, 14 Dec 2026 15:00:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: Jinjiang Tu <tujinjiang@huawei.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>
Cc: ying.huang@linux.alibaba.com, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 akpm@linux-foundation.org, ryan.roberts@arm.com,
 andrew+kernel@donnellan.id.au, rmclure@linux.ibm.com,
 baolin.wang@linux.alibaba.com, kevin.brodsky@arm.com, tj@kernel.org,
 kas@kernel.org, linu.cherian@arm.com, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, wangkefeng.wang@huawei.com, sunnanyong@huawei.com
References: <20261214064307.465223-1-tujinjiang@huawei.com>
 <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
 <ca9e9cb5-1a85-4a08-9889-7d653aef335b@huawei.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <ca9e9cb5-1a85-4a08-9889-7d653aef335b@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6CCFB120012
X-Rspam-User:
X-Stat-Signature: 8j8wkdoopuj7dw4a5kxk3yhjedq4n7rk
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797240640-23508
X-HE-Meta: U2FsdGVkX1+D3qytSKPlu6eGKYQoCCNsrKefyVe717uOlifaEdIyWCQ5rC6wXaT3e8QBmnKy21fB8gav3ISWYL0vP9x1HyNnmNsSdMneNGl2iwUu/2bRX7j544ROxltLfLJLll7wcB6lw8mbfFPbiUtslAjv5K3R7D2smAvkajC93b+bHPGQlaY44+Zi4Kfmg6SAffBu2t6pCB/a41A31B9uGZEgt9UEJIG3qH454NTpU+1f9DdlTpzn7Bvt6C9R4GitOQM2ZISenF5Snc3AmUVFU25hHxPqMaqvB5pa3hZHxgaQ3i6V/Ii69eUqUCbLn9M//5bChKO+UF2fu7wYQADk5DMDtePTHo4/8GV6u81XnVS8tdyrvKKbZaftNH6724pdSXvKAGMkpV0XZe70rttep7difuyQmC6E4ErvtwjJJlBZbM9sQ2p/QuMKj8BvCbVxttcTx0iwJiBbRBXcp1MvRWjupmFsNJh/m5VU6mH2EYN3fVUTNKlcuoRc/0DPt4gNesig/Eg3AN7Y1BqK5CuodAAZSU6+IkSHt6luTM+NtiXRn1GIGm4QRaPYfkRkZ+NFAsdnxIn0UxW+KgUhuX/AgVzWSYrTykK8uz6YE4dXPUKrf4FC61tvNiuqnPgwn7uKo4an3pGVV6XFk20weSyKCiHD6OgW5PBua3UdDrhmYCIn92gnYN4itKL6knQYvrwcsYazhT+xqkK1soX8z5I5X7foScwKmiE3WPTbnlN1KNWp0sVGMoDNbKmsuU9gD4zBI7z0XANNJfIunbtZTfxuxXq3j9fBOaeEihB3b3dUlOFqhqpZIn17vjO74aZBmc6duyg/ECGf6Un2rlc0+tDHZ1YYkKkOQ+jxTAwWgcpghXNxi34Lgu/UQ5zoYvWUIeCEcsMizPzBA63UEqBKY/sfTl3I9GnTT183pMOK/kH6RgIDQcUtd7MvNeP/zwAsg5TRfzlxQRMIzKNKBsN
 Np6au4d1
 Xlh7Jkk5gOGsfJY/evz/wJh2Q5B3C0U5TpdkP5iBQ7W4H01Vo0+w/amd7kPEVLPIRPyoO7YUQwKdizVpoHbEEfJPiim835n6qXFHW+Oyf7Ks7i9UZFVxXa8iZEcOoZAFrbuO5Wmk+HfY8QOatm8uQzhxf4IQ3B8pxD1HJOve8e/sK+3yspKXcP/aImgwjgqr6+M26hGEOxHvMge3ulIMvHw0We/BMqCjZRWeMZHu/Pg8UUMxpaWo+2mJSUHiMSL/OdVzEtSwV3KUbGL2PnOBC828YkhPfh4hhw6eVq7wdOg7GCiDUfvCQrJdcCrtoQBJGtsKELVK4ZbZXXvxmU6grB1xIs8RFcnh6tJsnObPo01MHsge8gTgiCrtwXtXEfTMLprArtsyD3GBH/SFmgwjCZbo2996SWPYP4vEuelEDYMwp5VLBrTEkLS2WDrsfBq0PlNzmp5Z0uy8PatVJyjXCG8wRkBUNNlrijlJ+aIjl6GHvlCb1QVxSi7oGMeIP2BhyY8CxG1naANrGYKrkhu3ZQ+MYxYTJ1SHC498k0WPHLHTsL7s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/26 2:33 pm, Jinjiang Tu wrote:
> 
> 在 2026/12/14 16:28, Anshuman Khandual 写道:
>> On Mon, Dec 14, 2026 at 02:43:07PM +0800, Jinjiang Tu wrote:
>>> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
>>> the PMD containing vmf->address, but it may actually flush the TLB of the
>>> nearby PMD as well.
>>>
>>> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
>>> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
>>> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
>>> rounds the start down and rounds the end up to the stride, so the flush
>>> covers two PMDs whenever the address is not PMD-aligned.
>>>
>>> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
>>> so the flush covers only the PMD that contains the faulting address.
>>>
>>> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
>>> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
>>> ---
>>>   arch/arm64/include/asm/pgtable.h | 2 +-
>>>   mm/memory.c                      | 2 +-
>>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>>> index a474c9fb485a..5e2abdb2f370 100644
>>> --- a/arch/arm64/include/asm/pgtable.h
>>> +++ b/arch/arm64/include/asm/pgtable.h
>>> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>>       __flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>>>     #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)            \
>>> -    __flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,    \
>>> +    __flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,    \
>> What is achieved with this change if the caller has already ensured
>> to pass down a PMD aligned address ?
> 
>     start = round_down(start, stride);
>     end = round_up(end, stride);
> 
> [start, end) will be exactly the PMD that contains the faulting address, thus
> only flushing the PMD.

What Anshuman is asking is that has the caller already ensured PMD alignment?

I don't think it is being ensured: handle_mm_fault() only does page alignment.


> 
>>
>>>                 TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>>     #ifdef CONFIG_ARM64_PA_BITS_52
>>> diff --git a/mm/memory.c b/mm/memory.c
>>> index 7d09749c2676..981265266eaa 100644
>>> --- a/mm/memory.c
>>> +++ b/mm/memory.c
>>> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>>>               flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>>>                                vmf->pte);
>>>           else
>>> -            flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
>>> +            flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>>>                                vmf->pmd);
>>>       }
>>>   }
>>> -- 
>>> 2.43.0
>>>
>>>
> 


