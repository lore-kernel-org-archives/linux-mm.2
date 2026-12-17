Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30234606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIh2Kjye
Received: by kanga.kvack.org (Postfix)
	id EA5FA6B05CC; Thu, 17 Dec 2026 00:48:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7E106B05CE; Thu, 17 Dec 2026 00:48:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6C8C6B05CF; Thu, 17 Dec 2026 00:48:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ABE3B6B05CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:18 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 475B4140204
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
X-FDA: 85552394676.26.D303CAE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 90DCF180009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LIh2Kjye;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486496;
	b=EHNih/WvB1Gd+kCl9/1BM+nPQTjd9BJ1uIC+AD1JSzkoF2XohplM1+2Bco5cNspiBnRAHl
	iBupbZd7v0F1Qoc3KVUlsM1p/ZPCFOd8t2crJAg6pgujPRBFg/vg1wJc4r1kBbV3BZfDJx
	HZWMZ+34cG8/tbAHR2QrsxeT3uhfBKY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486496;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yGYa0VMCP2JaZgDqIIKHEpYxIe0T+rpzwt5IVcwNYFE=;
	b=YwDGXpGktnNCR30xmGz/vvJGgcQS8kf5IF1YsgUPIMua+X/D6XDai41m5Zlam+1ocBFs/h
	wdxa/ujWC71oGb98yleKXkT3Rx9O2nV3QteBtrngGVCG4DiEfbAsQulCVlulmh58HOjdM5
	R3HtR7V9aL4PCpZ55kgzylHmX0EqP38=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LIh2Kjye;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBB0845EE2;
	Thu, 17 Dec 2026 05:48:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FCD1F00936;
	Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486495;
	bh=yGYa0VMCP2JaZgDqIIKHEpYxIe0T+rpzwt5IVcwNYFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIh2Kjye7nqBFJsBlh7hcxRnxxxfhIPTe/Ia/OS2RaRzi7K7e/SZd2GSpZzIUz4O8
	 EOpVs9o11WBfDhRICuhxalsF3vAce/n1otkuCYjOQk1EBTuMOWguxVsyZbdW9MTI/m
	 GH6lfA4Dc7cLDtKym6dOIrK2i3MTfLYrRJ62NQMFgysJNPHe6w80imUZCWUOVMgvUb
	 56M6UQhkQdHfbl9Btti+v0WIbfpJ71hf59aiUanBGPuQv7hOrKtepRCL43XsyZISQp
	 1iQZyeNuQu78o1Yn9FxZiFBUGor496qobjv4wcvb4WV8dJM/KBEY21dpq0yUrPEhzQ
	 AKYXGqUakOPEQ==
Message-ID: <sashiko-outbox-274562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 36/37] dma-buf: system_heap: Allocate shared buffers
 using CoCo shared memory allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-37-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-37-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:13 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 90DCF180009
