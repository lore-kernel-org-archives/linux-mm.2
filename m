Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23D48606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QifqRRVd
Received: by kanga.kvack.org (Postfix)
	id 478356B05B1; Mon, 14 Dec 2026 03:28:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 428916B05B2; Mon, 14 Dec 2026 03:28:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33E316B05B3; Mon, 14 Dec 2026 03:28:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 175CF6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:28:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8F6A71602CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:42 +0000 (UTC)
X-FDA: 85541912484.23.43BBBE7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 83A8412000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:40 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QifqRRVd;
	spf=pass (imf29.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236921;
	b=Kgzcf9IRoaMaHjrp9jULuBgw6YaS5QZKGWeJNkps5q2ldc98yEzZdC4uJW+7EVsQwLR8mu
	EptOfofO+if9jzRfQ2TabwdCqPNjp7BfHjFFxYVOmFiLnKA1p96XwqDPNxT3SM+xC8TiEs
	5WIkuNL35oTJajyQDNM4kwyHEw3sts8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WaI6XBVfz3fS2qN5XmgzU7xT9fil/ivhKjyiy4v2TlU=;
	b=uBiYH/x8oWLIAKLql+SXd02sRJ+KI3TNv17Fy7cGUqCxnIkbBAAysbiR1vQ09f8GB9WS2A
	toZMF92JA6NoPSgcRpv7+c1ayc2tQzZXD+MaiG3HGwLdXLBlF+xBZ9NZHxiryqL3vCbD6m
	0p9J0rdZN9pP2jOtePoVby0n7h4dDKk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=QifqRRVd;
	spf=pass (imf29.hostedemail.com: domain of anshuman.khandual@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=anshuman.khandual@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A56EA143D;
	Mon, 14 Dec 2026 00:28:36 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9CB5B3F86F;
	Mon, 14 Dec 2026 00:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797236919; bh=6aVv4fOf2wJXD237Zyw2AvKpRbWQJe+j9AZLC5zqjPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QifqRRVdKR6MQ3rKmoT//Brm8vFOMjOKclVmNGxmEJt5qm3nwxEiPwB8e+dxVueZY
	 nN+b9+18Yycy/6QK2YwO5g09pQqvzpDuhHm9hvcb9T5uv7EzB+SFwVgs+kgbNLWkSn
	 BwExS9nFffj41Qxmoxvdbn2h/55ITsbTXYOBo8Ts=
Date: Mon, 14 Dec 2026 13:58:36 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Jinjiang Tu <tujinjiang@huawei.com>
Cc: ying.huang@linux.alibaba.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	rppt@kernel.org, mhocko@suse.com, akpm@linux-foundation.org, ryan.roberts@arm.com, 
	andrew+kernel@donnellan.id.au, rmclure@linux.ibm.com, baolin.wang@linux.alibaba.com, 
	kevin.brodsky@arm.com, tj@kernel.org, kas@kernel.org, linu.cherian@arm.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, wangkefeng.wang@huawei.com, 
	sunnanyong@huawei.com
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
Message-ID: <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
References: <20261214064307.465223-1-tujinjiang@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214064307.465223-1-tujinjiang@huawei.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 83A8412000A
X-Rspam-User:
X-Stat-Signature: 58fpiaqby97kw9b1dnkqua7wsdjzii5c
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236920-839335
X-HE-Meta: U2FsdGVkX18pv9RCEGg/w8cpSInCC8iuh1GJNUttEGCSELT9SddslZVpyu+tQUeYUO3ZDMx5eSP8z6hx69P+PSYqop4eeTbzDLt2x2f3ELy8HeMozJJ3s3XCmiNkQfScE4OXE5W+rSYb9ITwy75rB+gcxRsykDtPzF7Qbfo5zTui8aaAkzGPnk6ixAnV68CQmGnsEqo0ZvcXhdeu5felvCZIC4IV5NTrHMElCJs8dji+nrzfEXd7ORnLEbUGfQxVyxq11mcxEh8WNYPCvl8xWP5W4HbGzCHrfWU3UdpRVXSYGhfAqZBBenKvn1IQ8Eo6/pmJ8j1mKqg+kNSKf3rkJVqEY1gd57diXq8oLAZZNxra4snB/KSIu38Fx4PJI7OI1GsC9fSZkeplJWllGQwMOw5tTvuNKOdgmg1tMPpqPB5IMxDdKNKIZxwP+k2FrW80malEBb00V85juP7wDqkXGxe8sLm+P5CTT1l6Mzgessd2G9VqEvo3PSc7vFTgCr5KqlL2gw1eGQnjLhd2X62jjn9O9AjgIrNV54JbXX7rclzN6kjaHEUO2QWKnd3u/gsHxTjmkmwzs5eP3q3gAMuBdcjF9JhFYsr+wRQP2ZONJOUOw8yuwmSmlJ6b7khPeyENGLlkeZoK2sdddFMHmcQ6bpi7yeZbD38eHl+2Xsi0WANOSgHnlOZF1R0Mih12Wz+Z7sKUICix0JplazbQLFoE6qP5VSK9m3cM9jCMP7D7QlrAJQQ0OX/0Vdjp4M2Mv95ArB7l93yw8UGfATkh/iHsZuDi4U6RdyZPya/ivntTjYazuGNxdGTQSf89cOVYPaqePFI/TiWeHLCADSwtJqfqQKpacDcv05b6+a9ixyBjwSlEeVgZEY8CpQ/EHou4kEAZtGdYb0rpO/zdLTdpW8/Gl47ngup2L0gtq1ac4xr+V07AQXRTcUCEhIdpyCJ510SMr8ALCbsecgEnL3ZJ93G
 wwDyvP84
 KPXxR6hRIcxLF1Jhj28ll/TaZoS78ZECIOsBHnpQqxN/j+QwXcyn2Z0wDmu0gHA3by92WacTOYARj99mGCk5PoijqlDtQx+sK0kip+qbzBOII9N1W/QhTwkIO8YIziYlmMkvMPTGtgnwOfsPJfydSI6Q43L//WM/H7LBM89z9of+2x/B3+QFDRV5YIlOaQP6vpQIDywGBBG71mjpvDoevopGva+alayb2/O9unfRkP4er27ifrdrxc8mfawgzRKn7xANtTWcIqqZzXNEaBvKNq/oW90stJkNiAfYkYpysgjMpVHJmsHm0myzSE7fxIADCKOwYQDcRy+cTNgmOKiIH+5bWKEqADgdsl+wHPvSmmdL7B+2kKmtLhlDH97YhSpnZDmwWTSNSIUAu6m7yg1al7sweToYcP3Jjq8MN9wBuCxPac0iX6BHf362A8Gr8nzJpM1XOJY7D7XExDMIpwnb6I4GYfdDSRgt87ipkMSgo+lxYrtF+M+qokkn0aSx4YsD5ZBRnrM3WfP9PoH52betXBjvX5fewW4KPhyAoVIqsNN8h3smIGQGTd5CAaKh24+WSr+Mh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:43:07PM +0800, Jinjiang Tu wrote:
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

What is achieved with this change if the caller has already ensured
to pass down a PMD aligned address ?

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
> -- 
> 2.43.0
> 
> 

