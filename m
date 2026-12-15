Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34D83606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX9947vh
Received: by kanga.kvack.org (Postfix)
	id 4A4676B00EF; Tue, 15 Dec 2026 11:07:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47C2A6B05B1; Tue, 15 Dec 2026 11:07:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B8F16B05B4; Tue, 15 Dec 2026 11:07:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C2586B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:07:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 895EF80771
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:07:51 +0000 (UTC)
X-FDA: 85546698342.09.10BC345
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id C661720018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:07:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RX9947vh;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797350869;
	b=O3Owe5JNq+ghte3WJLTuLYh+FCc3XCTQtWFDwPg9wlVi7rbAw+EvPQ71zSKW6GcgfxLYKU
	0KQJjwM+DM3jDe1SliZ8lP/6uJx/BjmAzwmJOOFxxEnI99DLWKJiZqv+MdeZ96/K6xlNh2
	4DHEY2S5NYRhagMgrJUViuNDQ3Ig79I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797350869;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VEBiZbILyGZmJUP/fXba9ONL/ScUnlHbgOwY0WUzZAg=;
	b=65NWuCllJEIZfGuQLlIGJhc6dLdI9zl8d2YpYIDQi1wjGVDZ+lbRRA9wpK11jtRVFVJuno
	V2Ocq8nUjfZUCTjtbCvFLiHQs1PA+jCJpGOz/N4uxi/7vpLUwItA+1n8VC43GPbSHAALEP
	dKB67zBvcpF3kpq8JxzLZfvRXOop8bw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RX9947vh;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 418A560F36;
	Tue, 15 Dec 2026 16:07:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148451F01564;
	Tue, 15 Dec 2026 16:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350869;
	bh=VEBiZbILyGZmJUP/fXba9ONL/ScUnlHbgOwY0WUzZAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RX9947vhTpst32rPRGFzI/n9QpchofTcFCaoVAgjTorZ1A1hS7Otyl8zp5InU2nGG
	 5LMWMEA1ad9ENsn4bZRzNqi/gK6L9Gr0BT3tXHYBMojBLBlMGEFktESapviYKQy3WX
	 NJRZkuZ+10pTc2pas1sRbkng2l2AZgSXUO3OfpgPW4wm0JgSlmOT3E3/DrRs4FwxP1
	 Zlz/F4VkJwJjPdbMqEWpgzUxq6joqdr4l0HPIqquskjmMbr39zk/8NS1hUDQYCI4aj
	 ilohmwaSQATCbQmhN864w+RYOdruSz5giRWVmMBzP+KAnsI/E1Q87Hhl3B5pCBvq+c
	 64V+n+91NrYyA==
Message-ID: <sashiko-outbox-271045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: vma: split only the boundary huge leaf in
 __split_vma()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WXVzdWYgR8O2ZGVvxJ9sdQ==?= <gserdar734@gmail.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>
