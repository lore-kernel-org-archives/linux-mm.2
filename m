Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E651606A681
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sZvJRLXf
Received: by kanga.kvack.org (Postfix)
	id 33F4E6B05B3; Mon, 14 Dec 2026 15:57:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C9D96B05B4; Mon, 14 Dec 2026 15:57:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 191E66B05B5; Mon, 14 Dec 2026 15:57:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D217D6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:57:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 62FB71A0D9B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:57:44 +0000 (UTC)
X-FDA: 85543800048.25.DCA2072
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	by imf31.hostedemail.com (Postfix) with ESMTP id 930B420009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:57:40 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sZvJRLXf;
	spf=pass (imf31.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.139 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797281862;
	b=CPOzFwQkn0wpuijK46WlY1kJomOL5/aV4AW8UNlrg4nWM6vnaF2s2/RoGS+819VSGkRIUf
	mVn3SOgAxGEYU9jx+Jf/iRIAWyRzAMJt3axrPEXDUVRFR5KFmLY95LsGnZ50fl5JzD78VS
	QaAlxGkhTA9ZFj4vrBcTzkWO+kzJAtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797281862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vn+lN8TzhNkXp/7MZxxkbOSx6OTpLKOLYEaBZ7iuw4Y=;
	b=qYbc3a8tDfWRygeYcuREpUOXps0G4sqiOvzmXz1GpcBdfAIoZLcFhZqBmTZ6Sfvn9peNNt
	d9vuJFY4lR+GXdYJHtlKayPbbhyA8Lr6X1H8gpOF9CdjU41/+rKaX+KhDamEr9UIBLSJ7V
	n7wUujLYZ9Juba8nFK6KlTtRZt1tXAE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sZvJRLXf;
	spf=pass (imf31.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.139 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lWlUSSGDmkYJn1gDYz37apZmVGcLQrlcnfv8/WHVZmE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797281858; v=1; x=1797886658;
 b=sZvJRLXfp8BeIcaMhMenC2e3LGGDZRrf45GLWJKkXaWVBZ6nUCYrsVGi2ogruO97FRkjVBYt
 nOStGcPvGNOzwS0Jk2V4Th+qMZG7YObt4pilbxosD8cL4lJpzt6UIqLki8FwqRDhmvKIbTMthAe
 z2D/SmK73vRkQdCIhoFlv16k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6a6c7fc5440a966a;
	Mon, 14 Dec 2026 20:57:38 +0000
X-Mizu-Trace-ID: 6a6c7fc5440a966a
X-Migadu-Flow: FLOW_OUT
Message-ID: <fd373b9d-c5e4-4fb6-9488-9b08b56589c8@linux.dev>
Date: Mon, 14 Dec 2026 20:57:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Alexandre Ghiti <alex@ghiti.fr>,
 kernel-dev@igalia.com, stable@vger.kernel.org
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 930B420009
X-Stat-Signature: 9ifb4ymqozewkgquey4udfsociujfrsq
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797281860-270526
X-HE-Meta: U2FsdGVkX1+BIUIIJdhNqkH8PZLzy7gvOSGjWkjK7W+rRjSteIcMls6pMa+6V3aemS5NMGAXKYXt/LfvS/u/5xr2p7NMI4Y+LlbUfGY7X+7Nhqpjdmck+5lHDQ7yUwlDTZdb9zmQOdKHCyku/RySnglE2A5iUvZZUwV3TuXuEeN/3k+QupxzdivsTiOSajXJma/qvkM6bZz/5JPaTg51JB0eZphuUSUi3A1S/GYUYx3CVh63/DQLCqTbhKxFfqkPoP24lFsnDdV5tw/NPGh+b/IvmCmI5slVjXWel2w1Iqy4Bfp+BRry9k0aBZmDlkRF8mawgpeeWWtVPp4CtBN7Rdp4OTuRwOhQG47M+msZv0odUJ2O+ZSrxS5FEgqcSLlCJp1d61ewesaGpJa3lWftD7a234q2yQWHAG/DpLC/FsSF9Wwc5swi8UQUP97SNjiMS2UbF3PDTTDXcP3LOtY2foGtKGIO6dCfTOFC8TfajWMMUu04zRgnS93sEcm0vk17+HE4IggjB+5xONpJcBYd5xACrzyKhj4vHyS5qwMiFwDP8c5dDhIifLvTHK1iPV2AIwksJPzkN216dUxWeb/wjbJ3RiJQWgxAY9EDSBhpHotL1IZEMkGB4UUWZvaCauO7086aPDFIxpoSSv2kp9kYye8e9ug2eOAI04tiXK0V89zTo4InErspy8BVSmdJAg8IFe+1fKk6YYVBgyOgxxdtLexyPykQRsTV/ZkHlRdfJYA0Cukrof3SZFMJ3+xdF+3qlOI40+OQGtkgyxyllVIlS/WlRTRUaBSgcyDUFbydPIYUOBY6vv/DdqKN5Xl4LUrqo8jHS6OfrF+E9BsgBfysgCEVL/pxpWui7UiEiYmfIid3c/zwkXUNoP64NmI4d47+DTt3160UqiszfF6rrPu4xy4wNNfti32vIbkAEnSTbsm1+oBKjv/3whqb+GyC2dTXowtSqmkYLoFuyjlWzNh
 2ah5Wt7B
 /SextUI1fdUfSLbDhK4LdnrwD7s8bSPcKLnkWGCOCcKOV8YpHYteKHeuIIGfSMWdRp8F8Bnrs/1g69IZ8yQE4T7vayeDjB5FMjW+NzqosmiopLkLDKYP4dpV4z+Th+4LMJTk+wdtCHrChQuiGtYWzuZkosmweBVNYmV9FsXP76KMhFj5uBT1XxjsZQGtSx/guWPJJaEPDaBWPP+QgBmVtB0fgZyVEGf8bTsA1BDztcx2CyNHiw93Ii/tBUdNshr1gOhOXLNgQ2TMUVV9OXILubFWqlkVBR3hRIQXXTMyruhKv3PLooiSbEzOBR061jinGSg0rdD0fRrQWcoce5EQjfpbXMLVUSKvYG4WR0Kycc0J+pXdj9vcaggAQawqQ9i3snWbK0wiyIxGS62Tyu2jmCqBI2aoLNyXp8ZCfB8Zc/Upj747broKWllLadmG5IaQDnetdR4OS4rzPuc6fVHGzKy7/IBdN4csNgh3vo3uqMD8mBuisv8qGvmBjtYwID/scWjHymvN1K34skqiku9Ez8tHO3Wu2sknz8cWpCSBmZf234IWISkQ2YniiLJlfH1lXwaMwBz/OUt1hkBlFHZ1S1/wAQBamCLEM9lteH8rIkMsRlfx2bKhG9N3OBHkCQSYV/BhGhvlbk/X9wt0m3S6/S16endNo1VPr0km0kV5SGTMyhWVhSmuxuijakn5O3HRr/ZZeN0pvbht1cxI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/2026 12:15, Thadeu Lima de Souza Cascardo wrote:
> On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
> SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
> to swapin a huge page would try to allocate a swap cache folio larger
> than a cluster, which is not allowed.
> 
> That would trigger a WARNING like the one below and an unresolved fault
> that will loop until the process is killed.
> 
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> 
> As large folio swapout on such systems will be split into 0-order
> folios, and those will rarely lead to aligned contiguous slots being
> used, such mTHP swapins will rarely happen. That means that checks for
> such alignments will also waste CPU time, so just not try to attempt
> such large swapins in those systems.
> 
> Running thp_swap_allocater_test shows no such large swapins happen. That
> is due to the splitting of folios leading to a reverse order swapout of
> the 0-order folios. But even with that fixed, large order swapins rarely
> happen.
> 
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
> Cc: stable@vger.kernel.org
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---
> Changes in v2:
> - Do not defensively fall back in __swap_cache_alloc_folio.
> - Instead of masking orders to up to SWAPFILE_CLUSTER size, do not
>   support any large folio swapin on non-THP_SWAP platforms, as suggested
>   by Barry Song.
> - Link to v1: https://patch.msgid.link/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com
> ---
>  mm/memory.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
>  	pte_t *pte;
>  	int order;
>  
> +	if (!IS_ENABLED(CONFIG_THP_SWAP))
> +		return 0;
> +
>  	/*
>  	 * If uffd is active for the vma we need per-page fault fidelity to
>  	 * maintain the uffd semantics.
> 

Acked-by: Usama Arif <usama.arif@linux.dev>




