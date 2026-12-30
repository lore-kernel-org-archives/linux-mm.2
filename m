Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEE74606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8R4B0Mm
Received: by kanga.kvack.org (Postfix)
	id D38F06B05B8; Wed, 30 Dec 2026 15:07:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBC786B05BA; Wed, 30 Dec 2026 15:07:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B85AD6B05BB; Wed, 30 Dec 2026 15:07:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2AB3B6B05B8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:07:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9A0D41A0BC4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:07:58 +0000 (UTC)
X-FDA: 85601735436.28.E558CD5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id C370E1A0011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:07:56 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z8R4B0Mm;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798661276;
	b=MMKLSOvO0xudUzdwv7SRgtBf5eoUpFxmP5UY7mFLCz8HMr8P17Ndh8Jr9u0VOWCvKoE2/k
	fEo1wd7XUERF50Q+C9qTwGrp03i1/93F3/bwnPS5iIUom1E2iNpTcAvjsMnQvVlx2BI4J0
	r5ykIGfnc+j2EfH8Ro1RN4culEG4oRA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798661276;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UhYrvKDudX5XXfeDFOH/IINNEX7EWs8N94fciLL0o3A=;
	b=DKPlEvzSJZTcCU9oANclwUr+Ca+rJGrKVLqDdTinxUOtTjRuLKzeinFBdsYRadaOty4Wea
	SzecHGs+pmzCQ5GJkLb/HdHOS9buvLPhJl4IDdnxwxAvmjm6WowYEr4i8QmIOSbUmzsa9B
	hfAdnHSaQgLWDwArUbBwC5rnMbgRHNk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z8R4B0Mm;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 03BED417E2;
	Wed, 30 Dec 2026 20:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335FA1F000DA;
	Wed, 30 Dec 2026 20:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661275;
	bh=UhYrvKDudX5XXfeDFOH/IINNEX7EWs8N94fciLL0o3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z8R4B0Mm2KbkA0lnT0fCokWNLzBXVhhkKppjyXvNlcR/HBD5zjnzrqsezu6A7kOVw
	 9nRZ5HfxDjtS697Ilqdk24nKJDf84MJNKZNWAl78FvBVkdNULwfiIcTlVDNeI47m+W
	 HykmaVov1ymbz2ad7iTyr1JsKXO/G886ARaqy4veWAVTcc/X1rDfM9JFefEOgeExlk
	 8lQnxgwdZMOl7AfarkaI8+BlIDlDB8a8kpn3Unui0tZQ/0kWvnW64NfNzPJ+1vuNSM
	 3KM5gbEaUD46fi9ZXjW9N3HleTX6X/Qk7Xl0kzuzaAEQxtt8EVhgjIMeFiE+jCXPsq
	 +n6fXUtdfx9tw==
Message-ID: <c2f76b40-6247-47e7-93a6-f0d264a6da5c@kernel.org>
Date: Wed, 30 Dec 2026 21:07:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/khugepaged: Allocate deposit table after checking for
 exiting mm
