Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36678606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnX+1GmB
Received: by kanga.kvack.org (Postfix)
	id 3F8B16B05B6; Mon, 30 Nov 2026 13:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A9986B05B7; Mon, 30 Nov 2026 13:53:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29BFB6B05B8; Mon, 30 Nov 2026 13:53:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 005DF6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:53:02 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7B638A07D7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:53:02 +0000 (UTC)
X-FDA: 85492682604.04.83D9385
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id CFD53C0009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:53:00 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YnX+1GmB;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064780;
	b=KZ41IXy4zGPO7XEQaWrlUoA8rwWECfkqNTXcyTKUt252Yh21H1sKi46a1j0ha4QKHcMq7H
	gH6SRtNqE9G7Dn52XSZKKGqrP3pMEXJh5b/fbtDAVaTLRW6RQDifSORAtYftE1UWov6SvY
	LuUWVFtceHg8MRMnJwFSrgaOl4zlsj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8IjyNfsl6UPtZ3gHyHpMOImZ/Gi+un+v7NsaCMgGs88=;
	b=S1GuZAPEJketw5ATnkdBvIL2oiK3EIylwMLOgXDFzPN5TaWcUQ16f26NdyV+9VqjD0gLZf
	FwNgKlntzS2iBLWtfJYrp3Sh67pssr3a6C8ECFAzwktNwx9/fZ4yC7dLPYj81eoBBIoA9d
	8JTXz2CbxQZ2Zfll0ccpNBlTUfND2lY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YnX+1GmB;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60E2060A79;
	Mon, 30 Nov 2026 18:52:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04DA1F000C1;
	Mon, 30 Nov 2026 18:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064779;
	bh=8IjyNfsl6UPtZ3gHyHpMOImZ/Gi+un+v7NsaCMgGs88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YnX+1GmBg9Xv3PUUCIw7U+bb7mjtTggoHB2GJfwviAwBnfP+XKtr+5VnPj+UI8riA
	 1LdMexbiFhcBdtYw3+31jQQO38cZ4+ps8CgjgZb6J9jkcDsRcedjMk1+mKpHF/GVtT
	 qfbv6ReeSLropQ/fiOlpSRUMUdj4Our/7j+LhS+wF2PTxjLF9O8dmysy5veJJ9LEyx
	 dgm9YsXydajuzlUMrlhMdqNwx2ZxrrEAhJSV3XJZFTr2q97AXqV8A9J50reTg14uBp
	 Nr80Zwj9N+9JsxuTbTQdf4NoUTgYZ9D7HoZbucauZL1mizqCLhXUI+LmmsEuPKNLqP
	 +krin10dFq4jg==
