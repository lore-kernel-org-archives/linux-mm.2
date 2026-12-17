Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE320606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8e5pAE3
Received: by kanga.kvack.org (Postfix)
	id 6FA616B00EF; Thu, 17 Dec 2026 11:27:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 682DA6B05BD; Thu, 17 Dec 2026 11:27:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5717C6B05BE; Thu, 17 Dec 2026 11:27:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2D7F46B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:27:11 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B50CC120359
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:27:10 +0000 (UTC)
X-FDA: 85554004620.03.8BAF032
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0F196100013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:27:08 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U8e5pAE3;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524829;
	b=Pamq47fgz4xGmd8T99RfA8DWXHMTVOp0M70KeeJuWrzZ/jWIXaNK+qEoVsBwJH1DXZR2IQ
	Zt2cdPHTsT4+wmexxBMo6mbCY4PgQh3uKmmp7upDhO89xIBXPMpk5h4rj8wFep8G7fZLUV
	UmaiaMwxquCNUPxqVi3VJFndkEYB8Sk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524829;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dL8wigP78ya67ijqVR8cNDsIOXs7qTLPkFRcbmMPJUs=;
	b=OFFEcoTHV/YUvFnsJRQ2NZ7Dvr7ZSZ+xbfk5QmFwGwL+Qz4BVefXOnIS4dYsXbpDLgawvl
	kVv3dbKlrM85c6O2DEPRMLMJFcdaV3seMGW4EcZ9aBQNp1wb4ANGc+ZnEXi4ZRLn8SAGuz
	wiVDFvcY+JLKopp58fHGN/GeVYdB64c=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U8e5pAE3;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4EF34192C;
	Thu, 17 Dec 2026 16:27:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BCE21F000DB;
	Thu, 17 Dec 2026 16:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524827;
	bh=dL8wigP78ya67ijqVR8cNDsIOXs7qTLPkFRcbmMPJUs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U8e5pAE3ue327Pz7zlxjLB0Ohujap24uVtK2gtnVd7GeoYW6Xqq3Clw0keFvTNen8
	 46BBrds9wZoSUUp9aLctnDnFHOc58j+j7O0q3FYClKBpiGOj8RyZIevEY6KRIYlOZI
	 yK3VSu85Lcfbcsm8QD3X/IHmH7AbU2uP/uOfUSsfvKz6ArRqwOuin7t7GCsFf9Bj22
	 gXRt7r2K3F5gA5x9ucGccc1L+Kpy1ZQu7UMPQIYDWX2uFrFW6AoW/dfGTrajmKXZqY
	 SFshIBTK3IydJf8lnh5RXspyiVSwOhYn9z9KYZJE0zSjA1a+mQj/ipy89adC+M9bnW
	 AZDCtn+qPV1AA==
Message-ID: <sashiko-outbox-275650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Gregory
 Price" <gourry@gourry.net>
