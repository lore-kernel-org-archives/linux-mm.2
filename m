Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93C76606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2yKs31q
Received: by kanga.kvack.org (Postfix)
	id A0CFB6B05B7; Fri,  4 Dec 2026 08:23:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E36B6B05BF; Fri,  4 Dec 2026 08:23:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F8EA6B05C0; Fri,  4 Dec 2026 08:23:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D04D6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:23:29 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E5C59A7F1A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:23:28 +0000 (UTC)
X-FDA: 85506367296.30.B422C21
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4026E2000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:23:27 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T2yKs31q;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390607;
	b=rlQvqMjEC8bg9Tu5O/6tYKiSKlwmhyBxYM4MFbQ4j14briOvTsVs3Er59iT/2M4VG8mWpa
	xKdikrJfMCyNjbDJgcsLUthH870pEOt941YiEUjRchTZ/SI13F2eTS54AqTTHqo8QLyEJe
	zpS3Y0TEgjJtRc7FN071s89bvWpx5Hk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390607;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NyYJ0ENXJ4jj+wpiShf1Jmxz1pcr03uNbJiR9CEKy9o=;
	b=h4FDXiRg9j7o1GVMbM5QHRlItLPZ3lVC5zLtjJmXRouWoWLwyRaODIhAjpoXsSbZR7Vjtk
	53Y8lhksfOJXGt6ySy/lhaeajVuMyLK7NZaqF7P/sWP+WEco6Y4ZKj3yOTGxPf5QDjd7K3
	sC2HC/Un/Q67upP19bh2tOJv2I7HBqE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T2yKs31q;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBFAF62D92;
	Fri,  4 Dec 2026 13:23:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539DE1F00A11;
	Fri,  4 Dec 2026 13:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390606;
	bh=NyYJ0ENXJ4jj+wpiShf1Jmxz1pcr03uNbJiR9CEKy9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T2yKs31qdH7MNdRKCTpuOwp+wPGswv23merL+UtAex9KjSY7+cyawVV7ciywOejV8
	 NGSJSrv2VTXOHeJCsshb7qU4rGlTu+LB2ii1u074VhjogwihIEQIBzdHDf7wQt1tXq
	 T3256xvCiR0x11Chp+zrJe1lgo4EZxUbX0YZAb4f7qTsTgUZUrQSivomZ8Nxq2q4mO
	 YUyIHUsBiX17DBUGESy5BaJEoGY6j/wvhZo4hZfEMu6o7lyKcUI4caOBQyezLu+HUq
	 HFYe011ce959cLOTxwMtBrGtkp21yYECZrRqJdnobbHXdyfNG1m/DeQrpMb6PWqtcX
	 B3hKXOE3akP3A==