Date: Mon, 30 Nov 2026 18:52:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
Message-ID: <aw3Cg8PSkVACPejT@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-4-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127091344.113688-4-azpijr@gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: CFD53C0009
X-Rspam-User:
X-Stat-Signature: ahp9z7qgbuuqq4q1sk753q4e8nh1ijuf
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796064780-356222
X-HE-Meta: U2FsdGVkX1+e30B20n19mSookB/RhowR9A3fVF8G6cpa8j8iuqnYhjy1K36y1XFvqHuyBldtpv8I5VewQ+pWo3MTtB+ORbh0jTiuXn9msFzevpGTFYe4Re1mgO9Ks8FWA7BK2L52++xU9VV5uEiKzNqZfW02WiZDPLuvRFcthq8h3pi6Q6Hfpk1cb+CeQE5eb8lkcMWTS8OwYFP/FRY/omTxXa6lvqBfHCAmhWqLIfDes4zlMeEysUosdx6O6lpt4FLSd22uxzAlypI1HPF8o0UNwrmmzwjENemVFEki8uARQXYDCw7W19Ufl7x22Oj2N/ZJ5z0aCRHtFGAB8IOYAjDGRLgXZ8u+VNC7J6JCT5PXhtwT2KIjoKxTW0lveIsp3Yj6pzPVnaY4hf9q4aDPkaziEaAScGlGz62SXkssTxe+LsvrbZgcyL5LQtHG3ZtSWtfWY9PlOD0V3AG8V6cR5MSpWF0C7fNGX8QbRE09bbKewc5mqYrzwdjY6e68WJXW51ApBWxTZcY37PGDVyowf9CS+sAABVQRVOIjpvj6RCItW56tUF4ZFVATR5P65K8vOU0gWpY9JwX5xTd/Ro32O2yC6QMYggi5Zo3tBP53SoOiCY4a410A3d5krKpfAdfXrDR31x7Fj6hUhbQwUCKaRaHid+n2/wmqfnYx2F47IPZtqGeEKxeQfEmQZhG2qGMa4c9DfTGermZjL2lKXgY2gEUJtoMFxv7x3jv4EhR6mZ/5xEEIxsh4tpi7uJNkVEBKli/vpYSe/KlXYZP8lykF1UeCxbQCc1bdpa0HIcHgi33CJvcblHKGcfGDwkdVAesGSeXYmWYnv7PsaIbGPHJ56LwLbbI8EpRsDaDdqB21HOp7PG3QCdNjK6b2NDoUsCu6k2RWH0dP17e/zFmWzmUlc2Q+XR/CbJ6Zk1YdyPwFTjRPj/Z47kR9vUNV5UY+jCGPodP/VRqzOiqaSLjoq9s
 zJ8XqXNa
 BvuDRe7OFJsyrdDb2qDHVWPT1CJHWzhjnsahspZQAbdnByZU/NeXpArEdXZBdXGjHNkJQ1Dir6zohz7cjBEnt6O1N4UEj60nE5lki2obfnXEwsPRKzRc24R3c1nEaME5+LOeqs2uWNSTIsj/xl5ZKNl1bTUtWSZr3ahWWsooJ36IcKMJN8klgxfI0HCIF15JyXw6T+k5ZpYUI42Yf9S3NjgYok1aGwPJ3oa7OBnZviGtseX6ijbHakG8tAY6ckRVclnhpgHaGowv0bKcUPbyM2pPl19annCR9slHSX2WUEUn7ign6qumKw0I3Xcz3ugNRISf2+Q6Ss8sdmPTDKfXGPJqSenLUAiQThegZL1JMbF4vP1FQlQ8aenpsueX+CwbpNFGPA9LFPm0HQbllI9g66RgZkJVqH3uPdfJU/qbJZtdZUyBEEuxYEsAQ3YZbvoBjQ5gfyvAou91qTcP4kLsKag+GTLnfBMvBJfw/HwE+NtnY0xEV0N5UsHVadxe6jNymvkijZhIwqJKW8YURReFr6jXqiCngg+vgkpoiBimsH7GR2xKmkGlWDwq6WG31B49jVRpz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:12:16AM +0100, Jose A. Perez de Azpillaga wrote:
> __do_fault() preallocates a page table only when the PMD is empty, so
> that finish_fault() does not have to allocate one with the folio locked.

This is written in a sort of way, so as to automatically confused,
whoever reads it, with its comma.

How about:

	__do_fault() tries to avoid page table allocation in finish_fault()
	by pre-allocating one if the PMD is empty.

	However, it is no longer safe to assume that a page table found
	here (thus avoiding pre-allocation) remains in place, since < stuff
	about locks below >

?

> Since retract_page_tables() no longer takes the mmap and VMA locks, the
> page table can be removed while the fault waits in ->fault().
> finish_fault() then finds an empty PMD without a preallocated table, and
> calls pte_alloc() with the folio locked.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").

Do we have to have this example in every commit message? :)) I mean I guess
fine. I just find cgroup v1 very deprecate-y.

>
> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
> as we already do when pte_offset_map_lock() fails. The retried fault
> preallocates the page table before locking the folio.

Is that safe from this race, or does it just mean you could go on a
VM_FAULT_NOPAGE loop again? Maybe worth mentioning?

It feels like the pre-faulting mechanism is now a sort of best-effort thing
since it can't now correctly detect if it's necessary or not. Maybe worth a
comment at the point of pre-allocation saying that?

>
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---
> Changes in v2:
> - return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
> - drop the ppc64 sentence, do_set_pmd() is handled on its own now
>
> v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com
>
>  mm/memory.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 05d03b32ce52..dd0cb09ba7ef 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6000,10 +6000,14 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
>  				return ret;
>  		}
>
> -		if (vmf->prealloc_pte)
> -			pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
> -		else if (unlikely(pte_alloc(vma->vm_mm, vmf->pmd)))
> -			return VM_FAULT_OOM;
> +		/*
> +		 * The page table was removed after __do_fault() found it, so
> +		 * nothing was preallocated. Allocating with the folio locked
> +		 * can deadlock in reclaim, so retry the fault instead.
> +		 */

"Dearest Diary, Today I deadlocked on an allocation and it was the most
wondrous deadlock evah!11"

Let's maybe deschlop here, e.g.:

		/*
		 * Page table retraction can happen after we decided there was
		 * no need to prealloc and the folio is locked, so to avoid
		 * deadlock against concurrent reclaim, just retry the fault.
		 */

OK not fewer words but I think clearer :)

> +		if (!vmf->prealloc_pte)
> +			return VM_FAULT_NOPAGE;
> +		pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
>  	}
>
>  	nr_pages = folio_nr_pages(folio);
> --
> 2.56.1
>

--
Cheers, Lorenzo

