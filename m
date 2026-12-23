Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70F38606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 23:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVFuOib9
Received: by kanga.kvack.org (Postfix)
	id 494CC6B00EF; Wed, 23 Dec 2026 18:17:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4461D6B05B0; Wed, 23 Dec 2026 18:17:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35BF06B05B2; Wed, 23 Dec 2026 18:17:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F33B96B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:17:35 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E7811A0979
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:17:30 +0000 (UTC)
X-FDA: 85576811460.27.4695188
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id BFD7840005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:17:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVFuOib9;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798067848;
	b=e3A19rNVhtjtZE/U1q7AcnvMDRUy6u4PPAfDnX0ciJKDHLwOdBPOx/vXCh4P5lF0VOM2hT
	Vr3pjJfCR2gWPhtzKo9vafCQ8Zp68iPO+jgRUujQZMGnLMitXZTWhYpE/DxyeraJMCBPyI
	XyiX/Rw/IObQ1QxIoADmYKWz0O5NSCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798067848;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tbOJugBSgFhriYMzHgjvRtyXZRjO3GbAqv+WY5teVBQ=;
	b=Qq+sNwx0E0T7LhE74nwFkAqpDFHQUxzXi8wGjUMPSGUjcO+21Z4hTj4iNVodV/c1JL5x6W
	JKBO43ba7Smp4b+iFwoMFOf2L7Ok6lw/LiZbDCILtnEYimWB8xqsiZtG4dLBIVbXF+A1lE
	9gFPcNwPmuMWv9+BS6us+1TkvjdakYI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVFuOib9;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8CE8605CA;
	Wed, 23 Dec 2026 23:17:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460B91F000D9;
	Wed, 23 Dec 2026 23:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067847;
	bh=tbOJugBSgFhriYMzHgjvRtyXZRjO3GbAqv+WY5teVBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AVFuOib91GX/A+7VvjFBsxT1O8XlYj9eBcziaagYCBEAVj9AyErNj4Gugw+cr5cGZ
	 L6yysIXgicH0874XLSeQz6YdM/bt5ouOcHCqYXBM8CPJVfOj8pwFX6j9yypQpQamC1
	 fBHFGjEgsEic5jzml7aZw+farOP2jSsKkylA8aD520pJjFAcX+s0/vxT/2B1lwuaSf
	 DSQTGY75auT6XAVCDPqf4B4ewv9PQNG8+FKjAReFJ/wUXJhLU8VSfr+EcDBInDcgGp
	 Ml0l1AcdM87YAiPixiIRUgs7BrryYwH5WDkzJlNc2PeRXYCuSoylk3/Xd4vl10kJOO
	 AK760qvk8YrCw==
Message-ID: <sashiko-outbox-286645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memory: avoid stack protector and double pte_val()
 in vm_normal_page*()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q29saW4gU2Now6RmZXI=?= <colinwsnm@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Anshuman Khandual" <anshuman.khandual@arm.com>, "Liam
 R . Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org
