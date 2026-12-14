Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1198A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5RRZTHm
Received: by kanga.kvack.org (Postfix)
	id 196BA6B05B1; Sun, 13 Dec 2026 22:34:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16E386B05B3; Sun, 13 Dec 2026 22:34:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0ABCB6B05B4; Sun, 13 Dec 2026 22:34:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D70D46B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:34:27 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E9EB51C1EFD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:25 +0000 (UTC)
X-FDA: 85541170890.08.03B0969
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 40EDE180009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:34:24 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5RRZTHm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797219264;
	b=OsPRa4A4Mh5sWZcZ7f1eIhNwh5by+e23JYiRiL88ppkEXhMimmLm9/CNtIFmbc4q4emMID
	p+FpsQ2Q1N9+8jeMDadjJLSj2mBSGMjFMyWjqnm4/OvJFNPlWIiWA5ZeX8MyQnyjBjU2zA
	hwCTjKJhjsRGHe9hbLaAB/kIQaBNRg4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797219264;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t2t7oICCBO82rpXIWItnCGxdzB9pTHhUyv4RBlyD/eY=;
	b=v5ruLN4NfX700OTT3wYwv6ktyOhu0VGf+eUFIRarL0oBTBg0ZoulAzkXfY72qCzPGhDRuq
	H3uDOKq14ZFDZIEq+MjeIPwZLu3ND36BjHBRwt/nplysSYpERE2BCSvgQeNYKVAspjIKKp
	pH96/xi1koKZo1Szv0wVPqX8UVOkuyk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5RRZTHm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C06B4601CC;
	Mon, 14 Dec 2026 03:34:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77931F00936;
	Mon, 14 Dec 2026 03:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219263;
	bh=t2t7oICCBO82rpXIWItnCGxdzB9pTHhUyv4RBlyD/eY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5RRZTHmY3eAQDgqjiRhRu0sSobCRruoq3VUzx42Gdot+8Z6HbQf7iR/bk0L5oDBq
	 l4//xlm+Jw/qefpvF4WxSPgev48ynz1Cfe7n3Bo4NSeFnJQkS8QZGPgnatmStGR5Ex
	 yXQXR/YCArGu/bSMBZpJiQCZLgOB1R2y3sLZ0VDaY74EZB2DYDEpRFmsbz3JBZigJd
	 OgMpUBJ+eC8RuVKXrsBCGe6d6YKt6xE8DuaYTytDMytEnlIO5cXK62E8rklliYhZPb
	 rSZPkXiMAIeUjTLnKDjQEmCXazFoy84ypt2yPfvTRUMd6bOteP/nnvzCdDdAVBXXjm
	 RcBhe9fYmLF7w==
Message-ID: <sashiko-outbox-267737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-mm@kvack.org, "Luiz Capitulino" <luiz.capitulino@linux.dev>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, muchun.song@linux.dev
In-Reply-To: <20261213033405.3936029-1-songmuchun@bytedance.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:34:22 +0000
X-Rspamd-Queue-Id: 40EDE180009
X-Stat-Signature: bg7s5f7t41zeqqybqdhg7stkj4uegszu
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797219264-88579
X-HE-Meta: U2FsdGVkX1/obBgcn/7guXRtAgYpzd+oQ0cm6/JBvBIcRxKbtGVp+SDds8rjpe8FRS/1b3JFiwsW4hbvcXZAidcGInSFT/SzbYFggcJEm3gdZ76ZISPazkxZQitx20Ty2LrvoO92gdpN0d08mMWTJkMJ9CXgqSz7jU08MdWf+kKY7Zs+qNxIVV3e8bAnefI+xc95sW1jh93mZ3CHp6Pp7kQ9AVVBzvLRYrBeG9Ey0GjKeshAS6kyHGP1brHPTUz2sR2YzjKlXeO+Ni1xxh9rb4uiLpbE5OXyJ0KWjlR9oG8j/k9BP06+clmPH0Ycp6cCcTl0hg0AlYvKWkgoxrtPNaCFS7Xhs9g6hxEERfZy8nUFxaXchp9R5ggUDX9soIyqy7oquR6LTH/WckCqIrKPrcnqflNV/m21AsvA+uT1IBNHuojJB4oYGnaJ3u/v8p07zKm5PWMrQ7HxAsU5Rkw3BtnQYa9z53W3nqIhGuRbJLUBaAs8LUqda9O1wimo7xRyTPZ82XE0f+MQmr6YGQFjFmmtJRA5RxQedeTepYS4G0YUoaLnHKmSsYXxbAueq4VsfrRGLqeih5VOJ/6CUQt/6lWOWp6H0AIWhWiy/ki2OecDBu8h/qiHAkuDqmlyBP5hA7ZDWr0FGaLgcI7sL0gdDxVPTRmzjoNUgvWo+clks0ADdhUa5oqmHJLsOvqh7E0FrEp4hRoTC4oktg5jDBNLGnDoie5L+PTU1+6FZLoJfCwYI2rGXI2ICfINhUeKrW+jUqvrhXcuEEHGwFs3OcLnPSQq+cYG8a6zq0etphUFfeDKIHej14mXZYliVE3IJFhN6lNDiObuTk1s6h8WUC9mK8Xvkq0yn6kMyXvVoxH2pSPMcbRll88J3sG/8erGSTLWqVNdIzkTPYM9y5upQEI4yvGoE/oEN40NW4u+xulzMAgvh7FQxUOXUJqI+oJSvlE6C0uG//TAgJAo2xMbOCc
 XnVomv02
 QWnEwwhr/ixbHPhZP0j8Xl2QJtAya6rqT+XxeGiVU/EN4Y65kuUcGo3HPp8APvSVAjzXZRY3U0CO0dA5eu3wD/J5aPS8WuBs04l2/cpAHEcXrQdEdBFtjHN5FjsUgKTbqyUFQT9VVxf4fjzTDqNq/jBo9Nj3FkSyOn8RwrVd7mBI1rFo3tkSVcrYlTEA6Y1o3B/9n0HEPyAqEp4z/ogesVTjsDquzFtmXAiNGpftMsRBP/aSdZnxgVprLyjqZVjwP2GMzzIlprEMBZlS43XLbKspMuFGQ82Y6tFos49jkfd8UHbIGWhctmCuSY9S3BY1Vcy6OkXGOUee8MNNL444ltdy19wyTITEhZDSbuOoeYnAaD57Q1TOsIUUvNzrlFKTniH6HboyaXyBXU8ssOkTLYIwUmTfCoTuy3u1gtXbh4TyZOBwOX+8SLdHZt4xV5tLhwJsJUMXjjUg7zw0WfSDDZO8hYDWYFrEiiEmdiXqrkdAzp+cbZcSyjSN6HZx+IqNOyL237npXRfwKBJPrmi5XdTc3ZT1KLH6Juct1w/vnrUNJptDYmb7mInqOkxjeJQ9d1lvwN4bgGwicg4SIzDWt2unGajQRstMGz8m/d3J7qJcz2/qpXh2XwIWbErDtPey6UuXc0plf6GTkYfRfS7W2OfRNDaGWoUfJBSMYGDONBgY7LC24KP5j8wnZlrouyLRLYtSRWu1JkO6Cdralmx6QnauYf4AEP/ATzEv3yBGGFcyAEfO+HDBgZIfnWikeWqx0yFiib/3640Xbf/C+NW0VWL5kllw0xZqgFCKfx9OwbButLLTWqCWUL8cxw929lNMr+bu6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END breaks dcssblk above
  ident_map_size
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END starves
  request_free_mem_region()
