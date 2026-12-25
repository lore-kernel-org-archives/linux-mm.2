Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CAC1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 22:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb+ta3U9
Received: by kanga.kvack.org (Postfix)
	id 6E9846B00EF; Fri, 25 Dec 2026 17:01:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 699006B05B0; Fri, 25 Dec 2026 17:01:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 561FD6B05B2; Fri, 25 Dec 2026 17:01:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 207046B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:01:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7F1A3401C2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 22:01:36 +0000 (UTC)
X-FDA: 85583877792.02.D742E48
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id AFBB91C000C
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 22:01:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tb+ta3U9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798236094;
	b=pTdrzK770rQXpOrfOf03MHHC5z42aSvgmJX/jka4mz56a/IVJidTZl0GIlLrvSiw9oOFlh
	0CY9+ScPUoeltqOvzBNj5zAz2gboPsBQXv7etB5KtaT+jh1hUh4YrD7i3JG4k22RcRmI+8
	8TPGpm9SLGYnJ7BcxvkTbNXPdWkss24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798236094;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L9woPP9xTMfBMAbOqrLcav5NorAhGYDs4EIZ6PFMNHo=;
	b=QPeiniwtdywxozPpKv28yknt4zjSvHniOyUSlDzpISURy4TBYC1Gmbg/w7HdztMDr7D+S0
	oPKQmweRvnL5nUNus2cYgB/7eQbpguyieNrks3uBtD+yCbrD70cttxiKbTMYamMCBI6Vmr
	r2c0igi13RUywOG+ZNS65xcACSf/vTc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tb+ta3U9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B077742EED;
	Fri, 25 Dec 2026 22:01:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B861F000DA;
	Fri, 25 Dec 2026 22:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236093;
	bh=L9woPP9xTMfBMAbOqrLcav5NorAhGYDs4EIZ6PFMNHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tb+ta3U9Whj0P0yvGOj0AMigkrkbUURMMAZ8VbbNu26hfOyhPS8aM6q0CfPqdGGaP
	 dS22dsrmMyPasnYGCKvQnZ26fQc2ucpJLUUWkYryE35a3BiUu4yaQF0+4rbSmvD12w
	 Vx2JDk69zQUdni9dwpgsDhpSvsX6uIDsmrYbGcmjcai4W88AO1taTc6NCuMu5fYKXZ
	 7tIizSNtVPodWSyszZQzFlDTq09DUtsxYZsJ4SN5cAJhBq61JQXHQkZ1ClXi5Go/hz
	 w9bnzoMWlbt/hr7E0ZxNJTaCQx2VJp9j5k9+SNq2ghKl1XwE7psgdtF+ZHnme4VFzT
	 Ko0W5ErC+fcaw==
Message-ID: <sashiko-outbox-288475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] powerpc/64s: page_table_check false positive on
 PMD-mapped THP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piotr Kubaj" <pkubaj@anongoth.pl>
Cc: "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Andrew
 Donnellan" <ajd@linux.ibm.com>, "Rohan McLure" <rmclure@linux.ibm.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261224225739.20226@anongoth.pl>