To: Paul Menzel <pmenzel@molgen.mpg.de>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: stable@vger.kernel.org, linux-mm@kvack.org
References: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C370E1A0011
X-Rspam-User:
X-Stat-Signature: fk1nasxykc48bnuf5sigdf7xirkmr7qt
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798661276-10771
X-HE-Meta: U2FsdGVkX1+4ABekZ9dlXSV24MkJqa7H/5aw/YvhCZFrbAdTAo3j6NjZ22v1bsBmoZIPBz65QtLjzJmR9gqDM6VtQmuxQoLBF7OnhA5alExLhYGHDkkD3TnRfz28bCtA8nBwq8Km4utUoAt5x6MJexoNrrep8Jf+7P/mwP8RIIpc3A780UFcMJL8ZzqZqBiRrFvffaM4GH4qK/1GdQgbzoH/rHliYLQnkGjeOoxgz8r0OOnSuD3pbxJMdsKWvVPtr/eT6iST/uYoDIquJ5o66sRkQhT7CgO10vd0nfLGLFLWfI8TB9V9x/zfcWvVHUH7r51kYzZQl4DJuKq8dZ0kHs5d1vN+MEWa2fvGjQ6DH0ZsbLskWfAr4+wmGO4Hx17qXjjVWTNI/aMsykC2iZOrWJuPF6vg2C7JG9PuanebZsLhJzLZiE5ci1+at64slR8q3FTbltZWczLGQPwAkuYDlZVeKrhItO7e0FYqpc5q3rHzAajIYjRSl5WLKah6Bzk8cpdnYx6FIRvLOmdQsq+Owwk4+HdzBJE7LBSMVcNoUazMx0mT6QaOGzOg7pf3LFpkHad2g6rGGQLfJPhL4+FAQyHb9om9ZEvL+ykQbDi/fqm6ahHP4Bi7smrGdsLdYrQGj0zVhqwALcBdk2BnhNCssdD4hLhY5TcmW1Ieye9WitUpG35aKx6lkDJcHpiUblK6Sg8wuK9Yz17jOKqRA17V3BKPeqIba1Ef1Mvgky4n/yv9wxYb8eJN6P3Xg7ewwmVpmotjv8OgcRmeRX/cwRg5l1XUNo8ysc7RJalxxnKG7PS78TmigeUC17txQf/d4vjw84WND4vJwj211aw3DUgObQXef4StuKFq13X4nsesbGU9T6ssiO94PKa5po3/jyqs3W6Dry0jlcyKymUhkKoUIVFr/TR/5tWfeAIerU4BJmnLzcoa7dTZ491muSZSEaddFX18tKg7uBZFjvFyzIV
 EjYMJd/d
 HCHHhRygG7kAy/qwNUxIsU3bEViEX57sfq8RousJLPA2LF1VZ6QF5O/PFrfA4+mChbLkSCDhVcsnEGMiWbpsKOVJH6Ncn0kCTanu6tNYUkCIBW/9EVk1UE+lNaVGqIuxwHyaAwv207JHZ9Nk91zo4cE2DLJK6v3+AWR0imUdWfKFmavgfqpZfxMwjTHekxH/hu/V499Ua1jW00WJqF4G5qM7IHbfx3R9BUUWHLrZ4ouPzO7VlDVEOmP8joxPHTf4g36XBTeMA7ZHbyUrAu/2/foneano+Y0EKeFiMVym8sEFucjgRRo1vHnKK/rAm6+8PdRg3G4LxzBaE017ylsehEqjT3rLAqDG633hB6+5Z8NVizMmAmaB1m9TY4zHcbQ1h7+AGLSAZXJY1SrzOVKRpH1O7CeIkCVKEgZuGge4ZfOz8dwaV2S2tSMhJ3f5OHw55GBgkDpYN9LkL7uTH+D48RyjtCDD1FFjFFyiew9k0P1lrOmXYHngIAW+MvNa+8eRIbjsxsOVnu4J9k2LLsSzM2AtVaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 20:56, Paul Menzel wrote:
