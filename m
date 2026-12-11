Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7240A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL6Ceblk
Received: by kanga.kvack.org (Postfix)
	id 2B6596B05B5; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28E9E6B05B6; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A4676B05B7; Thu, 10 Dec 2026 22:26:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CECC96B05B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 071B8C074F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:27 +0000 (UTC)
X-FDA: 85530264414.14.21A2D54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 51D01C000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:25 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZL6Ceblk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959585;
	b=fwD2aR02h3Pyi5FFeipC+sFsCerAmvOPgFzJQrZPzRuPnmL2/V5GsaCK4yD3/6sSUvu1pA
	lS3yuE+91NvuK8gcm4JyMudD+l/JtwFsyp6H8UDfPwRBEQ8FHvwhDvIaI2GScGUi82ONRf
	w3TBzoZi+t8Bc8jTVvbJayXq7GF48m4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959585;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eA54ftkvuie5EUNqReEytkG631CorsavOjjQUrrKWcM=;
	b=a5BHBkJjiwx/lc1mnEz3bDfVBUpgeKNXUJC3Zn04mFN+ve7kF1i69E94hHUVhwVWa8bkQ4
	B6gYDnp4DVruQApShgjRcZYvBM/HYm4MXlCF+rhF5b5Zt8FkNav23O+v/eFTgm1+l5+fGy
	o+u2k3EHpNVdNYAqItodl3sgQWenLpU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZL6Ceblk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B0E926134A;
	Fri, 11 Dec 2026 03:26:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28DF1F0093B;
	Fri, 11 Dec 2026 03:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959584;
	bh=eA54ftkvuie5EUNqReEytkG631CorsavOjjQUrrKWcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZL6Ceblkwf/rz2zisbA1dY+PirGBQI/+ef6YDY7P/yLBbDtpXlMm9oV+Gy3AbuRpp
	 v/7MSBHWi8681xRZ6GfXPXa82+ZUcmEup4BlnmdXL/pjkEgwgJh/5reZN0rnpw8K21
	 unn/NJ9VXvc9qDHm9oxTiZbPUS9O99vDiG7x9IIsMFKbK5ktDeMLdkk90VQlfgFnB4
	 HvOX/4SzOX/wxAVKXr504y4rhNUc9+TwFdvd+iy4y4imZ7B2lCN1Bznb8aTIkUyYze
	 TP3fW8XmA2PzoKuWecJDvaPscoVaZagSpL221/9nDDN7BsDV9hbt0i4t1Ijn7SN1eH
	 ZPSK1rENAXPuQ==
Message-ID: <sashiko-outbox-262488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/18] hugetlb_vmemmap: Use vmemmap_update_pte to
 update in-use PTEs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-5-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-5-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:23 +0000
X-Rspamd-Queue-Id: 51D01C000D
X-Stat-Signature: txgrsks7etqo1k9u1fbu4cunhd5sp7g4
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796959585-395601
X-HE-Meta: U2FsdGVkX19XDgLqiTKP9VEYic1ppeD2IbyslPHoTbcLjdwm2FX6ojruElhoJcq84khEe/voRQ8zdEQ+coRkBluW83WZX1H8XkpWsM2elCs4Phizb4uKBJ02JNAVE7u4L5UjZMmXO1Tx03z03FkI+NhrNFKrCL4vt5NFBNTGIpAPp/PFOxYNgpOdvOE6OOqz4LFL3KKsTFs+7KwfOO30f1V5QOWnKfAH+PtCLPp8i3le7sDqcjEjCEbb2oKOyz1f943ZIRSz3HuImsFHkemNNIDLA9rvZy64DStUDNuKm8u078eCGtF28OgZbNHcqi0WAWE/uk/ZF/v8RYOqZZYfuxX9fHiJXRRWbQYRWld84vcmvbWpsxlgvAbT67cqzqrlL+gEjsejM2UIuoCLPLdOT9fPTaGEQ/Bi+p2/SQR/pabD8gEc2Itlh4/8q/IOD9tK0i+1hOZT2FJ44yvy7ooGxrNxbXWUqYsm2IsmIoRhOoeVLNOlkS8xQ8jqachhNXOjEnVlQ/YKoCJqVpz97BeEbUinJzoReZArrT0vNmV+q+8jVxDf5Ih4MSxazL+0CLDh4zmOJ9ohWuHu08apcndmybtk7vEnHxbq8RDYMkcOM93iztPsV8imb4qds9oWXOdsbVTV2a7bcfL0FBih8aRMAhA/VJQTeP+NxAP9deGMgDXeDdWOGIsvZlcuhLgx5Fxw16IESd9PRJmsXlgvmNsd+UJDKchGP57r+NoLjJKCB8dOk7UVGTsHjGZP6bF8m4M8fhVIJQwUhzQzWsmf9ZKcCOFc9VMHh2qfN5ENQnluWzqAP164Ds11kRm8g0zV36SLWDPQShZi/UQjT9loPA7n9ZwTphSfC5V/0S4pAsoY0pJ2FT/hNKxBZZRBoE78IvlG/gHJbFekjVUpohKevbzHmiPMRh6MEorhvVMGNV7clXFNaH014Zoa0/AAsJMSbEStbUKO3v61q8+1wcCPxkL
 1UTC59Xl
 /tBjtOp86gY/GFLEdPmrI2dogghnspky2eMQBEYUMiRbqt+Vs+txx7gwCkYT8lHVAYZ7VJ6CQelEC/yrAQ1RJmFekOwbFGL4FR8Ob7hrvEKseLokgrLkqy7pgPBtHLZZnQFLgNIfQpBBaynBI8K2rd1Dc5IFqoFqd6WHCXYS6ST9+NCKTYC8+22+jUs5+0E5hCXoq1WnfJNxdWLlb5Sd0biWijMTEmi25vehbzvyPWHzPJ5S1JgGdUrV1Y3w42jQvmD44eVQ6VC3TyzJ6/HSE94WyENT7AQ3vsxdLo1FDA2RciOK+gnwyoSG5SMMJ6WErfOumkgU6io613EfaLDyW1QrKk8WGScwvGbeX8HILuMAlpD8aCsHUPNNILhOSkz+M9q/koETFprvloba+CuxF5GCcgTDzSunwAITHQeCng8H6Rp47ktP+a1OXqGrVS15VGvhVZVEF4z9g0cyggfKoRN8stf1+M1Uw0941N0mcUNG4PGtO/MwvU5XNu4S4MfgzF0s+yivlF8sZekwYQiAPouzsdJdRsf6tAueXrmYtsEO33UOoqQAbP2+xguYQeIUSUoIQOtdWgW9zrxIASnCxtuNYnjl1sbi+uvaPBolloEENOBcYBTaTUxMA9hqTYvDhb2EuFwhlNWvzJ5iW4qBhybwOIZ0Z0H5L2Xcgvik/ZrKCPC/2XiuCbFzWkudZ+K54Fkfe207SZ7OlQYQR/kLQqG5TynDtCTU4+iMFPNcpPWE0PdDIyV/VNm4x3/3+M+F3FqXKV9//4xzhsNJ4fpk2l4JoZ87BJ+DW18V0jW7z0JdAaSFCxYnvxCwq6fVnkzefKGQW/EJLpGjedpKrYswewMm3Fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: vmemmap_update_pte() lacks locking and execution-context
  docs
