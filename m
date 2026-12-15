Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E322606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqI8dRkN
Received: by kanga.kvack.org (Postfix)
	id 14CA06B05B3; Tue, 15 Dec 2026 11:43:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 115826B05B4; Tue, 15 Dec 2026 11:43:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 013A66B05B5; Tue, 15 Dec 2026 11:43:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C5A4A6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3557D1C3DDB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:45 +0000 (UTC)
X-FDA: 85546788810.05.54DDF0E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 774CEC0007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PqI8dRkN;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353023;
	b=AloylO47UY/z8BJ8DOA7rI5BFLf/avSKlRsXaIFT9/Ioq3sFjGzyc9l/k4wybYu1dYPvEu
	S1kaf+d7l3oA3DqEPZ1Iu21ZCEWeci96gNz3w66iPBTWQHrruFJCcqaA6Rcqg1jR/ivzRr
	FoiEbBOXRbIwAqqn5ZqShwOLXmvUMME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353023;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8HMgbgU25lnf47D9u27nDnceh8xYdrzBsLIAvdomq+Y=;
	b=RI9EtZcjlYeAQ7XdGp4QBkJvpCLNHE14pmgYzu0siZsw2Ro2Rv0SJqkmHDxRkZNhRace+S
	D51R6CIO42olOOcvDLM9B6lE4EVGjMTF5KaUW2LyMZl5ogRg07z1TFtBwGCkjMjY6aJw2S
	pX3OzcfrdIGOnVGgSsJ2zjxO6PPDPUA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PqI8dRkN;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E400B60DB9;
	Tue, 15 Dec 2026 16:43:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2F311F00936;
	Tue, 15 Dec 2026 16:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353022;
	bh=8HMgbgU25lnf47D9u27nDnceh8xYdrzBsLIAvdomq+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqI8dRkNum9cL8Gr3EgOHQ+Hg1XYhFbIw97Ixs6j9i+rmZRmLS+UgK38vU3qjLGWy
	 l31WQfPsAKG/oOHzXrB2/F5JiQqahGZyzpmEwjEhWItNYE9lo3Der1H31CW0iptKyP
	 c/MKBTBJh59JGAgkkzjpmGkg9fONBydx7uBkTR217qMgTid1S2zFO0genUwQprpXFx
	 dtSQ1LOsqs5QajNyUeFr7/A3vgYx7jJY5lkU8LZ8y1SQKHlKfUCS0YOWp/9Pz54jP9
	 37oKhOJcD5uPrWkr291jPbP5z+u1tlxpvURPhTpWg+BHXtgwAbFV7QLS/iHP34IUm8
	 DNR2++3tFR2YA==
Message-ID: <sashiko-outbox-271093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before
 dropping the PTL to split a folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Roberts" <ryan.roberts@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Nick
 Piggin" <npiggin@gmail.com>, "Peter Zijlstra" <peterz@infradead.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Dev Jain" <dev.jain@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261214164156.176202-2-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:41 +0000