> On an IBM S822LC (8335-GCA, POWER8, hash MMU, 64 KB pages) an exiting
> process hit the reference count check for page table fragments:
> 
>     [309062.005052] kernel BUG at arch/powerpc/mm/pgtable-frag.c:122!
>     [309062.005237] Oops: Exception in kernel mode, sig: 5 [#1]
>     [309062.005255] LE PAGE_SIZE=64K MMU=Hash  SMP NR_CPUS=2048 NUMA PowerNV
>     […]
>     [309062.005876] NIP [c00000000009643c] pte_fragment_free+0x50/0x108
>     [309062.005899] LR [c00000000073ee60] zap_huge_pmd+0x35c/0x3c0
>     [309062.005915] Call Trace:
>     […]
>     [309062.005966] [c0000092defe3980] [c000000000668af4] __zap_vma_range+0x540/0x7a8
>     [309062.006052] [c0000092defe3a50] [c0000000006692f0] unmap_vmas+0x98/0x1b0
>     [309062.006138] [c0000092defe3ae0] [c00000000067d8ac] exit_mmap+0x104/0x568
>     [309062.006156] [c0000092defe3c60] [c000000000181634] __mmput+0x5c/0x170
> 
> Since commit eb823057e092 ("mm/khugepaged: deposit a newly allocated
> page table on collapse"), collapse_huge_page() allocates the page table
> to deposit before it takes the mmap_lock and calls
> hugepage_vma_revalidate(). khugepaged only holds a reference on
> mm_count, so the mm can already be exiting at that point.
> 
> powerpc splits a page into several PTE tables, and caches the unused
> fragments in mm->context.pte_frag. arch_exit_mmap() drops the
> references of these fragments, but leaves the pointer in place, as
> nothing is supposed to allocate page tables for the mm any more. If
> khugepaged does, it gets a fragment without a reference. Freeing it,
> once the revalidation has failed, drops one reference too many. So the
> page is freed while its other fragments are still in use, or a later
> free finds a count of zero as above.
> 
> Allocate the page table under the mmap_lock after the revalidation. If
> mm_users is not zero there, __khugepaged_exit() waits for the mmap_lock
> before exit_mmap() is called, so the fragment cache is still valid.
> MADV_COLLAPSE is not affected, as the caller holds a reference on
> mm_users.
> 
> Tested with a pseries guest (hash MMU, 64 KB pages, DEBUG_VM) emulated
> by QEMU under a THP stress test. Without the change, four out of four
> guests hit the BUG within 90 seconds, with it, four out of four guests
> ran for ten minutes without a problem.
> 
> Fixes: eb823057e092 ("mm/khugepaged: deposit a newly allocated page table on collapse")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> 
> Notes:
>     The analysis, the change, the test program and the commit message were
>     created with an LLM (Claude Opus 5.6 in Claude Code). It was given the BUG
>     line from the server, and asked to reproduce the problem and to write the
>     patch.

So you triggered this on a real PPC server ("given the BUG line from the
server") but were not able to reproduce on that server but used TCG instead?

Confusing. Or is this made up by an LLM that didn't actually ttigger this on a
real server?

>     
>     The change was only tested in emulated (TCG) guests with the hash MMU, not
>     on real hardware. From reading the code, the radix MMU with 64 KB pages
>     uses the same fragment cache, so should be affected too, but that was not
>     tested.
>     
>     The reproducer can be sent to maintainers privately.
> 
>  mm/khugepaged.c | 24 ++++++++++++++++--------
>  1 file changed, 16 insertions(+), 8 deletions(-)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index d0a07f83b0065..955f10819ae2b 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1311,14 +1311,6 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
>  		goto out_nolock;
>  	}
>  
> -	if (is_pmd_order(order)) {
> -		pgtable = alloc_deposit_pte_table(mm);
> -		if (!pgtable) {
> -			result = SCAN_ALLOC_HUGE_PAGE_FAIL;
> -			goto out_nolock;
> -		}
> -	}
> -
>  	mmap_read_lock(mm);
>  	result = hugepage_vma_revalidate(mm, pmd_addr, /*expect_anon=*/ true,
>  					 &vma, cc, order);
> @@ -1333,6 +1325,22 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
>  		goto out_nolock;
>  	}
>  
> +	/*
> +	 * khugepaged only holds a reference on mm_count, so the page table must
> +	 * not be allocated before hugepage_vma_revalidate() has checked that the
> +	 * mm is not exiting. From then on, the mmap_lock keeps exit_mmap() away,
> +	 * and with it arch_exit_mmap(), which on powerpc releases the page table
> +	 * fragments cached in the mm.
> +	 */

Please de-schlop this. Nobody wants to read any of that I am sure.

-- 
Cheers,

David