- [High] s390/mm: DIRECT_MAP_PHYSMEM_END crashes kdump reusing OLDMEM
  crashk_res
- [Medium] s390/mm: unaligned ident_map_size breaks gfr_start()
  alignment
--

commit 91c4cb9a35e4eea9d49e1b3ca7ac028d2977ae2d
Author: Muchun Song <muchun.song@linux.dev>

s390/mm: fix vmemmap for memory above ident_map_size

This patch defines DIRECT_MAP_PHYSMEM_END as ident_map_size - 1 on s390
to cap the pluggable physical address range and free memory region
allocations.

> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6d..32a13d6d43587 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size		vm_layout.identity_size
> =20
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This=
 is
> + * the maximum physical address for which the kernel can create struct p=
ages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)

[Severity: High]
Does capping DIRECT_MAP_PHYSMEM_END at ident_map_size - 1 break attaching
2 MiB-aligned dcssblk devices above guest RAM?

DCSS segments cannot overlap System RAM in iomem_resource, so on z/VM
guests with under 512 GiB of RAM they sit above ident_map_size up to
MAX_DCSS_ADDR.  setup_kernel_memory_layout() reserves space up to
max_mappable for them, which arch_get_mappable_range() exposes.

Because mhp_get_pluggable_range() clamps arch_get_mappable_range().end to
DIRECT_MAP_PHYSMEM_END, dcssblk_add_store() -> devm_memremap_pages() ->
pagemap_range() -> mhp_range_allowed() will reject every 2 MiB-aligned
DCSS segment above ident_map_size with -EINVAL and abort device creation.

[Severity: High]
Will this cause request_free_mem_region() to fail with -ERANGE on
contiguous-RAM s390 systems?

On systems without standby memory holes, setup_resources() fills all of
[0, ident_map_size - 1] in iomem_resource with System RAM.  Because
get_free_mem_region() searches below DIRECT_MAP_PHYSMEM_END for a
disjoint range, MEMORY_DEVICE_PRIVATE callers have no free space left.

setup_kernel_memory_layout() already reserves [vmemmap, __abs_lowcore)
for struct pages and modify_pagetable() checks end <=3D __abs_lowcore, so
deriving DIRECT_MAP_PHYSMEM_END from the vmemmap window capacity (capped
by MAX_PHYSMEM_BITS) would avoid starving request_free_mem_region().

[Severity: Medium]
Can an unaligned ident_map_size cause request_free_mem_region() to return
misaligned ranges?

parse_boot_command_line() rounds mem=3D down to PAGE_SIZE, so
ident_map_size is not guaranteed to be SUBSECTION_SIZE (2 MiB) or
SECTION_SIZE (128 MiB) aligned.  gfr_start() computes end - size + 1
directly from DIRECT_MAP_PHYSMEM_END without aligning down to align.

When a free hole exists below a non-2 MiB-aligned ident_map_size,
passing the returned resource to memremap_pages() -> __add_pages() hits
check_pfn_span(), triggering a WARN(1) and failing with -EINVAL.

[Severity: High]
Does lowering DIRECT_MAP_PHYSMEM_END to ident_map_size - 1 panic a kdump
kernel that reuses OLDMEM for crashk_res?

In kdump, setup_ident_map_size() caps ident_map_size to oldmem_data.size
(<=3D oldmem_data.start).  With a crashkernel=3D size below ident_map_size,
reserve_crashkernel() reuses OLDMEM for crashk_res and setup_resources()
adds it to memblock.memory above ident_map_size.

mminit_validate_memmodel_limits() then fires WARN_ON_ONCE(1) and skips
section setup for crashk_res without removing it from memblock.memory.
sparse_init_subsection_map_range() later walks memblock.memory and hits a
NULL pointer dereference on ms or ms->usage, panicking during early boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213033405.3936=
029-1-songmuchun@bytedance.com?part=3D1

