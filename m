Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 844ED606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7ZIjDOR
Received: by kanga.kvack.org (Postfix)
	id 6DBFE6B05B5; Thu, 17 Dec 2026 00:47:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68D246B05B6; Thu, 17 Dec 2026 00:47:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57C786B05B7; Thu, 17 Dec 2026 00:47:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2F6236B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:49 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B5169A01E7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
X-FDA: 85552393416.20.B4DF1D8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id E9E3920015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L7ZIjDOR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486467;
	b=ydIqBdHEEI0irP8sm6IKWUmApCv1SStqu68xDDZSkPMQE6ptHaS6m5dbSSiZH29hgO5VYF
	ST44S7l5M8LhX2v0qRHMx9LftnXYiWbuGDiywhka0UIqd47LuYL5souSeCRD1XsZDhfP1b
	NbPm/Fik9Uv3MEDnSVd78oMI6V01M3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486467;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U/+7LSOUlZ8u9i72wfMwbdUhzUmlnrscf0UcLhrQEyA=;
	b=y9s3cntJVPZTrrHRF/f6cE47cjJHbFiCxkbfFyytlyLQDQTkcltCND2I1H5XuEglvRDlLb
	c1O/jneqc4RLJZTPbhEediQs+z+rYeBHgdOCS4BpUNgeK2Uv41VIdaAdxAZ272d74eDHDY
	oGez5TnvyBna9THCSVjqdaClPMM46Mo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L7ZIjDOR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4434361FFE;
	Thu, 17 Dec 2026 05:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB021F01568;
	Thu, 17 Dec 2026 05:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486466;
	bh=U/+7LSOUlZ8u9i72wfMwbdUhzUmlnrscf0UcLhrQEyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7ZIjDORocl2V6P0G+DGMUAx9Qei/cdahhJ6XPSkWykcjxi66bSMcnr6Fn4p6M9Q5
	 NH6zAHP2G2zEuzwCZ+i6TzZqRfaA+1Kop0DV+spUylYlJDZ3kOo6qxONjvahBRdmlM
	 FIPRJItBFBWSuWIBCv7TBTTFp+mK7Jn6InQbTLXO3xHOouAj4jryJk8cpqGWyS8DKz
	 6yXAtu4mzragHMFl+SJf58J2lgTJWSri/HMnjlJe5Xt+5qGHQqk4UBORqMCW0Rgt6c
	 Gty34AgU94G+Vyn0IhbDpsummZ0Bsncvz7yvPb3VwbUDwSLdnf4sdBuQPdGnEO3R2T
	 4CnDMIvR5G+dw==
