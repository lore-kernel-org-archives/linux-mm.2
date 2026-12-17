Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FA76606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oszgxs65
Received: by kanga.kvack.org (Postfix)
	id 451316B05B1; Thu, 17 Dec 2026 08:05:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 400466B05B2; Thu, 17 Dec 2026 08:05:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A11F6B05B3; Thu, 17 Dec 2026 08:05:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F33926B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:05:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7D8161401EA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:05:00 +0000 (UTC)
X-FDA: 85553495160.29.8B1A549
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 97DF6C000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:04:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oszgxs65;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797512698;
	b=quJ73DZkelRBB4+6JlkB4qO7GpbHLIW7uc7nQj72KfDXo9CH8vOXkrQDz06OGi/HHjOmdP
	9jedd4B4PYt9WZD2bcq3S7bI5ygpNaEz7bv5uysjifCnG28mTkYL55tvBpvguUtZ3KvUDY
	h8Gz2h4vrHJU2LATYRjAQWmRmXlzoWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797512698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XOtvLsxGsw82XOOLUXQ/99tsxmiZFPNbwX8FOVHMcI8=;
	b=V89Jeh2DPI1pbDbvz1Tsw6N2hS+6QLmUWzF6cOuiSbwNV1fHNpRawPV1Wg9x9Us/1Luhft
	TjvyKHWEj92B6VFqCZMH8TMc9BN2YV33jv8mOvlb5RDgev93Hgo1iXbumLnMXNsneVYmTp
	aXL9xOctxnRP+r8u+d49gyqId+RVod0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Oszgxs65;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7ADF043AAB;
	Thu, 17 Dec 2026 13:04:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4F31F01564;
	Thu, 17 Dec 2026 13:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512697;
	bh=XOtvLsxGsw82XOOLUXQ/99tsxmiZFPNbwX8FOVHMcI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Oszgxs6586rWq5ZAoFJNVChZEsAP9J0aWDGKD5mtbQ2NpdxYY0xLoNOcEh7z52Toi
	 D20YQZ3w8weJnbHxn/8euMh2OmLaawxI376BJQNUMqtUfwag9VcmX2e19yWRnchAj+
	 U5slF1rzAtg6xF5PeJadI0C0vV1alw3Z3Fl5Hnt/1ansKj0TRH2i3OUxRAzfaQXDKM
	 vG7cGuA/AjKx8z9Na+ZfI+5xLLjaDGmtkCWBduWIRkn0jhpqJgUTKIHPuqU0CYdOTa
	 jaSqhy7jTFZM1LM92VtsSn6JyBuwar6bEA+pMBhXZ9+kAQM3AmHD4IIUAHLQsgm1UA
	 xX8niT5exRKTg==
