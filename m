Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7103B606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Obmz/ZpT
Received: by kanga.kvack.org (Postfix)
	id 716736B05BE; Tue,  8 Dec 2026 21:27:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EDF66B05BF; Tue,  8 Dec 2026 21:27:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62B0C6B05C0; Tue,  8 Dec 2026 21:27:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 41A2A6B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:27:21 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B6630120298
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:27:20 +0000 (UTC)
X-FDA: 85522857840.01.997B4AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 08E04C000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:27:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Obmz/ZpT";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783239;
	b=QeVgzPsP99p+8RJboP0oigwQrAF1J/AoZwG3bvrn5U5REDkmOljgJF4H5ST16Y2jSyusUO
	20dNmvEYg//GEKXQY5leTlgyWTc49pIP27Z5OJ1PS1OXjevO0gz7gB3klxOcLJ6WAX7mlF
	CrSrxky1rS//KXHRR8IiYtGZ2ekkR8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783239;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zm1zGYRSHTueQKzoS0SgCRWMgNoW2syTYBiwl6IEOME=;
	b=cjJaB0OXiuu0UHWeYUXjZv/uLEA6kf3aPx3GA2XXmWKRPGejG9WdMg9cXDvEEyD5jgMhtq
	nF4e6a4SfnWB0QQB1tGs12aHL1nrQVZLYVBF0yIRiMbR5wK+ObXa8/lU8IzJ5WBooATCMe
	dLcWtS7wnmpb7I/A7UwGUs4Ep6LwUdQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Obmz/ZpT";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46C9740292;
	Wed,  9 Dec 2026 02:27:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9A61F00A04;
	Wed,  9 Dec 2026 02:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783238;
	bh=zm1zGYRSHTueQKzoS0SgCRWMgNoW2syTYBiwl6IEOME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Obmz/ZpTQyZioaobCQOg4qzlQEHPn7pvyEbUDHdSW6Q4Xn2S0xtTC93itNeeqr90Q
	 yjftsZOZC+egM06lclXkhgeUSv6zfSdZ9sxyzmYIZKmKH1IqlYrvrBrRgtASnA2nFM
	 +dBOnisEivxwHgDmLCxAsV9ziWW82YVGP23coBrIlCNCmiWzofCCvzq1HH5oG3rCTI
	 X1Pv1+P8oYzetCuhnUTqxMi8hzTwKOdik+IyiWiAwwI1UH2jucnIeImc/Ax5xmkfmv
	 NeLrx2LostZXM18qFIf4D51BeEMAAl+6W2A2anOKf/sb6prDtu4h6P3yK2Onvqkfp9
	 U3xoHY3ArKD/Q==