In-Reply-To: <20261222231703.319357-1-colinwsnm@gmail.com>
References: <20261222231703.319357-1-colinwsnm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 23:17:26 +0000
X-Stat-Signature: pa5qcjkpojoce3pbu4cbnjdmyh99saq8
X-Rspam-User:
X-Rspamd-Queue-Id: BFD7840005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798067848-598974
X-HE-Meta: U2FsdGVkX184O31jI89hlE+V9ShzbcFvxnfAlDU3+l4xa0KkzowWaOjY3IJkR0YcmoFkGOiUgLBjyWILE0TAKhHr8DbFteRrUs0idcdkWJ4oLdoL5SDELKkXYsk0mJ0gYA59pToN+KYgGO/FhHWhxO2nhQXXNHtzDXeu2o2CVT6jE6MEnaXT7pF+kVMPlz6+/MK+98gtUHkiknwz92g34s9zzianWM/29o2Up/PxQv6ELKEtIByHCUfnCdeyWBNhl95yQQMzwSuuTDdIw7VpknAqZdDUnNfHrj1/FZee5s4Ph0T3eMfaLQBf9M2tLp2afy7tEzXEPCLXHn/sXAyQCGdT9FpiVHIwYFpzW5dqYeDBJIEU/RtH4pcbjmdUyFsAixTmmSg5T0PrjAmhzeL4xfFHlSyeooRRxvgtWeQCWW2yOw5peTKfvMRCgxtnS1cIIjISULi5HYnr51dYK4NTjGMBDdNqkk1oC9ANSR6NTZI1oU2SS6qNdPuTVV0QxeWxNY/FisI4zrBH5G/ZD5AgJa6QNY5PD2Ui9HeKz+xmC3K3SFjsDrO41pOXPGsAKokC9pKn2oucmNIkHR1BBOAgpIIxs8oMRV6kaUCTyMgwIOym/dBr1ZjJuZLBuOd9I3FaOHiWf13Va3twlP9o8/wNcS1AtcLpB0K5aMOr9yKUPlQFqvRHFTPfKPCS/XBjGlswFwKHicblpmmfJkmWeSatlCibGKPec8pKHAwc8FK1x46CqTTMHIrasbctctP6xsphX+dBzypy4gacezCKRWhe8+KTz7/TsnFL38pboswqyoSuEuYpfFVLBw6kuTnXZ/0kLWMrXNcoFBiNWuqEJvgNYsqbJuTyjFKMaVNKIoRGIdpO3aEjem1bRA87ewTHcg7/nGjTWasSiKuHO+fp1isBLhWCu4sTo7jxaK3Am6Pdlf+MjYE4FCQKYYBr0hRiCjsHk6/oOiA8z0MWUoUcfpV
 2uoWAtQa
 bGdNj7C/93tLfcxI1a3m1hhuPIg4b3p+QQiUj+iHW+RhZHtlr7pqG7fV7vMpOX/DQEjtnzQIutfMNGd/MyiLu8psfbUGSIAe2wmFqpBYTcThxphHguh3Fb5tqLb6sQYNMZsr8+z+jnrYYoIQ1+oSKFUzX3VGMah+XpSat65yRvrhcl4JRWNg7SLNy3njU96YljxsZPUhews0Erl7BqitWen7ml+tf2IopTYgQUi3Q1SoQUWjYGixl+YBNV8exniq0xOxYPfg0TXcchrFDiLIssA2qoFkBCcjAg0UCjeRi+Q3wPJhTEo0POFeJ+uXBpC047l/kJdxPPWlcVtUxux9U17DGc4Q8a7n7TyDy4EIc2rNc3jPEatKGNa25ZfQvOCP7OiQm5ua0E9R6pDMlSdMI27uhVJR78If+aQS+32R+mD8gLnCXxZH9pxmkwL/n680t7MNNMlfwk/jcRAWe7SRSBz0ngkRSS785K9po+4Zr8kDupvfdwSP0n9NkjSlpOd9mZ40T+3cG6nUSPErm/wPnArjqpS3HTlh61CTkPw8lAqeNWXIB01VI9YFW+hhp1pIJIzjkvXwVqHbiddbG4csDPqFpsdlBRWAKM4JsyxaJYrzgM4OHdc1M+m6LRGLRfd2VTzzrLi5KCzjXSWp118l7A+Q/WIYUWb8tXGwiBRYXRFzWyLmVlSi64ko0F5Y6vc1+dqUL1DyHQdJajCs0lSxuaGozDTF/Ly591vhN7g8sQhSHDvXhD2LcVqQMq/E/s57St+LOphxx1RiH0d3qOQVlbYbrINHf47tRrHLHQbAi8+L9qYG746AG2aRmWU5ZsQ9ZWlO0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: commit message misattributes double pte_val() and misses
  Fixes tags
--

commit 7f6538af244cfeecc7837658ea00d6b41a3cf865
Author: Colin Sch=C3=A4fer <colinwsnm@gmail.com>

