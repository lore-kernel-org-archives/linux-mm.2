Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEBC2606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2mAq9jO
Received: by kanga.kvack.org (Postfix)
	id 740286B05B6; Tue, 15 Dec 2026 11:43:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F1206B05B7; Tue, 15 Dec 2026 11:43:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62DC46B05B8; Tue, 15 Dec 2026 11:43:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 33C996B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A5E911C18B0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:48 +0000 (UTC)
X-FDA: 85546788936.02.7A8BE92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id EFFA7120015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:46 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y2mAq9jO;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353027;
	b=hjZYtZobmvoG1Sp28sbEL0PYk2vNHUQ0Mrv7dIxZsNni9NGK9TSuFN/MHDBAjs3okZmFSM
	KUTUoLXNfAR5NSOZ8DJX6cTPnqXaANFeFLP8BagKerw2Wf3CVVw0lQ30rskGEgATmSq84X
	NQhpWhXTREH+X+6bzdTtz7KiO4ochJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353027;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bOC8YoNL0E8ci58ugGYsQTlZF8wU9oP/zHCUiyoqBPU=;
	b=W0tlP7BM7bnowhIzpk/OHATcKqDxr8cyBNiPS41XTKCyr1mJ7wTzPO1F+G3HuKpsPYRLZ5
	PScKKdob8FOtApxmDvKngbi44RGR3NXzfvG9rjVwDGAwwN86SqYiLF+4WVHdsR03FAVVHq
	OIsGPnCWwCyBOaNHr34Na/w4sYxpFWg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y2mAq9jO;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9328461357;
	Tue, 15 Dec 2026 16:43:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F391F00936;
	Tue, 15 Dec 2026 16:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353026;
	bh=bOC8YoNL0E8ci58ugGYsQTlZF8wU9oP/zHCUiyoqBPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2mAq9jOKTcF8ZYiKTBgJMtZwv40CUomIOL/xBJbY3Pp6EVnc6jMLM2+xY4UaQEef
	 KbQZmF+O3L3FnHnThHMtkW+uTmnNceHuH5FGMAAe+fqKcbgEoZ0tE24u6gluZI8ARH
	 3uLvDz+yjYIjgti28MIDXQclH2AENvgqRWyTeSDPuKU0W5kzAldhROML+bIW+e6kMb
	 NVPumqVDJ8kTk2A7umm7seyo894n3SnIFERphH7g/E08YRSyTrvPLmz67dGgIhPxn7
	 d1NPEQMxcTxzHPO06pC1W9ULS08gJTc6ZVX9AOmCqKZrHsEjnjkUol02HbZBWRY474
	 Sw4TgigvMIL8Q==
Message-ID: <sashiko-outbox-271096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 04/14] mm: synchronize pending TLB flushes before
 installing fault mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Roberts" <ryan.roberts@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Nick
 Piggin" <npiggin@gmail.com>, "Peter Zijlstra" <peterz@infradead.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Dev Jain" <dev.jain@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261214164156.176202-5-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-5-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:45 +0000
