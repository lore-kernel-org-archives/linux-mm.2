Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E0FD606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUG3nLjJ
Received: by kanga.kvack.org (Postfix)
	id C0D7E6B05C0; Thu, 17 Dec 2026 00:48:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBE066B05C2; Thu, 17 Dec 2026 00:48:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD3C16B05C3; Thu, 17 Dec 2026 00:48:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B0576B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:05 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F089E401E6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:04 +0000 (UTC)
X-FDA: 85552394088.03.9E0FD13
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4921540011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:03 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUG3nLjJ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486483;
	b=UtgHFo2oUWl66R5vM2ZBTM1tw1H9OkbitvFNEjBrGbfihdrOgeeDZuSlSt0900PEfmq++s
	/3ReSG0BdxziI+sM8m+CHAc7RafCvXSCMNshdQofUzbYhTLQ/Lzlevy2OFkTFboecG3i+B
	RGb+MPR/QibaLdRRcUPNxoPe4Ub9G7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486483;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kSEqEhIckyputpLvERFb6+VABd3YcwjxGUrOKnQVcg0=;
	b=I3JmWT94wNrJnVvWLSOV88MzeMtcKD3moQ2uVMaGY/fKYc/r2HfA9M2EqDB/XvFtCZ7voi
	Gcah+iCJ3/36ppRp52HxEWRwaxDP7pDC7+rbpKqEYy9Wvyt3JzQpVG0d4AcYkD9LpAcySp
	NbOWO94lsR/U6J2FUMZN5J8rLYIAGgc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VUG3nLjJ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBA3F61F8B;
	Thu, 17 Dec 2026 05:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A29A1F01576;
	Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486482;
	bh=kSEqEhIckyputpLvERFb6+VABd3YcwjxGUrOKnQVcg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUG3nLjJMSsMwB8BoAAhHdY+QuZMsCIaJaQu0kmlH67I5kygeQc7Lni5iFeYRiIJL
	 RU+X9/Aub1XekNBHGKmomCe5fz2ZPrYr33cM1Ckb3ugKKAFQ4LVaiYUGQsCegbTOaw
	 Gc5yIWbPyOt/hZYIa9d7y6/r5oJqAwW+viH0KXFVRR2fL0AjjX/WhAkjuvIxOabc6D
	 ghosjVKQ5M2DehTgOn6Q/R2nrAJq30OGVAT7AKgvo9NTdiPc52+F0SF2074ugffn1B
	 RQWy/ed0dQk7AcgDiwu11gE7nGg3f8FlJXOxkHLHMzHzWgr0NMvCj1UhiKyvul+6KE
	 X+gpI9fcI4gvA==
