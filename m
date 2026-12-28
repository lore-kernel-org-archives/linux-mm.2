Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96F30606A692
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 14:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWEP/xkA
Received: by kanga.kvack.org (Postfix)
	id 88AD96B00EF; Mon, 28 Dec 2026 09:56:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83B9E6B05B0; Mon, 28 Dec 2026 09:56:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7517F6B05B2; Mon, 28 Dec 2026 09:56:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3F3D16B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:56:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B4C0F120666
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 14:56:50 +0000 (UTC)
X-FDA: 85593693780.28.EED645C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id F34531A000E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 14:56:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UWEP/xkA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798469809;
	b=KDbAEjL6dNUtcPo39o8MqMgfcQtQay4GCm3Nr4UqtBfoESGIu4u47IF5nEAw2xUV4ZhAtu
	4vSSVBno/hsAJffRKkYBRhoZpHrUN7Nhfl5835KZ0mX5ixxhmu3U+E++J7WImHW9GQMlTh
	O+E0jz2Yq3OcLAH2+h2tyUmQn2eIh74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798469809;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ny89HI7i9AstmWpyDpdZM0DBxalmGm1y9NNzhnlgYR0=;
	b=s/CUGE4bn5eJVYgB53q3LzR7TIzuYjKhy6s6NAvK+gDsvtMXtOERoXB0nvkGv8xcPS7ORo
	5U2b5PDotNm+BQ3ERlSMLiouEYOQz14ia4gyTSDC9RUKKLy6o7qG6vwa03NwSL9Fc4quI0
	kQWkAPbVOjCAkGSaY2UESj1tLWELFnw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UWEP/xkA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFAFA415DA;
	Mon, 28 Dec 2026 14:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261CA1F000DA;
	Mon, 28 Dec 2026 14:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469807;
	bh=ny89HI7i9AstmWpyDpdZM0DBxalmGm1y9NNzhnlgYR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UWEP/xkAghjk8lBkbdJz+MG3v7eaLENGkxhm09g6CtHdxbmUUke3w0lNkVA4yt8SN
	 NA77BUNrBxZv8r/5jW3DgwSz8LZ+6xkY22tvSvVWOpUL0h77e5t7pbdc2oHdF7Gbhg
	 stCxSD8gXiGrIlr1zEGEKt4K7rhIsgDGZka5tqj3HWTqZzI/uxtEA1NLSDIqWvXXoO
	 BWkpeUJsNLybCujhjxFyYg6NgRuYwNEi3ohq+rnc8N2M8Z0rnWSoYvrTM8rIGy7SVu
	 XpLO7LWK90snXe7ClJdDa2iWDTZJDuMBj5UVBo1YlLMcK5O59oPVpUMA1BljdUKpj5
	 bCwMlUm+Foj9w==
Message-ID: <sashiko-outbox-290556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: hibernate: clean and invalidate pages to PoC
 across snapshot and restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Pavel
 Machek" <pavel@kernel.org>, "Len Brown" <lenb@kernel.org>
