Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2A04606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNkeehbt
Received: by kanga.kvack.org (Postfix)
	id CBE306B05CF; Tue,  1 Dec 2026 12:52:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C960B6B05FD; Tue,  1 Dec 2026 12:52:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B85936B0657; Tue,  1 Dec 2026 12:52:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39A146B05CF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:52:28 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C95B2A8D3D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:52:26 +0000 (UTC)
X-FDA: 85496158692.28.CDA9C0B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 11409140010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:52:24 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lNkeehbt;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147545;
	b=PFgmEsEN/WQZW8NpoR+obBhtQzMIAR1df58KoKWjcWyAyydwwB3Yi5J9G4lJXUJazjyTiL
	2kxYR29ikNpI9Y3We687SI3XniM55BL0PVHT8r3u7O7t+M1JRm7M32fRzTDtwzZ2qDlgYc
	e0qqipQqXQxwPc+1CEgWIkx4l32XXbU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147545;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F+/XLW8HA67miHmfR8HhJ3pYGqPXh5wtvvHxI7mLmmA=;
	b=ZDPXQnlfOjfuPPZ26Lb+ytTBvDMVHEhM3VTsEp3VvF1CDWhVAQkxfCcTTfczl5YNuGXd6g
	eXjPURZDJDOYXm9gyCvgIBIFo11363OUXdPPpVvfcAFDngC/PGJqoOIgex90oPE+qd3Y0q
	uVayL+Z900HG/UiBjJIOeuG1kXD7ITA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lNkeehbt;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C69F6154C;
	Tue,  1 Dec 2026 17:52:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A788D1F00893;
	Tue,  1 Dec 2026 17:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147544;
	bh=F+/XLW8HA67miHmfR8HhJ3pYGqPXh5wtvvHxI7mLmmA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lNkeehbtHPI+j9LOSCbaUW9Qu6Uv+Z6fcOdI00NK/2muRKYhuXCfjr9iTN66W+FVN
	 iDl71r6setvqAuxbq1ub6C+CpusNaO1SbVoonk9RcvoSAyqbPqtOQHy0zQ9LpmObCT
	 7NWLqlyZjwFaDe/68mVZoW5tW/ZRxmcf/PPFNkeV7YcnJ0beuTUVnEtJxFFMxY9pMw
	 va9hLCbsaTcFkIr65WS3WZ/+8wptT008nm4i+WtJ4QLKkd+lwyrT0SRzjhL0ZoZ0L7
	 zpY5uv/EH/zSKU5oIybfktMi7W+WnCLu+pKsjsa8eJPALX9zn6kBDeexMwcKdYTXcR
	 hYfxyvqAA9JEg==
Message-ID: <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
Date: Tue, 1 Dec 2026 18:52:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
To: sashiko-reviews@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>,
 Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-243896@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 11409140010
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: phoxigpm943mdnor81catoo1k64gbdhu
X-HE-Tag: 1796147544-761497
X-HE-Meta: U2FsdGVkX1/3gnt4cdP9RzxHDkCPoryZGD3LKGPmQPQlRBgzXhEzu18aC6FRLMHBmdVXnEp9OLoDMSOYkrZ9DK/L5sX1ucVJtOV/4whJmcGo/S46UhzyLQeREXFcwD5LNC2BLLmtQiRf07oSZQ6CfFBpcbbrimzrckJBXAK13hAklUjtc93EhgXbcv+6P/waMXnfYVr4Hm9e1Hzy9BQaijccpo6nA5W2Rb8Y6RaU3moiCxxIvLYwA1Zczomh0tdvWMC59OfMCbERKSu9CnnYkuBI6D84aD/+jFnN/mFCRXI27zgiozjMmSYBz54/kSWJ1Bg8ojaKQnZ4Hu4AzNoVLZotTy35gmw2X3NOjrek40Ln1XethRy4koVrPfXmsTFhAYr9khzmUcMw67yXySbZCdbBc7l+ZmfTlv05EJi9v/pLHAphElCp/WkvLAwWHpZ1j8jtPq/rSIQT0RNOkw4m3MZVecUK1OtheWyF54GPZr60+HDzc+Zd2orKWhlHF590H5SI47RCoSNYizUidA9M8onmDULOOmsmPHK+oVEmyIOU+yOh9BusJPJmfk/h0xHTTxtIx3pny//RtQ4KUTwTocoSeKvbiThrSCLn61YwmGTdqSLGmdi3M6zblQHWlyxMmf96ySbizTOKATHHGbzDgdBLy+1BK4cxn7eYYEv2/XAZz0mUHhNQ0DnLIcTQGGlmA+ei5xx6SHZIkdcKIY8+7CEJWWsnqgmEXtRTOMtkW9s4RR0lzyIUx6Xhr37XTHDuAfHoND+QRoriJUnvuFc80C+jqAizUs1E8vViHXXwhg4uzXaXLYAmCbHRWq+u971zsy08durGyV582lWJ3O41/9fvkERAiDd1hR3OX6gxJ2ESB0mMXJXQ9HB4ScrwTkZqelq+gI2JqE5IXteKF8FPNUyQmRefoyMA2l1FP7dXFoBXPgFDOc2ButGCjPIkDI5KemHlTJ5W2fxRU1PsurC
 ZEzvJXHo
 VUdAUh+tm7FRbzIvCAdbxuKWupWm5gwtnKknysEmgYhrxr3cBTxILXsHnO7BKsZ4MFVe4bz4YP3hc65IHk0sDRs8hGljbMj4ZwNFeYq6fMruFGbu4qjuC8EjW+/3ikWMyGPjBL0XlZJ2kScgMX+5iR1/8XrCZQvlAC55re7xUMKZjws3WAVJErhZRgRsmufcCuvSbeoOTThkVOZLxIp7jnasD5PecgKnBYvAfJMUigBGIUaqW0mIN0shutJLIj2NnADAgdXPFWnUjgSI9Yjv80aXsJHlLvDuMV8XShg7LcmaI/Drhob1GIPsyofyYWDC2IgXN9a1rByS0TLs6VcGnOF/55qfTOTnzBkeWvvIbOlL3msGku5FVx36xcTEHs8WCi2lDcyyyaElBqxiIAAsrqp7uD8hW4qS8MkcK/dm7SIUBkrpQWxX2LfZBPWTSOWxJ3NTVPnTMARCYOMUVIkadAzIq4KzWgSvDHaz29UHQXITctKSgaPZF06qkS+f0xLmwOE60qKG9tRgb1EMXbwC9ztybg47czYZS5u3v8EFdgBTtpNojcHYvdc2MFYIBij4lmPZ7eHHVBQ//96KsI6ueCDKQhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 18:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] x86/mm: broken >1G fallback in populate_pud() with