Message-ID: <sashiko-outbox-274547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 21/37] dma-contiguous: Prepare allocation and free
 interfaces for shared memory
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-22-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-22-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:59 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4921540011
X-Stat-Signature: cf5yecbgrf6gcgqygfwgfthkkigufnhn
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486483-485638
X-HE-Meta: U2FsdGVkX1/u+8nToS3x6PSAyCewK6V1rDxFvuGCN86LzvRydbaQ7yemqMIAeZIRlZClye5GnE11/VtE4hb1qfIgK4le+QhGrwxoqYcNl9KialmFgan5Png3OK1iujd3uxw1T6DTLtwRNfuvIJdPfxzEa9YyUsvc4lczn2A6AxZZog6bofRz7pdDqll4o2x3jj/HZ1T6zhY4aq8ouw/78Lgmxac6RkN7Ov3B7Db8BNhUia35O7eAn9QYLuX73Be0EbgHXmr4Pr9ZMj3FU533feoS4dvDlbsY6Bi11/S+M043vwXilTq93b50cnrz/h7rCreA3yZFsXrdZSpvNeGgrd+w8e2BHsPPBBabSCXLZwXTMU3GEIjkxJT3m25Wt/wjfNmTR7POVHI+a6ZJGvomyWGVIDB3xR3XMuIvg+F74bQoY9YqQdyJuRTbV7LA61uDuFLj8oZT4DGdSOqv1aq9t0SumkcWARyET7kOm8SLaybM9QkzZ0ovvtTfAFMgzIn8R9WM/bE6jgTngG/QSGjYv0s8erutXAK+PyA1W2RSh9rPuYB+Xp9qyNE701DX8VOaycLieGlPh/6/iPUM4/IgAKIzJXql8NW8boXF6xe1Oe9KhG7kko431lAqfFJlzuTbRHcgHQ32sGd6cSrFwaFpnvzbbiSWK+XIy2p98SjtCUbpEZlJWYLnhoFgwmeZ4Wwy59+Osa+41IPvlVaX5vFP0Z9/jvJblFlj3M5aT/QsEn9NrsXzJLbQaT/6XkJbV7nfi3c0HXbCfhooU2yKyaqKf5Sk7wuN/WELqpDYES4hImHQIZM7yPwFdDB6FYJow8eqeRJJ2wtOVIyzKF936PjkIb2ohT+Z1+CqlH4SrkUAyDXqvmLG45aEtylbYOEXjBMV3FOjgu8WWzp2iqikhen7VCEaZSc67mz73+3jnWAPtRppGKFWvsYuTpeM42gD2wRivi7aVawRqjcO5L6sp/C
 R9p3Tn6B
 w0DOb71+vyuJVVCN8o/+CQY/gUo/5Ea7lOCAXysAC6xF8QU9iuzpob30vz0ZulxRi4N33dpdhdd4fxW2wYj7Fsjhx62lzejKZN/bv0rSh1KoblJZeWa+CDol80Y7Jgtd0W2MoJ7zdD97xqXykClwICGSWQQiUXAbXskVp1ccBKhkcwWpJiVcjimLHlhGPhO7bj4VHTiFHknjPb7eFvRKQeszxCWKdKf/t1OLyG7wpRIk3xXNCXm2HMbJ+lXPqEq0SZUIoro/RZhQZNI24UvbXERU6Cw9BULnIj7eLOQLR66isEfctTWP6a3kcvesT2rj58KBdPqRF0J9TCJKdp2sm64q0S9n9KRARuXL429ZxNLDTc4jiiPftpXv58owhUOK5QI4QS2JlNWHSa27i6yZUw+LBJihVlS2lDSK5JaZ5fpskquKzq5hehqIBtmzmjnjuEJNLl4Ob9U9X8F2oPxqMHViFKLWAg7SxAqOE/In4RYIPHKDwP1XQnHylR+k4Yv7inxLrK5auXqsqAwb0M+vOi1hfkDXzOq5dfoH/39mc+/271e+2jArD0llQA/2IrFh8UlOwEvKnOy5UnZghBOH7dqtvnfTkvMWvL3cr+c17sPsCpMiyKo0rgS2e11Drb19DIrVpBWzvJ+iDtXTGGbDuIAHX/wQZfiNCj5hEFHq9nJzu8y18UIMBWtx3f6x+nVXfWqEqiNFGLBPicVf34l9dAhXooXv/hOpLOCzvzZgJPuPQGGZNpnqUooerMKR55Ez6SIzGr0fRFsmM3AwsToIxRSxJcUToIvj55ZrlsUmS5wfDiE8p5WnEwQYiDCnQlUXRt7f0L0R+96BqdUffm17ghHBpzT799ubpk/P40GxImHNOsn0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dma-contiguous: unused attrs added to
  dma_alloc_from_contiguous()
--

commit 9ca6b7105306b7b8e55865f42fc44c564e0c514d
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-contiguous: Prepare allocation and free interfaces for shared memory

This commit adds a DMA attributes argument to dma_alloc_from_contiguous(),
dma_alloc_contiguous(), and dma_free_contiguous(), and adds an optional
alloc_size output parameter to dma_alloc_contiguous().

> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 90937dc7c627d..70fb55392e65b 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -366,7 +367,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t si=
ze, phys_addr_t base,
>   * function.
>   */
>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
> -				       unsigned int align, bool no_warn)
> +		unsigned int align, unsigned long attrs, bool no_warn)
>  {
>  	if (align > CONFIG_CMA_ALIGNMENT)
>  		align =3D CONFIG_CMA_ALIGNMENT;

[Severity: Low]
As reported by Jason Gunthorpe on v11 [1], does dma_alloc_from_contiguous()
need the new attrs parameter at all?

Later in this series, atomic pools in kernel/dma/pool.c move to
dma_alloc_contiguous(), leaving no callers that pass a non-zero attrs to
dma_alloc_from_contiguous().  The remaining call sites in
arch/arm/mm/dma-mapping.c and kernel/kexec_file.c just pass 0.

The follow-up patch also only enforces alignment and count for
__DMA_ATTR_ALLOC_CC_SHARED here without converting pages to shared memory,
and dma_release_from_contiguous() does not take attrs or convert them back.
This contradicts the commit message and diverges from dma_alloc_contiguous(=
).

Dropping attrs from dma_alloc_from_contiguous() avoids the unused parameter,
the API inconsistency, and the churn in unrelated callers.

[1] https://lore.kernel.org/r/20261203153644.GA1074888@ziepe.ca

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D21

