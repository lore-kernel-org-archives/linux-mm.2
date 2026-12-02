Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E59B606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbLCfqbK
Received: by kanga.kvack.org (Postfix)
	id 718986B05B5; Tue,  1 Dec 2026 21:34:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ECA86B05F1; Tue,  1 Dec 2026 21:34:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 541BA6B05F7; Tue,  1 Dec 2026 21:34:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 176826B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:34:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ADFA71A018A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:57 +0000 (UTC)
X-FDA: 85497475434.01.A630EF8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 284EE20006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JbLCfqbK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178896;
	b=BfyXUV59ew0osbhLJemvNaeTP8On7M7/xERUNAJiqXB+I+mvcSRE+atkqhxSpOylYkMNlV
	WM6WBhaVSEvIVhHezB9hUGmUIqh3iOzGm0Grimyj3kyLa4H7vatIgPANsD4CUzAU45fOB1
	8k6TrlDEj1Fa34ZBi+WuH+7xCzWnNmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178896;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=16VpngLhEsz69ovQowqdSn4pRunRiERgwCWLqNgtzhM=;
	b=USoCRT7vm4GOaX8H8W4ecAXUAkaRjwFHEnwE4I4fa4t+vw8uDqKuqp+weK1v/IxwG261IF
	EKdS6HEtHKk20hKLWeAi2+p+bh7eDoCMC0D3Q6tVugYvn4VDdadrZGfeECDoQAWWhLyT3l
	9q44efvXr/rg5zLY2NGoRCkHFjKRm9Y=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JbLCfqbK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C023C61FC6;
	Wed,  2 Dec 2026 02:34:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1A51F0089F;
	Wed,  2 Dec 2026 02:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178895;
	bh=16VpngLhEsz69ovQowqdSn4pRunRiERgwCWLqNgtzhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JbLCfqbK6sZ1QAJG3NO5HAYq6cgwXZIhG9ptoKD4kXLZKWUWB/nX2DhNe2PcTZh5e
	 QT/qhvk2LTUei0KksSM3clAhHZGU+iUIaNR7/ngoBGEI7FV4ELhC2j6AmpMKDJKOEo
	 NUXLbTxmfINQLPQG+p7rpgCMVIiW6UvJpamza7uUccGd/9aaTNsGHt802WRcV+k7Z2
	 mb+AgkAeXcRsSE5WhumYYg2bHNNaAHbArcSfqgcfiN+sQ/4Tmk3yXOmjUFmAsMiggK
	 f1gNnh30N2CTUGntlZQikQfaUntMNZmKV2su2IVSeKCURMmM99g5cC1IBgb7SOvBhU
	 YrJSJn2BMxTVg==
Message-ID: <sashiko-outbox-244703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 43/43] arm64: Enable boot-time page size
 selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Marc Zyngier" <maz@kernel.org>, "Oliver
 Upton" <oupton@kernel.org>, "Fuad Tabba" <fuad.tabba@linux.dev>, "Joey
 Gouly" <joey.gouly@arm.com>, "Steffen Eiden" <seiden@linux.ibm.com>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Zenghui Yu" <yuzenghui@huawei.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, kvmarm@lists.linux.dev, linux-mm@kvack.org, linux-efi@vger.kernel.org