Cc: linux-mm@kvack.org, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R . Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>
In-Reply-To: <20261214160709.347134-1-gserdar734@gmail.com>
References: <20261214160709.347134-1-gserdar734@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:07:47 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C661720018
X-Rspam-User:
X-Stat-Signature: fc371feyd94ptmb9zynitxshw8hkcgek
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797350869-133235
X-HE-Meta: U2FsdGVkX182JryFAWQSQ8biF01wtAjCq5lVqQCjWnGXqqBqA2j5st5ENoNaLGuMmvbbG/sdWsrAjDf2YKZynXZGEhjSFKnBWDO7E+NDoNIChmSENp/jeGcndFlmQ/lr+z9hNE4fXtWSHMqB7HNS1Xc1kjSqb0mHoCGxaSLsuLGXhZ8zFzgZ622h/021Wg2pDEuImaDuxH3/XDLJkilAyPSUvhYVSD+2Lw8MdRLXcKdHHt2st72nb4/N0F/VnkSHaOilWURYzTMP9xlL/oVlaum0cFSuvjmwOXoZ8EzMZdGo3upJSphKsq6PQqM/lttVgMuI3HRErbHWtmNfMAWMKz9cLccBJhEN4V+Kwrh/F6jEqzyuiT/7YchmAhOrDzft9T1ID6fJe/6tuz7VZ2/OIpIhDyo6KaRqsYv1ayS8mFR11Vl3PQRvCzGld4KjohrcopWa7ae5ltZheP59pAQ9vuyEXplWIixmnVXtVGT8UABk0wX4mUXo3ubdrWzo/ZTP0T9TnSdDcIHpJuwkC85EZE/K9eJOZFKeAlVQE6EdydSUThHwTovzmP6YSoi0xuUwsl06bDN/nvCa//APL7TUmmg3K0Ic4z2OlYGE7LBKitQIqcLGG2XORrS+NUkKeCRISgpmq6ri4zjBumFvPwcpSqhn0NdY9tYIDMrBlT2wHozRx1kfEP02ZVDkdgjwKzadFQyY/6JxKeGIoV93WivMzQrvPZQ0NFwIF70xy11MTAeyH2KX7iBRC4mQdQ+dd7Mw1sfPYCZhpmYB+uOlHDrsm4gh85dhrVThJiFiYu9gpRL6tlm8Ps4xubNnwRZLRTnKRtpjqk0Bpp84mxaKd4OSsDPc0jlWYQiCoRsRQtDU3d770q8NRR7RFI8QeHA8ePiUmFM3pECq5J1Pea78nUGKSXNcaInN68Md3tYd0QTcezLJeNkA1ooM8K6dVsQJ+JQwRSwdE+wu7faX+/H7wh3
 etCJUd+A
 RdMKp1AAYBiTNY86m/7A0RnDrRpTUK+1e+isZUfQVzOArla2vEbfERLcKTNSVF/mjSry7iQ8HHK5zkTRP57V4qJ7PqldrHzo2IySnBa5aJfM+LnkAC1yldC6ooIUjlerjfsTiLEqbNqYPlzK1SvkDTxop6ujGj5nSt/IpaSFvXHo4ga4lXZr+5hmd1cfs3Zn4dTfa9regCIo/Et+ct0XnZk0tgrs9sHUkqf8nM0oYuGnIZrpM/x9Nx62Um/Ry60o9ftf2eCHrv9+hpoIZ2M9w4HjWYSCmoiL7vRmv24hn0y0JbgkpWKJ3aMIqS4/XfzsuUY+HzbFQ7b/x1Vx235zzHa85P4DItsfrQXC1DEkGNeGXgX3IJcDitqYg+WaDQUEy/CnAsf1S+rtz9tY8aUmks+yafHUMPAucjr5MPtlKp0FRBt++DRTnQtdgvY99DZp8L1uB0c1mokKg0XqTwI1mzb1uXzLn3ib7emCs6Hqao6R43QfsROUhDIageKM2Gq/+PuLmXcBIMKvuVonjGmiCEcwNUIJXRochbtYNpCAuDDh50HpXMIFQQ7pjulKWoghhEUxewA53dEh2E3Q9TTDzMRqiljO66f8ks3jfc7JWBWLImW5Nk9jsnpGVlBCZr2+wfcuwTfN5L/WNzfEzS6acQtNidrnDolGs8OoPy0r2UiaJs3D2Q0p1xnpEumpcEH7dMXOhYlo3ZX//pi7stI3/LX9ueiFz2zruHAQXJ5mVAE9EbwNvekJ+W/oehsRyM76Z65Q3GjgzzDw4qybd6/g3vGMYurvfci20pjqhKKsg8ANJDQV9WWXFKOgsawqkdvTRCz96
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: declare vma_split_huge_leaf() in include/linux/huge_mm.h not
  mm/vma.h
- [Low] mm: vma_shrink() left unconverted to vma_split_huge_leaf()
--

commit 30863fda1e991523502d2d74c3e521ac30fc433c
Author: Yusuf G=C3=B6deo=C4=9Flu <gserdar734@gmail.com>

mm: vma: split only the boundary huge leaf in __split_vma()

This commit exports split_huge_leaf() as vma_split_huge_leaf() and calls it
directly from __split_vma() instead of vma_adjust_trans_huge().

> diff --git a/mm/vma.c b/mm/vma.c
> index a8b8101ff7813..3e3fda9762148 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c
> @@ -588,7 +588,7 @@ __split_vma(struct vma_iterator *vmi, struct vm_area_=
struct *vma,
>  	 * Get rid of huge pages and shared page tables straddling the split
>  	 * boundary.
>  	 */
> -	vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
> +	vma_split_huge_leaf(vma, addr);
>  	if (vma_is_hugetlb(vma))
>  		hugetlb_split(vma, addr);

[Severity: Low]
Should vma_shrink() in mm/vma.c be converted to vma_split_huge_leaf(vma, en=
d)
as well?  It only shrinks vma->vm_end and makes the same single-boundary
vma_adjust_trans_huge(vma, vma->vm_start, end, NULL) call.

> diff --git a/mm/vma.h b/mm/vma.h
> index 05300badd70b5..497fd623efe3f 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -588,6 +588,15 @@ int split_vma(struct vma_iterator *vmi, struct vm_ar=
ea_struct *vma,
>  	      unsigned long addr, int new_below);
>  #endif
> =20
> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long addre=
ss);
> +#else
> +static inline void vma_split_huge_leaf(struct vm_area_struct *vma,
> +				      unsigned long address)
> +{
> +}
> +#endif

[Severity: Low]
Should vma_split_huge_leaf() be declared in include/linux/huge_mm.h alongsi=
de
vma_adjust_trans_huge(), with a stub in tools/testing/vma/include/stubs.h?

mm/vma.h is scoped to the core VMA API in vma.c, vma_init.c, and vma_exec.c,
while external helpers called by mm/vma.c come through mm/vma_internal.h.
Declaring a mm/huge_memory.c helper here splits the two sibling functions
across headers and relies implicitly on CONFIG_TRANSPARENT_HUGEPAGE remaini=
ng
undefined in tools/testing/vma.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160709.3471=
34-1-gserdar734@gmail.com?part=3D1