Cc: linux-mm@kvack.org, Manas <manas@hacktron.ai>
In-Reply-To: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:27:06 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0F196100013
X-Rspam-User:
X-Stat-Signature: mmxjw6ssddmne5mrtb1i3bfzq864hdim
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524828-770249
X-HE-Meta: U2FsdGVkX1/16iV2AhcJDQtUwWIB/p2+ugBnDY20MuNROWprVzTRdwedLoZr7NkaCdXumpHUly/cmM9HWMI9+6OACyE8bNfd9mZtpPeJUW2eEFPxGqRjyl2apQQtNxzJc0yVHFBsQx36UzNV5CxNWJtHw4Wxgn8HCwca1yeOEIFKlf+hu+2++btYNwybI4lMmk3EKlvPdZ59BAEtfW0EvcChmrzHmLcelfw/nGexf4AUOgMtuFjvUdAq7d16oAzUVBSJzJ8AHNXl4t4yQABxwySMTCGLIokil1WTjVetEQ+mkKNHLZH0c/uoQ6W3mbLM9mvXkPpoDRGgMUk65MfgiWCHmfmY3ImH4kJ6VTQqOoydixxaS8YPmK+LEQrlwkYLpxN55dGPj8ZQhJ1M48LzA+k+IP8yVNafv5sO8tk/KZcVAzrp4ZsJ18k2wErI1gZwbxWzey6U3uKRbE+QaB42rsHBcOqsqyqJuzzppdxAP0q7bbYtMNPOQ74ESi5b7JJatedLXju02vrW14lbdVZ856q7UU1e+8lM/YxXf69mKKG5c2P8Uwqr5LUMdZOStBCTIvI2jAPY5aHZt/v83Q35SvSCSK+e8jILjr0uz5+Iy5BMV1iteCTcED3noY4f1W/kbsG4iwVJkUxQyEjKCwZlvxCv/QbxkB2umjpX1BjKs/wNL0nNRaxdBqD5zXV3/z3NCZiFZ9N4Pa01Y7tyYC3hoKqPTv2HnxZ2iBUmvYaektqt4qZAF0pttb+VNX1UQIQjpdHP8Es1xLXQANpYIO9ohx1eLK/GIBYW6xcQPiMEqWt3U0BgWnuRY2huSefNnA7Sg3deVKPMw/7zRtRMabbfxNklksr3pnkA28oDuBnDjOMwJp0tfrnWSnj+9AB9puDgA5j/0T1jYrYllyyuBz5+HEYaLCKOSPImW7V5BQTSgFuAP0nulXCI92DU11RUyhsG+x0wqBYl/LA2xRO/A6y
 stMIqgOB
 L+BsuDeDVvZpBhQlWjq4/NEVZkf0DUiRvRHfVd8nqW0be9ST5ilZBLDCOHrIc4L+2yDN5xRkct6tbD0NSINhoZY3zjc0P/UCK+wIK+gok3g1yHGBfgiFSYY8JL92rchE7wobKlzzJkCMx+jnDL6J6n+O9LHVhV5U7GRAz3cPnO/bmKe2ST7nIm8mEtA3L3IEX9dIHd3sS2RJ7Ks2lzK1f6m+asa1bnEtAJL8Z7OXZtfN+6YS/G1ex9I0Sfq62ZCU8yjdDReKQRaM2qIzL7HBjaJ+Hik+a39gCTtJKuAsUw4xHsztLhlgJaTYdCX8iU4Ozj1tFgIXemXkdR1pdIpmThqRnIGOu/fYdFwSTHSP4xoqUrVOLFUjWkeWfMpkcCOGy4ErKfgiw3Si+ap9tuz26p9/jLmq26+M0G3AltAqpx5c7T1GucMGEmWbp4i6CRR8fPbmirIws47EQA5+E2/clEe3XZK4hK8xW6JmPYUS8JYsjpYteIuVNsI2KPIiCXuttE5kmdctEaqlnEMShoT2y6LyunCJ5HLxG3XCQU5KRGIBMUbTxCjLLr4EpYk9u2sihbGql9/mSaY0JvnBBqMTW2KqfPzhx+B25Ing8rvv/6emmVJm9wnLLK52u15U2IGHAg6BJr+QEpaZ+aMYHSRePdXGZlBIy2d0Y0G2Z8XELc8DCyGRb9VQeVJOwFgkAH1ysgEqjDaCzu3OsbnVygk/wxfPSWWqnD3LmzO6Yb2rOStyizpBUiKriK3IVYSW+MvhdUZNYYiOTJ7E07qzYsebNRoUngLkJ2OaxQX8bQFrSbQeoFDhp5ImorCB6/Uh4P0giRKXVvAH88aROfe9sMI+oiMIuA81T49jx+hA86ehvHbG3opo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] mm/mmap: dup_mmap() corrupts vm_pgoff on non-anonymous
  wipeonfork VMAs
--

commit 1952c993644e8c9ac375abb73e72731cd6249df0
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on fork

This commit resets vm_pgoff and the anonymous page offset to
tmp->vm_start >> PAGE_SHIFT for VMA_WIPEONFORK_BIT VMAs in dup_mmap().

> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a52..0471c8d41b713 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm,=
 struct mm_struct *oldmm)
>  			 * don't copy pages for the current vma.
>  			 */
>  			tmp->anon_vma =3D NULL;
> +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
>  		} else if (anon_vma_fork(tmp, mpnt))
>  			goto fail_nomem_anon_vma_fork;

[Severity: Critical]
Can calling vma_set_pgoff() unconditionally here corrupt vm_pgoff on
non-anonymous special mappings?

madvise_vma_behavior() only checks vma->vm_file and VM_SHARED for
MADV_WIPEONFORK, not vma_is_anonymous(vma).  An unprivileged user can
therefore set VM_WIPEONFORK on special mappings like [vdso] (installed
with vm_pgoff =3D=3D 0 and non-NULL vm_ops), even when sealed.

On fork, dup_mmap() then overwrites tmp->vm_pgoff with
tmp->vm_start >> PAGE_SHIFT and skips copy_page_range().  When the child
faults on the mapping, special_mapping_fault() walks sm->pages for
vmf->pgoff entries.

On architectures where sm->pages is not NULL-terminated (such as arm64's
vdso_pagelist in __vdso_init()), this walks out of bounds into adjacent
kernel memory and can pass an arbitrary kernel word to get_page(),
causing kernel memory corruption or a crash.

Guarding vma_set_pgoff() with if (vma_is_anonymous(tmp)), matching
dontunmap_complete() in mm/mremap.c, would avoid corrupting non-anonymous
VMAs here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fix-dup-mm=
ap-pgoff-v1-1-3d7c14aa1340@kernel.org?part=3D1