X-Rspamd-Server: rspam03
X-Stat-Signature: diuny419otim6ja7umucdrbfftcmyduh
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486496-923968
X-HE-Meta: U2FsdGVkX1/mNfxAsRZBmf3aijIM2cLwrzhKTryoT+ZtvxUg4r5W4BeRdrin0DtSvJzmSt9g2YdiYrrH8QTBjaa7dWZYfGxNcTh+FW8yz76be3hvYrBdd733QSIlsEEthB19726oNZthTrpFfIIBFQewaCPvQKC3TzRDuGZq+B69v9Cac4IUvYp0H8EaC50wlCpd/ifR3BZ9YV3wyc+Vg1WGWBFetA10rSP4Md6JQ7gkLat/g4pAiaTL303eeHzHIvibNxO2gAZ31Sks7o31RsdrDeVcL23XUVqtrqBL6PaKIQ9v0H2VvhXF9Yi/AgHGxsweSYHkwplmtL0uR/dFr73eZKZFs8PsO+Fde3WxVDh6iERGVRMKfjF8HTumJkVVoTOVyx5IUJxNuqKRTNLAAM+daSeY7Fnr0ETi2N1iB2B3KwLBrCqIDIpkmWMB+x/8BstAwK0pKBsnpzRtLZVUUAEecHm53F4r1FAphEYNkG3w15DyGwdj1ZCvFsdRAggmM/q+leeSvP6AgDsuPfABwcFYMPaCVSmlbj0yuqctoGdntjml/Kgd9+I6bk1UzUmz79yG1iHHc95YkH/4poqqa9ORWHckQY8pek43q6neALF3kxAglsxFrTDHBdyP2rlq2OVGO+LfcD6jx/54EqslPccdL8D1r/WWWYa4sIicv8uy4LyH3DC5D5CEna++RKQjiOjBwTEsnQoniPt/CBysJbzj7UEDyIacYR1Wff55nkYZWB7JhMI9J6Xdx3svkxaxSGg2z5ZaMb5wIU6S5k25c30f2FUVlgNyA1MCJ4WS7ivPyrfgsut4/Qa1L017Guw5sx9lAPX/C+68zwOc5zgYaz2b3hXU5xlvefQTOvz2gYQx/iqUsG8Kmv+FpOEzo3UBcyYxLoqAW09brDKCcpUqFSjChFWuVSWB/Ioj4zKFqbKmxplWS4LUatBysnBEOgj6nM5ltpllzyiA1no87O2
 GFuwHyio
 93AnQ2TYtUSbp2sHO0caILRl+3gp0EPM4nE80dt9/zjKn0i8oSkLdsDO27NOoieqnEHIO+vZVKNRj7JujxB84DmzFZv6TYZZPSdg261Lrdr489k57A9VvagR6OxHFxOo4PZ8H6hRkE1r5YgNzt7cBGOYnFithauz+FZmKetWbbMHydsRPOfv9uwuRjr3Z9RirFm8lIClFICvtnnpgAJr+lY/buwRLWHW6b55/GyGenOVhTg1aGmrIzvgxodxpRhU7OzZUjFDt6gisrrS7Y4bcGphsiB/rjwnOYMSbfqC+2oYNeY6wNfw1KYCxIGdsRQFWjBZaSQFBrwmBpME3hIYltrPU1r2ve1xVLfSeHGYUKS+EWqwdLWz0LnQhjJCp39RkzIecpSbmJQRlroEXiA4ootl2GSiLT1FTb+rpKxO3ZQXmSPbZm6Iq8WsR1/XXlxvVTKTssQqLUNPv/EqD+yvh5RheXlkJ5MGxWc8d7ZuKWDKDXFWRpPMndVsAdnpqfmcIthM2gQHYcDgzZoqCxI6QB9jAZt0CKfByip7d6sgXtAuGv8grN1DWQGNPM4DizAEGIPAylkonpTOZn5HXQg1tT3iGZ73z2rflJjWVLwJuEicKLEk2tYJCQfOuelzKVdv9SZ6WI956MruLo8UdnJMJOFtxW1oj+nLaUT6KrEGkxHxBm1vmeR2A/JQ3MyzrpDblsXLRZb6o4cQkTNyl/W5Hv3fmOOy+IkCNpf5QwbKzk0vswsg34/k8irS0EG2fTJw0vHEcVOeoJ1C256vGP8wIQ19hxY+ZeGGg0M5wUAHzLDQjnoDnfqBfrnNwf4p84/wWIcb3fMj2xH8Uwp2jcYu+ZHW0NM0+I34YKVF4tpRZly+EOzk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-buf: system_heap: order fallback multiplies
  alloc_cc_shared() leaks
- [Medium] dma-buf: system_heap: eager shared conversion amplifies
  failure-path IPIs
- [Low] dma-buf: system_heap: granule rounding defeats max_order
  fallback latch
--

commit 69f8c727a41db37cb952c46d28b8982723b9b7ef
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allo=
cator

This commit switches the system_cc_shared dma-buf heap from allocating
private pages and calling set_memory_decrypted() afterwards to using
alloc_cc_shared() and free_cc_shared().  It also caps scatterlist entry
lengths to the requested buffer size so granule-rounded allocations do not
expose extra memory to importers.

> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/=
system_heap.c
> index b5b8cdf65f23a..bcc07876e0d1c 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c

[ ... ]