References: <20261224225739.20226@anongoth.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 22:01:32 +0000
X-Rspamd-Queue-Id: AFBB91C000C
X-Stat-Signature: do8gkkgfcchyf3ijkuxu8hcf5j9kmp1p
X-Rspam-User:
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798236094-754903
X-HE-Meta: U2FsdGVkX1/kVrRuhPaoe6WH54PYlrSfxXzQH1wQzrJ1G+Bg8pH4c69kT+jx1CnzLBOOW5zewPNPU5OUEmjkLOEgjhC8ooL7x9/l0KaTjVqBBNn6rfeFNdoi6Lr1u4QjEpxF2go7FUmCIodW96ORWMgj3Y8tUzGmNyMEZnIWCFTSgBCLtUFUCvn8ZzHgHTM/Qm5VgMqqHca9WOGldxruZ51XbiiQ3EBlU3h3thj8N0dwi4t4xIwmps3upSi/A+u5kGpRXebXcFIYNtwwpvj4qJu1v1VwgJ/AY8w60NW4Cv5QN9hqkNICNaaVIzuNTGYlzCGOWmYK25HVoJojTk5uUCCdKBfivnfdPZR/DJSz8R8RvY1CLf/+a/BDzcvJv8Cc4HITY0dVzChIb/eiHW4zA75q7qmyidUQrZlzAQcNhWELuTR0wprTz7mMFVuibHLRHqAFX6gXFhIr3eFL5+v627A4DLftHMFXar+BA/Csv1R6CHsSIIAgjgXQB965GkAmQrbxBrFNylcsXmc2cGwgSNSOW/+Of8sBk/M5QqCUOxyQh+52VxMeNOfouWBjsSqjKhSyd/53OsMtzQWZQSxzz9Igy2fYqKGIi/pnc2EuCWNYo6+McC2XHILb0xQil7LAwhGSPoKpXu5gftM1aQszepfv54RMez/6oIzV8DHuPKMmf1YtlnbOKsgj9DG9Ym2xLPV+x8XBLmrLLZMjpAiobRJqxOONIt8aLhTMuk4yBY6/l0JBx9evABSXyhAVuDLeUNdu5Z1YhhziDZ68YsuZlTDkeqgP85gBOUWS6s5auSmveC/mfaDHKUgH00VEeccPSmCeI9ozYGCdntw5U+ZGPN1lcQ6Al9Kl+JkU2GrfMryGD8TAX2GjW9Y4ILus5MIXSEqKzuuXa+J12udanOajGNvBzzZT4EeAbuIlIEYsQR+FTWjVatUE2QkiF5tUMjH6NTKGmHcnypyfhxu8W4n
 kGv4/RE2
 kS6+siI8/T8V+9xpvBNDSxE/mK2t1YluyQ2T2njWwIq7DmLPCdYymO9NFolmaf4Txy3A3TXDCNTbVd9LXFcgtozYllF0kMuwveVkA9h+qmUZrM362oLvwumwV14CUOqsXu2XibH8/IcbVpw2CDdd8MWqOgefhSWuFxRLId9aXVpdQSmNz9v1b/vb2k5GDX1LhyZXe7LbXdjdnkzcptVsApNVOemG2F1+VQBLiJaHFa0nzWghCHlrVA+1tq5frHY2PNY2124jqax8ydn3BZkwzOfIwDoUxn9k5ZPK8cUvJB6mcoKKBXppyrfMtHgujB7U1YU0p7XrTsZq1PRWiSfJ1uHRGnYe5U2w6xHlg9wWrD6MAX1CgwG5T8MJckSF3ti9+8+YDVOpHArGlIIl5FKnRhqRiXPRKwwi5SUkuBhdWCgKD6WCUaZJPxIZbUOpt7c/S/jBoGlAuCfwHzVkCeI33N9NLR93Ke1Jh0oFud7bgVKAzcBGyyRVk2Hu5aV5pytg25T0OKlfwMerAonLazSDwkuQwvkwnWPVp4oBhEQhQARvahcWM3eLK1WO3u8GXub5ASOL00XX3sKO4qkjXanqW5lFetynx93+b1dxmuOo/TsUXH36M0DxlbcED5a9PPTMNDf82/aam4QziThvlUu6V/vg4ex85NbYDh4F9cYhI7oLNuLq/I7udI488K0zMj2jicLI1bd4X9PzP/wsWfi4/J98R5GS8B61DpLa88VAwmUnsNeFiUdsjsyI2lsIo4jSte2AeYsdUXdRaNJzY1A1jVm2gZg9H2299wWgLmYpw6kwsqz+Vd7o328N1bjDFLbo2EzPD7yUj4QwkdixWD22mbURsLgCpV35IwB6hOTxbTNt/zCuloQA4tdPAhIQLibk1CDsAnls78eIK3gu/q33+DHc+10pNVSu1iJS0JaD1EZ+O0lVaVJulD/+Qsw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] powerpc/64s: missing Signed-off-by trailer in commit message
