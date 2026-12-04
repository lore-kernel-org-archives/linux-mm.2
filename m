Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05ED7606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NCMc+Nwu
Received: by kanga.kvack.org (Postfix)
	id A21DF6B05C0; Thu,  3 Dec 2026 23:36:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F9AA6B05C2; Thu,  3 Dec 2026 23:36:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E8606B05C3; Thu,  3 Dec 2026 23:36:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 667566B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:36:08 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DFB8A16024A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:36:07 +0000 (UTC)
X-FDA: 85505038374.12.EB64584
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf30.hostedemail.com (Postfix) with ESMTP id 104518000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:36:05 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=NCMc+Nwu;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf30.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796358966;
	b=glJNTtw/i6Y/wzwAVvRcnSdXRlslJp99VO3gGbTMkRGftS61Y8SxhTQ2nTfX8emHp3LFUn
	3KeIaZGgPZrY89pcxk0EX5DeDn915G/HuoWflagrrjpfULkKOV+JuWu2Og6zM3JosfUHYU
	1hJ3sbFwpHqgvyCLRu83HgvffvYXa+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796358966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KGhwR82jliLa+QJ6pqvN85tFd0PR/JkqUzma+krfFt0=;
	b=OFn5QNKS8VPccdZlZSUjcg+c7OgKucD/9xbUq5JKsXQVSZrImR1WowemhnP1S3xL5legY6
	9VbZK5BxVdNDu3AlMhMRccSGB3jASer35nckZ5H3lw/WCe5n5pIFMbTke4EJ3HnUAfjRH5
	navm9290B8cBnkuWdte0Dbzu5EU6gfA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=NCMc+Nwu;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf30.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=KGhwR82jliLa+QJ6pqvN85tFd0PR/JkqUzma+krfFt0=; b=NCMc+NwuQrq+jk1ZTJt1JWbRgM
	JarP3EZ+mAYScX7KDFxO3GKn7l42FSymrQ6Ls+IW0eRv5WnMIwg2GcgZc1TOZwo/H94CoIlyb6yQc
	6jkwNOYkLDmByQjeRYGJpMDOu3oXZne/sOYaMzOqfFz93hAZ2AA0o8OvQaCFePoYJisU1PYci9BF4
	ijf8Vo6xScnZ1jfUqBB0X/mEf7fqWZaiXmjKxV3vyn/DtiN/M4WquB6iqnOBc8g5oMeeI5q2nOqW4
	ZzOEtTSQBMr3b+YdRlBPKPRqeOJuaOwUSymEwH7WXlsGBZ9KjmzTGIgFp+gKlfvsnQNDzhy1Cm877
	NuWDc0LQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1c-0000000Gdp8-42Ao;
	Fri, 04 Dec 2026 04:36:01 +0000