In-Reply-To: <20261201015240.1017259-44-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-44-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:54 +0000
X-Rspamd-Queue-Id: 284EE20006
X-Stat-Signature: wqy84qcb1ujrkw8h1wpnawkj8ts7wfx4
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796178896-221196
X-HE-Meta: U2FsdGVkX1/VG8n2atmXqaqP2lcZiaa11RtAHQmwarVH8EzDTZu6+m1/aZOah5kDqChmZzaoEiCB3V+2ZATZXvZI3bXXXgMFmKhezlcZkerNECG4rrHlJRAfEsgqHYaO96NQ62B5uQufpDSd92ViUJjtGMbuo1rUX+hpm2ciNiOvKJdexI5VNIdF2Nwc3RlKmV2yqL79bqUjOitblr1x2amQ+iUv9tR0gcd69HalseEa3XZNwSh3cuC7o1ap502BCvhVUsevXV7xRRo5MPIOtfGBapAM92j4y1rOh6q9qcup6AEr4FZASiGWhnpf3pn/XmDdO0eistshndLPSvyCN4gbdbGty3a7tdhabZ5r84U0I9oy/3S56hvvWHFO+d35R6zNttwCwItAf1JDdAUHQK4UOhjI/d4ML4j0xm8+X2uqEGrCNUyZVJN13jQr2IVQXQUK2Ilze2FonBlJ9i+JbamewVtkABPuRJhBsgq4ANsrvopFE7kDyI0kbj26CeEwU2ptk39JWJViz21lyt/7y6oZCG08aQ1qeHJg7xiU9GEsAGeEoTURfv0oHQMysGPu0y3yyAPN/UHhmqC9twCr7Jqi/tN0NzwC68qpXtEOlaX97ATXt8FFzW9J9JLxexxkUgLDQWgDmQ8x7ncE/tGkERH7QokAtvIuhLiKvRZhOprEEwz0gFcLwmFAl1Zh0dgxvktzwxfwpPI1kdIrdfTAX3NNIifFxu2kpaw5UZak2KG6HnktdQ5C6FdgOm6N84rMFPMl25A8yOpBM3FiMU4H98mGXV1CkwQBA+KbjwJKT0pUsDSXBcTLBf7QPtEkgge7hOobwuliTuTut8xZ6eaj53d+hapR9sYJft9xjUJ+BBtNvu3w/pHK9kJXuLJip6YAoPMtDD4vKF/iIj5CwUSthvbk3aTCNdEwFSr1DnC1DVv4ZwH0VJD6d0gukoBiKRyF75s1umGPAXBJohx0/to
 PXv+wBCu
 Xsg9MfOxy2lT0e0Mxqzw/eb6bBYeepVzI+b0lwXjQxHEFEuC6B8GcOwTEYmkhXv3tNmgoFXOoVTEsgf342xZnq04tXVQaDoOyW4/SYzuKKg2LnGtnPDuoSsGtrorr8hyhhwOXP9X7Mt6fDT7YztixQfthlgeja960uRN2p0oH/kUfDgw2gu6Mft0YWWLlcSI7tT+vDyQ/S7vOBguP9Zhuotw+4XYYW/g8Z063m4cSP69AXExx0OHQc2o+srfg02jVjz0s/EJxz7sFAyww6i26Bk26zhk8ARTdda58BvlRtDI1BIrGkKRQPic+ZtnvcVcdoD8KtJNR5MMsCWjHNW8pVeYrSManovFjoVMrBA+x7tzfcR0hJqmQBsakJq8tvFEKLFh4aYMXz8C4JJuawILBiBgYfqOFH1bfPMHCCj7mTHQqZ+/c91a9FcC4Jpaf1qMT8Vnbmf434RLeLFUKWO/3693uP+Iro6C1bHX+FlNaJ3OAt0FW8Z5p0M400Zs6D4j5isYLgTG+HE/uJrStnSr20+DHuTlt4WFZb+r6vlx6oeQrYCTZHr2RPF7piuLHGYDnGlW/i+x1ZeRTIfCreRSKcJLHRMZKP6oSUSlZVPaP1hB3IwD7eEg9hLhLGRfXo0V/q0sHgjkK6pvT0UaSGaPnblCMwCHY8l7CdTZRiEgRTsOmnTKCXyq/zRzU/t69+No+VJv8sYi1cT6L/zwnm+Dj/mi87hmmxfBgdU0MFpiYSheEnXWushPwruV5Nt/jCD7Dd/KNxRz3VUMJLI7HehILF03do9wg2q1gyqBNCiScOzSw/ut2dDW9HwESaH1bxF8+SbTZt3HLoz3YTLkjCqc4a9exXoR8AQidliBhzoyRK8yYYgji8ADrkrh8hg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: Kconfig ARM64_BOOT_TIME_PAGE_SIZE defaults VA space
  choice to 42-bit
- [High] arm64: non-constant PAGE_SHIFT and PAGE_SIZE break build in
  core MM/net headers
- [Medium] arm64: Kconfig ARCH_MMAP_RND_BITS checks ARM64_64K_PAGES not
  PAGE_SIZE_64KB
- [Low] arm64: mm: missing linux/export.h include in
  arch/arm64/mm/pgtable-geometry.c
--

commit fdde9968b708f81560ecc9e1237491977b2dbeed
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64: Enable boot-time page size selection

This commit introduces CONFIG_ARM64_BOOT_TIME_PAGE_SIZE to allow choosing t=
he
4K, 16K or 64K translation granule at boot via the arm64.pagesize=3D command
line option, resolving page and page-table geometry macros through runtime
ptg_* variables initialized in early_map_kernel().

[Severity: Medium]
In arch/arm64/Kconfig, around line 319 in config ARCH_MMAP_RND_BITS, should
the 24-bit default check PAGE_SIZE_64KB instead of ARM64_64K_PAGES, matching
ARCH_MMAP_RND_BITS_MAX and ARCH_MMAP_RND_COMPAT_BITS_MIN?

