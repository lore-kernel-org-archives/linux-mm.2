Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06A48606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj23vw33
Received: by kanga.kvack.org (Postfix)
	id 2AD716B05B4; Tue, 15 Dec 2026 11:43:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2843F6B05B5; Tue, 15 Dec 2026 11:43:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19A6F6B05B6; Tue, 15 Dec 2026 11:43:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E44D46B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:43:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5182A120775
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:46 +0000 (UTC)
X-FDA: 85546788852.23.E77E518
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id AA7C58000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:43:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fj23vw33;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797353024;
	b=ZU/aKM5q7vZFbOH2yjmLd8fOQDZ3AgCmpjWd9Ec3D6BhndDlqPvc6KdZazs76V7AAZ+8oy
	wwh2E0aCY9KX+vkE2yRIH9txPEHlJ77+pDHan3CWnfo6FHF40s4Ykae40wwTiDGSxMPbdM
	Ltqg3to0+7JoMVJfcUUFkNJhcPRxuPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797353024;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=STpH2OehacVHrMCRm8U0WgFTlt+idqDnB8v1VvxkHtI=;
	b=BCUJXEFr0l0U7Q6QH4u3Ua0Gct9DpjHLKhpns6jT45FMTSMMZiSNwBYrKRgAmJYMfXuz4L
	bL2LCrtEZ53w0bcHLb23tLr2t9+gbeLdRiZwyw1vfO64aj4hzK6dvCCrNPAA78IMQcACCS
	kkMLuUXEjKCGRBU5iibhT74CyLJyyjc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fj23vw33;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3851461357;
	Tue, 15 Dec 2026 16:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E0E1F00936;
	Tue, 15 Dec 2026 16:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353023;
	bh=STpH2OehacVHrMCRm8U0WgFTlt+idqDnB8v1VvxkHtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fj23vw33VFbCvNdgjhVaReS3Nf+TNz0ZVikZGBr6svaBGB0q/wtaBls2TSqgeqx4l
	 TVG03vbqKQK/wVKcY4dtGztzmkgVyBWG2bByiBdzVeGjWzIlWr+d4ELGDofIBvPjei
	 RUjMmJeowaxyTQIxOQdk+W2knqvfAWPG20prHEC0BSy8qQIRfVZ+82mNSRKYSztQSO
	 vnxVZ9CJU4Wu1ThyZe1w0y+GMQe3BAv8VNXpDLTJF9CvgEDz9KBNZo1JboYCLhokTm
	 Ixf/nev0+8V+9AMFSQ8wnOpxje8fx9NXb9WJmmzS0lklSG5PfyDcT3DuvIx9VKst5g
	 cyuxxdPcGCxYQ==