- [Low] powerpc/64s: missing Fixes trailer for commit 2f5e576598c9
--

commit 88c6ec5da6e6bbf51e7603a9dafa04f905cbe410
Author: Piotr Kubaj <pkubaj@anongoth.pl>

> powerpc/64s: page_table_check false positive on PMD-mapped THP
>
> Hi,
>
> with CONFIG_PAGE_TABLE_CHECK enabled on Book3S 64, every path that does
> pmdp_invalidate() followed by set_pmd_at() on a PMD-mapped anonymous THP
> ends in
>
>   kernel BUG at mm/page_table_check.c:83!
>
> which is BUG_ON(atomic_dec_return(&ptc->anon_map_count) < 0) in
> page_table_check_clear(). Nothing is wrong with the page tables: the
> powerpc hooks drop the count for the same mapping twice. One mprotect()
> over a THP by an unprivileged process is enough, and with NUMA balancing
> it happens without anybody asking for it.
>
> Where I saw it
> --------------
>
> Talos II (2x POWER9, PowerNV, radix, 4K pages) running Gentoo's 7.4.0
> kernel, built with GCC 16.2.1, with
>
>   CONFIG_PAGE_TABLE_CHECK=3Dy
>   CONFIG_PAGE_TABLE_CHECK_ENFORCED=3Dy
>   CONFIG_TRANSPARENT_HUGEPAGE_ALWAYS=3Dy
>   CONFIG_NUMA_BALANCING=3Dy
>   CONFIG_NUMA_BALANCING_DEFAULT_ENABLED=3Dy
>   # CONFIG_HUGETLB_PAGE is not set
>
> There it fired from NUMA balancing in an ordinary process (vim). Note
> the [#3]: it was not the first oops of that boot.
>
>   kernel BUG at mm/page_table_check.c:83!
>   Oops: Exception in kernel mode, sig: 5 [#3]
>   LE PAGE_SIZE=3D4K MMU=3DRadix  SMP NR_CPUS=3D176 NUMA PowerNV
>   CPU: 161 UID: 1000 PID: 19009 Comm: vim Tainted: G      D         T   7=
.4.0-gentoo #2 PREEMPTLAZY
>   Tainted: [D]=3DDIE, [T]=3DRANDSTRUCT
>   Hardware name: T2P9D01 REV 1.01 POWER9 (raw) 0x4e1202 opal:skiboot-ecb1=
dc7 PowerNV
>   NIP:  c0000000004ecf68 LR: c0000000004ecefc CTR: 0000000000000000
>   REGS: c00000008e60b4e0 TRAP: 0700   Tainted: G      D         T    (7.4=
.0-gentoo)
>   MSR:  9000000000029033 <SF,HV,EE,ME,IR,DR,RI,LE>  CR: 24424802  XER: 00=
000000
>   CFAR: c0000000004ec99c IRQMASK: 0
>   GPR00: c0000000004ede84 c00000008e60b780 c000000002664a00 c00000000465d=
000
>   GPR04: 000000000009fc00 c000000003c255b0 c000000050d00080 c00000000392f=
728
>   GPR08: ffffffffffffffff 0000000000000001 000000000009fa01 0000000000002=
000
>   GPR12: 00003610421bc000 c000005ffffd2100 0000361042400000 c00c0000026ef=
ec0
>   GPR16: bfffffffffff1fee 0000361042200000 8000000000000100 c00000008e60b=
b30
>   GPR20: c000000072577d80 c0000000ae62c208 c000000002626ca0 8603a09f00000=
0c0
>   GPR24: 0000000000000009 8003a09f000000c0 0000361042200000 c000000003c25=
648
>   GPR28: 0000000000000001 c0000000779e1a00 c000000060701090 0000000000000=
001
>   NIP [c0000000004ecf68] page_table_check_clear+0x1f8/0x3e0
>   LR [c0000000004ecefc] page_table_check_clear+0x18c/0x3e0
>   Call Trace:
>   [c00000008e60b780] [c00000008e60b7c0] 0xc00000008e60b7c0 (unreliable)
>   [c00000008e60b7c0] [c0000000004ede84] __page_table_check_pmds_set+0xb4/=
0x300
>   [c00000008e60b830] [c000000000054728] set_pmd_at+0x68/0xb0
>   [c00000008e60b870] [c0000000004c5d80] change_huge_pmd+0x310/0x5c0
>   [c00000008e60b8f0] [c00000000043f4fc] change_protection+0x16cc/0x1fa0
>   [c00000008e60bb00] [c0000000004a4214] change_prot_numa+0x74/0x180
>   [c00000008e60bbd0] [c000000000183c8c] task_numa_work+0x4dc/0x7a0
>   [c00000008e60bd10] [c000000000157ce4] task_work_run+0xa4/0x120
>   [c00000008e60bd50] [c000000001d743f4] irqentry_exit+0x504/0x9e0
>   [c00000008e60bdf0] [c00000000001e61c] timer_interrupt+0x19c/0x2b0
>   [c00000008e60be50] [c00000000000a03c] decrementer_common_virt+0x28c/0x2=
90
>   ---- interrupt: 900 at 0x1090ca6016e0
>   [user-mode registers trimmed]
>   Code: 39090004 41920194 81090004 7d0807b4 0b080000 7c0004ac 7d004828 31=
08ffff 7d00492d 40c2fff4 7c0004ac 79090fe2 <0b090000> 7faa2040 71490fff 419=
e002c
>
> GPR08 is anon_map_count after the decrement (-1).
>
> Reproducing it
> --------------
>
> It reproduces on unmodified v7.4 (kernel.org tarball, cross-built with
> GCC 16.2.0) under QEMU 10.2.3: -M pseries -cpu power9, TCG, 2 CPUs on 2
> NUMA nodes, radix, 4K pages, and the same six options as above. The
> program at the end of this mail does it with one mprotect():
>
>   kernel BUG at mm/page_table_check.c:83!
>   Oops: Exception in kernel mode, sig: 5 [#1]
>   LE PAGE_SIZE=3D4K MMU=3DRadix  SMP NR_CPUS=3D2048 NUMA pSeries
>   CPU: 0 UID: 0 PID: 47 Comm: repro Not tainted 7.4.0 #2 PREEMPT(lazy)
>   Hardware name: IBM pSeries (emulated by qemu) POWER9 (architected) 0x4e=
1202 0xf000005 of:SLOF,HEAD pSeries
>   NIP [c000000000319568] page_table_check_clear+0x1d8/0x370
>   LR [c0000000003194fc] page_table_check_clear+0x16c/0x370
>   Call Trace:
>   [c00000000367f850] [c00000000367f8a0] 0xc00000000367f8a0 (unreliable)
>   [c00000000367f8a0] [c00000000031a1b4] __page_table_check_pmds_set+0xa4/=
0x2c0
>   [c00000000367f900] [c000000000068c48] set_pmd_at+0x48/0x80
>   [c00000000367f940] [c0000000002f7f10] change_huge_pmd+0x2f0/0x590
>   [c00000000367f9c0] [c000000000290bec] change_protection+0x174c/0x1f40
>   [c00000000367fbc0] [c000000000291550] mprotect_fixup+0x170/0x4b0
>   [c00000000367fc70] [c000000000291c5c] do_mprotect_pkey+0x3cc/0x570
>   [c00000000367fde0] [c000000000291e28] sys_mprotect+0x28/0x40
>   [c00000000367fe00] [c000000000028d50] system_call_exception+0x250/0x430
>   [c00000000367fe50] [c00000000000d2a0] system_call_common+0x160/0x2c4
>
> The same BUG, with the same three innermost frames, comes from three
> callers in mm/huge_memory.c. I triggered each of them under QEMU:
>
>   change_huge_pmd()          mprotect() covering the whole THP
>   change_huge_pmd()          NUMA balancing (task_numa_work ->
>                              change_prot_numa), same trace as on the
>                              Talos
>   madvise_free_huge_pmd()    madvise(MADV_FREE) on the THP
>   set_pmd_migration_entry()  mbind(MPOL_MF_MOVE) of the THP
>
> PMD splits (partial mprotect() and munmap()), fork() with COW and
> mremap() of a THP do not trigger it.
>
> The BUG fires with the PMD lock held, and in the mprotect() case with
> mmap_lock held for write, so the killed task does not go away. Under
> QEMU it blocked for good in do_exit() -> acct_collect() -> down_read(),
> and RCU stall warnings for it started 21 seconds later.
>
> Cause
> -----
>
> 641d47d4c963 ("powerpc/mm: support page table check") added a clear hook
> to pmdp_invalidate() in arch/powerpc/mm/book3s64/pgtable.c:
>
>         old_pmd =3D __pmd(pmd_hugepage_update(vma->vm_mm, address, pmdp, =
_PAGE_PRESENT, _PAGE_INVALID));
>         flush_pmd_tlb_range(vma, address, address + HPAGE_PMD_SIZE);
>         page_table_check_pmd_clear(vma->vm_mm, address, old_pmd);
>
> That is the first decrement (1 -> 0 for a THP mapped once). The callers
> listed above then install the new entry with set_pmd_at(), and
> __page_table_check_pmds_set() starts by clearing whatever is in the PMD
> at that moment:
>
>         for (i =3D 0; i < nr; i++)
>                 __page_table_check_pmd_clear(mm, addr + PMD_SIZE * i, *(p=
mdp + i));
>
> What is in the PMD is the entry pmdp_invalidate() left there:
> _PAGE_PRESENT clear, _PAGE_INVALID set, _PAGE_PTE still set. Since
> 2f5e576598c9 ("powerpc/mm: implement *_user_accessible_page() for ptes")
> the Book3S 64 helpers are
>
>         static inline bool pte_user_accessible_page(struct mm_struct *mm,=
 unsigned long addr, pte_t pte)
>         {
>                 return pte_present(pte) && pte_user(pte);
>         }
>
>         static inline bool pmd_user_accessible_page(struct mm_struct *mm,=
 unsigned long addr, pmd_t pmd)
>         {
>                 return pmd_leaf(pmd) && pte_user_accessible_page(mm, addr=
, pmd_pte(pmd));
>         }
>
> and pte_present() is true for _PAGE_INVALID | _PAGE_PTE on purpose. So
> the invalidated PMD still counts as a user mapping, the count is
> dropped a second time (0 -> -1), and the BUG_ON fires.
>
> x86 and arm64 have the same shape: their pmdp_invalidate() goes through
> pmdp_establish(), which calls page_table_check_pmd_set(). But their
> pmd_user_accessible_page() tests the hardware valid bit (_PAGE_PRESENT
> on x86, pmd_valid() on arm64), which the invalidation clears, so the
> clear in set_pmd_at() sees nothing to drop.
>
> Both commits are in v7.0, so I expect 7.0 to 7.3 to behave the same,
> but I only tested v7.4. Mainline as of 2026-12-24 has the same code in
> these functions.
>
> Not tested: the hash MMU, 64K pages, and PUD-sized mappings.
> pudp_invalidate() got the same hook, and change_huge_pud() does
> pudp_invalidate() + set_pud_at(), so I would expect the same there.
>
> This probably went unnoticed because ARCH_SUPPORTS_PAGE_TABLE_CHECK is
> only selected if !HUGETLB_PAGE, which rules out most distribution
> configs.
>
> Possible fix
> ------------
>
> Making the Book3S 64 helper test the hardware valid bit, as x86 and
> arm64 do, fixes it for me:

[Severity: High]
This patch is missing a Signed-off-by trailer.  A Signed-off-by line from
the author is required by the Developer's Certificate of Origin before a
patch can be applied.

[Severity: Low]
This fixes a kernel crash in page_table_check_clear() when
pte_user_accessible_page() treats invalidated entries as accessible.
Should this include:

  Fixes: 2f5e576598c9 ("powerpc/mm: implement *_user_accessible_page() for =
ptes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224225739.2022=
6@anongoth.pl?part=3D1

