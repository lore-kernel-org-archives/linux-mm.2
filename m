Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42E38606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VnShkYzd
Received: by kanga.kvack.org (Postfix)
	id 4F37C6B0622; Wed,  2 Dec 2026 02:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A4276B0624; Wed,  2 Dec 2026 02:45:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E0916B0628; Wed,  2 Dec 2026 02:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 126256B0622
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:45:53 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 908A51C1AAA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:45:52 +0000 (UTC)
X-FDA: 85498258944.12.747AD12
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6262314000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:45:44 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VnShkYzd;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf09.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796197551;
	b=QyJXTEwDZ0XZbm56ABKcMJEy/rTUu5N3zAy89UcbNMBWz6nV6O6mR8zLFFS+UoNmm8f13z
	HagX9StTDYMABwwb0enMk2xhxVrwSSrxfUZMyH5DDs+fumCNq0dOSz3Ym91UIUBaGEBMxX
	5sfsOOC6Vo7zPSppB3oCtsb/91+zdAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796197551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C6qkfGaG0zcEFjkYsaJfq9fdpDkgy1wsDxMvefJL/yo=;
	b=wjB9Q3VLqTna6mALxMeAAR50DNj18Ls+NQzeT76lNkSWHr95wtSpaCsjst5NDH1I4+IHrL
	xikEnuASBKpImOds0YnDB7B2B/O571coUoBNn7Vq9yVFFEZpgthtSK8wZlZRRNO0cEis1n
	Rv/UJrcr0Vn77suJjBcS1Zlj7YHI3hg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VnShkYzd;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf09.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796197540; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=C6qkfGaG0zcEFjkYsaJfq9fdpDkgy1wsDxMvefJL/yo=;
	b=VnShkYzdPLdkDcN4NF8/vOqwLRpdaFQ7MlKWrsl/CpnRqrm2mG5TJXtkgTKrIfaDOEFSzdE/LUlKBCmcYGpfdtVEcAcDtAJdRdWxMFc+UZlEOPM+9waGXDWK4A4VeQxaWFrtYKZBcOIZVjYMBl5OpLAytatlhTAwwZVIOn+0O8c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R761e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XG87JXc_1796197538;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG87JXc_1796197538 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 15:45:39 +0800
Message-ID: <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
Date: Wed, 2 Dec 2026 15:45:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: don't allocate the replacement folio with the
 folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261201221305.93395-1-azpijr@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261201221305.93395-1-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 6262314000C