- [Low] mm: vmemmap_update_pte() returns int despite maintainer void API
  request
--

commit d08e4f5dde5462b74c3b883ae4c29590d25e7ca7
Author: James Houghton <jthoughton@google.com>

hugetlb_vmemmap: Use vmemmap_update_pte to update in-use PTEs

This commit introduces a generic vmemmap_update_pte() helper in
include/linux/pgtable.h and switches hugetlb vmemmap optimization and
restoration in mm/hugetlb_vmemmap.c from set_pte_at() to
vmemmap_update_pte(), handling potential errors from the PTE update.

> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index bc1353f03b080..d785dcd06a897 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -458,6 +458,33 @@ static inline void set_ptes(struct mm_struct *mm, un=
signed long addr,
>  #endif
>  #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
> =20
> +#ifndef vmemmap_update_pte
> +/*
> + * vmemmap_update_pte - Remap PTEs used by the vmemmap.
> + * @addr: Base address of the remapped PTE.
> + * @ptep: Page table pointer to be overwritten.
> + * @pte: Page table entry to write.
> + *
> + * This function is only to be used to update PTEs that map the vmemmap.=
 The
> + * only valid transitions supported by this function are: leaf-level
> + * (PAGE_SIZE), valid-to-valid. The pfn and prot bits may be changed.
> + *
> + * Implementations of this function must ensure that, while the update i=
s taking
> + * place, CPUs will not fault on the remapped virtual address. Architect=
ures on
> + * which set_pte_at() does not guarantee this must override this functio=
n.
> + * Callers flush the TLB after the update.
> + *
> + * Return: 0 on success, or a negative error code if the PTE could not be
> + * updated, in which case it must be left unchanged.
> + */

[Severity: Low]
Should this comment also document the locking, concurrency, and
execution-context contract for vmemmap_update_pte()?

Unlike set_ptes() directly above it, vmemmap_remap_range() calls
vmemmap_update_pte() from walk_kernel_page_table_range_lockless() under
vmemmap_remap_rwsem in read mode without holding init_mm.page_table_lock.

Documenting that the page table lock is not held, that concurrent calls
may update distinct vmemmap PTEs in the same PMD while callers serialize
each target *ptep, and whether implementations may sleep would clarify
the expectations for architecture overrides.

> +static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
> +				     pte_t pte)
> +{
> +	set_pte_at(&init_mm, addr, ptep, pte);
> +	return 0;
> +}
> +#endif

[Severity: Low]
As reported by Muchun Song on v3 [1], can vmemmap_update_pte() return
void instead of int?

Keeping an int return type adds error propagation and deferred
list_del() tracking to vmemmap_optimize_pte() and vmemmap_restore_pte().

In commit "arm64: Implement vmemmap_update_pte using the AF trick", the
arm64 override only fails on internal checks, gated configurations, or a
retry cap on try_cmpxchg_relaxed().  Returning void would simplify
mm/hugetlb_vmemmap.c unless arm64 maintainers need a fallible interface.

[1] https://lore.kernel.org/r/4508589C-2E30-4DAB-9465-73121835D0D8@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D4

