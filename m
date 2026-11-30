Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17B7C606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njs+c8WK
Received: by kanga.kvack.org (Postfix)
	id 424906B05C1; Mon, 30 Nov 2026 13:37:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FB136B05C2; Mon, 30 Nov 2026 13:37:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 338DF6B05C3; Mon, 30 Nov 2026 13:37:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 156F96B05C1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:37:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AB27380BC0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:37:32 +0000 (UTC)
X-FDA: 85492643544.28.523901E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0F161120012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:37:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=njs+c8WK;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063851;
	b=krsXwS1gY2qFBPRlhPBLI+M0/rTeXCypLfRwOSQbhQ/7heoe8MMsbO4evoAZLtH0XAOW2g
	tjIDbiyo3sNmnsHB5BZ59B66VJCCOkA2LpiMv9y4lYOA+9fseconvM7gnV9TuCaIskPKij
	X/0OemUA/ZmLxqU77CyRaX+pLgAK9ww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dR7xcfDb5vfSOcLXl5zkn033LQLMUxGfSIyyZZKpsXw=;
	b=HOL4Be5aRKTgMW231hW1fewfPtOY+49WJgH5cVWc85RWZQPFKrC9JaEPHQZBnbe/9EIQMf
	z/oq+2UhX9DMf03ub/vjXL2qZyTz74C7F23yrolacZiyHKY6qX00CMX49GMK1wiA3XccTq
	LC0db2ZU8WqdcytEcAGH6gSKH2x+BcY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=njs+c8WK;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C80560AB0;
	Mon, 30 Nov 2026 18:37:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE731F000C1;
	Mon, 30 Nov 2026 18:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063850;
	bh=dR7xcfDb5vfSOcLXl5zkn033LQLMUxGfSIyyZZKpsXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=njs+c8WKEn4Ia2dhRcLslrQF2cv2Hk5xh4XnWt3qmLVei+a4Usy1ozOMPYAMqJeIb
	 FbuHWib1ivrbDnjIi2j1YBVUfDkSRyCmixeTVI9GeqA0OmfXzCwa99cLrx8PqNeuZu
	 rqWoZPURfHbz7s2YzSChom2p6car+Ziac2E2T19vgUffIAdZgNKAxIuYR8Sdz+O8hy
	 /i0V23osq/RDpg+76RHwU/nRi0Ael+D//gc5JYEnXhYIrFbHbX/8EnupPcZpEI3bfm
	 kD50ig8Ikm1mTZjDxx3o80UfGxjq1CJH0lfcKKzJ39fHh5sCq3N+mFCfuOU16oxAhy
	 66AMYveUPAtHA==