Cc: linux-mm@kvack.org, "James Morse" <james.morse@arm.com>
In-Reply-To: <20261227-arm64-hibernate-poc-v1-1-244055d0b6b0@how.dk>
References: <20261227-arm64-hibernate-poc-v1-1-244055d0b6b0@how.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:56:46 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xe7dkdzckn6sim5rpf86rc1bs16kp7dx
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F34531A000E
X-HE-Tag: 1798469808-832655
X-HE-Meta: U2FsdGVkX1/C8ljNZEkPp0tNMVL5puXDjBmBn7bsULjOqpAn5+M8kNgeY6HAFuTw8p82QBnSeaTnPI4YsE+n632QhF7nBJiiRKjy7EsZqiilq1CvWaPiE4tQrwwI4qeL+i3zThgq7ke/4S+7uzjQ9jVlkX0AXJVlKajDwyrPXl91WMyMf1Xm82FVLbn6TosWTaXRHgEJXHezA4DOOe2VdGO36DTYzHP8O7nkE62vY9g6mU2daqaFBmZX4EpSmiUPuOSnObCFRmIrJs+V46+ok0na2UZjEpCoyC4gxf516OJCSZ8v1z//tvD3BgaohWjGFzXM88m4xLfvxkYgxuDTlpSVsXZAHYxroK0NqENr+JpDIxIZcbeMDCSqc/LiEJut+HOpArqMOH5W/itAzX972UqCjE7t9e9DI3uZaoJzc7Soun5qcsxykznDQOBxxczwLptlY3o1LrALIS48xtoWiZ1b1d9WYCguPwPqYgRU+7klRM8eM/a9ub0ebPTwl4jyIT6aM9w7mpxjSCxx+7HjmrtqdYxIDKfBJBfbxIfmNJMX5YPIOKQR76Zs17oTn7BKDDfShK7JVhxy5F75nP0dfPGYUO2eCtu8VKHtwiankWp4Ql+IxdByVbxEdsaHXbK+McL1KdS1oHP+2x9B6wnKRcK9FwnbfX2xXGqqvYG1NCQBjTfJZVHXW+YhwBXl9zVgRRJnAofNHKtBcW2StTwXpstODlB1yUrv1Rm8b8CYNvFWp8zyiWudhpyt0PsWXh4tpgmHGvhn49YnDPzB/ERtyJuMwERdy6tJfdmP76Hh14IsGlf0hcGY9dLz2usoRvcImKJX4a1XuFSVn2+mpo36u23wbonYIskfD8zmyRwaXUIeblPozRMZkUHqdUHaHSVtIVcngsAw39RcuY43E8U8UFn9iW/AMKJPEXATzCb2WKsvJ7fk4EtDm7vqQjrC3RA669q7aEhsUWDMgDkclOS
 lwzCKDJ3
 8fxGpviDKMjw1WUVwqL2u80qY6OPxOmocz3QXy6aR380SCqm0hU31EVZUwo51Q53lDr7+uQLTcSZP1NxSh1DBj+w3Fy5x8GcGDZ5qmYJ1I3oFBVI4auA5j40VLvYpFy03IqZ083KjH3lC/NhaO/vQiGWQTTsWeNrakYQp+jMYEmCZzrUn+E3tijUHjidNb2Y6755lbe7GLPZfc5tyWJIfhQokVbFdVjCgdqY+2Z975UJorAxkx/Kskp5aw7x2YklI3/IU9vhr7wWl/KLeIx8qIwAVsihPozapiLtosOZquOr4qfjo9MLqZ8T4w4a0XzPTpoYuPyVG0iW0pTTmawJ0vTv4NUSc7wpMD5mbvvwZCAWTjtZHtHoGkPbL/9NzVC9CeQCBu9643X0wZe4rDeP0dO/1njCMX3rKdrb+82dDG42PHBy7WiQYOYZDwXYFbOXkPQr731mI+xJ7X7+jzdlR0rFS2HBkIlNZd1cnjU5PDeSMzrsgO20GPZV4m2sHfm6AHpAzl/sMKOS6rgXETuwfayv+dp4wCtiXl5/Rz4qkfKri3H/DsdjCQtUFcM3hIXHoiB4R+ehRx9p9HfMUMJzNT2HaoPif9yfMgTOnALf6tBVmLFnJNuHLHHMubea9uaGZJcusf4kViQf8d2eJpaOFaiqIx1Z9UwaKN/T3Ff9xYNvSxqk6N7aHnuF0GX3KRl4SwKm4lInjKNHxIXsSK08wjRIcMtYfXwDKDqprE21/V2Bn45mo/sYqaLLI4rGR7HKdFV4y6yVRcNLZG+qHCGVhiIwusQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: hibernate: direct-restored and zero pages skip PoC cache
  flush
- [Medium] arm64: hibernate: open-coded dc civac loop omits
  ARM64_WORKAROUND_4311569
- [Medium] arm64: hibernate: per-page dsb sy and PoC flush in
  safe_copy_page()
- [Low] arm64: hibernate: missing Fixes tag for arm64 hibernate
  introduction
--

commit b5264898484f65c675311f6196f7ad515d5998d1
Author: Peter Favrholdt <linux@how.dk>

> arm64: hibernate: clean and invalidate pages to PoC across snapshot and r=
estore
>
> On arm64, pages allocated by drivers and mapped as Normal Non-Cacheable
> (MT_NORMAL_NC / pgprot_writecombine) or accessed by non-coherent DMA
> remain mapped as Normal Cacheable (MT_NORMAL) in the kernel linear map.
>
> This causes two cache-aliasing hazards across hibernation:
>
> 1. During snapshot creation, safe_copy_page() reads pages through the
>    MT_NORMAL linear map, which can hit stale speculative cache lines
>    instead of recent non-cacheable or device writes in DRAM.
> 2. During image restore, swsusp_arch_suspend_exit() copies pages through
>    the linear map and only cleans them to the Point of Unification (dc
>    cvau), leaving restored data above the Point of Coherence (PoC) and
>    leaving valid cacheable lines allocated in D-cache over MT_NORMAL_NC
>    buffers.
>
> Add a flush_dcache_hibernate_page() hook implemented on arm64 via
> dcache_clean_inval_poc() before safe_copy_page() reads each page, and
> use dc civac + dsb sy in swsusp_arch_suspend_exit() so every restored
> page is cleaned and invalidated to PoC.
>
> Signed-off-by: Peter Favrholdt <linux@how.dk>