Message-ID: <sashiko-outbox-274528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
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
In-Reply-To: <20261216053807.127524-3-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:44 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E9E3920015
X-Stat-Signature: b9smux7rbqyeicmh6xuuno3tsoxgwndi
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486466-719565
X-HE-Meta: U2FsdGVkX1/fPX0SS/eLCmQvb5rY8CgAn1U7iVlYuCl1o9ILtqkypq34A8j1f5rbWilfjORTXirv2Uzd8SQbH87ffcQ5h4XUvxsS/kZY2FOkD0dbLFKb7UUd+Xp3D8k8wonjXlL5PBiEyoYrle1CebUrweeGp6DyDWPFAptV/HCG5Vr02iR9nZNrWf85CHB3bwO79B7RFrZDizs/p0G23QzkZat5noyMHXlHouLdI/Qsx1VkS4xg35iK2lUd9m4EmxGq+Spg1qccjLmzrfMy0cpa4zA5SQOd+IyfaZlPBevDLNlH2vh7/wrmarfvhSOVV94GeJpT+27bVYuzkT+uQdwTzSDcKsZHMMlRgeRU7pXAd2ojsAkiVXV+FX0T07da7FqNIqD5IAoDx9TRoalUbC0Z8khcd8imLa8YM2I5p22X0wS/U4zT3DQjGtsif+v5eLNATt43PHXPW+UyU/l+N+CKxPekkSwzMst0SGWzj5Y0mHthxRgNMmerB501vu2sRbbg2XL8pc+hw9k0ZE1DyrTJ4moViZIUAp55d2xk0aNlu/EUEqMGTrYS9bfqMysCNOw54Lc5gxvlEIyQplZHEI+tTo8nPLw6OGYs5+DVjyIys9xne+8x9KTkLHNxU9UWownaJnwlivZzjd2tiXh1GQX4sr//6X2nxY077+Y/Vmf8jf1r4EuQ06lcwhWOoaPBv5P/KyoL1VIruhdcaHJjfpzbUv95qA3iNygF+z87M1/vSZ0dMcllkCiikEiKzyVEpPva1gJzn8ZVGdYq4uW9L6EqxK4gUcxqe+E0fUcQ078HlwItXRRMgQ+oqy3tbxs23Y9cAW7onVUDmiTZycbk+glMRQj3Gu0D73+fa4KFrpRZj2Lq3Mwo9eAKp9w0rx36QKTDpGtk3xbdtSLOVJH1fwAxgDi5U3oc+LSRDPm2IzEKWQA+iOYe2YsoA+kaN3/UamJ47Ji2AyKRyUR3jLP
 9EGdwcgi
 p2IwBKxWqHChXW3C718AfuGyCYoHqvcoK78CzWcQWwRiIwER8q3j0XeA265rD15LaAxx/rd8ahQpZtDm2tHXLUKrrcIwOTv0xUlrTssJHCGvzRDLw4BkrzbyP0RzbtjVwQSW1I2oglCWERYkL8lYbQRNbJnZqctvNzEywS9UC6RwcDl6F+soVyzbelCJEhyIfUtp5Tcu+WowF6WzmrrGlwUWajNxvQ0VUsEiczUGEwdhWFMsb2zATFUgDtTLEEldgmBc2XtaEBu81WOkwpa7IOYGDpFJKekXfRmJeqT4gOtFh0rfipnKN5bFaIPE87mc/E6txfpWi/SwCxFn+7UqJAW0R75EVfNynelAfmixUPKEfpfO0WXV33dGT3R48umam/P+E660/VB9RqsBLuBbmAzVhBnafJsRzD8xRAQrfQegUX3MZ+XsNMd/Qq4RqLakC2V9p5RWFGhcUlMfu6ZLMNaGPf6HsMUlpVLmJjkMB71mAmkbK/WHTkYHZxvAyyPYTgxqm4qvB7yCiV8uglQGnlVubJo4IkTQGRtuk0Cifc5bqsscEYC77WQsVKEONs1YBhp7POw9qU311u/bl5qB/ylbAz2CYWoNWlUIKp2YEE11aEvC6JDlT54DZ7FAJAxWNhetNqmnmsTrTQr6wwzMqxY7J5GmoM7eY9C+yP4UdgIPUnCPhtUamm3drQHwIDUHay5pudYUVsIyqSBaWcYsG9MdK3ZriIBoj9Z/J0cj7n1ebFBg6gcDBH7INOkVencPwyf3N5T+PgGWlL0SmCoF5ttV3Z17gYsaROGDNnSQ3ljVy7QE0oh8NpalOiXC3+2Ke13KWUNW8c/TcFQN4QjERzk0Mgpeepg7BjOSs7BqexjQAEmI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: KASAN-tagged addr in cc_make_shared() leaks memory on
  arm64 CCA
- [Medium] mm: alloc_cc_shared_node() ignores caller GFP_NOFS/NOIO in
  cc_make_shared()
- [Low] mm: commit message contradicts unconditional zeroing in
  alloc_cc_shared_node()
- [Low] mm: alloc_cc_shared() lacks _noprof and alloc_hooks() profiling
  wrappers
- [Low] mm: cc_make_shared() and cc_make_private() lack might_sleep()
  and docs
--

commit fa162e3ec344b9f2fec27da0a7b7cd1ef50df107
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

mm: Add an allocator for CoCo shared memory

