Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54017606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6bWYGK3
Received: by kanga.kvack.org (Postfix)
	id 123626B05C1; Thu,  3 Dec 2026 23:37:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FBA36B05C2; Thu,  3 Dec 2026 23:37:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0119D6B05C3; Thu,  3 Dec 2026 23:37:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B04426B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:37:18 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 12DB1C01B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:37:18 +0000 (UTC)
X-FDA: 85505041356.13.E5198E6
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4036B180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:37:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=A6bWYGK3;
	spf=pass (imf24.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796359036;
	b=fHglzGBRr0grw0n/Db8VvUUn3cmPP8ESTozFDA8vIH0weQL7DPLC/qzQOJwAhMivg0HlDC
	o0xzFmMmHuClCU8tRTNdaCcQUo+f+xIEfNCvE1Ww3Sw3ezfEXa8RxT6NcnzUBZQt/vtcdf
	QNLUzBUUuxm699j2FPPWNN31QnOeceM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796359036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lpnAtjRCOT+24LqGS4MQJ92GzvZijkqrjNG6Oc4BLTU=;
	b=uT6qdyRR9XvQWjPusUumIpdq9QfBZtUWAGu5LNvHC9zDRS7fX7UadyC8yxYPEyokVwppk3
	ZOfr6z/e0YVQMk9KD+5xsl67kPc460VwpBvOFI3TnvoarbkxZ4X57DVeCGeJzCrt3UrEB/
	2bNo1TGSEMCNHkbCrpLWDEOOnk8yeMQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=A6bWYGK3;
	spf=pass (imf24.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=lpnAtjRCOT+24LqGS4MQJ92GzvZijkqrjNG6Oc4BLTU=; b=A6bWYGK3QTu7HdecEB4a3IYWTZ
	fLljvly8529NOKLXmF53XhUL84C7dYFxjxMFDF+a9liIOPRlARYLWUenlwqAR5P+M/TvMb7JIjVqE
	i/86OTUF3Rvvss2QnWCDT3+gl+r2+pZfQyutUQFTcXktvlK60vpFTjMqE5Tyape2lYfSjtfduShbQ
	jXWr71Ag6mBuSo0fGCtFqGrSTcJn/+iXESIrneL0RjHNedxx24rKrsejacg03ma8ik4YXaCtYEEnm
	mu41yiexYyRUuHWOqc6PL91mGfLHV5/4GR6tkkfTZJSPO6/BK5/95djYbb0WR/Hj+Djd+fdQehlFe
	6H4d0sKQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL2i-0000000Ge7o-1TcT;
	Fri, 04 Dec 2026 04:37:12 +0000
Date: Thu, 3 Dec 2026 23:37:05 -0500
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
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at
 PMD level
Message-ID: <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4036B180003
X-Rspam-User:
X-Stat-Signature: g9pqaoct5qw9srw9d3b48m3z87ciu9np
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796359036-717792
X-HE-Meta: U2FsdGVkX18P/gK+P//JK2cuAiYkoroqO+x3ltW7STNcfT7cEQCo/st6YMtZcH5gmJ2Nlcs8AHWuqfXX8ZRmRlhGJIxUcEVfeEmSeuLhi4I8cmz1wJ1YRdnT5nb77RrmDqjgA6fb0A0FaOdvvO8Z3W0BHP7ivkfPbZFGKb4SgK6SoujRx/z3YT9/vZno/hJNj9IGlBZ8ouQYaeae/qW5oVbfUfiLgI+SJbKzTq9KY2yXZFI2xabOpY9gdR/8GPUq1VNxdZuDwRKU2zhej1HHcr5cGQ3votguqlpbtt4OQ34XKQHzUt5Ki44BBMsp19pVpIeQUqxDo+BzHYmGZ/nyK5N30ACa3nJqAxXtDjdOducHy2uzS6B9L7oNcnFINlE4h3e3T0M+rsztzPW7PeOnVmB3Dvd7QlXPtLv2vrTYIfwRhGd9fWmu4HuUQWDnygYRFNc1E0FLRpKN20f5z4uhuQJ4q5BB687B7f3X/nWnllE7d9u2g23LQYvOT6t7EJ/rPVX5uqtHRUfDWDUW/j2Z97l+OQiwhiN8zJFY1b7C4QmBQh11rKXOoWs13fMBYrf2pCaW0Wu1+KTCCJURruo+z9F5dVJj2HDGKGorfXsjJxhNS5bRMolkMc0f+hZIeRFTZsNi/oXOu9+/tRO/Z+Pfl05bGIgSitx1vgurgZhVTB2KHsXjkwYYa+zmvajtdpVkZC1tqr9jZ6RRJ9akpTHvXUdPpJOLmBpGGLgvdxrWE3RTg6APG1LDoWvNL+pCKhNPHMsQN+MHgzufnmtheN7b2+UJylz/5rnMWQ82YSWwa5nhzzCnMmJcsCC/dwMHEFgC0u6PBEmpD/TRqVct3XPvj9YsEcWC2U6bEkadT5MeEjCGFuw4aD4oc2MhdRW/bjzX98EvHih5WByAY4+smrsRJbfSYVjEAPyDHPtoJTFBRGr/cfibFtw1Sp6F0WgEpUtMxkZ/mD0Y8Ph4vEBMba0
 TMM69yN5
 HAfesAY2pZ4/0+ZkX0d2lIbwG4H8KLLB5AF1b/kA/Izpwu1WVSurJU2ktSyV/HSAFE9FsPRWg/E2mMmixxcx4L6LI+X0l7vPJ9IjORCPe32UleBPbdO3TpeqMzPPayTHyFm1lJ5v9jQz0nQKCiF2J9afY8Tj23iTgiYM7zfJpWO14GsZUgjDozAvpvkN/JUXDblxdCNL4CLG0Q3J7pytL2BHJe3RQz62ix4Xs5YHaY3qvuN9brxjOaIo1CteI1zvn3zWxJjybrvrNH2zTC3gNqFUko9+TrbD8ePMtjTK2/hERxcw6cXn/B+5u1mn6/A2vmcy8UEiNMudlzBJnrEmpC/oFmO/oCeD/pYQl7RWICQ+0fpO0MU+IKOtKX/FpnxvClB7RM5n4c8MmDvuiMuvqR+gO2Om4rU7+XXVWSwQpC9igTzjBsdFMpVV47BMpg7oolHbOnXrqi2eUI2RHP2yX1xYnhZMX9yZM5HtoAF51VDWhuody+E0MVrd/AK2LeJZeWZ1TWf+VQHpr99n0qsgQqW+bCekFS0sVBIAgyrTExxj8sZbymuu0iORlHhc6la45l7hXCCUjoBnJMYL2Vf/Rbsw7ohlezaeJbgpCFFiL875z9IKcaFljSUwx8XYlk3yjfMdWp6I/dJwXs40MizKOW4WbvJUcCNMYRWNz0L7QYKBqhE+bJXOpu7Nv3q9Aw5dwiuiaOnn1kuBIx8HhvCaOEO4dTdAyAoKqf3BZ2NlZ1osV8uVpJCMYQ0u1CYssanfJipLtxZE/nHQETpNm4sw2ZO8G4DOLoJj80EwivDEIPwS6NViU2x8kfYPCPVA92v+Vka+1hUS4Ym/NOjcssfO+HgHMCRmOTSw6p2vuhzdrz5i9Tsx9dBw4w+7LuJ31+UshGyEPiR4ecZTM/68=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 11:17PM, Zi Yan wrote:
> The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled

Nit, the hash for the disabling patch would be useful here.

> the PMD-level discard, because it cleared the PMD before checking whether
> the folio could be discarded, and munmap() or mremap() could skip that
> transiently none PMD.
> 
> __discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
> cleared, until the discard is committed, GUP-fast no longer follows an
> invalidated PMD on any architecture, powerpc page table check no longer
> counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
> balanced when an invalidated PMD is set again or cleared. Discard lazyfree
> THPs at PMD level again.
> 
> Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
> PTE path does before lowering RSS. The PMD path has skipped it since the
> PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
> split lazyfree THP during shrink_folio_list()"), so a discard could lower
> RSS without recording the high watermark first, and VmHWM could be
> under-reported.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Lorenzo Stoakes <ljs@kernel.org>
> Cc: Rik van Riel <riel@surriel.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Jann Horn <jannh@google.com>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Kyle Zeng <kylebot@openai.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org


Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/rmap.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/mm/rmap.c b/mm/rmap.c
> index f0c17d2e04847..32acae9efc313 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  		}
>  
>  		if (!pvmw.pte) {
> +			if (folio_test_lazyfree(folio)) {
> +				/* Update high watermark before we lower rss */
> +				update_hiwater_rss(mm);
> +				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
> +					goto walk_done;
> +				/*
> +				 * unmap_huge_pmd_locked has either already marked
> +				 * the folio as swap-backed or decided to retain it
> +				 * due to GUP or speculative references.
> +				 */
> +				goto walk_abort;
> +			}
> +
>  			if (flags & TTU_SPLIT_HUGE_PMD) {
>  				/*
>  				 * We temporarily have to drop the PTL and
> 
> -- 
> 2.53.0
> 

