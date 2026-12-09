Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F15AC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akm3Ndf3
Received: by kanga.kvack.org (Postfix)
	id E0A1A6B00EF; Tue,  8 Dec 2026 21:52:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBAF26B05B0; Tue,  8 Dec 2026 21:52:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA80D6B05B3; Tue,  8 Dec 2026 21:52:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 951516B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:09 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 24CDE402B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:09 +0000 (UTC)
X-FDA: 85522920378.03.D786E87
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 65ED0100011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:07 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=akm3Ndf3;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784727;
	b=dRCLqXuUOi2NXync2pvyJ3Lio8gEsX5bRpefMDbLy0gQZAFj3kXcw/FvJAoFXgn7lv138K
	i2gCuLoSuC4XC4L0LjZtlwR+CXQXH70gRV6Q57EDRHBDfV31h9Mh/lihnfd2sFu2ZpYNML
	XP2ymTFGzLcwpLXOizLZE8uVtk9lMlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784727;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=;
	b=M/etn6mfCVeCtApoOShtln8JcF6aB7P2WZJJA8v8jy3GDp6m4RNw6pTTpsE9xZ55CzmjiW
	4ROIYBhA1EJQ6yEn0PmKklP25gmWpu74sQdVlnI8LLi7GjjSy1Q6j5i3RPg8jtFDoHRU1w
	du4Up9DlryGeFS1MHzB/OByXkIuWi1I=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=akm3Ndf3;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCAB0605D6;
	Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2991F0092B;
	Wed,  9 Dec 2026 02:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784726;
	bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akm3Ndf3YWm3k2PozWyWxwZ2q4k+YsBUK9vdPgbJ0PSS4D/F3JzEbZ0aDNgYHemZG
	 vNrg11UjojTayRriUZ5FiESmMAR6EqTEi3hKOwXnvvObCAz0zwMGhdL6t9fCE6HysS
	 d2bArWUy/YTbDx/HgTYD0bPccjKCZZah1z5ibNorNI9PuGLdJzkoEhji2uLkmSFpoN
	 57tLyesBy307q0fD9KptgO09T5+hscGRW++2qduPXBfm8ZF3IhcyqWgwl7QZiDHZFm
	 OqncG2lzmJeF+hJ/+REe8nkBfHyv9HhGoLeowFIcNKpDemDYgSt7zv7wTjiXDtO6WX
	 gbLkcOHbt4dqg==
Message-ID: <sashiko-outbox-257914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock
 instead of resource tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-2-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-2-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:04 +0000
X-Stat-Signature: 3b9dohkdt9wmo4aghkbfifkiqxp4c9go
X-Rspam-User:
X-Rspamd-Queue-Id: 65ED0100011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796784727-905781
X-HE-Meta: U2FsdGVkX1/nN2g/6aB3xs4jbVTiHHoT/MvExk8YH3/pcJHjBlw0YeQCEdDDN2KcWY9i4TmQVRFQ8XzfqlcLL+qvI8g+1zuNrRjeNix5lCn8lcyZoUgufFwVb2WW36J5vadX0UmxPJseNHxeqY8WWe81AihsvMmxh63kDb9j8K+HX6VqS4F6mm4wH9Gi8UhW/fWeZIij0vqnNCq/M1tQuYZyuNknlJGWPMPQu46d5OUr4X8Zb2sEvq7j9BuZvHgN1c1Pc0Vgrcfu5vux9M25ZvnMPAwkVr7IiJNmHmK+XS98/UHZAmUEMxyp5VEjTqf2QumkKqrL1eGcI+xHIwM1BzoL84F6mApEskWpcdpPzhRTQz8qt8ZgP9JxQcsykgz56lYQupHgvFQV4s8wd4s0sFH8mTaaM3WVEqdKuttTpdfqqCR8EzovVePjIKjc5IJHoZoWuIXP0+iUFu3E0rS7qn5aKbZh6RI1TquUI3d3+IK0A7TGuaBFXppxBPiw9vw+Gb5gkw6BrMcS+zWVjGl/5QPyxuirXkZEA09fq8eoBb8OsoZSpmJoz62Rwc7l87wY3h7F5F3g4pHe5oarSeeHg0q7pVQm5OH5sm4iKpUx9t2IsxTUgxJZfSpMy7JSLIn/kWCF2z82/3u0uV7YucJGQu1FHL62UQwjSUFs30XEI4wxxx+2J5CUa46v5jqrjSrapJwAI/ci2xPEwygTdJXjnHQWl3CHwfF1w0dl4ZHP7u8C+koiZ/wVbC17t62QkYJKUyV8GB0LfRC4aGLjd1rlOFNhP6hujqpFj/0NxtpDr/Z9XRBODs/nvKsO9pGpKf6lBrtdb2ebYvrWTqGRsSIV/Kh6Ka8bUlTjpEYSD8BLLTOtPq7Q4JiyJfJSWOf59Pd+l3Cx0hMqro2fTdgMlE1y7G1IeWEeHwHOPgBdJ3q50Ihmid7CU+cLWA58NdY1PvP6EDLpe+/cJ3xkRT2Jv2m
 PRSmgcKY
 XyZaywlYAxu2At7/kxYztI8ARHQnyDbFRrVCoNeVfP4T5Vt6Uy/KczuQKCTdtWXcm06GVICIqLhvNs0zupoRjOT86Shi1Vxzs+guqOqvaF9EbrLfGY9/ysaYsjH+i80YfxqtqBV3NfGBxIhqwr5U0pBauI1x2ly4dyZQF3BqgRpJ1Zc8WVh/jyLDHJy7ONDoW0veYWqq+ohH4/u5jREXbm3Lw7amfhLMjmdogKZ9nfBR0DxSPkTjf2E6PRWNKIlfP9NVSeNFynLPm+ai91GEU6auDWQaHyoKLgJXXHoZyi8dcVHtO8tqd+8vHm215bfofwYpc5i7GaRda6DlspbaG805B2NuuSjW+clg3NlhDnunWA569/4zZMn8KbvCOueh0QMMxIEg/Wtzq6sFPjd38OjbK60oe+fbeeKeohPGJ6i4HyWoYcQz08wdO8BmlpZupGbbnVIwPsSCR8dnmhBnsXYNt8WP7m/0L/dFwiCgsfTB+auxUO3Ke20aws+7ovPb4ZSNd9Zr7BY2sCNGx/d3Sc8PhZPtHE3EK/uEygYyMxT5TdLPwfE8J6oYicPdmgUUXztNIgX9njiDBOr1eCknErA5hz/adSpOP8AGZKqBjylvw4IYE/7ZneJE9sc2CS52+7OMUGwBaRHaxXfB3M4zeB+vLjaruLk8dQMvQgW4Ios6UQcUZGBykX3y4N0Rr9lB+icY3l/lakc/TOTWIKp12wpyCJc1aU+IPthFmzTKkib4MMDn5pW4Al81IbBHbgWTmMesHlr8UqwO0+GZmBkxZ+/Zs35jhpLuM3ICqjSDvRSNkUQ/4izyeIMMp5Uo/RNrM29EaC7ZnzzIj3FbDV+I5nwgbctAfgxeW3fspIUThtsWJ5OrIumk/sfg+54by9F3lK983NtdYpoaZrwjHCIxxhHk8rXrFU5IhjNRebhqsL8ZCj7iOtMnS8dMlcMUB31iZZuJ5LfsAtcFNS76nZn2KlnPqy9+Y
 EzeXAqbL
 /0821YwwHX8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: arch_crash_populate_cmem() omits inward PAGE_SIZE
  rounding