Date: Thu, 3 Dec 2026 23:35:58 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Message-ID: <f6ex5zutxge47gzyw5jqmebthsjcaovcxkm46zleniaccwnagc@ilksysfbgnh7>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
X-Rspamd-Queue-Id: 104518000C
X-Stat-Signature: i94bhmif9kif8b7j8dugj7kzikidchao
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796358965-427667
X-HE-Meta: U2FsdGVkX1+AhGU8v3ILd1NZuFhBBvCSlyvkhQSDzCD5MvbW9w+fBtYYZdCVfpUaEMEipKuJMbGpwVo/Ci6+vz2e7j3agcrbYgDdQwnvF0lCvX+uYBivS8IuapyR4Sh038a83dMx3infm2xOEzwi7nYY3qsawLQMuhsGT18e5ZNqTSIvh4u0SAM6PH267vb46zpsbcxtt3Imyd/cek/k0LHsDmOqe5DywCVAp0YI3V9gX1d4IrjY2dYwPGa5tk/a8EhejGLt0LaW7KHRfCH2b+oU70ikrCoGi3dydVuIUqYKCb869urcCtPZATv8yAl6lis3rcwEDDIGgpv88J1PmtaCiTkQPSAeuf9mwNYXXCtGUBqu9T99/98oI1kFwDLs6maB+4vTHdXkZcy8VGO1R21KjCZLi+iQYi9E4oyj04pHuDOwmuZiCRC97oB8EGdx4SAc/3ak2oJhfKN0SP88S+kUjzMU5AgeT/YF09wIBbT0tiiMm7WiD8cs2pbGsJGYVeLWf8pXmQIEmjVRubYSmfVx2WPItvDKtQG1lFqzNJSCfW+0CpdmRzHh90XZ2VPglIe6RNQ1EH5iAO6+uCHqHkRh4QAsL18jvdnxRMBz2BmvJREQQwNQJ7MbAHWcf9PwiRxxIWf+2wMmT3vWh7oxrcXS7fOvGxhdHkx2seAdsyBFSvlezIe8vwSUxy4rJZkHkkivPtQftRC4ZDHCRjinNAFnNh0AEi9Rr9P+Hxv+TTZH4i+98Xv0A8xAlmv7dhKOYAdQ+n/CZpbpFtHZmveSJh6v+hb9eVisuolUmaX+FASusovzQNMnPX/a+H8qkVMJL03dZXv5tOyRgyPOFVzTONpubGjRl6vtC7AfVskZwbV03Q2jkBtPO6LVL30OFhNFggeE7a3/8kc8jZxmmehe1QuhIujH0aQF9mQ3FxVOQ6X00CMdvHeMhMT6WPOUlh/oohkv/0VEGlRSyqUPvm7
 wTngr+JT
 eTVwC9XOgMhr6M70SAMSinNgRWjdMcxbXZQIG1Tq2K589v2SiloDTk9/uZ5ZM62Rlvb37283EGAoeuxFepogxJBm8J0kn1KziSfD/tiAmVxc1THpKiBR5kd0RgStWT+y5XtCMtR8/UkVKBDQvPThkNRDdiYnOXtrK32MaUANb85WNdkn1595DU2vgaJrUichvUKuy9AeiLoIOiOlm6ZGdAGPTmEPyUu7nm6XEpsASV7UOnMWk2VB0S3XPZo2qHzXVxceCK7a7KWrOh0iU68SUchhGCF2xvhLM3MnRBh+6zVie8I5mTsCq0jdhCKt5eJHXbx0JTKsQic8t9dGE4zhDn/CPn1GPV2/hrkFWTVt+xtzTN9UXFwfIjTr1flfniFWkTg4tm59gHpXzDYFmXPF4aZNkETHNEst8TIa0iTE7PaHcF0xq/36GHpcM6ryqEZ2fledYl3krmWwaeTaHG7RqLObl3xDxRF4TrjyDSe4nA4GZAmKSHs/6Ep7j+GTBGhvmXt680pVjZVjw/4zOKvda+7ZIM9R9ZTjMBuwGn76r9Rm2YiCGCvSC+YOO5c/ptC4fPTWgeEPbyZ2kH5WM6NOkndhxumdleyXaNpaQOA/dPiZrdRnag5LLPbjksWn6N5fDWYfTMn6ACVGmuLfz7TtgWimwaYTede9GNH5ZFtqYDS314DXLbKPajENU3S5c3JoAqGQavrYntw2vFOGwslNqvF8ydcPvuMz2KNQLOr8CtgzwdfBKiTdrclqnVYc3TOeO460IQFEqaREfQ8IJLWUZF0OqWlYj7/pr3G00O9sCaIgJFaQQpcqS2T+3x+qqqji5D2enF9wDy/Z10FH3dal78XK8v3dEX+HuIAw4m6Irmwt2z7fCSQxF9zXCWoDxP/CzaFY0zNfhNUW3ibo0q5JwTHrA1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 11:17PM, Zi Yan wrote:
> From: Kyle Zeng <kylebot@openai.com>
> 
> __discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
> checking whether the folio can be discarded. If the folio was redirtied
> or has unexpected references, it restores the original PMD. Reclaim holds
> the PMD lock and the anon_vma read lock, but not the owning mmap_lock.
> 
> Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
> without taking its lock. A concurrent munmap() or whole-VMA
> MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
> VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
> write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
> does not repeat the skipped page-table walk. Once the remaining VMA
> links are removed, the folio's positive mapcount no longer guarantees a
> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
> unprivileged user reproduces a KASAN use-after-free in
> folio_lock_anon_vma_read().
> 
> Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
> the discard can still fail. Concurrent unmap and move operations then
> have to synchronize on the PMD lock instead of skipping the mapping.
> Clear the invalidated PMD only after the dirty and reference checks have
> succeeded, before removing the rmap and withdrawing the deposited page
> table. The full invalidation retains the TLB flush required for the
> dirty and GUP-fast checks.
> 
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Lance Yang <lance.yang@linux.dev>
> Cc: Zi Yan <ziy@nvidia.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org

Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/huge_memory.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 716bcf6873656..72322bb86ff4f 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
>  		return false;
>  	}
>  
> -	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
> +	orig_pmd = pmdp_invalidate(vma, addr, pmdp);
>  
>  	/*
>  	 * Syncing against concurrent GUP-fast:
> -	 * - clear PMD; barrier; read refcount
> +	 * - invalidate PMD; barrier; read refcount
>  	 * - inc refcount; barrier; read PMD
>  	 */
>  	smp_mb();
> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
>  		return false;
>  	}
>  
> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>  	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
>  	zap_deposited_table(mm, pmdp);
>  	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);
> 
> -- 
> 2.53.0
> 