X-Stat-Signature: juefmbb8ridch4gpdcph843e8bcf1d8p
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EFFA7120015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797353026-485709
X-HE-Meta: U2FsdGVkX18f/JrAvIc78i3XDT/Oshac0KHoUSd5+r/UnXGrN+6uo2xg9eLGdybxa/EW/uFml0ruXXbTBi+4pwoOSRWYJiZzEzyagnBShzxCMPUztvF6RHwNUXXyOl/Ayoc7ORqvFSF9w4g5jIYb5HhhSPk4GRKXawN1UUy7xONLkXD7zHVTgBxINdz34avT4yuW7VvZgKaid5hvYtFO1fPm9qYv/7aXeem1C6jNnb4/Q5DhXIq5G3VV1Qf8dDw+WLvIKUEb/zfnFuMhXu6FbEwQW5asl+f9c9cZ51RSL+E91ZZwkf2LlwhGyE8JuzkFuCa9iLvFTmAAnmBdGrAAmfWrl+X9maXX/mME6zXl+MRehj4RCdWyRK72rILT4WKj/RRB/BrNDGZ9xdsTYUXMqyTR9FGMKgvJW5qUgHQiyjIHW5ts8W3Q8uvcqDa6E7yhkIezCp4wROl2LvmnxDK2Hffg6smEal/shPgnLPK0emMjSFNtNjRs0iSuJtNgfdyFfNbUll2FPWMyh5kYbKRZJMok+bNis0vJGU2R/ek/kVMIF7koqyNimHO+8wbFmgYxYFBjmS7BUk5nWz0nCowKaRM8C5IflBuiSg8wjTGx00IXB12Eb/SKOe13OYsFmA+bKZjHDOSxB3ngU8EDs7+jE5wATtQOWfJ5K6pz4hYA3/5qOxY7P4h7gTH5x7gFq9dbI0V0pf/+iDRBWqzFHg7vQ7p3tRgGbgXWo6hnNDNn/RUOwr6d2QRPwXYdYspy4mmJDllvw5IK9jAAQIiIQLa20ImI4Yl9LClt5n2UX6+Jhvl9ZSx/UKmhCcgdzW2Uyn60wg8KmIIZ+WMulcxeb/+Yb99rQcqqpRCCwi+DgaH6wpyW+HZLGeYBXrjq4N+YqhhPGoaKoIbBaPBdDWZPmSsmDPEKfvhZMNTDAwj14g6BOd63QWaH8yn3khkCU66TVuvTjdph5Z1ZazrDMFdmO5I
 PhFMgZup
 BahwNadx0v+1u2FTPUyUwUmqN5apWMpqLZ1vKxgUw2+gbHgc7qRFxGqoZyIJCVt4MTT+KIRRETOS2WQ+iChDIxDMCHi2iOoy/ebpzpvBuVJaxe2x3+WoENuM+qshkkF7eF1M3M1wGbH3S/d0VkaJjkCASxYXt57L1K9suVObv82Nh+xFO4pWGKTS2goNHK2ezycMwYu6MHHZDMrZagkM5GoM9HRfcfSCfQlAksdBQ/ypozJnJY3cfNHL3q8cS+hlWT58Q0NrxTd2pAfdPKmrXKvE3IOPiDE86LSCPxyhRL4eO5CxadVqFlT5Cu3uGQQoRtx+Ls65LY+GM19R0AGblu9aX0/Uid5LDjgdOwzBCyz6uQzwG4ggebPmt0Zq+AUtX5r/S63em7AsR8N4E+LzL7YzvsPvJVlCwIEAtajyf9fs9s/9v3cTB5KMSll3OCHc6zt5tgQZLk2ZM4VFRKnKU4L1ODNp/JvaynzSyJEQMxvCSKpX5TZdnKouquPMx+uK+D+obAhfDVPMkBXnYTDBSso+PclpoGFgGWlCG0Wp8FaNNz9EfQbl5DhpomPddvu7BtTKdIvojoYJGOCJPjZ3qdLGB+c0aT/Zrc/974f1mze7j54D7gniMpFx97OF/PMay9Mf4K6TBI2bCu8ZLh2p5a5zDjR/51Eus/ryX1fZgHIJNlJ+yxq/U0To/Xl/5XLI/fU3I0HJeqgZm2NBXZvbEwLc6adNT8gHnugm6F9hF/ROz4FNms7cUOalaKize9jSKM5O5x66sh6bxuWHikva+5ij+4TCdTaXweHaJ3AJ4q6mUkHLSJUgPlDa0mA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: unbatched BBM TLB flushes inside insert_pages() and
  filemap_map_pages()
- [Low] mm: sync_tlb_flush_for_bbm_range() uses non-leaf
  flush_tlb_range() on PTEs
--

commit befffc4cd540a18d4f0610425c9730f874a63a92
Author: Ryan Roberts <ryan.roberts@arm.com>

mm: synchronize pending TLB flushes before installing fault mappings

This commit adds sync_tlb_flush_for_bbm_range() and calls it before
installing PTE, PMD, and PUD fault mappings when a pending TLB flush is
active on architectures requiring break-before-make.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 7009d24f7e1b4..89b54b880f203 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h

