Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86FE6606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oAFSq8CE
Received: by kanga.kvack.org (Postfix)
	id 35A726B05B2; Mon, 21 Dec 2026 06:37:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 331B86B05B3; Mon, 21 Dec 2026 06:37:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26EC66B05B4; Mon, 21 Dec 2026 06:37:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0183E6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:37:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7217EC14E1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:37:45 +0000 (UTC)
X-FDA: 85567790490.29.28EA6DF
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8832840003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:37:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oAFSq8CE;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of alexandru.elisei@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=alexandru.elisei@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797853064;
	b=ltZiRuRdDDYtGoAmV7lQ6fOic5zIsLW0x50AVjZ+GRDF0bmFcyxWuQNeik/oEpPEQSZ7nn
	W9a0sWpx+iX10QTOSJjubKyj/GqUrT8ZH6XPYmIDEMpFC4T4plK2hOfJfrZQfCmnSnidBM
	btq6My0LjlQ6/HToMhdEAn46Sm6zb34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797853064;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r3+6KJvUFJcTdnSPU8R7e+TnDDvOWFHWu+cM8zcHM6s=;
	b=Xr87Ho+TOQ9mYZdAhRAqlpl7o5gdfQ/hIIA/v+rAp7HkMsvB+N/VxGPbcfyMj0Zoe9Gn/V
	dcNp3pNm6Z97meI2oEpErQuunyvpzJ01t2x/OdXGwUqYZBZV73dr7yVRvsEat44H1yE/Ev
	ZVYtJkPGTyEeWvwuHplSCukcX9HMb/A=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oAFSq8CE;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf27.hostedemail.com: domain of alexandru.elisei@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=alexandru.elisei@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED1271576;
	Mon, 21 Dec 2026 03:37:39 -0800 (PST)
