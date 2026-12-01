Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1C17606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys90zwBB
Received: by kanga.kvack.org (Postfix)
	id CDEB26B0636; Tue,  1 Dec 2026 12:49:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C68416B0667; Tue,  1 Dec 2026 12:49:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B09646B0637; Tue,  1 Dec 2026 12:49:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 873B36B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:49:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1836C1C3C92
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:49:32 +0000 (UTC)
X-FDA: 85496151384.26.587654E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 38C711C0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:49:30 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ys90zwBB;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147370;
	b=hNjil/rZTyevtee+I3vkzjiJwJ7GglNlcLzX6pBBUBP5KqlGK866PsbnWwYgEWbo4gv/gO
	O+QbXauyURiyh1tOty6nVgcP2n1f/ikeb0AB0UJ6mhdy1QAXkjAIJY6rkdQ4uTFbJoYaVq
	MN7AURxpTrHVFt5V+yJnxOa7LQmgiwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147370;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RUTOu9g6cx+f5t97lWtRmRYuz/lV33ekzVsF8UQFdsY=;
	b=ymXATeJd20IgMBjiSuONsqhvI/kzZVZbvqxKqgOvWgTwBv1QiNA6FDoeQHWyexuMwWbuuA
	y79EBVTxc9ObX8jlx/p2W+JHoNPTMuOCc2oqElo6GM1W1HG+gdm5SGy561wa2ay3G+3mVk
	Rki840FS39mJ04sbSTuHFLroHKlwiX8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ys90zwBB;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6147D406DE;
	Tue,  1 Dec 2026 17:49:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7A01F0092B;
	Tue,  1 Dec 2026 17:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147369;
	bh=RUTOu9g6cx+f5t97lWtRmRYuz/lV33ekzVsF8UQFdsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ys90zwBBFy67wefLb22rzOLVBmERn7HOj04UR0lTlf9R97c/cbo7s6jrxHr4G2mO0
	 KmLMiP6tQv+rR3KWMcJ6g+CzAn0ooiOs4lJkaDOX7oN07hQffNBml9Qw+/MU+zweL2
	 C3wHGF89MhZrnO3LZY27l4NJ4/4U2onvDucRQfjWgzRWuMDsJuGHuuytHILik/FFwc
	 HAu43AizWUsuPRPfZsweUBx7gOvT/Q6xJLCWIKZRwb5rKLTndYDllEL7dIAi67GpnJ
	 pLfY+HtnMMyNE0HBJqvDOKIo7t0Ky+h2BKyFyhghKTW/VUq5k0B0+ctNTHcqu7XLcR
	 csIUXSD4VltPQ==