[ ... ]

> @@ -845,6 +848,29 @@ static inline void sync_tlb_flush_for_bbm(struct mm_=
struct *mm)
>  #endif
>  }
> =20
> +/**
> + * sync_tlb_flush_for_bbm_range() - Synchronize a range for break-before=
-make
> + * @vma: VMA containing the range.
> + * @start: First virtual address in the range.
> + * @size: Size of the range in bytes.
> + *
> + * A non-present page-table entry can still have a cached translation if=
 the
> + * thread that cleared it dropped the page-table lock before flushing. On
> + * architectures requiring break-before-make, flush the range before set=
ting
> + * replacement ptes if the vma has a pending invalidation.
> + *
> + * Context: The caller must hold the page-table lock protecting the entr=
ies
> + * until the replacement is installed.
> + */
> +static inline void sync_tlb_flush_for_bbm_range(struct vm_area_struct *v=
ma,
> +						unsigned long start, unsigned long size)
> +{
> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
> +	if (unlikely(mm_tlb_flush_pending(vma->vm_mm)))
> +		flush_tlb_range(vma, start, start + size);
> +#endif
> +}

[Severity: Low]
Should sync_tlb_flush_for_bbm_range() use flush_tlb_page() when size is
PAGE_SIZE?

On arm64, flush_tlb_range() passes TLBI_TTL_UNKNOWN without
TLBF_NOWALKCACHE, broadcasting non-leaf invalidations (vae1is/rvae1is) that
evict L0/L1/L2 walk caches across all CPUs.  flush_tlb_page() instead emits
leaf-only vale1is with TTL=3D3 and TLBF_NOWALKCACHE, preserving walk caches.

As set_pte_range() notes, flush_tlb_page() already covers BBM for single-PTE
installs.  Dispatching size =3D=3D PAGE_SIZE to flush_tlb_page() (and using=
 a
leaf-only level-3 flush for multi-PTE installs where available) would avoid
unnecessary walk-cache eviction during concurrent PTE faults.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index aa60c45884a66..d45a7311c7cc8 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -2548,6 +2548,7 @@ static int insert_page_into_pte_locked(struct vm_ar=
ea_struct *vma, pte_t *pte,
>  		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
>  		folio_add_file_rmap_pte(folio, page, vma);
>  	}
> +	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
>  	set_pte_at(vma->vm_mm, addr, pte, pteval);
>  	return 0;
>  }

[ ... ]

> @@ -5935,10 +5939,10 @@ void set_pte_range(struct vm_fault *vmf, struct f=
olio *folio,
>  		folio_add_lru_vma(folio, vma);
>  	} else {
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
> +		sync_tlb_flush_for_bbm_range(vma, addr, nr * PAGE_SIZE);
>  	}
> -	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
> =20
> -	/* no need to invalidate: a not-present page won't be cached */
> +	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
>  	update_mmu_cache_range(vmf, vma, addr, vmf->pte, nr);
>  }

[Severity: Medium]
Can calling sync_tlb_flush_for_bbm_range() in insert_page_into_pte_locked()
and set_pte_range() amplify TLB shootdowns in batched callers?

insert_pages() holds the PTE lock across a batch of up to 8 pages and calls
insert_page_in_batch_locked() -> insert_page_into_pte_locked() per page.
With a pending flush on the VMA, each PTE triggers a separate synchronous
broadcast TLB flush under the PTL instead of one flush for the whole batch.

Similarly, filemap_map_pages() holds vmf->ptl across the entire fault-around
window (default 16 order-0 folios, up to PTRS_PER_PTE) and calls
set_pte_range() per folio via filemap_map_order0_folio() or per sub-range
via filemap_map_folio_range().

On arm64, each flush executes a broadcast TLBI, secondary-TLB notifier
invalidation, and dsb(ish) while holding the PTL.  Hoisting a single range
flush to insert_pages() and filemap_map_pages() after acquiring the PTL
would avoid multiplying shootdowns and PTL hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D4

