Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79871606A693
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lrmAA1cw
Received: by kanga.kvack.org (Postfix)
	id 716D56B05B7; Mon, 14 Dec 2026 03:11:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C0226B05B8; Mon, 14 Dec 2026 03:11:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AFFE6B05B9; Mon, 14 Dec 2026 03:11:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2808F6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:11:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0AC361602AD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
X-FDA: 85541869014.24.470D421
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5621EC0016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:11:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lrmAA1cw;
	spf=pass (imf28.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235885;
	b=re30hy+USw1f4Cey+L4RsffwGOLOXVvtYORzSgRGjYR4M9QVVXVKJbjfTBSV64DlxxcW/g
	tSWQqL4kSkXs8h6ZFuVFQm1GOH6w1a42jemNq5sDyv5Ttov5Hf32y5/JsH1y6VXtwkUDhS
	B4dluzdCGbTwmWiKqiNANEzA3971Fec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wYVzSvBuIeeLQ756o4BOdMiOEaiiA4kri7B/tJeUJss=;
	b=fUdkHWeeqIisb7kFaI3pn3Cm4RDOB2nxyO3MqX0xmegtUwk6+va6V0+Z2ZpIhJ2UB7da+6
	XXtsk3ot8whvde+sv3P1YwtS+PdlLdBf3RGdHKta3qbjbcRosWtlzETmP+HCAnlyKm3tmd
	t5whS9h9wDzBqp6vWOdI15DEMni2YCc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lrmAA1cw;
	spf=pass (imf28.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797235879; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=wYVzSvBuIeeLQ756o4BOdMiOEaiiA4kri7B/tJeUJss=;
	b=lrmAA1cw1Z6k+jJ/MDIMmwTdV6jrvOeIKOkVhzgzR/ilTy4j+DTgJ6wbyJaXKuy1/L1wx/WbJPU4TnmJUWJlCwkiyjZT5B9YHeM5L9tRbD2YjwK4GTnbv8IuWZGMWvLqitNt7rJJFWNqGSUW0d51Eo9245iLWD+qeCne5DlCni0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R931e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=23;SR=0;TI=SMTPD_---0XH8rVhb_1797235867;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XH8rVhb_1797235867 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:11:15 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Jinjiang Tu <tujinjiang@huawei.com>
Cc: <catalin.marinas@arm.com>,  <will@kernel.org>,  <mark.rutland@arm.com>,
  <david@kernel.org>,  <liam@infradead.org>,  <vbabka@kernel.org>,
  <rppt@kernel.org>,  <mhocko@suse.com>,  <akpm@linux-foundation.org>,
  <ryan.roberts@arm.com>,  <andrew+kernel@donnellan.id.au>,
  <rmclure@linux.ibm.com>,  <baolin.wang@linux.alibaba.com>,
  <kevin.brodsky@arm.com>,  <tj@kernel.org>,  <kas@kernel.org>,
  <anshuman.khandual@arm.com>,  <linu.cherian@arm.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mm@kvack.org>,
  <wangkefeng.wang@huawei.com>,  <sunnanyong@huawei.com>
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
In-Reply-To: <20261214064307.465223-1-tujinjiang@huawei.com> (Jinjiang Tu's
	message of "Mon, 14 Dec 2026 14:43:07 +0800")
References: <20261214064307.465223-1-tujinjiang@huawei.com>
Date: Mon, 14 Dec 2026 16:11:06 +0800
Message-ID: <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5621EC0016
X-Rspam-User:
X-Stat-Signature: m8rhpbn3nbb8n1ga1ayg8uah6s6reowu
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797235881-889266
X-HE-Meta: U2FsdGVkX19NGQ6/eRjP/AZpyRFpCceDJejwo61Zl74Bs39ABa433twvxdmz7MHfcbHg2UR0mOKM9e/aIyv5mSQU97VVvcXB2ciXEP0K87ly/OYcpP6aVTiUQ/Erk41BPGfFhNX4jd7UgVviOKyhWfXKrikfF6jm1KrvnLazok3BuxL2dRpmyJrljwqESAdEMfPbH14MiVFMWLZA/hN6XfcDQ4AX8uk0+OoWYJLL83RraBOx4uss/go+hH9Rz4Xej21CrWnoP5st5jhhRFgiaRQE3+Dd6+xCjAK2a1agAlom9PXbGjNXOo0mGJ4+//TUjx8HxQPRwToolMJZ/yNHJDShPxQaz8aywFo73xlBrEGFgnfljHxgKKCZ26jKHH7gMIm0zn3FVlKLw1Mw476RdhKjtGaRMidg+PPnViS/ssBPKAEIcegjMjpy6aaIxW7pRkAB72zcf/GTW6ppPVZWqJuwoffB59myVO1NlBgazOh1z0OxjNbjtOstpM8eMYlkEv975jGCPSY7wFJsBG+ayoDZCh63jxChcE5l0t502oAR0bP3mLLismIzg0BxXIggO79FheJFcCtSYFYcki/1e/LVo0503JpjWURDtoXURJ90r4XfVseh4M30SrS11pKXlHu5LaE85iAmYSSydxt1LZU+7pXCNsXSKvfNRND4QA3461DOvy9m1WPDrEkNKmTDX4Z7gRQ1btlePpjBtdVrOezMtKGTc8E5DEZXpwfnyITbBLAtzTyVQyz0sIEZKGZ3pfyEanTixMWOUBcXHiiIbSxCsZjUu1hkvsrBEQ4eLsiQ5wRe9t1XuFF6/+lZ2KPz8NrwLvdQRh+Pr5Qh52bmu/rPlLPzQhHN8CrqUX3RVsAV8xwmsgHAD+p6ARmHAS0BCfpLpAAJWxrFpt4F5iJtukDfBM+/JREorAT7nqFIHBiNBFSOGfutHOoHCxQZumHGRNOZ8iO9E0+JLeyXYn8
 FL8i2fsY
 rLDPf+EJygqy8rUHNnOvFF7znjDMWSlEMJTrGr3WQXoZ5iQnsEuIJOweu+osf/u0Kx4BhfWFYQLS2/dxcTMdvYIIfs3hZ9F2jEgKXQ/F9IOk6o90cB++f5qUDSimM5wpMlERTGITs7btMHDodJK6/p4PIk4XCnwjt+axIpoxSITPvI7kJJ0xqcpNK8cazLgGIpWg9UANsRU0BTuNIx87ij+K15sKIr7cetszDxMvc1vbl6AsjOU0rwcsdInCuQO2fl8sptoS/lpbBeeOypfpAhSmMeYJFjQ+0fhqnufvZl7KwLgjxOLJdoP5WaJUXbsIhg0Sh8oDUn011hZcCy2geDzoL7HH1U8YRFwdKsYpckF8NWiqWA5lP/cnPbJ06gS5U/j1rOGZ4MvCNFGptUrBDXqRDGXH7seg27vxmkS/2RmYzMdBrFpvoLJ20aQ2e97RoOdPlR8IBP5fErcQEUJiOZC2q+5vaqpy5ZAKu6MjgkvAqvDuy1XnbkRRAxcoOWOW8h6CCk3O2IdNQHW6boZQgXqDuLt6K9uQ3S23tCh2vsFUR1DqKkooSL/DoZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Jinjiang,

Thanks for your patch!

Jinjiang Tu <tujinjiang@huawei.com> writes:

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
>  	}
>  }

Is it better to restrict the change in arch/arm64?  That is, something
like below,

#define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
	__flush_tlb_range(vma, (address) & PMD_MASK, ((address) + PMD_SIZE) & PMD_MASK, \
                          PMD_SIZE, 2, TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)

---
Best Regards,
Huang, Ying