Message-ID: <sashiko-outbox-271094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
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
In-Reply-To: <20261214164156.176202-3-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:43:42 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AA7C58000C
X-Rspam-User:
X-Stat-Signature: tb6ecgpg6bkhiwgxr4ypxrbbmnouepy5
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797353024-928662
X-HE-Meta: U2FsdGVkX1+iKXUY/As13ajBWmwYebkj537b8R9EudrJzPepAy14MP/PclZXSONPOKAGzMJb/neRS+voS5GfKY2Bp+RV42OIMe70UvUaOjQ2xizQWNEkDoPepPxxRF/XA2q4HTAUy9jxJQV4pYlMQcld6VFh25QGJXHpJvHTaWYaMhn/po8THFNBqnJaj2XDT1DbIwIQoGXrxyoN17L84VXpJ8fVZfPp3XISPKy2llPQD4I9e3ItoxXxSKf0H7FUQsYydIe4FxwqzBJxfMQRB8aI8L7p//XTK9Zz2mNu+Di9ViXqbG5d0wQNbIc5y+GlHOWgZYjNcxMXi9fRq01kNBxoelD8USjCN9pGzeQcYoH3hb/pImj/YzTTF2zX/9IkIY+w2x5vrO1X6fIQyYgPRtTyhMs/HBHUwNgB+9xlkwYD2i3c6fe1Lqn+iM1lfvNgWzd2cVAg0Y3e5obQXztgPWzAAjanI0N9LiSAcCe9+JFU2LEKxZiYHQiR7rZyBNFw6HjDqKbWBQqppxcolMZOqAJNT723iR4Cf0mXkQB2IhAh3Htw1BRfUmTOGm8+f/kLs5uIpmK1RMfuM3IQd3hmvuBuJ3bJA/9ecwEGcMobQOzkEf1dlJRL0LEEcjdcU9XPWofgKVMiiQeiYB51oIKsJGpFo43pRGw+w/fBhdHdDREYMUnZmGZdiu/ZUdz73nvhmdojhiDH4XAk9dJPxmUu7zKARFD453ZZdUHTMfUEs86mHHX60MicDAHx32QlhQlC/hXP+qndLII4JJ+N+36mBsN2KMvnPYAjRVkQvHHbQ91B0I7v32xBwd/Ji3zVKwCxRVs2B5YRojC/h1NCCile8c9MhiwP9ZAzm80k59lVjLeVNdJjQAztAi9mKfMdvevocmWETl42tVWrTM0TPfxrDQhU8QSojabn8Beu9nqQ4GztKPnoLt5GWsX902W/M7KaD5vCo9H+rvNc5jNJzxk
 sWtVmvji
 4Ni6J3SkLR4A9Uknq0iYS6pf2HIX0v2rEzhmoEbdzdw3MT+IUNGW+apqJkgFGzLuKfRxvdU112LvgS1v97F21KCsoGT+u2J3WbL4++WlHgkANoJ7IvgGnVdExBr9ZnbmKj17AsyfkPsyP8UV72VoGlZZxQXXDRPVmzA37yRQmjqxFNojd7gh2kxFvxfA7HsPGjzVrmO0Fec7UICLE7BkuLbE2h2RYvTJk757tzAeC6ZZ5CSqM0wz6KDqLeM5iBnr7u4ISDWv6lbCOVygHZzIEHTzUW2TPfhgm3c25yYZWneHUF8kh4Mcc/8u9YE2h7ZhitsnVc3XJx4QlIQVpkIYRK1ODoBKQLJljS1wdyLbIeXlgLMnm9O7ujWFeYxSccy3Iu3Lht//Y/1U/mLDtLDwkavPl4kS0MbUKylyipC4cTfJ1l4RbvD7vhbsUOB2KpREPZgVhUa2FiggQJbMNFtQJ8S+uqw48q3XMLYO441xUQsZv5RlAhWDeM9Z3XN95SW5VsTzhmpIALEb7SKaudPVaxcjdAlgjFlOoeveMSiYXfxCRHsd2jZiy7C3iJbl2u91w9f7eDqeYlRVetXaD3MB2ZYvD6r+i0r9UQ4DlxLAPF+qlVjqx4aNo7Uc47mza6XqzGCClwYcAb+j6TD8OAlewHdNdxOVTc6VortqMXlvK81x1byUfFXCYtraGEeeOs03/GmfVyDCRyTQNaAM5t/C3ooICC/8hWyEos4PK8ats2WSRBNESCAR969JyDrbdk/5OoxLHyCMeBx+YGVxqAjpqGdAa8Nwgx/lh0qxIZpMxrGmYs5m1KFrBiVBMuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/userfaultfd: per-page flush_tlb_batched_pending()
  amplifies TLB shootdowns
--

commit 63908292730d07a7c30218b76a1943d557834c51
Author: Ryan Roberts <ryan.roberts@arm.com>

mm/userfaultfd: flush pending reclaim batch before filling private shmem PT=
Es

This commit adds mfill_sync_tlb() to call flush_tlb_batched_pending() under
the destination PTL before installing an anonymous page or zero page into a
file-backed VMA via UFFDIO_COPY or UFFDIO_ZEROPAGE.

> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 24002aeb19c37..cad4af2e46eb7 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -321,6 +321,18 @@ static bool mfill_file_over_size(struct vm_area_stru=
ct *dst_vma,
>  	return offset >=3D max_off;
>  }
> =20
> +static void mfill_sync_tlb(struct vm_area_struct *vma, bool page_in_cach=
e)
> +{
> +	/*
> +	 * Reclaim can unmap a shmem folio and defer its TLB flush. A private
> +	 * UFFDIO_COPY or UFFDIO_ZEROPAGE bypasses that folio's lock. Flush
> +	 * before mapping the anonymous copy or the zero page so CPUs cannot
> +	 * still read the old folio through a cached translation.
> +	 */
> +	if (!page_in_cache && vma->vm_file)
> +		flush_tlb_batched_pending(vma->vm_mm);
> +}

[Severity: Medium]
Can calling flush_tlb_batched_pending() per 4KB page here amplify TLB
shootdowns during multi-page MAP_PRIVATE shmem fills?

Unlike zap_pte_range() and change_pte_range(), which flush once per PMD,
mfill_atomic() loops one 4KB page at a time and calls mfill_sync_tlb() under
the PTL on every iteration.

Under memory or memcg pressure, anon_alloc_folio() enters direct reclaim in
shrink_folio_list(), which bumps mm->tlb_flush_batch_pending and flushes via
try_to_unmap_flush() without advancing mm->tlb_flush_batch_flushed.  The
following mfill_atomic_install_pte() then runs a redundant flush_tlb_mm().

Concurrent reclaim on the same mm similarly turns individual unmaps between
4KB iterations into repeated full-mm TLB shootdowns (broadcasting IPIs on x=
86
or full-ASID invalidations on arm64) while holding the PTL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164156.1762=
02-1-ryan.roberts@arm.com?part=3D2

