Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7737606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GD3hYS+8
Received: by kanga.kvack.org (Postfix)
	id E24F36B05B1; Tue, 15 Dec 2026 03:21:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFCE76B05B3; Tue, 15 Dec 2026 03:21:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3C0A6B05BE; Tue, 15 Dec 2026 03:21:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 22B6E6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:21:02 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F3EC3C0957
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:21:00 +0000 (UTC)
X-FDA: 85545521922.16.588ACA8
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id E9348A000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:20:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=GD3hYS+8;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322859;
	b=ZwY/E1bzYohqOTlyb7DO4QZUQ9tZIxvT9qJQLmHWpSUEJlQ8ufQQCt1612uvwuk8yAdaES
	HiHlk3JGQFCqXtSVACKItFGbB2A49yt+9yKrOmAvH+bke+3d07bIIu6e0kyqz/z7Ao/Tna
	OVL9VlIYxu4XZoQN29mc7JfgNgewaDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UZpWAbaYvJ5+jye0+Yga3AblYnre9dl07CM5VfXTVOY=;
	b=Sk5eVXTr2rG1jSU2T8Is1dkEx3volJxBFAIjQo/eujQYehwBZcl1iSJHDIu8k5pXdIvFAN
	8QEC1CWdYnfrVjpEsjDUG0pol6Vx8kIkc9Kxx0gxXjxyCq5DLPKCNDZ5mxnTjg1T/ypQLM
	BsU6+hbIL/fPwaFW8C7AiKDkUCdlT9E=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=GD3hYS+8;
	spf=pass (imf25.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3E5021477;
	Tue, 15 Dec 2026 00:20:55 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 32CC43F86F;
	Tue, 15 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322857; bh=gB+Bqk8FFA7WbjOxzOdt/GfRJzg71tQrllB0ASwACt0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GD3hYS+8Mfbv9DXnl6kdU3Jw7LXVJhK9Q6mCYQHUYRhpGRb9iZasznIE+u0Ka98rq
	 LjyLF1EMXDkJ0CZLuDqZ/DOSlqWGyVJDLJSHHbwzEdgpxZonlgkEpMywecbtDgObEb
	 qbZX2/3xZ9rKzrtwgbI7Fi00LjqBhnXSoGoK40Ow=
Message-ID: <8a8eeace-e70d-442f-8017-04b6099a7aee@arm.com>
Date: Tue, 15 Dec 2026 08:20:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping
 the PTL to split a folio
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
 <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E9348A000E
X-Rspam-User:
X-Stat-Signature: fjhuk94w3khwpru84cw8uc1gpxttpcn8
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797322858-443204
X-HE-Meta: U2FsdGVkX1+rTFsw+3+7z3kNf2ccYNSpKpnPSWc0QmdqQd11g5+ZOIAm+vygdXKzLXRaZVIRhqFRPbtLu4qohR6hYrw+JXVmnEuEMLYlsAmrcdp2upaWcF3PZ37aMRlwF9G65wiMsKFbOT/M+VaCiYS5L4MOVXLjNi0Yil1DJKOzPAz4MoEvFeoDi8p3vmPl5aHz2ZkemDKyttecl0mo8qoVfioHBddT5TiI7vjwOw5ta76yPg2XwQsqSV9QaVOfjIGckxEgotwc+U7nkPi3wpRgWzsS1naB1OI22MEKktmUUvBNswQgG5dkYIIBy9DFlCgjuoXXYWonT9+Vbw4NfCYG27iOOXNnP+o6LjN0C0AZUXHe50X7XTNxBqO+eubYl3PiJ362bZCAM0wS8i2/z+czcvtqvPsP7WvPFDs32RgXzgVhNI+vjaitTh862HwPN/vhaiD8jJwp05ZUR6at9mY0O4M+fFHaD7otGmHBd/or7Elhq6ffsjF8mstUUYaKcqZH78vW5UdX5A/NPsX9O2Ad9N6MsfvWz3uLvijpOnlxTmXjUQ/VELMucwm3/BG/QJ4gw34qk7ZX2EqwElqNYa01g7y6Y8y89VPFOVD81rHFkr36vcLPLmpOo7jWeeP85vgW9CtkM+9bi+DbjWu88Bwf9foPz4z5pbkpvFxpzACSDusctuTPY+QvzxYDERgTsq4z1FPEmFiZn6guKeOX5mmuvg9B2V43X0DdfkFRVaCW4Sa4J9C6jhnoAbhske8JnEQh1U8pWQRCvDULzzCdn1fPhKSpQHJCHSFro50I7JUsgVdnPNtpnBny9tHr04cogv9rRtlnXJmyiBwZqmzHypQ5EGuYzxvIe+WKU2xmKsX4WURV9Aodeqc4Fjl06coS1oNqN/f16c3iAu/fwf+f6oKvA496/2cO/ITb6AXVcy8euyWFp0dWJgTxVC43/zNbr2ih6Todp11YWvotIhF
 4hhey/nR
 bWTUXEQlRaPjbUbe8MScIgXfmeUhNP8tQBbXOlrHv+izJnugpCCzi1WaX3TSiSysYEjnFR6gLBoE22qW9/wzXtYdDWG0Q27qGcfV0hX1CFdQuk9ppX2mEMGMF5MzHmFn8kbMmraNGBYuQFSvWtcmg9y8WdzksN6J96yOBfon+6Dp6qIoTJq0GPJ10YT4tQiWz8Fgqb5aJZTNIgnoTsIsK3oueJNzLRJSa1UeivdyV+vTS2rKwbiSsifiuOat6bi2q7F9ET4A+bZT4ObsP7XnHvGopla2DKwJX7U/+8jcHWsyN/Iy0EDjyx2YJMc6AMZRzcMumP1pu5cO4v1eGMOAU7PYnUuIzfNuAiwJaP4rdqM4KSf87J40sOxNikA2V8EJHxOxIVKWNCNTqmBQm9h8nnzrGp9gDWcEyIL/U/xi77Q0u243NOdcnCTpqrBej2ac5kOzcfuv55m1wEBOv7spw/wiFOLFMaDTXvZ7NOLaYTu4q+5/CpzbYlKb5u8SBs7pWo5DKBV8NLadX+jjp/6lHdvukPEKe/apyHCiarbflecWqSs917X6TIhWgsLEzcKWDxFPgofjGJ3YNuib8iuynhv/clw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 21:38, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> migrate_vma_collect_pmd() replaces present PTEs with migration entries
>> and batches the TLB flush across the PTEs it collects. Normally it
>> flushes before releasing the page-table lock. If the walk encounters a
>> large folio, however, it drops the lock to split that folio while a
>> flush for earlier PTEs can still be outstanding.
>>
>> A concurrent zap can clear one of those migration entries without
>> waiting for the locked source folio. Since the entry is non-present,
>> clearing it does not itself require a TLB flush. A subsequent fault can
>> then map a different page at the same address while another CPU can
>> still read from the old page through its cached translation. This
>> effectively breaks coherency and applies to at least x86 and arm64,
>> (presumably all architectures are affected). Additionally, on arm64,
>> installing the new mapping can also violate the architecture's
>> break-before-make requirements.
>>
>> Flush the collected range under the PTL before dropping it in either
>> split path, as the normal exit already does. This ensures that a zap
>> taking the same lock can remove a migration entry only after the old
>> translation has been invalidated. On retry, start a new batch at the
>> address of the folio that required splitting.
>>
>> CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
>> ========================   ======================   ====================
>>                                                     VA -> A cached
>> migrate_vma_collect_pmd()
>>   Replace PTE for A with
>>   a migration entry.
>>   Drop PTL to split a
>>   later folio. TLB flush
>>   for VA still pending.
>>                            madvise(MADV_DONTNEED)
>>                              zap_nonpresent_ptes()
>>                              Clear migration entry.
>>                            Subsequent access faults:
>>                              do_anonymous_page()
>>                              Map VA -> B.
>>                                                     Load VA using stale
>>                                                     translation VA -> A.
>>   Flush collected range.
>>
>> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>> ---
>>  mm/migrate_device.c | 28 ++++++++++++----------------
>>  1 file changed, 12 insertions(+), 16 deletions(-)
>>
>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>> index c2c5dbe603d8..dd03f6a6f667 100644
>> --- a/mm/migrate_device.c
>> +++ b/mm/migrate_device.c
>> @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  
>>  		if (ret == -EAGAIN)
>>  			goto again;
>> -		if (ret == 0) {
>> -			if (unmapped)
>> -				flush_tlb_range(walk->vma, start, end);
>> +		if (ret == 0)
>>  			return 0;
>> -		}
>>  	}
>>  
>> -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
>> +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
>>  	if (!ptep)
>>  		goto again;
>>  	lazy_mmu_mode_enable();
>> -	ptep += (addr - start) / PAGE_SIZE;
>> +	start = addr;
>> +	unmapped = 0;
>>  
>>  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
>>  		struct dev_pagemap *pgmap;
>> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  				if (folio != fault_folio)
>>  					folio_get(folio);
>>  				lazy_mmu_mode_disable();
> 
> I have a very similar fix pending here. I don't have the hung above.

Sorry not sure what you mean by "don't have the hung above"?

> 
> In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
> the flush_tlb_range() later.

So does my version; after a tlb flush, we "goto again", which sets unmapped=0.

> 
>> +				/* A zap and refault can replace our entries after unlock. */
> 
> And here (and below) I have:
> 
> +                               /*
> +                                * Once we drop the PTL, the migration entries
> +                                * can get zapped without a TLB flush.
> +                                */
> 
> (I think this is clearer)

Yeah fine by me. I'm happy to drop this if you already have a similar fix.

Thanks,
Ryan

> 