Date: Fri, 4 Dec 2026 13:23:18 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Message-ID: <axK4JpigOca73bxS@gremlin>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
X-Stat-Signature: yc39ctsiqiwnby8yygayixpepibdgb51
X-Rspam-User:
X-Rspamd-Queue-Id: 4026E2000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796390607-973318
X-HE-Meta: U2FsdGVkX18AygmeTriiBOh8ClUboydP1P0EHwOKaMs+KUxLoO8ReU5EaUa9JCeqOBKsUMk4SxYnW3qA5zdj/RFIcPDpJS1WbQfjVmkxYKDwh+I/M13ihs2CLu9zxQIlU7RRSKsMNY5G5iqu9CiA8GjX4z9Knv7kxzl6hVA+F0oNT++ytPlSjUZ7xzYZCenc38BA8fJ3seUrENN6mnfVs65gAnyw3v15UPtCpjkEoS3ytlfNDZvXo4X+bVXj+6SizWEl8w/atsm8gkJGcTRSAacSlDfd+Rv6n4t3FrEh30I3fMET3RVP+s5/Br9N0QNs8MTXNkXmcWRn5qJf+F/dDWxilM8H9HeQCxNmty0SOO+rNkSt8aqlXNpNUSi8aHxkcfx2ZCrVlD19A69xSkgVMCM/LTWLurFPcmQc6yB3r3aG6JrkgyWuKVRqej+c2vPzQnniR0EuZAORqtYtD3FssCKXBGOL2fu9uRICjcVm4q6onWhVBf4z7sme+ZyX38759bKeRd8/v3c11nkRcr7Fez5ejmQawrmDMhT6xc2hY8yQ+VKDE/pabkXwkddtuC65dFXNKrCzkKO/f9ctZSxvox+wynVGNh5rQ/sRQ703yp8KH+BxHkb1TCSfonGQuE4igwd8SmH2hpw/eLKSCRZv5z1XlFGtmAJTHKpN71lc+5evpDlGbPI9BOrRJ0cq0MGPmDMQiDmnPqZRkn0vnmilEcy9OpNjYin1y4A9YaAhWEHgf6px1WsjY8U0SJr9uIPco9oN7RZ9stbsXSdYKOv42jcYN023h0r/1KORVjWszSGs/64MqmAtvm54JDStKYg52de4Q7Ul1wE57laz+xG58+0ZHGLgJmm7R+ZszpbejfdeAUKzil9HnnYyh4uMNOPV3vQX+KNw55bq9X+Qt2GuTFVrN/SA1QPPrtjgth3y/+HqymJE7Ymy59lHPEHO8UvVvGtITQzW0ZrFwugtJyJ
 tQ+8eRG6
 1J7ouTlWOwlI/i8RxD62WPj9YQQGb1dV9S6Ec3GrGxOcvZc3A2kmiSa5jS5tZ/54T6Czp7IBAqODBavSFJa3NHo/OZkgZVPSywVDi+enUJYtUGnnEese2Y+x5uLwp64cLnfbQTZpWPBOkCmVIxymSbBFCgu15Gkm/BWI+F/y13GedFIZjVWC9+Ez9yzmcggMk5BVIfWUbHaOjPO4h5lbfS2zao3A0yycKvL0HT18gsmOe5tk5QO2TWVYsX3JGeJHc9qsosGvjK5Vi4bA2gEy6ZkdgnMwQe9QCeurojxGKBYbNo7YcebeEHiotmY4hOhVjjng3Ev7WeHKeMJUmhy4CHvEJC5/qcbyjGoqsGCWcLWnEdAGnIjY8Oz1QVAtPmXaZmnpsyrBoy4lWqnFrUQT+XW225cVPWFoOpTsZvUzeQB1S+TbJ3WEQSdZifzouOSpEAXMCZp3YJ2guEv9eBCmw+9pmhvWSO2PyDPCduqc0VicHqBT9dtCQQmXk83SK0389HIp8wnKTmjfK0FjSgunCjYiG53h9oKxKi5bhlUJqez24h+X/4MqjYvrxf8zhAu1r+hOm+BmzKtubyoo2VT9CpIzU0Bxfhywem9BVxQ0M6ff/WhZVJtFl7KU0+hoQpXYYK3MINWRHagoUvZkgFcqujajTGDfyn55QwKhguWdLqKtSSbxMTQfK0ZdW+3KMmU/y9p/ROKy5NhJ70I1vExbg9SiB/ogDnFkC5m2pJig7Rg1ykaierMzWn9Kd8a3a9tN6AKYkxnfUFtFevGHJ/qQFvDU+E0clbg9tUd+2eph1TfKJ6XPec+S1qMOhBJbJbErzg+AXjEcK/tsbFS9iHdlG8LQeDH2d5U51O74sfHX4WJ2fXeNOnU/Mbb1Iqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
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

As usual, have to say that MREMAP_DONTUNMAP was probably a mistake :))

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

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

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

Similar to comment on other patch, could we have a 'paired with' and
ref. to the GUP-fast function to keep with memory barrier convention? I
think in try_grab_folio_fast().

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

--
Cheers, Lorenzo