> mm/memory: avoid stack protector and double pte_val() in vm_normal_page*()
>
> Commit 092836fedd82 ("mm: standardize printing for pgtable entries")
> refactored vm_normal_page(), vm_normal_page_pmd(), and
> vm_normal_page_pud() to store the raw page table entry in a local
> variable and pass its address to __vm_normal_page() for
> print_bad_page_map() error reporting.
>
> This introduced two hot-path regressions on every call across all page
> table walkers (munmap, fork, mprotect, gup, smaps, etc.):
>
> 1. Taking the address of a local variable (&entry) triggers
>    -fstack-protector-strong, adding a stack frame and TLS stack-canary
>    setup/check to vm_normal_page*().
> 2. Under CONFIG_PARAVIRT_XXL (enabled by CONFIG_XEN_PV on distro
>    kernels), evaluating pte_val()/pmd_val()/pud_val() up front
>    duplicates the PVOP_ALT_CALLEE1 call already performed inside
>    pte_pfn()/pmd_pfn()/pud_pfn(). Because GCC emits pte_val()
>    out-of-line, ALT_NOT_XEN only patches its body while vm_normal_page()
>    still executes two out-of-line call/return-thunk round-trips even on
>    bare metal and KVM.
>
> Avoid both by having __vm_normal_page() return ERR_PTR(-EINVAL) on
> corrupted entries and deferring print_bad_page_map() to __cold noinline
> per-level helpers (print_bad_pte(), print_bad_pmd(), print_bad_pud()).
> Because __vm_normal_page() is static inline, ERR_PTR(-EINVAL) folds into
> direct jumps to the cold error path while preserving arbitrary page
> table entry widths.
>
> Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
> AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_STACKPROTECTOR_STRONG=3Dy,
> CONFIG_MITIGATION_SRSO=3Dy, median of 40 runs):
>
> With CONFIG_XEN_PV=3Dy (CONFIG_PARAVIRT_XXL=3Dy):
>   workload             before      after    delta   (mitigations=3Doff)
>   anon_4k_priv_128M   0.857 ms   0.736 ms  -14.1%   0.235 -> 0.199 ms
>   anon_4k_sh4_128M    0.893 ms   0.768 ms  -14.0%   0.250 -> 0.224 ms
>   sparse_4k_256M_50p  0.892 ms   0.769 ms  -13.8%   0.252 -> 0.227 ms
>   shmem_sh4_64M       0.453 ms   0.391 ms  -13.7%   0.128 -> 0.118 ms
>   pfnmap_sh_512M      2.047 ms   1.510 ms  -26.2%   0.497 -> 0.446 ms
>
> With CONFIG_XEN_PV=3Dn (pure -fstack-protector-strong overhead):
>   workload             before      after    delta   (mitigations=3Doff)
>   anon_4k_priv_128M   0.608 ms   0.568 ms   -6.6%   0.186 -> 0.174 ms
>   anon_4k_sh4_128M    0.657 ms   0.609 ms   -7.3%   0.211 -> 0.200 ms
>   sparse_4k_256M_50p  0.647 ms   0.590 ms   -8.8%   0.210 -> 0.196 ms
>   shmem_sh4_64M       0.328 ms   0.297 ms   -9.5%   0.108 -> 0.098 ms
>   pfnmap_sh_512M      0.945 ms   0.741 ms  -21.6%   0.324 -> 0.266 ms
>
> mm/memory.o .text shrinks slightly (65758 -> 65724 bytes, GCC 16.2.1).
>
> Google Antigravity (Gemini) assisted with perf/disassembly analysis,
> patch drafting, changelog writing, and the QEMU/KVM benchmark harness.
>
> Fixes: 092836fedd82 ("mm: standardize printing for pgtable entries")
> Signed-off-by: Colin Sch=C3=A4fer <colinwsnm@gmail.com>

[Severity: Low]
Is the attribution for the second regression accurate?

Commit 092836fedd82 ("mm: standardize printing for pgtable entries") only
introduced the local &entry variable that triggers -fstack-protector-strong.
Before that commit, vm_normal_page(), vm_normal_page_pmd(), and
vm_normal_page_pud() already passed pte_val(), pmd_val(), and pud_val() by
value to __vm_normal_page().  Under CONFIG_PARAVIRT_XXL, those expand to
asm volatile with a memory clobber via PVOP_ALT_CALLEE1, so the compiler
already could not eliminate or sink them.

Those up-front evaluations were introduced by af38538801c6 ("mm/memory:
factor out common code from vm_normal_page_*()") for pte_val()/pmd_val()
and 2db308160b5a ("mm: introduce and use vm_normal_page_pud()") for
pud_val().  Should the commit message attribute regression (2) to those
commits and also include the following tags for stable backporting?

  Fixes: af38538801c6 ("mm/memory: factor out common code from vm_normal_pa=
ge_*()")
  Fixes: 2db308160b5a ("mm: introduce and use vm_normal_page_pud()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222231703.3193=
57-1-colinwsnm@gmail.com?part=3D1