Message-ID: <sashiko-outbox-257883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261208133219.1559914-2-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:27:17 +0000
X-Rspamd-Queue-Id: 08E04C000D
X-Stat-Signature: c3w3qaz1uc1yigquoxeqwat7dma7xjew
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796783238-588307
X-HE-Meta: U2FsdGVkX1/bX2UcA6cZNInw6L5I9GNXwm0gDRqW4YRoXqnVeWc8am8boO/b7BOAF7GAZ9xKhrcTKnJtO+cAlYMaUyJVmGMNdWBo6KDFGDYwoL+hRuz09SlUqLGriHV+dpSl+3Gg1RZgrSQ6KcvYP4YqL+5Z0RM3zRy0WourVQaEPkmcH0qGVvnqAHqyiKbha8l7cUhu2yMlqnHPgkN2RANM63bGK0tY1ntL80PE5/0v3tBRvlRZlMknF1g4s8GeNre8p36xdI4j8uRyhzxHv/ropIHbzUYJ31jv6LzwL+kEHqmbpVnX9tVvNErNiz6tblI1ApfOTRmeY6l9h4WKQT6MlLz7JF/AbZOBbn9mIQ9Foym0TtjCL3vBSxg2H3IGwLTVSeUKxQ8cc7IGz9Z3hZ1jshsNYrvpPsHI+VITkPR7RyILo0lunCmwwmxCVzQddKYXeGNipE/XZonfn6LO2PH4jWE4L3znAxKk6PYyXWS7lvYqdRoBkc4f244tpFiJ2AeBVtjfwd2liOPC06I0W3yXZnB/q4BKn1N7gNMQ/+aWz/8vjgGvCFJk59zd0SjbU4h7A9151HDgB8pDCFPXj6lkRGNgx0FmR+y5p1wrCwzuxdzp52D52uCu485Q2RL3z987VOrps9r07SSwZQNXKhhX7DuZcsqVH2msPdhzF9jJSNeGbizKDeFP8VzISl+ejvs64gpff4Q0idGjRy7Tqs8lRuGiVfQV2zK4Q+oZvnxxl0bXywle9v6CYrv+RCCbIrgC19fhLmBCtZm2jsFGcuOqReJRAzoJzGOfHuPxxIKdSnrQvPeXOsW0bvCD+kTypjCkLqVjCR5tfucHQkhQRNPW1RZ9ZbCGXh36V/0tIwh46uDN1FEs5aLmbGBsOQeje5Fvg/eJ2VLb6g4O7cRqWnFOi9UmTIpUuzG2aWn51PsuSvo7jf/i9MW3LgB5AGBurLL3i2cfPgilIvRjYlc
 netZaw0K
 22yHrGLdP4UkPNWLcgi8Dr0ovSubVOSkyeEJyLaDsnAwYU4qQYfHO6uMvA5pqNMD9Lp3Yz73xDVRzyIwtZ9ML89m+KzepOuU69iJvDRGcB2MjX4xzaf7VwikfZVexPJUDGaAN6v5DivTMcWREWuFSjjEBk713RGcXhsJrhG0jES+ZKDcUV2Pyh/lBFiNRLIwdjsgNKbmnjoPTFZGKK5uag9wMxMeptWEQrAELaGPI8d4O4E+Lon33xUiTF2ExLJPnKVW9bYEM7GIeRyx204xE5Qg5P7ZiDPaYgA/sl4e7/8i5nsKpRV9AjI7vfLgzq6rtiNUw5SmIfBf6ci7UcEnSL6C5t4VAIxvVpGj8gxmtqqAoM8NXF5cMZm/EDHi6ADAYqnufGsK1WSYtFM5oeZimsp6ZmDUwetzxYHNKf8NXj9bmYC4wv8cKWxlcdz9TZtAAPOcUQpaMTuMnY4TNesrxclqJQJ4njwsjxvfuBakVCyHkI38ylKkPta1JPspz/MWYicNUGHR8+BTvfTQPf8F98xEZZCsL/41u1UEfk+vL5zZDlbfc76+FrbjtUnLOitd6Ti8HglopaDPv11/fKsucNOF+xnMeuGURB9Gy3gyjQOysKLUKs68ktbhFsXb8ThhigFPki9viupzpv00l0UvQeKDsPvmBCO5OrNQPtKwt7bsDIpoITZn7HSqubJNef6dIguKLLmnShvz+su8Gqn29o7soWBnET6BO8QD/TBiBbM0FCyqiOtg72wgNcT0nFIaRtkoS9WgsJFbI0Jma3JEXlS9NslKlVd7JvS3AeA5atPR0tpjdyBc/eVFaGyZqgexBHVYi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: document locking context for arch_vmemmap_replace_pte() and
  _pmd()
--

commit 516ebddcf0ca81b19e74d12159882e4a56d09676
Author: Heiko Carstens <hca@linux.ibm.com>

mm/hugetlb_vmemmap: add arch hooks for live kernel page table replacements

This commit introduces overridable arch_vmemmap_replace_pmd() and
arch_vmemmap_replace_pte() macros in include/linux/pgtable.h and switches
HVO PMD splitting and PTE remapping/restoring to use them.

> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 66d369870a740..654486210ad6c 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct *mm, un=
signed long addr,
>  #endif
>  #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
> =20
> +/*
> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are called =
by
> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page table =
entries.
> + *
> + * Architectures that do not permit direct valid-to-valid page table ent=
ry
> + * transitions (e.g. s390) must override these macros to perform the
> + * replacement correctly.
> + */
> +#ifndef arch_vmemmap_replace_pte
> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, add=
r, ptep, pte)
> +#endif
> +
> +#ifndef arch_vmemmap_replace_pmd
> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) pmd_populate_kern=
el(mm, pmdp, ptep)
> +#endif

[Severity: Low]
Should this comment document the locking and execution contexts for
arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

The two hooks have asymmetric locking contracts that differ from
set_ptes() directly above, which requires the caller to hold the page
table lock.

vmemmap_split_pmd() calls arch_vmemmap_replace_pmd() under both
mmap_read_lock(&init_mm) and init_mm.page_table_lock, so overrides run
in atomic context and must not sleep or re-acquire
init_mm.page_table_lock.

vmemmap_remap_pte() and vmemmap_restore_pte() call
arch_vmemmap_replace_pte() via walk_kernel_page_table_range() with only
mmap_read_lock(&init_mm) held and no page table lock, so concurrent HVO
operations can run it in parallel on sibling PTEs in the same page.

Documenting these contracts, and that callers still handle deferred TLB
flushing if an override does not flush implicitly, would help prevent
sleep-in-atomic bugs, deadlocks, or races in future arch overrides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208133219.1559=
914-1-hca@linux.ibm.com?part=3D1