Message-ID: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 14:04:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator for
 host-shared memory
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 81yrqt51n7at15j7toxci1hbyymbpa5n
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 97DF6C000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797512698-285421
X-HE-Meta: U2FsdGVkX19SHK85EgnhXlnh/FP2B3HZZpwnxOsUD6QGeIXQ+26MjXMy+CnZIo6Bl+D50YJLo/0jIspCtTPRC5c2msMRZgzFzb4DYytlOHG/sgZUgDwXjOJ9WjG6pHEh1AidT4kfcXr/g4+COk+CmBjzNWS8oUQhL54zj35RtSsW2NWdlXgvs1s2oJCFMHoBb7xbBv9hb1sM1ERoA8EmrSGmDnBf181EH4RURhLByaYuu6JU1WS86hK62qchGLeqo5UATG2B+545U+PdscY0eRfkSw3PKWFaBsLflxKY2FwB43K1xMEln5MCg79IrQSpiYPHoNbnQvRMZKoCBGikRbkgZF1SvxDwoPS17Vdf+wng/lFgiIR9bS5tbk8/CIbi3tVGBwEDZ8O9lw2W8SsaSTlF4iNF7XKN1V/UelruOksT7i1qVW2ckOvorcpXorkELhfSlQ7LRXGaF2lg1noIt+raybMcy+RwdjVHYq4gOJ4kQI73MzSwP+D6bst969OCaK3CdJnSMuFO8ONnXEBk9dbMaAnM03ihQ7qsy7oKm1Iku3Ai/xd9Sbc8QKnYpSqA0sfeLflvb3NzIV/d5uxursWWpJHOyqZg5PBQQMVl10JL7xbTuJNXPXr8ptVPAVOPG2IYru7jyEIXuuX8nfkf/KMszSir3KJUOla3u6YIelio9eeWPNqeD2SdDdEwhcCyXoTeolNKKcCYOQCv10pIm4SPL14hTRG0/27De0FFZmO9sybZ23emcfPOHTg7rTVhyBj/oyg8/vaCJm+QtZFOcDu1T0BpMINuwOuDEhtkLjmm/iRyE0uuufHKtZyPX1Rf6ufmVt2ypYu2ty0eowGF+CdcCokIfa0hk5UQ55whGr9hMqaPxcwjehtUHpxrLTMQFjywlEfDjpXR6JSzPfgHhUclZG1xfaiJHUdwlL9UY6eow7bISyca2rMCvd8JwHLnHfeICh+Y0+2yzrh7cLs
 q1+CHtw1
 FJvJ5wqTb+sVvlNlnnitesVWu06nT5s51/j2hQ0TrM29qLR5NJOyJGw9N+Pwko/spAnH8RBgjBeNPbuqr5x3hkVxhFw0/2ktuinXkKbtKIb5M/J4FXrWd4SRC/APkb1ZYyH7iQCvnPbNXcpaZEL3LHSEseeZXlXUMyRqnoYd5xMisMMM47Yyuu5/DNm65z3JLEDRFSrwjBmfRrd1hY3KCTR2TU2gKrsuoFJ9YB7d8d2GowbzLWXgTX22gOL0sCU1QTqDv1A0D0VgcTWVgJQa7Mv7bGsZ0FdNJ46JdADyXqZIeUJQpKRdHYCXab+cVPxO3D+aCJUTUz4OXR6n6fmO1r4uVgOc1N4hWvqqmz6gymjJjmLW1XRAoDN1SlyGewLFUguQ4jN6hDfF3oNVdLWMGl0o5VVNhvY2OHwY9avfSQM4SIbpJKeEKhKCJLkjKrJ+/8iUZiisruasMNTjxn7JOtZrCNQBMDS89m0yBreCYtmgYNRzajmWcG6d3+K1r8LskP3sQzq1PIa+y8Efijmm4SkHO2KYw3wxv2v/0ZvxnR/QvBq3IObCOJIG//4aNWsjDp4/FEJVYFCOXeMMzGQPBHuaXrabgQ1NTHFrahhUTRmV3fp+lgLKxhc95MMyJrEidy5b/rKZIrF6etkSoSlHAX8I0ssVPjGUsmv/yPMml8CYNWatKcDT703tahbs7dlcInQrYOq1I1mthlX99UkEFD07xC/EWNyqq4PV+3u3MDeLU29N0piS8AzfEjtQbXbAMGrCea6j6A34fmWQVIUD0KTMvsgC9SeN2MGtujLCQyEx55yoRxmzXfRBt5F+keXF6RLIUD+fFhfwrXDXt2GiDt74YOQW6RdIGAhfGgS322ANOyns7k9FZkx4ftPSSrdvzH9fKH3PojNvsUIskE8H3v5nh6ne3Q2lcwMF2WcFLrn1REREYV1JBRCXlQgL4LbR1aMXbVRT0VphVwD0As/pJggfp6F6H
 uGhvBwJ1
 UjP42P1vElK6ysr7uPpblg7oEgVBfbYRzhqs+mH7LgqYzh5+nTpaAoexOVFn8MOsG6WJtkZtbo8R22i9ibHVWwjxM2dd+k26zW9yXMwyk6gvPzDaSNGDplleArK2/yx1FDqpKcTGzVCE+V15OYoP1/3qHUy62cCnVjfcyD1TdnDaUUnbWdw1wcmQqvcgQflkFiJK+NRgiarlRNxKSw5gQbetIvJYmxdlDJdbxdxg5s6U2+XQ09rYwVwDlaeXaFYUjLOYmw6MyTlYg56wDNmNnAYpBtUmhl5Sn8Jk1u//CRc2cu0XMndvb56viseTflJCsdfboSiL59S3tx96TgKp4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> 