This commit adds alloc_cc_shared(), alloc_cc_shared_node(),
free_cc_shared(), and supporting granule and transition helpers in
mm/cc_shared.c for allocating physically contiguous CoCo shared memory.

> support. Preserve task NUMA policy for NUMA_NO_NODE. Defer requested
> zeroing until after the transition, which may modify memory contents.

[Severity: Low]
Does this description match the implementation?  alloc_cc_shared_node()
strips __GFP_ZERO and unconditionally zeroes the allocation with memset(),
matching its kernel-doc ("The entire allocation is shared and zeroed.")
even when __GFP_ZERO was not passed.

> diff --git a/mm/cc_shared.c b/mm/cc_shared.c
> new file mode 100644
> index 0000000000000..e60e2269adb61
> --- /dev/null
> +++ b/mm/cc_shared.c

[ ... ]

> +int cc_make_shared(void *addr, size_t size)
> +{
> +	int ret =3D cc_validate_transition(addr, size);
> +
> +	if (ret)
> +		return ret;
> +
> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
> +}

[Severity: Medium]
Does passing a KASAN-tagged addr to set_memory_decrypted() and
set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?

Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
cc_validate_transition() succeeds because virt_addr_valid() and
virt_to_page() strip the tag, but __set_memory_enc_dec() checks
__is_lm_address(addr) without stripping it and returns -EINVAL.
alloc_cc_shared_node() and free_cc_shared() then permanently leak the
compound allocation.

Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
are also not preserved across a destructive private-to-shared transition,
risking tag check faults on subsequent accesses.  Passing
(unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
would avoid both issues.

> +
> +int cc_make_private(void *addr, size_t size)
> +{
> +	int ret =3D cc_validate_transition(addr, size);
> +
> +	if (ret)
> +		return ret;
> +
> +	return set_memory_encrypted((unsigned long)addr, size >> PAGE_SHIFT);
> +}

[Severity: Low]
As reported by Catalin Marinas on RFC v7 [1], should cc_make_shared() and
cc_make_private() call might_sleep() and document their sleepable context
requirement?

Both call set_memory_decrypted() or set_memory_encrypted(), which take
mutexes and allocate page tables on CoCo platforms (such as
vmap_purge_lock on x86 and pgtable_split_lock on arm64).  Unlike
alloc_cc_shared_node() and free_cc_shared(), neither helper has a
might_sleep() check, so atomic-context misuse would go undetected under
CONFIG_DEBUG_ATOMIC_SLEEP on non-CoCo hosts.

[ ... ]

> +	if (nid =3D=3D NUMA_NO_NODE)
> +		page =3D alloc_pages(gfp, order);
> +	else
> +		page =3D alloc_pages_node(nid, gfp, order);

[Severity: Low]
Should alloc_cc_shared_node() and alloc_cc_shared() use _noprof variants
wrapped with alloc_hooks() in include/linux/cc_shared.h?

Calling alloc_pages() and alloc_pages_node() directly attributes all CoCo
shared allocations in /proc/allocinfo to mm/cc_shared.c rather than the
calling driver or subsystem when CONFIG_MEM_ALLOC_PROFILING is enabled.

[ ... ]

> +	if (encrypted && cc_make_shared(addr, size)) {

[Severity: Medium]
Can cc_make_shared() perform GFP_KERNEL reclaim even when the caller
passed GFP_NOIO, GFP_NOFS, or a non-reclaiming gfp mask?

set_memory_decrypted() can split large direct-map mappings with hardcoded
GFP_PGTABLE_KERNEL (for example in x86 split_large_page() and arm64
split_kernel_leaf_mapping_locked()).  Callers such as DMA pool allocations
with GFP_NOIO or DRM TTM with GFP_NOFS can then recurse into block-I/O or
filesystem reclaim while holding locks.  Wrapping cc_make_shared() with
memalloc_apply_gfp_scope(gfp) and memalloc_restore_scope(), as in
__pcpu_map_pages(), would preserve the caller's reclaim constraints.

[1] https://lore.kernel.org/r/arOlmBBWdZTi8Xre@arm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D2