--

commit 49bbc3d71715bdf234380df330ac72335a1c7512
Author: Wandun Chen <chenwandun@lixiang.com>

riscv: build crash_mem ranges from memblock instead of resource tree

This commit switches arch_get_system_nr_ranges() and
arch_crash_populate_cmem() from walk_system_ram_res() to
for_each_mem_range(), and selects ARCH_KEEP_MEMBLOCK when CRASH_DUMP is
enabled.

> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/m=
achine_kexec_file.c
> index 26cd2a8bd0cd3..dad7f02365d3b 100644
> --- a/arch/riscv/kernel/machine_kexec_file.c
> +++ b/arch/riscv/kernel/machine_kexec_file.c
> @@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage =
*image)
>  }
> =20
>  #ifdef CONFIG_CRASH_DUMP
> -static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
> -{
> -	unsigned int *nr_ranges =3D arg;
> -
> -	(*nr_ranges)++;
> -	return 0;
> -}
> -
>  unsigned int arch_get_system_nr_ranges(void)
>  {
>  	unsigned int nr_ranges =3D 2 + crashk_cma_cnt; /* For exclusion of cras=
hkernel region */
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
> +	for_each_mem_range(i, &start, &end)
> +		nr_ranges++;
> =20
>  	return nr_ranges;
>  }
> =20
> -static int prepare_elf64_ram_headers_callback(struct resource *res, void=
 *arg)
> +int arch_crash_populate_cmem(struct crash_mem *cmem)
>  {
> -	struct crash_mem *cmem =3D arg;
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	cmem->ranges[cmem->nr_ranges].start =3D res->start;
> -	cmem->ranges[cmem->nr_ranges].end =3D res->end;
> -	cmem->nr_ranges++;
> +	for_each_mem_range(i, &start, &end) {
> +		cmem->ranges[cmem->nr_ranges].start =3D start;
> +		cmem->ranges[cmem->nr_ranges].end =3D end - 1;
> +		cmem->nr_ranges++;
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can arch_crash_populate_cmem() now emit sub-page-aligned ranges into
cmem->ranges[]?

Previously, init_resources() rounded System RAM inward to PAGE_SIZE before
walk_system_ram_res() read it.  for_each_mem_range() returns raw byte
boundaries from memblock.memory, which memblock_mark_nomap() can split at
sub-page offsets (for example via arch_reserve_mem_area()).

In the capture kernel, process_ptload_program_headers_elf64() rounds
unaligned PT_LOAD headers outward to PAGE_SIZE, so copy_oldmem_page() maps
and reads partial pages shared with adjacent MEMBLOCK_NOMAP regions.  This
violates no-map semantics and can fault on PMP-protected regions.

Rounding each range inward with PAGE_ALIGN(start) and
ALIGN_DOWN(end, PAGE_SIZE), and skipping ranges where start >=3D end in both
arch_get_system_nr_ranges() and arch_crash_populate_cmem(), would preserve
the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D1