Message-ID: <sashiko-outbox-243896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org, "Sohil Mehta" <sohil.mehta@intel.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:49:26 +0000
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 38C711C0012
X-Rspam-User:
X-Stat-Signature: pcyzwzqwskg6ahihbc5w5eyxiod7dubd
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796147370-32923
X-HE-Meta: U2FsdGVkX1++JyZ7CkDtd2idm5GeQh1UBItwx+Qbx+jK0EfTsMDrGpLenoR2tpWPnvwc6CMNE119qiD/7k15U6+hrGR04iUTzn7GR41Jg46ZpF3QSCqjlF3TUf6/aam5PUtUcWAy9S7iz0MY3PsnFRa7EizMxPsWiqPOPISAQUjqa519AuXMNnjeIcK9EXetRJK+vtXjN0xRivkZAviRohQeJ2xv17DxlOtLaFKIs9B+Sl73s1vlvcApi+0ddDbb4VkUFHOVj3ZBziRjq66d72d4oCb/UCefLdHk31D+cmpGcGO+ggGjSIwypI5W960kxnrM5g1rQXLnBDfn8KZh08TraYXG0ByCAw5CVEBq5GT8L2vnC/BLag16RNVD8sRPFF5e62kTGPUsJWP4DQnuxi4V9AcEd0EdtOJfGTKed7O6EhLXRrjtRVDLdZXpdYEef4KzPhfyOOKaFnbeX2CP+vcOE/GGRBe+gLEJHvJyOPFCpdyhj77/Kd2Y0RZtpILvdCvFFFzxn04hjhgsyKzejqbKcwJKHwRodMkHMJApRABxg6BNMRR+oNtc9D0W4Jbtzrn+RuJ0AGFqjzWzuGR9bY3qdScO9nuEGftP0rpyZBE5kMAgzuby1klOJP8jn4taVWH8ITzTD2gnMzXvRXQrysB21KF4GButwjFwDAsfe1Eq/V4IirsWP05v2tFDGyMT9ubPyYf8i+XQVvmz0CLSmpHwd4MbOHtijx4Wm42FybGE/foAsDmXMFDj+OhBbzjVllSy9fvDMzGjyy5XL00lHsmvIc3s+AI/T85UJ0s3kX3etHyQ5qdNHiYdh0i+LW1bSfok6jBQfV73wLWacUAQTxyyzxJieNoIkn+k6uGDSW9G1s2lPa+7y5sh9A7BZY0f0Z+Qm53wTUwh5B1NVckXvrmA89KTjAAhdr8Sf+wR4UBzxzJrDy86pcuuioo75KcxVUD+gTUySd5aOINuuRL
 DY3Rgadr
 QI2LpU7VIxuK4zfFCtrZlQljslBdOBUmDBS1fJmwXNn+YVSCwfdX1DWM21gcLoUCskkNM1igsgJKTFZT5AyzpyvG3+WTjfS7b9XGXiG6N9gj5bdRA/giXQm/0hFDQ9gpzENZDr8rwBNIfirvjKNbPXHW8LQ6ZAqoDO+QzkMTgPCA81S5yrZmSoxsUvjDIVIgEZhrR8UzeqdP4wWggegsXVZBbDoAfEzlO3PTwLGbvGswnpMvdjcFEGqk1eNFYFN07Ohu6pXzmIMAdYTDuJex4dj975CRYbGhapc1uRnJQFnNAp8Z+tTVZm0FfLXc1IE0+egAlLoiRshEf1+kmqHxVzPvd+8cNZm6QXw7y1TmfM8IuwyNcMk/EbH8A8mDC81XtrZ4Y2UfErkEWzCsr5qJNerW9USlnUWjA2KnubHOc128m39fe2ufjOo7/JXlDf8TWUAZvDqx5nyot150/zd3a8+OzjIfSmNpcdOF7fl1UZKdCjD2/ZGPpyC70twvTfnvbJnj5lkrEyijUhk3GnwgtCYu76kRldAMQikL1kgKBlgXHtLG/hz9ZcGnNi5ZoEqK1wBsgENCisTmBmkEEZvfrkpnEFIr81LmYdTxPHLfU2PvNe5wwL4Fp6O0aqtsPZkl8ISRIRpiQx6HF7VnPJG1UU8NSIb0vIsm2vQPfK7P88BgP+MXRG5D/O8u940wFIMzB7zVxN0LgHCOytqqpdwoUOsW4zVMqqYl0mZVVFwaVk1/dUSWnn8dR6NVqOrMxEI8DQ2oD7U/1XMfzNmmZGY1U1ID2xOkscZLHBJhRpS6PqfMkuzuiL9/CuSeAwgcWQqZWbdy0yXkVoPEJQxTMvAoihsZIf1/sIvhnxMc3l4Y6E26Iklu16k9eq6pxB/co5RfqVZarVMZzKLWpeIE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] x86/mm: broken >1G fallback in populate_pud() with
  direct_gbpages_enabled()
--

commit e848aa5278a55a110f7b37832d4d11e02e068633
Author: Dave Hansen <dave.hansen@linux.intel.com>

x86/mm: Introduce helper for checking direct map 1G page support

This commit introduces direct_gbpages_enabled() to check
CONFIG_X86_DIRECT_GBPAGES, X86_FEATURE_GBPAGES, and direct_gbpages, and
replaces existing direct_gbpages and feature checks with the new helper.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@=
kernel.org/
Link: [2] https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c2=
5c@arm.com/

> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index b1d5c5a0ffb41..f27811e6e00bd 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c

[ ... ]

> @@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsig=
ned long start, p4d_t *p4d,
>  	/*
>  	 * Map everything starting from the Gb boundary, possibly with 1G pages
>  	 */
> -	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >=3D PUD_SIZE) {
> +	while (direct_gbpages_enabled() && end - start >=3D PUD_SIZE) {
>  		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
>  				   canon_pgprot(pud_pgprot))));
> =20

[Severity: High]
Can this corrupt page tables in populate_pud() when direct_gbpages is 0
(for example with nogbpages or debug_pagealloc=3Don) and a mapping spans
more than PUD_SIZE past a 1G boundary, such as when
kernel_map_pages_in_pgd() populates efi_mm.pgd?

When direct_gbpages_enabled() returns false, the 1G loop is skipped while
end - start >=3D PUD_SIZE.  The trailing leftover block then resolves only a
single pud_t entry and passes the entire remaining range to
populate_pmd():

arch/x86/mm/pat/set_memory.c:populate_pud() {
	...
	/* Map trailing leftover */
	if (start < end) {
		long tmp;

		pud =3D pud_offset(p4d, start);
		if (pud_none(*pud))
			if (alloc_pmd_page(pud))
				return -1;

		tmp =3D populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
				   pud, pgprot);
	...
}

Because populate_pmd() never advances pud across PUD_SIZE boundaries,
pmd_offset(pud, start) wraps pmd_index(start) modulo PTRS_PER_PMD within
the first PUD's PMD page, overwriting earlier PMD entries and leaving
subsequent PUD entries unmapped.  If the wrapped range also has a sub-2M
tail, pmd_none(*pmd) sees the 2M leaf PMD installed earlier in that same
PMD table and populate_pte() writes 4K PTEs directly into the mapped
physical data page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dummy_ptxp=
3-v4-0-9dec1da6a49a@arm.com?part=3D12

