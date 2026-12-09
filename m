Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEE7B606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MiofebLS
Received: by kanga.kvack.org (Postfix)
	id 6C01C6B05B0; Tue,  8 Dec 2026 23:23:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6707F6B05B2; Tue,  8 Dec 2026 23:23:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5865D6B05B5; Tue,  8 Dec 2026 23:23:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1F5FB6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:23:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E9EE7802F1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:23:14 +0000 (UTC)
X-FDA: 85523149908.29.63C7835
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1E18DA000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:23:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=MiofebLS;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796790193;
	b=DExSdza7bAiFYEOICDO/RmV8LBtl4TrTpFJHXdupKHsTl9VeFs7k2dCKHTuUnTxO68N1LS
	YFQYt69Bw1GHXOvJ0teI/KdbBTpU9+hOzrdk/NZUwhRw+jxY5v64+YzvhilS1aEekjZ3/Y
	cebtfXA++VEKZwvkA5tkQqABVLjz/FM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796790193;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QZydL7IvoZqaMjwBAdRWGaEJCWGvC3tlr+coM5aXOpg=;
	b=kTjPTekpnx6J9xnDH1LSAUB2kQleAF05XuYDfEqZSFEySk+MWquJaL7/vQNrDUf1EAsZKt
	DHHR/QyMb5LSGA3YiSvoQieiaO2PwKmCiDeSkpGQP7f/yZe0OACGNLb1m9s8CVhHtj/N/8
	BY4qurK1x+TpGD2hJPivsdpGx2Xm898=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=MiofebLS;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4446F40161;
	Wed,  9 Dec 2026 04:23:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40D01F00936;
	Wed,  9 Dec 2026 04:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796790192;
	bh=QZydL7IvoZqaMjwBAdRWGaEJCWGvC3tlr+coM5aXOpg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MiofebLS0pfPz5AY/9SynjioUn4ZzUO0KC0He4WRc158R0YTUkmNrAAblS5CyOy8e
	 4ZyanwAnv5LbNfj6KRPWzCL9y3ZVvnDfdLt0DTnLDNDRQQSSRDfnc/dnsIRg6OFUdL
	 wpwTFnn6ibfckBzJxHaJXKZQ4FEyAyxS4TbkEhdg=
Date: Tue, 8 Dec 2026 20:23:11 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: muchun.song@linux.dev, linux-mm@kvack.org, osalvador@suse.de,
 david@kernel.org
Subject: Re: [PATCH] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA
 splits and mremap
Message-Id: <20261208202311.110c9bcaa7a8de7159e7a2c7@linux-foundation.org>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1E18DA000E
X-Rspam-User:
X-Stat-Signature: 7um7eyht9ma19g8bzkof11roswu9aokf
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796790192-767004
X-HE-Meta: U2FsdGVkX18EEYtu8UHmjk37XK8THbadnCyGVifBVONMe2laxJDXGvGDFWIqS6UKfhb8gYF29Rb3JbzMIRAgDkc/7BuJUC4zN4OFHmzxcdRt5GH39QE+GXm03oDKbLFh+Xh+LIaI8XbKURNuNKj0yb95u7lngV3vkr69mTBPhvnRb1lqLJYHW3AY0MW5y91z5jJCzHYG3UU+6x6mTXS6PtaIrDH21KoE9sO+xW3pPjUKd668FYTAgpFNWOkn3shwDuuUiRkuqp5k15ySPHAahz26aMUzQe6OyPsNaDOiAgoY9wWnOfVEeWIeoDxpvAlOmvkO8GOjEefFxdzSCChDHjCtP+1dd6G2r7u2wULiBBs6YGK1BbLKIAGRc3hYFsphMYSLoeZbKOdiqfy8rU2Q61fPLmyLQkfRhvtZvVU3jMogGX59JMD5TGt+08aXtflTmTzZTl3E+dhG5E3iia5uEo0sm1za787JTxp8h6eKdzGSHCX8LTAUa+IbUjORxDjkIDJ8KGBYxsaRx7Ylzg28Eak4bIfE47Jxi3q/aCk2x1Q2NoiKZsbpSP9O7L1I2gkLdKLCbsIa03XvQ3kcQtiyAwvNVOjjwGCn4bgLtT9tZTE4HQjJoc52y544uvaZNY6IStQi/FtEmBNeFlOoKXJv6DINZW4oX6JF0I7w5ey2tFlH2zdgxmVCkjEN2HL4NAe5ScOlevUl0bTBui+4B8H5ALPvU259+IlAl5O0Kud+4K2eQ3wTUfIl+4JHPIwfEJJb0qXMQFHsauNhGSyVCIIfzccdPnCQV9a+CwEah02vP7ST/ZDVymjDNSIBA2qE8ECgdLY6ZgIOZoTGiaveoJDqAysJa+156dUJps3i/owb5J4R31cWx53QzdfxqcGXb9SEGh2jZIr58WgSn823ac02vFI3Lo1A50RkLUM1G/Hab4vphFaC4JYRgsCu+xH1sxVTeE2rmwp+LgrHI72NaXK
 uGUhZQsG
 ev2dCEkmDxw2k6/g8LPzgduIS6Vovjo1oEO1xbAPimb0MBEiDblx8PZyFsgXurnow2aeMKIDhb/BjIxA4ymUYmZLLIx8PJLR74Cf0zQoxzsYGNdPigwzMXybAZr/RL/svWK1eDT+BGUZnOuCeS7kg3NDN+YqdYqp8X0wFBiZnggitUN3Zsb+VYQu9u1dxflqelmdf3ZGh9YaFVsLgT9mFTpJXs5D7YMp4cFr+AdLORqzz6LC3/YVXCehRdv6JypqGEpCi7b14+enUr61f+QQvMZoetXNWT+lw792jPIwV2/s/+HmkT4xq1hK5WBnqw4gCKp6P8DEls/ai2kYJBiP/BDZLjrbOfBp3cxI/RJooYDTexVRIjR4ISg4whooZs6D9+Ccb86oqjo6c44BmeIvLVbt3IyRFVXu5vNcvx4uhpymiV3B8/yJQiVtmqMJrHst2ptwrr+1cUt9ywniPDmxbW7NiL6TLblT6CosTVvJy5S/wPhSsPenVFg2lC18ilLxs/SyaeYknBScYNP/YeqeOSuCyp5IWWhY3cM2ZjzqKVb7kfaut8z1HuzoKtQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 08:43:00 +0800 Jianyue Wu <wujianyue000@gmail.com> wrote:

> Based on akpm/mm-unstable 6e0881316159.
> 
> When the reservation owner cannot allocate a CoW folio, it unmaps that
> folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED on those VMAs
> so later faults return SIGBUS instead of silently replacing their data.
> 
> A VMA split copies vm_private_data before it takes the file rmap lock.
> If the owner unmaps a folio in that interval, it marks only the source
> VMA. The new VMA can cover the unmapped address without the flag.
> 
> The same problem occurs when mremap() copies a VMA. The owner can unmap
> the source after the VMA copy but before the page-table move. The move
> then skips the empty source PTE and leaves the destination without the
> flag. A later fault can silently return a zeroed folio.
> 
> Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
> move_hugetlb_page_tables(). Both helpers hold the file rmap write lock,
> which also protects unmap_ref_private(). Copy the flag before completing
> the split or moving the PTEs. If the owner unmaps the folio later, it can
> find the destination mapping.

When fixing a bug please always include a description of the worst-case
userspace-visible impact of that bug.  Here I'll add

: Both races can cause silent data loss.  If a reservation owner fails to
: allocate a HugeTLB CoW folio, it unmaps that folio from other private
: VMAs.  A concurrent VMA split or mremap() can leave the affected
: address in a VMA without HPAGE_RESV_UNMAPPED.  A later fault can then
: supply a zeroed folio instead of failing with SIGBUS.

I A/B reproduced both races at runtime:

: With a widened race, both VMA split and mremap reproduced the bug on A:
: after the owner's failed CoW allocation, the copied VMA lost
: HPAGE_RESV_UNMAPPED and a later fault returned zeroes.  With the
: patch on B, the same interleavings retained the flag and the fault
: delivered SIGBUS.  Successful-CoW controls preserved the original data
: on both kernels.

> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
>
> ...
>
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -4982,6 +4982,14 @@ void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
>  	vma_assert_write_locked(new);
>  	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
>  
> +	/*
> +	 * The reservation owner can unmap folios after vm_area_dup().
> +	 * Copy the source VMA's flag while holding the file rmap lock.
> +	 */
> +	if (!(vma->vm_flags & VM_MAYSHARE) &&
> +	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> +		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);

This will make Lorenzo sad and we don't want that.  vma_test(vma,
VMA_MAYSHARE_BIT), please.

> @@ -5364,6 +5372,10 @@ unsigned long move_hugetlb_page_tables(struct vm_area_struct *vma,
>  	/* Prevent race with file truncation */
>  	hugetlb_vma_lock_write(vma);
>  	i_mmap_lock_write(mapping);
> +	/* Copy the source VMA's flag even if its PTEs are empty. */
> +	if (!(vma->vm_flags & VM_MAYSHARE) &&
> +	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> +		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);

Ditto.


I queued this patch and the below -fix for testing and maintainer
review.


--- a/mm/hugetlb.c~mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix
+++ a/mm/hugetlb.c
@@ -4982,7 +4982,7 @@ void hugetlb_split(struct vm_area_struct
 	 * The reservation owner can unmap folios after vm_area_dup().
 	 * Copy the source VMA's flag while holding the file rmap lock.
 	 */
-	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
 
@@ -5369,7 +5369,7 @@ unsigned long move_hugetlb_page_tables(s
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
 	/* Copy the source VMA's flag even if its PTEs are empty. */
-	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
_