> Confidential-computing guests need shared-memory allocations that respect
> the host's sharing granule because the host also maps and accesses these
> buffers. When the host uses larger pages than the guest, sharing a guest
> page can leave private memory within the same host page. For example,
> only 4K of a 64K host page may have been made shared.
> 
> If that buffer is exposed through guest_memfd or dma-buf and mmapped into
> host userspace, the mapping covers the whole host page. The kernel cannot
> guarantee that applications will restrict their accesses to the shared 4K
> region; they can also access the parts that remain private.
> 
> On Arm, Granule Protection Checks (GPC) reject such accesses to PFNs in
> Realm physical address space. Relying on that protection alone is unsafe:
> userspace can pass an address from the private part of the mapping back
> to the kernel. If the kernel accesses it through the linear map, the
> resulting GPC fault can crash the kernel.
> 
> A shared range must therefore start at a sharing-granule boundary and
> cover whole granules. The sharing granule defaults to the guest's
> PAGE_SIZE and can be overridden by the architecture to satisfy the host's
> alignment requirements. The arm64 CCA changes to discover the host's IPA
> state change alignment are not included in this series.
> 
> This series provides common allocation helpers that handle sharing,
> zeroing and release, so callers do not duplicate that handling.
> The aim is to keep set_memory_encrypted() and set_memory_decrypted() within
> these helpers wherever possible. Callers that manage preallocated or
> reserved memory use checked byte-oriented transition helpers instead.
> 
> alloc_cc_shared() and alloc_cc_shared_node() accept a byte count and
> return a zeroed linear-map address. They round the request to the
> sharing granule and a power-of-two number of pages, and share the entire
> allocation. Its physical base is aligned to its full size, which
> cc_shared_alloc_size() reports from compound-page metadata. Callers must
> use sleepable context; the allocator excludes high memory and movable
> pages. Allocations must remain whole and be released with
> free_cc_shared(), which restores private state before freeing them.
> Memory whose shared/private state is uncertain after a failed transition
> is deliberately leaked rather than returned to the allocator.
> 
> Callers that need zeroed shared memory can end up clearing it twice:
> first through __GFP_ZERO, and again after set_memory_decrypted(), because
> the transition can change its contents. The series makes zeroing part of
> set_memory_decrypted() so callers can rely on it returning zeroed memory.
> When memory encryption is active, alloc_cc_shared() drops __GFP_ZERO
> and relies on that guarantee. This avoids clearing during allocation
> and again after sharing, and lets callers drop their extra memset().
> Without memory encryption, the allocator still requests zeroed pages.
> 
> The architecture determines when that clear belongs. Some must clear
> private contents before sharing to prevent disclosure to the host. Where
> conversion can change the contents, clearing must follow a successful
> transition so the final shared mapping contains zeros.
> 
> CMA allocations keep their existing allocator because pages must be
> allocated from and returned to the appropriate CMA area. The DMA
> contiguous interfaces apply the sharing-granule alignment and transition
> requirements. Their page-count interface requires whole-granule counts
> and the same count when freeing.
> 
> Early SWIOTLB pools are created before the buddy allocator is available,
> so they continue to use memblock. Restricted DMA pools use existing
> reserved memory. These paths enforce sharing-granule alignment and use
> explicit transition helpers.
> 
> Hyper-V callers still use set_memory_encrypted() and set_memory_decrypted()
> directly. I have deferred their conversion because they are not on the
> arm64 CCA paths I am testing.
> 
> Notes:
> * Codex assisted with implementation, review and series organization.
> 
> Changes from v11:
> https://patch.msgid.link/20261202095446.2029567-1-aneesh.kumar@kernel.org
> * Use the common allocator for shared buddy allocations in DMA-direct,
>   atomic DMA pools, and late and dynamic SWIOTLB pools.
> * Use DMA attributes for shared CMA allocation and matching release helpers.
> * Convert Hyper-V VMBus chunks, TDX quote buffers, KVM clock and PTP
>   buffers, and SEV certificate buffers to the common shared allocator.
> * Preserve nonzeroing behavior for SEV guest request buffers, SME kexec
>   pages, the real-mode trampoline and KVM PAE roots by using
>   set_memory_decrypted_nozero().
> * Remove redundant clearing of SWIOTLB pools whose shared-memory
>   transitions already supply zeroed memory.
> 
> Changes from v10:
> https://patch.msgid.link/20261116091137.94252-1-aneesh.kumar@kernel.org
> * Replace page/size descriptors with byte-based alloc_cc_shared_node() and
>   alloc_cc_shared(), returning a linear-map address. Recover the full size
>   from compound metadata in cc_shared_alloc_size() and free_cc_shared().
> * Share and zero the entire allocation. Document physical alignment and
>   low-memory/nonmovable requirements, including without memory encryption.
> * Replace layout structures with cc_shared_round_size() for callers that
>   manage their own memory.
> * Require a sleepable allocation context regardless of memory encryption.
> * Split architecture zeroing changes and caller cleanups into separate
>   patches. Separate SWIOTLB alignment from transition-helper conversion.
> * Add a dedicated MAINTAINERS entry for CoCo memory sharing and
>   encryption, including the common interfaces and allocator.
> 
> Changes from v9:
> https://lore.kernel.org/all/20261104164555.3555725-1-aneesh.kumar@kernel.org
> * Leak allocations after failed sharing in the common allocator and SWIOTLB.
> * Move x86 zeroing from the AMD, TDX and Hyper-V vTOM callbacks to
>   set_memory_decrypted(), after a successful transition
> * Add set_memory_decrypted_nozero() for VGA mappings, which must change
>   memory attributes without clearing device memory.
> * Zero memory even when encryption is inactive in the generic, arm64 and
>   pSeries implementations of set_memory_decrypted().
> * Move pSeries zeroing after sharing. Document why pKVM and s390 must clear
>   private contents before sharing
> * Drop the GIC ITS VPE L1 preallocation patch from this series.
>   This issue predates the series and will be addressed separately.
> * Add mm/cc_shared.c and include/linux/cc_shared.h to the TSM MAINTAINERS
>   entry.
> 
> Changes from v8:
> https://lore.kernel.org/all/20260924100529.1398790-1-aneesh.kumar@kernel.org
> * Rebase onto the 7.4-rc1
> * Move TDX and AMD (including SEV-SNP) zeroing to their finish callbacks
>   so private-to-shared transitions clear the final shared mapping.
> * Clear __GFP_MOVABLE for shared allocations, which cannot be migrated.
> * Resolve NUMA_NO_NODE in the common ITS allocation helper to preserve
>   placement for all ITS callers.
> * Stop SWIOTLB allocation retries when the reduced pool would fall below
>   the shared granule size, avoiding an allocation retry loop.
> 
> Changes from v7:
> https://lore.kernel.org/all/20260921144847.501151-1-aneesh.kumar@kernel.org
> * Add the following new patches:
>   * "irqchip/gic-v3-its: Preallocate VPE L1 tables"
>   * "mm: Assert CoCo shared allocations may sleep"
>   * "mm: Zero memory during shared memory transitions"
> * Drop the arm64 RHI and shared granule size patches so that the series can
>   be rebased on top of upstream to enable Shashiko review.
> 
> Changes from v6:
> https://lore.kernel.org/all/20260904103452.1197239-1-aneesh.kumar@kernel.org
> * Add a common allocator and geometry/transition helpers for CoCo host-shared
>   memory.
> * Convert GIC ITS, dma-direct, atomic DMA pools, and the dma-buf
>   system_cc_shared heap to the common allocator.
> * Limit dma-buf scatterlist entries to the requested buffer size so allocation
>   padding is not exposed to importers.
> 
> Changes from v5:
> https://lore.kernel.org/all/20260706060432.1375570-1-aneesh.kumar@kernel.org
> * Rebased to latest kernel
> * Drop patch arm64: realm: Move Realm memory encryption ops to RSI code
> 
> Changes from v4:
> https://lore.kernel.org/all/20260427063108.909019-1-aneesh.kumar@kernel.org
> * Rename the helpers to use CoCo terminology
>   (mem_cc_shared_granule_size() / mem_cc_align_to_shared_granule() instead of
>   mem_decrypt_granule_size() / mem_decrypt_align()).
> * Use __DMA_ATTR_ALLOC_CC_SHARED to pass CoCo shared allocation requirements
>   down to CMA-based allocation helpers.
> * Add validation for restricted DMA pools to reject pools that are not aligned
>   to the shared granule size.
> * Add dma-buf system heap handling for cc-shared buffers.
> * Split the previous combined DMA/SWIOTLB/ITS change into smaller subsystem
>   patches covering ITS, DMA direct, SWIOTLB, restricted DMA pools, dma-buf
>   system heap, and arm64 Realm support.
> * Rework arm64 Realm support by moving Realm memory encryption ops into RSI
>   code and exposing the CCA shared granule size through arm64_mem_crypt_ops.
> 
> Changes from v3:
> https://lore.kernel.org/all/20260309102625.2315725-1-aneesh.kumar@kernel.org
> * Fix build error reported by kernel test robot <lkp@intel.com>
> 
> Changes from v2:
> https://lore.kernel.org/all/20251221160920.297689-1-aneesh.kumar@kernel.org
> * Rebase to latest kernel
> * Consider swiotlb always decrypted and don't align when allocating from swiotlb.
> 
> Changes from v1:
> * Rename the helper to mem_encrypt_align
> * Improve the commit message
> * Handle DMA allocations from contiguous memory
> * Handle DMA allocations from the pool
> * swiotlb is still considered unencrypted. Support for an encrypted swiotlb pool
>   is left as TODO and is independent of this series.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: "Christian König" <christian.koenig@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Joerg Roedel (AMD) <joro@8bytes.org>
> Cc: Marc Zyngier <maz@kernel.org>
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Steven Price <steven.price@arm.com>
> Cc: Sumit Semwal <sumit.semwal@linaro.org>
> Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: "T.J. Mercier" <tjmercier@google.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Heiko Carstens <hca@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Haiyang Zhang <haiyangz@microsoft.com>
> Cc: Wei Liu <wei.liu@kernel.org>
> Cc: Dexuan Cui <decui@microsoft.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Vasily Gorbik <gor@linux.ibm.com>
> Cc: x86@kernel.org
> Cc: dri-devel@lists.freedesktop.org
> Cc: iommu@lists.linux.dev
> Cc: linaro-mm-sig@lists.linaro.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-media@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: kvmarm@lists.linux.dev
> Cc: patches@lists.linux.dev
> 
> Aneesh Kumar K.V (Arm) (37):
>   MAINTAINERS: Add CoCo memory sharing and encryption entry
>   mm: Add an allocator for CoCo shared memory
>   x86/mm: Use the non-zeroing decryption helper for VGA mappings
>   s390/mm: Clear memory before making it shared
>   powerpc/pseries: Clear memory after making it shared
>   arm64: Zero memory during private-to-shared transitions
>   x86: Preserve nonzeroing behavior for SME mappings
>   x86/sev: Preserve nonzeroing behavior for guest request buffers
>   x86/mm: Clear memory after successful decryption transitions
>   mm: Document zeroing by set_memory_decrypted() and update the fallback
>   drivers: hv: Remove redundant clearing after decryption
>   dma-direct: Avoid redundant clearing of shared allocations
>   mm: Avoid zeroing CoCo shared allocations twice
>   drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node
>   virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
>   x86/kvmclock: Allocate clock memory with alloc_cc_shared
>   ptp: kvm: Allocate clock pairing buffer with alloc_cc_shared
>   virt: sev-guest: Allocate certificate buffer with alloc_cc_shared
>   irqchip/gic-v3-its: Resolve the default NUMA node explicitly
>   irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocator
>   dma-contiguous: Prepare allocation and free interfaces for shared memory
>   dma-contiguous: Enforce shared-granule alignment and page counts
>   dma-contiguous: Support allocations without a device
>   dma-contiguous: Allocate shared CMA memory based on DMA attributes
>   dma-pool: Use CoCo shared allocation helpers for atomic pools
>   dma-direct: Add __dma_direct_free_pages()
>   dma-contiguous: Identify shared CMA allocations before release
>   dma-direct: Use CoCo shared allocation and release
>   swiotlb: Use the shared allocator for dynamic pools
>   swiotlb: Use the shared allocator for the late default pool
>   swiotlb: Align early pools to the CoCo sharing granule
>   swiotlb: Use CoCo transition helpers for early pools
>   swiotlb: Avoid redundant clearing of shared pools
>   swiotlb: Reject misaligned restricted DMA pools for CoCo guests
>   dma-buf: system_heap: Limit scatterlist entries to the buffer size
>   dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allocator
>   swiotlb: Make rounded early pool capacity allocatable
> 
>  MAINTAINERS                                   |  13 +
>  arch/arm/mm/dma-mapping.c                     |   5 +-
>  arch/arm64/mm/mem_encrypt.c                   |   8 +-
>  arch/powerpc/platforms/pseries/svm.c          |  13 +-
>  arch/s390/mm/init.c                           |   7 +
>  arch/x86/coco/sev/core.c                      |   3 +-
>  arch/x86/hyperv/hv_init.c                     |   1 -
>  arch/x86/include/asm/set_memory.h             |   1 +
>  arch/x86/include/asm/vga.h                    |   4 +-
>  arch/x86/kernel/kvmclock.c                    |  32 +--
>  arch/x86/kernel/machine_kexec_64.c            |   2 +-
>  arch/x86/kvm/mmu/mmu.c                        |   2 +-
>  arch/x86/mm/pat/set_memory.c                  |  19 +-
>  arch/x86/realmode/init.c                      |   3 +-
>  drivers/dma-buf/heaps/system_heap.c           | 117 ++++-----
>  drivers/firmware/arm_rmm/rsi.c                |   9 +
>  drivers/hv/channel.c                          |  44 +---
>  drivers/hv/connection.c                       |   7 -
>  drivers/hv/hv.c                               |  10 +-
>  drivers/hv/hv_common.c                        |   2 -
>  drivers/iommu/dma-iommu.c                     |   6 +-
>  drivers/irqchip/irq-gic-v3-its.c              | 144 +++++-----
>  drivers/ptp/ptp_kvm_x86.c                     |  23 +-
>  drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c |  11 +
>  drivers/virt/coco/sev-guest/sev-guest.c       |  25 +-
>  drivers/virt/coco/tdx-guest/tdx-guest.c       |  29 +--
>  include/linux/cc_shared.h                     |  25 ++
>  include/linux/cma.h                           |   2 +
>  include/linux/dma-map-ops.h                   |  21 +-
>  include/linux/set_memory.h                    |   8 +-
>  kernel/dma/contiguous.c                       | 243 ++++++++++++++---
>  kernel/dma/direct.c                           | 149 +++++------
>  kernel/dma/ops_helpers.c                      |   6 +-
>  kernel/dma/pool.c                             |  85 +++---
>  kernel/dma/swiotlb.c                          | 232 +++++++++++------
>  kernel/kexec_file.c                           |   3 +-
>  mm/Makefile                                   |   1 +
>  mm/cc_shared.c                                | 245 ++++++++++++++++++

Looking at the diff ... this feels misplaced in core-mm.

As discussed off-list, it's just a coco-specific wrapper around the basic page
allocator interface.

Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
not doable, something new in virt/coco ?

Long story short: I don't think core-mm should be involved in this :)

-- 
Cheers,

David