>   direct_gbpages_enabled()
> --
> 
> commit e848aa5278a55a110f7b37832d4d11e02e068633
> Author: Dave Hansen <dave.hansen@linux.intel.com>
> 
> x86/mm: Introduce helper for checking direct map 1G page support
> 
> This commit introduces direct_gbpages_enabled() to check
> CONFIG_X86_DIRECT_GBPAGES, X86_FEATURE_GBPAGES, and direct_gbpages, and
> replaces existing direct_gbpages and feature checks with the new helper.
> 
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> Link: [2] https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c25c@arm.com/
> 
>> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
>> index b1d5c5a0ffb41..f27811e6e00bd 100644
>> --- a/arch/x86/mm/pat/set_memory.c
>> +++ b/arch/x86/mm/pat/set_memory.c
> 
> [ ... ]
> 
>> @@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
>>  	/*
>>  	 * Map everything starting from the Gb boundary, possibly with 1G pages
>>  	 */
>> -	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >= PUD_SIZE) {
>> +	while (direct_gbpages_enabled() && end - start >= PUD_SIZE) {
>>  		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
>>  				   canon_pgprot(pud_pgprot))));
>>  
> 
> [Severity: High]
> Can this corrupt page tables in populate_pud() when direct_gbpages is 0
> (for example with nogbpages or debug_pagealloc=on) and a mapping spans
> more than PUD_SIZE past a 1G boundary, such as when
> kernel_map_pages_in_pgd() populates efi_mm.pgd?
> 
> When direct_gbpages_enabled() returns false, the 1G loop is skipped while
> end - start >= PUD_SIZE.  The trailing leftover block then resolves only a
> single pud_t entry and passes the entire remaining range to
> populate_pmd():
> 
> arch/x86/mm/pat/set_memory.c:populate_pud() {
> 	...
> 	/* Map trailing leftover */
> 	if (start < end) {
> 		long tmp;
> 
> 		pud = pud_offset(p4d, start);
> 		if (pud_none(*pud))
> 			if (alloc_pmd_page(pud))
> 				return -1;
> 
> 		tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
> 				   pud, pgprot);
> 	...
> }
> 
> Because populate_pmd() never advances pud across PUD_SIZE boundaries,
> pmd_offset(pud, start) wraps pmd_index(start) modulo PTRS_PER_PMD within
> the first PUD's PMD page, overwriting earlier PMD entries and leaving
> subsequent PUD entries unmapped.  If the wrapped range also has a sub-2M
> tail, pmd_none(*pmd) sees the 2M leaf PMD installed earlier in that same
> PMD table and populate_pte() writes 4K PTEs directly into the mapped
> physical data page.
> 

@Dave is that safe our do we need some changes?

-- 
Cheers,

David