Date: Mon, 30 Nov 2026 18:37:21 +0000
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
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
Message-ID: <aw3Br395ETojchM-@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-3-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0F161120012
X-Stat-Signature: yr3f3hxjtz5wtwzhyekuf9wpoof5gc8a
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796063850-835355
X-HE-Meta: U2FsdGVkX1//nnZxJOd3O2O49l43APOrSsnmoy3UZEVasFA9zjMGqqKaee9+t0LxiBsxWazH54poONq6Q8bivkxQtf7/zW3NpKNDZGe//4vQ8wjUXXRrVgE0GxcrK6uQaYbyF1ajMuBdthp6QI4Mmrpl3GFFQF6U8Z/cXBeH36SL6RFvhxmyM3kfIc1RxhJZE4oRNNl4LldQLo/M7QCqwM8BHq7a2RVzsco8C981oYqOOEkfS5mcksInxGwbeHrrfDHL88ik96zZ8gTpd+sLpy7TN6LI3yD9N6skdV1R/KMQgRsdGfr6ROc8hd1+fVT3fH4QCtb/AH2v4T75PPKxF8yfwgAd1dJ6dCux08HQ4WhtgSmxyMmPuU9GLLMHbHbY6Jur3hyMSnekvAI56NSrL109PH+TL2+1f1DxC3CStfoTbmg8XuXvijZ7vtUHwiVmQhWoynmljJ5zbkpw3WCHl1gdbbFOi0JP10evQQviAVO8q0LmB4v76b3mJPo9Kmbwr3cdX3mXaudFLfsOidzuLBHGY4s/GPFYkPpOEDwEp8pnd/NDkyvj/uffNGlnaAO3BdW1XqNp0lXfwIKRz2fsCcZhrNmFudUW6+QCX0KRAJFgWthdK/byQM1q6opl2bu8JECNutFD9U+lmlIJl3dS+3CyAYUZfMi92LezQCuq5g8zJVQYD1tOgq0HWr8Nk4wJKCFigF2t1IUtknehCa63+uAxNM5ZTu3SR91jG8cPShUqnHqlthy01UdthJuBNt0rGKi7mSYvbiOYJ+KAMGMcB6YBlfNu4IYMNU6RvbzDSJZYAH/3dXw3AwIJaLNoGLq72bagJLw5hAC+92eNaePDL43DcVRsFF8eLtDZrZCXkX5zD7DIBrMbNkn/Y5e+LOJN6haPVBF6Dd6zxnOSUjtJ3AVDn7sbFw/TXbUAjMl0PznF+C8mbohKYQUoSIVEHyrnr3p7ciFt3HAOuOrXKUq
 x0EYu6as
 SJvQwDZZuNkC1bG8pQUq3UlZh3mfnh4rQZc8O2WqQKbUP2bZauWzm5hM8o9jWNNK9tbxqYR7Cqoijjr++TR2onYuVT9AGrKt7Lh7pO/gH3groklKPF7EXOfJWzD/5JImD9BUjbMLdfAibFaEB4a0JaozGPSaCwNGbrpIKJygTUFlpdUkxJxzrbXshkojdBmZgA5YOWVr+axPT2X+tvRGDKxTpzgPdwHWIdbrHbT+MARP4LbNuqkW5Ugno4O2bplvulGD7U1oFmvWN7a/GB4LPsZ1Utq5xv5oWjP6U38r/AH5vY2cK/hXz+NK0YLVHJ7M/GAYUuq2Uq9y8A+eoPd7TCXmSiU2bmk8tVukQBW0Mj2YQKywHn42p2uG35UiO8qmwPtnBsq+E21PXgO6Ce6A34dH/dC/ebAwAK1fpsu6duvszby2NOQEcxakb1tf0wFPhr79Km3P8wIQyRkOlTA0DLvLFOpor7WCyHamq+9M9zZz2XiHgo6i+JQBOBx1bDa4zceLilCwrD0oRApOpwa8metl9jcAMDKdPMPcLtauqhS4+n16z2ixPo2CkPG94plVBHz+l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:12:15AM +0100, Jose A. Perez de Azpillaga wrote:
> try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
> locked. When there is no PMD table, set_huge_pmd() allocates the
> missing p4d/pud/pmd tables there.
>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim. For example, memcg reclaim on cgroup v1 waits for writeback
> that may be waiting for the folio lock we hold.
>
> Allocate these page tables in a NOFS scope.
>
> Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

LGTM, with stuff below addressed:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes in v2:
> - allocate in a NOFS scope instead of before locking the folio (David)
> - the deposit table is handled in do_set_pmd() now
> - new subject, was "mm/khugepaged: allocate page tables before locking
>   the folio"
>
> v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com
>
>  mm/khugepaged.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 93d4a6f159e8..2ac8b5621db0 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -1839,14 +1839,18 @@ static enum scan_result set_huge_pmd(struct vm_area_struct *vma, unsigned long a
>  	mmap_assert_locked(vma->vm_mm);
>
>  	if (!pmdp) {
> +		unsigned int nofs_flags;

'flags' please.

> +
> +		/*
> +		 * The folio is locked, and reclaim or compaction with __GFP_FS
> +		 * could deadlock on it.
> +		 */

Again let's tighten this up please:

	/* Folio is locked, so avoid deadlock against concurrent reclaim */

> +		nofs_flags = memalloc_nofs_save();
>  		pgdp = pgd_offset(mm, addr);
>  		p4dp = p4d_alloc(mm, pgdp, addr);
> -		if (!p4dp)
> -			return SCAN_FAIL;
> -		pudp = pud_alloc(mm, p4dp, addr);
> -		if (!pudp)
> -			return SCAN_FAIL;
> -		pmdp = pmd_alloc(mm, pudp, addr);
> +		pudp = p4dp ? pud_alloc(mm, p4dp, addr) : NULL;
> +		pmdp = pudp ? pmd_alloc(mm, pudp, addr) : NULL;

This looks like a David-ism :)) [ that is a good thing lol ]

> +		memalloc_nofs_restore(nofs_flags);
>  		if (!pmdp)
>  			return SCAN_FAIL;
>  	}
> --
> 2.56.1
>

--
Cheers, Lorenzo