> @@ -390,7 +373,14 @@ static struct page *alloc_largest_available(unsigned=
 long size,
>  		flags =3D order_flags[i];
>  		if (mem_accounting)
>  			flags |=3D __GFP_ACCOUNT;
> -		page =3D alloc_pages(flags, orders[i]);
> +
> +		/*
> +		 * Sharing-granule rounding in system_heap_alloc_order() may
> +		 * produce the same allocation order as an earlier attempt.
> +		 * Still try again: the final fallback allows reclaim and
> +		 * does not set __GFP_NORETRY.
> +		 */
> +		page =3D system_heap_alloc_order(orders[i], flags, cc_shared);
>  		if (!page)
>  			continue;
>  		return page;

[Severity: Medium]
Can this retry loop multiply permanent page leaks when cc_make_shared()
fails?

alloc_cc_shared_node() returns NULL both on an alloc_pages() OOM failure
and when cc_make_shared() fails (for example -EBUSY from
set_memory_decrypted() or a hypervisor conversion error), after
intentionally leaking the allocated compound page and any __GFP_ACCOUNT
charge.  Because alloc_largest_available() treats every NULL return as
allocation pressure, a persistent conversion failure now allocates and
permanently leaks up to three separate compound blocks per call, and a
size-specific failure on order 8 followed by success on a smaller order
silently leaks the 1 MiB block while returning a valid dma_buf.

Previously, alloc_largest_available() only called alloc_pages() and
system_heap_allocate() stopped on the first decryption error.  Propagating
an error pointer (or distinguishing conversion failure from OOM) would let
the loop stop instead of retrying.

[ ... ]

> @@ -439,12 +429,14 @@ static struct dma_buf *system_heap_allocate(struct =
dma_heap *heap,
>  			goto free_buffer;
>  		}
> =20
> -		page =3D alloc_largest_available(size_remaining, max_order);
> +		page =3D alloc_largest_available(size_remaining, max_order,
> +					       cc_shared);
>  		if (!page)
>  			goto free_buffer;
> =20
>  		list_add_tail(&page->lru, &pages);
> -		size_remaining -=3D page_size(page);
> +		/* Sharing-granule rounding can exceed the remaining buffer length. */
> +		size_remaining -=3D min(size_remaining, page_size(page));
>  		max_order =3D compound_order(page);
>  		i++;
>  	}

[Severity: Low]
Does setting max_order from compound_order(page) defeat the order-fallback
latch when the sharing granule is larger than PAGE_SIZE?

On a 64 KiB sharing-granule system with 4 KiB pages, when orders 8 and 4
fail under fragmentation with HIGH_ORDER_GFP and order 0 succeeds with
LOW_ORDER_GFP, alloc_cc_shared() returns an order-4 compound page.  That
leaves max_order at 4 instead of 0, so every remaining chunk retries the
failing HIGH_ORDER_GFP order-4 attempt before falling back to
LOW_ORDER_GFP.  On a platform with a sharing granule of 1 MiB or larger,
orders[0] and orders[1] also round to the same order with identical
HIGH_ORDER_GFP flags and repeat on every chunk, contradicting the comment
in alloc_largest_available().

Latching max_order to the orders[] entry that succeeded rather than
compound_order(page) would preserve the fallback behavior.

[ ... ]

>  free_buffer:
>  	list_for_each_entry_safe(page, tmp_page, &pages, lru)
> -		__free_pages(page, compound_order(page));
> +		system_heap_free_page(page, cc_shared);

[Severity: Medium]
Does converting each chunk to shared memory inside the allocation loop
cause an IPI and latency regression on partial allocation failures?

Previously, system_heap_allocate() deferred set_memory_decrypted() until
all pages and the sg_table were allocated, so an OOM, memcg limit, or
SIGKILL partway through only ran __free_pages() with zero CoCo transitions.
Now, if a large fragmented allocation fails or is killed after K chunks,
each chunk undergoes both set_memory_decrypted() during allocation and
set_memory_encrypted() during rollback.  On x86 SEV/TDX, each transition
runs vm_unmap_aliases(), direct-map splitting, hypervisor calls, and 1 to 2
cpa_flush() broadcast TLB shootdown IPIs, stalling all guest vCPUs with 2*K
to 4*K shootdowns and delaying SIGKILL exit across K synchronous
re-encryptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D36