X-Stat-Signature: fy7faajx6fmm66y4km89wo8xhgdyd99b
X-Rspam-User:
X-Rspamd-Queue-Id: 774CEC0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797353023-722384
X-HE-Meta: U2FsdGVkX1+y1aktjBsvrMa7pqw1m2WXCnJnLmXq+aoApKEbtrXfdnYXqyOSzVn9MTQPY4y1igdH/WzkdH6B9dxdD7fAX5YoYT+PeMEHVhcJ5Owjsvn2L+wNfs4oxE8mecxERFqguIgbQLnUdXrnguPNqdiwFFqnYkC9BZJhkSO71PoDbS4Xr4GOguGHZHtWhhAnGWFod3yi5G8/osc/FQNlUqyudYwe6LLtf4uluxpu1KDsytJTdgy9f/iagjG3mURGqr71JEvcPfll/WVU6sylUbVbBVVDUqUFlgfniIBP9iz2ulGLX68WM+yVxZJMhB703lDHz/hRGHYguW+WtZr4YksLDQQZiB7cmNuA8UQOGOTqK/gPpf+/N2pulwbZtTbTIMeqs/z08dnS8eXSLXczMREaQqKTlBazBrygDKAjVayEY0h+k5sqWbrexqkw/+yaDmGATQFrZzm9JGswNbQ6NIIDWkCqlIqiIgWKusWRdo8c0DZe9PvE0zmXKaVPad3sqqUpXBeDgJumyRJ97KuyoQW5ZIEGXvAu0zkHlvphuZGswy8ZmP56KL5s3GretCEUu319gb6UHXHUYiT8PCxrDCCGjAbgTj3u6ywsh2Quu9zYQpzyhj6MMSLa3qqre8ln69pa527++zAs/SdW8lToFRY1kjJ538Q8BqAz0VR79GATFDOIremeCRvpTm+2odGixMLwEq1X7LfYlntrjJ29wFl0L+RTkyJUqlUsX49kTWTmofEL4X+rIxJETbhjkAnkZ4Jv8D9zWaqWWekEIQPi+bKOk3ouml6wIb0IKB1Np5ePnGghkn3LpIQ5eDkgr/6YQRqB//sUNMQjRaxR+Ul2azXDeLM7J759N5nPr1uE+qRBiXv45OA1npDA32aICYg3LjDMR+s199HiWp4WOprmzmp/wCxfZEQ6ArTe+Ve/lFkzsjimBw9s2oSgrFZiIWIuHHY7xoQOs8ud3wx
 j7cBzWoA
 DAnUqIZRFKiRSFWESj/x1EZNBJhb2faz7iE4Bo1elkxhHUfF8EN7D5Xs0SGBXsp3zPwqIUjZViH40KqVCjNdjCfNE2ytLBLLqGRLpDZS0UUY/cV/LRMP4nMp3tjZ9ADLOADuls7mj2SHykZP23i1aVpePf8Gwc85QdxrL6WZCHfXT2lySNWFcZdDMVsinSne+ADtzbjlu867qXbX8+En3z1sGKBqCc2zfikljI2z6eE5R8rm0DYTMe5kWKq00zF+dcPzCXowAZl7+/DbkhZDMWL2hWXSS6XuJug+xTjGKcrX5nn4WP1OsxTX188WJDnfBmcsvKnHrdbXwXKOURUvvMvp3M0OTZZ15ovuv8tHW0G21eLk5e0QEdC3DnfOy44Urvg/be2rnoPV/ExZe7nGfYH3CGxflgW8+4iOEgGZtJV3NoB8vCcfVGJjhE1hUYN8oX+v43aSy6qbGW6AwGLDYqtH5F2mdmMsz8dm5DfVfPduTYlcmYbSKhLWnBQFdcL8Xfmj7TJPR+VXw4N/zDaPxmpOqwrIaMXYDFSPePAgwjeLPKFbIHW6/fFEIqdZwilS4oj30Q34OUZ40khQ8HIvjrRj8/pegpWb1Ak/VL6rBORslrMuKXz4UquFO3DX0N87iqSFLOvvzBno7VBltZIR6kpbDaBy6Vms/48NtHOnryeWQdjyJp8wJU2TAqClDUlSfTAvaEr6DOlTHPmCw3MIgPIfD9gXhI1uOdIeY+Z4kMSDljGdjru20Rf9Bjy6hA3GGbC1RcQ7OcGRkLaQnIQ/HU69CFCUVvZs4ESwjUU9awec8O/8KUH6ZaEFNMlG92FHFrRyZlnZapIFp2AVtUDfkvwPQomqtrXFF7Bag
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: per-folio TLB flush amplification under PTL in
  migrate_vma_collect_pmd()
--

commit b9570976da903e65bf41198173eadd7415cafc1c
Author: Ryan Roberts <ryan.roberts@arm.com>

mm/migrate_device: flush the TLB before dropping the PTL to split a folio

This commit flushes the TLB for already-collected PTEs before dropping
the page-table lock to split a large folio in migrate_vma_collect_pmd(),
and resets the flush batch start on retry.

> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c2c5dbe603d85..dd03f6a6f6679 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c

[ ... ]

> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  				if (folio !=3D fault_folio)
>  					folio_get(folio);
>  				lazy_mmu_mode_disable();
> +				/* A zap and refault can replace our entries after unlock. */
> +				if (unmapped)
> +					flush_tlb_range(vma, start, addr);
>  				pte_unmap_unlock(ptep, ptl);
>  				ret =3D migrate_vma_split_folio(folio,
>  							  migrate->fault_page);
> =20
> -				if (ret) {
> -					if (unmapped)
> -						flush_tlb_range(walk->vma, start, end);
> -
> +				if (ret)
>  					return migrate_vma_collect_skip(addr, end, walk);
> -				}
> =20
>  				goto again;
>  			}
> @@ -361,16 +358,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  				if (folio !=3D fault_folio)
>  					folio_get(folio);
>  				lazy_mmu_mode_disable();
> +				/* A zap and refault can replace our entries after unlock. */
> +				if (unmapped)
> +					flush_tlb_range(vma, start, addr);
>  				pte_unmap_unlock(ptep, ptl);
>  				ret =3D migrate_vma_split_folio(folio,
>  							  migrate->fault_page);
> =20
> -				if (ret) {
> -					if (unmapped)
> -						flush_tlb_range(walk->vma, start, end);
> -
> +				if (ret)
>  					return migrate_vma_collect_skip(addr, end, walk);
> -				}
> =20
>  				goto again;
>  			}

[Severity: Medium]
Can flushing the TLB before every large-folio split significantly amplify
TLB shootdowns and extend ptl hold times on mTHP workloads?

During bulk device migration (such as svm_migrate_vma_to_vram() ->
migrate_vma_setup()) over a PMD of PTE-mapped large folios, the first
split leaves unmapped non-zero. Every later large folio in that PMD then
runs a synchronous shootdown and secondary-TLB invalidation under ptl.

Even for anon_exclusive pages that were already flushed by
ptep_clear_flush(), migrate_vma_collect_pmd() still increments unmapped,
making these per-split flushes redundant in that case as well.

Only incrementing unmapped when ptep_get_and_clear() is used, or splitting
large folios before installing migration entries, would avoid this
amplification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D1