X-Stat-Signature: brc6kahyfxcwuoz8uu8h4ubi43mf3pru
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796197544-864238
X-HE-Meta: U2FsdGVkX18JEIU7Uuz+xh934lUZRNam1BnLOXzcLcuwaVGb2G7DVM5kkjEznhpQQ9WIemXb9a8HR5azIbcDynvV1xZI03sTHxwPV32kEijo8omUC3hNXcHOM4uZoD0lYR/H+q+D7WUGXX4XVQE3K2qiRqm+vV3PIZ22ZAqUXOUElfq1Xm9sUkyLg2f2wcGexAU4U95qNlDD6xyD0jz0nkDylYHUFcXyRzgnBx35/BAxR/mg61qgwCCKaSI0ayGNsU9pnm91EMKfH8WRgtWi1YNZWmWgirpaUHZJe8DJGfXQj7U/6HoAcbYeFWwc/9eHrenHccWUUMnw1KOc10aKXqMPbhT7lfmXrKwbB8kSLgMwzpRWru210L/Ral2hKcxMQ4OYlbUwHVOChZHxxJYrj502bf2RPblMVH0lkWl+qO0+jWyfSaldiYF2UOPaqhOUQ3cRNAsINRJ0o8YsDjPy7mIZUg9P+cDhzXYJwyYoFxFGsT7oCkF5t42ahO15sT8RtCrptUe7TWLm9btlefziXtO+uxB3Zpc9OBMziFhZm8oiva/ZJn6b4gqu76ULAholX2U3dITvfkn1XjZM4guaDyszGfJwplMN/a6GwHRqA3TmXlo/jyf2IkDF98BVnFv7DpDTztoP8QadJHqMVP1IqFRK1NfoeP2VjCrPbmHv1CgSr0jd/UD6LaoSz7V5Z2bxanYroDeNNMGLB8KLTxT4OBvRR489zkm0tEL45aojhYmpVJMah6Ri2i3LRtGdBbvEvIHzdr/oPc4/5LOVJWJ4Fyi+0qj1Ng2FTF6Lbc/5Ndgo98wx32AifE169VD74qtMzGxgpim4/9InfIh0vhlg1JAj8kH96R376opEorSVfRDZX7XzSQxIQbxKQ4qYkFDic50Z3ZxmTN/o5Bz4eeppMaQpXnJCxwVab4L7MylLPLcmQ/D5qATxtt9ETeaS+R4bIuBUOc3+52K87aktNIJ
 pJ0SfBAc
 aSTVexTGGji9HWFTqqM+qFpkGZ19M8K3NFVA/Hgs6X6aUciqzaj6XaU6PvKgexJiKdgntxqcJBkZItUmE4/j5Dj/B7DJa2j8rnprMLDFzDsDtwBepmoCeTmhfMuNB9zmEo84UQbT7pHQVtPwuyLC0D0Z+gYg6jy6gGsaEocXmRdFvyTITPGxrcGojeC8/gnMtfFw0Hks/SqkN2CTZ5y+A9/tcuhSi+0S5OzRAEaC3+JTmL5Sshetrx8I8fzqLhSd4RX+qPw2PDCgH1rau4R7qjN6sYADqgysklHLAfRMa4sUxKtDMlH0vZhqCS9Vzofhq3QfTMbiUa7U9ILzCiEAWCtaJ0+9w95GiFqUNfWADmMwlWv2GdmlTMSClGS59zuoUhRHmuqCt/Yhgyk92JBJucnloorVP580AE1mBr8ER5648Tutc3o+GdjIih6yMcVbCe/wyRrRcq+I1Xyp0+D+UIpEE6PWtH1wU9RhcIcN1BZajB7WtS7YPqv+gvvr68GawK3Ni
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 6:13 AM, Jose A. Perez de Azpillaga wrote:
> shmem_swapin_folio() allocates the replacement for a swapcache folio in
> the wrong zone while holding the folio lock, usually with __GFP_FS.
> 
> The zone check doesn't need the lock, so allocate the replacement before
> locking the folio. The folio can't be split in the meantime, since we
> hold a reference to it.
> 
> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Tested on x86_64 in QEMU.
> 
>   mm/shmem.c | 46 +++++++++++++++++++++++++++-------------------
>   1 file changed, 27 insertions(+), 19 deletions(-)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index e06dadd2be2c..3ffd54e4bfb4 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2369,32 +2369,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
>   	return folio_zonenum(folio) > gfp_zone(gfp);
>   }
>   
> -static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
> -				struct shmem_inode_info *info, pgoff_t index,
> -				struct vm_area_struct *vma)
> +static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
> +		struct shmem_inode_info *info, pgoff_t index,
> +		struct vm_area_struct *vma)
>   {
> -	struct swap_cluster_info *ci;
> -	struct folio *new, *old = *foliop;
> -	swp_entry_t entry = old->swap;
> -	int nr_pages = folio_nr_pages(old);
> -	int error = 0;
> -
>   	/*
>   	 * We have arrived here because our zones are constrained, so don't
>   	 * limit chance of success by further cpuset and node constraints.
>   	 */
>   	gfp &= ~GFP_CONSTRAINT_MASK;
>   #ifdef CONFIG_TRANSPARENT_HUGEPAGE
> -	if (nr_pages > 1) {
> +	if (folio_test_large(old)) {
>   		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
>   
>   		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
>   	}
>   #endif
>   
> -	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
> -	if (!new)
> -		return -ENOMEM;
> +	return shmem_alloc_folio(gfp, folio_order(old), info, index);
> +}
> +
> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
> +{
> +	struct swap_cluster_info *ci;
> +	struct folio *old = *foliop;
> +	swp_entry_t entry = old->swap;
> +	int nr_pages = folio_nr_pages(old);
>   
>   	folio_ref_add(new, nr_pages);
>   	folio_copy(new, old);
> @@ -2426,7 +2426,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>   	 * cache.
>   	 */
>   	folio_put_refs(old, nr_pages + 1);
> -	return error;
>   }
>   
>   static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
> @@ -2545,7 +2544,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>   	swp_entry_t swap;
>   	softleaf_t index_entry;
>   	struct swap_info_struct *si;
> -	struct folio *folio = NULL;
> +	struct folio *folio = NULL, *new = NULL;
>   	int error, nr_pages, order;
>   	pgoff_t offset;
>   
> @@ -2636,6 +2635,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>   		index = round_down(index, nr_pages);
>   	}
>   
> +	if (shmem_should_replace_folio(folio, gfp)) {
> +		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
> +		if (!new) {
> +			error = -ENOMEM;
> +			goto failed_nolock;
> +		}
> +	}

Why not just drop the __GFP_FS flag in shmem_replace_folio(), like the 
fixes in your previous patchset? I think we should still check the swap 
status and the folio state first to decide whether a retry is needed.

         folio_lock(folio);
         if (!folio_matches_swap_entry(folio, swap) ||
             shmem_confirm_swap(mapping, index, swap) < 0) {
                 error = -EEXIST;
                 goto unlock;
         }
         if (!folio_test_uptodate(folio)) {
                 error = -EIO;
                 goto failed;
         }

>   	/*
>   	 * We have to do this with the folio locked to prevent races.
>   	 * The shmem_confirm_swap below only checks if the first swap
> @@ -2664,10 +2671,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>   	 */
>   	arch_swap_restore(folio_swap(swap, folio), folio);
>   
> -	if (shmem_should_replace_folio(folio, gfp)) {
> -		error = shmem_replace_folio(&folio, gfp, info, index, vma);
> -		if (error)
> -			goto failed;
> +	if (new) {
> +		shmem_replace_folio(&folio, new);
> +		new = NULL;
>   	}
>   
>   	error = shmem_add_to_page_cache(folio, mapping, index,
> @@ -2707,6 +2713,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>   	if (folio)
>   		folio_unlock(folio);
>   failed_nolock:
> +	if (new)
> +		folio_put(new);
>   	if (folio)
>   		folio_put(folio);
>   	put_swap_device(si);
> 
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9