When ARM64_BOOT_TIME_PAGE_SIZE=3Dy, both ARM64_64K_PAGES and ARM64_16K_PAGES
are n, so ARCH_MMAP_RND_BITS falls through to 28 instead of the 64K-page
default of 24.  When booted with 64K pages (PAGE_SHIFT =3D 16), arch_mmap_r=
nd()
in mm/util.c shifts a 28-bit random value by 16 bits, randomizing user mmap
bases across 16 TiB (2^44 bytes, one bit below ARCH_MMAP_RND_BITS_MAX =3D 2=
9)
instead of 1 TiB.

[Severity: High]
In arch/arm64/Kconfig, around lines 1608 and 1661-1674, does enabling
ARM64_BOOT_TIME_PAGE_SIZE cause the "Virtual address space size" choice blo=
ck
to default to ARM64_VA_BITS_42 instead of ARM64_VA_BITS_48?

ARM64_BOOT_TIME_PAGE_SIZE selects HAVE_PAGE_SIZE_64KB (enabling
PAGE_SIZE_64KB=3Dy) and disables the choice's default symbol ARM64_VA_BITS_=
52.
Because ARM64_VA_BITS_42 depends on PAGE_SIZE_64KB and precedes
ARM64_VA_BITS_48 in the choice block, Kconfig falls back to the first visib=
le
entry and selects 42-bit VA by default, even though only 48-bit VA is
supported:

- With 42-bit VA and 64K pages, ARCH_MMAP_RND_BITS_MAX defaults to 27, so
  arch_mmap_rnd() can shift 27 + 16 =3D 43 bits, exceeding the 42-bit user =
VA
  space.
- With 42-bit VA and 4K pages (ptg_pgtable_levels =3D 4, PGDIR_SHIFT =3D 39=
), if
  KASLR places the kernel image in the top 512 GiB of the 2 TiB kernel VA
  range so it shares a PGD entry with the fixmap, early_fixmap_init_pud() in
  arch/arm64/mm/fixmap.c hits BUG_ON(PAGE_SIZE !=3D SZ_16K).
- With 42-bit VA and 64K pages (ptg_pgtable_levels =3D 2, where ptg_init() =
sets
  PUD_SHIFT =3D PMD_SHIFT =3D PGDIR_SHIFT =3D 29 while __PAGETABLE_PMD_FOLD=
ED is
  not defined because CONFIG_PGTABLE_LEVELS is 4), __flush_hugetlb_tlb_rang=
e()
  in arch/arm64/include/asm/hugetlb.h matches stride =3D=3D PUD_SIZE and pa=
sses
  TTL level 1 instead of level 2 for PMD hugepages, and huge_pte_offset() in
  arch/arm64/mm/hugetlbpage.c computes pgd_offset(mm, addr) before masking
  addr &=3D CONT_PMD_MASK while pmd_offset() folds to the PGD entry without
  using the masked address.

Making ARM64_VA_BITS_42 depend on ARM64_64K_PAGES (or !ARM64_BOOT_TIME_PAGE=
_SIZE)
would keep 48-bit VA as the only selectable option.

[Severity: High]
In arch/arm64/include/asm/pgtable-geometry.h, around line 26, does replacing
ptg_page_shift with an extern int variable break compilation in core code
when CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=3Dy?

With PAGE_SHIFT defined as ptg_page_shift and PAGE_SIZE as
(_AC(1, UL) << PAGE_SHIFT), building with CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=
=3Dy
fails in two ways:

- Preprocessor directives that test PAGE_SHIFT or PAGE_SIZE, such as
  include/linux/mmzone.h:2002 (#if (MAX_PAGE_ORDER + PAGE_SHIFT) > SECTION_=
SIZE_BITS),
  include/linux/netlink.h:272 (#if PAGE_SIZE < 8192UL),
  include/net/page_pool/types.h:56 (#if PAGE_SIZE >=3D SZ_64K), and
  mm/memcontrol.c:2118 (#if PAGE_SHIFT > 16), evaluate ptg_page_shift in #if
  and fail under arch/arm64/Makefile's -Werror=3Dundef.
- File-scope and struct array declarations sized by PAGE_SIZE, such as
  union swap_header in include/linux/swap.h:121, str_dup in
  mm/huge_memory.c:1172, and kasan_early_shadow_page in
  include/linux/kasan.h:53, fail to compile because PAGE_SIZE is no longer a
  compile-time constant.

[Severity: Low]
In arch/arm64/mm/pgtable-geometry.c, lines 6-32 use EXPORT_SYMBOL() without
including <linux/export.h>, which triggers a warning from scripts/misc-check
at W=3D2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D43