[Severity: Low]
This is a bug fix for arm64 hibernation cache maintenance.  Should this
include:

  Fixes: 82869ac57b5d ("arm64: kernel: Add support for hibernate/suspend-to=
-disk")

[ ... ]

> diff --git a/arch/arm64/kernel/hibernate-asm.S b/arch/arm64/kernel/hibern=
ate-asm.S
> index ef8c0b926dcb5..00e13bf18e7b8 100644
> --- a/arch/arm64/kernel/hibernate-asm.S
> +++ b/arch/arm64/kernel/hibernate-asm.S

[ ... ]

> @@ -70,19 +71,23 @@ SYM_TYPED_FUNC_START(swsusp_arch_suspend_exit)
>  	copy_page	x0, x1, x2, x3, x4, x5, x6, x7, x8, x9
>
>  	add	x1, x10, #PAGE_SIZE
> -	/* Clean the copied page to PoU - based on caches_clean_inval_pou() */
> +	/*
> +	 * Clean and invalidate the copied page to PoC so non-cacheable DMA and
> +	 * driver mappings (MT_NORMAL_NC) see restored data in DRAM without
> +	 * stale or dirty linear-map cache aliases.
> +	 */
>  	raw_dcache_line_size x2, x3
>  	sub	x3, x2, #1
>  	bic	x4, x10, x3
> -2:	/* clean D line / unified line */
> -alternative_insn "dc cvau, x4",  "dc civac, x4",  ARM64_WORKAROUND_CLEAN=
_CACHE
> +2:	/* clean & invalidate D line / unified line to PoC */
> +	dc	civac, x4
>  	add	x4, x4, x2
>  	cmp	x4, x1
>  	b.lo	2b

[Severity: Medium]
Does this open-coded dc civac loop miss ARM64_WORKAROUND_4311569?

Under CONFIG_ARM64_ERRATUM_4311569, a write followed by dc civac needs a
second cache maintenance pass so non-I/O-coherent DMA agents do not read
stale data from DRAM.  Using dcache_by_myline_op_nosync civac (as
arm64_relocate_new_kernel() does in arch/arm64/kernel/relocate_kernel.S)
would pick up the workaround and avoid duplicating the loop.

>  	ldr	x19, [x19, #HIBERN_PBE_NEXT]
>  	cbnz	x19, 1b
> -	dsb	ish		/* wait for PoU cleaning to finish */
> +	dsb	sy		/* wait for PoC cleaning to finish */

[Severity: High]
Does swsusp_arch_suspend_exit() miss pages restored directly into their
original frames?

In kernel/power/snapshot.c, get_buffer() returns page_address(page)
directly when a boot-kernel page already matches an original image PFN,
without adding it to restore_pblist.  Since a freshly booted resume
kernel occupies little RAM, most restored pages take this direct path.

Restore paths such as load_compressed_image() and the zero-page memset()
in snapshot_write_next() write those frames through the cacheable linear
map with no PoC clean-and-invalidate, and swsusp_arch_suspend() only
cleans startup and hyp sections on resume.

After resume, non-coherent DMA and MT_NORMAL_NC mappings (including
userspace writecombine buffers) can read stale boot-kernel DRAM or be
overwritten by later dirty cache-line evictions.

[ ... ]

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index 69e526319f288..66bd534e6d4ae 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1445,6 +1445,7 @@ static int safe_copy_page(void *dst, struct page *s=
_page, bool *zeros_only)
>  	err =3D hibernate_map_page(s_page);
>  	if (err)
>  		return err;
> +	flush_dcache_hibernate_page(page_address(s_page));
>  	*zeros_only =3D do_copy_page(dst, page_address(s_page));
>  	return hibernate_unmap_page(s_page);
>  }

[Severity: Medium]
Does calling flush_dcache_hibernate_page() here add a full-system dsb sy
stall and cold DRAM read for every saveable page during snapshot?

copy_data_pages() invokes safe_copy_page() on every saveable page with
DAIF masked, and on arm64 flush_dcache_hibernate_page() calls
dcache_clean_inval_poc(), which runs dc civac across the page followed
by dsb sy.

On multi-gigabyte systems, this serializes every page copy on PoC
completion and invalidates ordinary cacheable pages right before
do_copy_page() reads them, regressing snapshot time.  Batching a nosync
clean-and-invalidate with a hoisted dsb sy (or limiting PoC flushes to
pages that need them) would avoid stalling every page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-arm64-hibe=
rnate-poc-v1-1-244055d0b6b0@how.dk?part=3D1