Received: from raptor (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8946A3F85F;
	Mon, 21 Dec 2026 03:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797853062; bh=MHYdLsI1c1VzxFYTAK+5HZ0DNavkGH3RgveeSWVclhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oAFSq8CEDQg86u4ymP5KMvHzdbHM/LvRWTfjeKDp9mqHIxgihgb+b2y3uvEqlADSp
	 Ip85zIRwrhOz5CwA9J041yMa25IwH+NyKtfqL2R+4ZWS8anQCzsx/cMLhodulvmwY1
	 Q3vZa90ODJF0e/++hfl6LvZIV3swBkB8wgp37aDk=
Date: Mon, 21 Dec 2026 11:37:37 +0000
From: Alexandru Elisei <alexandru.elisei@arm.com>
To: pavee.zheng@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
Message-ID: <aykPgdxMDR4lCsHL@raptor>
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
X-Rspamd-Queue-Id: 8832840003
X-Stat-Signature: ijbrgp6y9iki9hic3gjy1r37kr1ggk51
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797853063-24533
X-HE-Meta: U2FsdGVkX18aC+nxHaF22nGoNRpH7s/U7eg0bUi0mP2kEszy36oSxRafhVqIWDNyry/0m4zzoBsi4aaugjfAeENbmFN1Z0t8POg+C3eq1nmC4PQ+6gQaBPzgqHNWyBmtoUWu1j153YRJGwkqZtxAayT1BOuUpuJjkUlT3gUVCtkhTaFfO9a4s5POudgLZSZkEE5OcB8PzbXA4j4gfEPJZ6Yad5/SsArgpQ7gehYiuWq/fzP4u48oyR5PJm09mryZKrpDo7kEOjAQ2fgcW0M+ing9G0w0dDwlBeKStlkYfh3fOWm4sGzndtluyF51SIk3aBgFu+uMl61Vk+TygZ7tjx5xqYxlInxsgVhs/X+1GbQySXLf88rYIcQTJG7YDQeysgpNBUHW8wBQQwG3xmDIyiXz4bHGeT14X+93lTuCT+JTJ72PzHdvYYSFh1DcMopoihLKPCH3GCWNLIFmG60AJjmVrnKCPtSxHsUfmO0e9gbeLgZtphWr6FvWpfGyNlac/eNeqVpUzbmjQ/gmfM9YVlT4YwTBsjc22MVajzS7g42VJN0Rc8snMhJmn9Q52TXKMX3v7n0rgnfipw1d5o2x9AgA4l1eBM+IPq6YyFV1C+kFc32fRgMYhqTU0FOw9SQ170utz8bxQe9M7xApEPH/DnhST1RnwihBTETUORWAtIeggaUopsKXMdQWnZwcK3pTSp0yWQ6GagvqAh9RXTFpWHxnGimvTouLfj9Gb2Mkqo8TkvnVNvs3byDdUmBG2ElqlnZbSaMWUPZ06uTJMoP4wQIzwj1e5h8B/HLnxCNWp8htWqOeVR6fQbb8iF7Gbv8fEGbOzeG//7/WW1pHGC/WJRhae3+JTI+1rOkIeqq/qBV2oSe+FdU7lOXX3AGtkBTZ+u/GQq0rbTmaxxVlh8x2v3JSvPspZRJOqYaA0k1sNlFwh8F79h31DKDI4VrMWV8FFwjZbuUopeX2vngAb6N
 tW6Y+VSY
 ejZrECuj6oXDipt0PJCUENf/lH3IFwWdH72xlM5zVadcyYBEHS+UTdH/gCIA8hUCueGy0i9e98p81o96rWema+wlhsEVf2NpVWrIbNfQlHWeoTv5nOmYbYy0lwEoaTNcBmwiQ5WrhLMufRQSLLmqY+M1uM8hcZGmYTAOB6mDmqz1BW2+TCxaPrceCt4jXvUjndlXqXwSlxRckmYE4Ai5XXbWF0WXQI3sZiZN0TLyCmx3QwH0jIPlAonqUDgbPwLI8QBUkhsqqinFuDj4xH/swsM3+QRiYfYnsyXlCoaD5RJbiJKBcQLOgG+iN7ONr+IW+E4pT9e3KLZYJhBJBsxCgqVx74VKAeHnZopuio6em/WmJuzAIHJLuNYWnhJIdXmjR/vgBv/jTVnalbR7/sTrO9b2PId7qle3XnTdjRLOr/gSwBEO6GvpqqJYyGmFhYIRIKFcoj4vFtnQMS+KhppWTCgWmlJNc+Zd7DkVgBVekl3y8VrO9a3vCHzdJGBYw5VwNc65W6woVNlbBKwEEGcQS36QLiX9JKQsseKOIbcCWOIxFfJNUbTez6svgR7O598dOQAoiZeRapbulDRhOVrsDLd8AUCmzGE91IzBvnUNht8BJ3Qde5q1/pZ3XyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> When __migrate_device_pages() sees a destination entry with
> MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
> MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
> jump to the next label.
> 
> Execution therefore falls through to folio_migrate_mapping() and
> folio_migrate_flags() with an order-0 source folio and a compound
> destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
> mem_cgroup_migrate() triggers
> VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).

That looks to be the case to me.

> Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
> compound destination without accounting MTHP_STAT_NR_ANON and
> mem_cgroup_migrate() moves the single-page charge onto the compound
> destination while clearing the source folio's memcg_data. Because
> MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
> the destination folio (uncharging a full compound folio and decrementing
> MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
> cleared.
> 
> This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
> caches order = folio_order(sfolio) before calling migrate_vma_setup().
> If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
> PMD after do_huge_pmd_device_private() drops the PMD lock,
> migrate_vma_setup() splits the source folio and populates an order-0
> src entry without MIGRATE_PFN_COMPOUND, while
> nouveau_dmem_migrate_to_ram() still allocates a compound destination
> folio and sets MIGRATE_PFN_COMPOUND on dst[0].
> 
> Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
> is skipped (with nr already 1) and __migrate_device_finalize() cleanly
> unlocks and puts the untouched destination folio while restoring the
> source folio.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
> This analysis and patch draft were prepared with the assistance of an AI
> coding assistant.
> 
> Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
> CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
> CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
> via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
> with scripts/checkpatch.pl --strict. A full kernel build and
> runtime/GPU/HMM testing were not performed.
> ---
>  mm/migrate_device.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index b4660eeb975a..8b6396b666ec 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  				(dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
>  				!(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
>  				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
> +				goto next;

This is definitely a logic error, because a source pfn without
MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
migrated, yet the code migrates the mapping and the folio flags to the
destination.

I think we should skip nr = folio_nr_pages(newfolio) instead though, and
mark all the source pfns up to i+nr as not migrated. Can't put my finger on
exactly what will blow up, but it feels wrong to migrate __to__ the tail
pages of a compound page, but skip the head page.

Any thoughts here?

Thanks,
Alex

