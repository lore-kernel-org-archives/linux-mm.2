Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E231606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 09:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Qr2HI0A2
Received: by kanga.kvack.org (Postfix)
	id DF0206B05B2; Mon, 30 Nov 2026 04:24:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA2116B05B3; Mon, 30 Nov 2026 04:24:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C90696B05B4; Mon, 30 Nov 2026 04:24:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A10F96B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:24:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8C6CCA86E8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:24:40 +0000 (UTC)
X-FDA: 85491250320.25.9EF03CC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 67ED7120005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:24:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Qr2HI0A2;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796030679;
	b=rUiDOIlaB7GbIn26h0oIrzlYDJwIpd7UwMB1YXlng4RiEcms2/4g3WYDzGZKn1ZyuNQ2C1
	dKk9sCTGSzFKf/OhHlVJKKVSmtp3O/UiMT0JgsohOOhQfGaukVo9zhJSOK9wL7sBWDMuCo
	XsjU5lzIAgojHYJ3C7w6zB4lh3zpsLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796030678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xjCSHAAkLKJaEB2Gg+8AZI8YU1vk1RDGQX60X0jFLKY=;
	b=r0/9RkmS5H5ie1G/OEOd40DiLB/jjZlePzjBxVYUY2SVL3RyGCbyebSYVav/EQoyw5qSks
	FwgYFaKWwU2V9ThyU+vszN/QTQusC0PjTeD3ngI3jL6s51mu/id8XTnu+is3V1Ayq1m3e4
	KyrUjPEyRykQ06yuDaKOKdSAdX4Znek=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Qr2HI0A2;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5941916F2;
	Mon, 30 Nov 2026 01:24:34 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B29483F7D8;
	Mon, 30 Nov 2026 01:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796030677; bh=HCA4yE+LMsZ57xUyWdEZlfGUWpiZA6iNg+H1Y5tZilc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Qr2HI0A24+YJM0AH7TblJV4bFPhRhP+2YF9faODLXzhDXpYGfwmkG7Vm4YeW51HEX
	 00nhHDXu2cp6eZm5dlNAdZbvNKiUgxFYn7JVqt4tpjiseAZqC5OPdc3CsVCnh2uVfW
	 dXUc5mqxxO64NCfwR/x4ESGNtsassOD/YCZ/qNXc=
Date: Mon, 30 Nov 2026 09:24:28 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org
Subject: Re: [PATCH RESEND v2 07/21] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw1AzFgKKoBU6X2u@e129823.arm.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
X-Rspamd-Queue-Id: 67ED7120005
X-Stat-Signature: zps1t5ny6eyr1bb96uqpdhi1ok5kk4s3
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796030678-108911
X-HE-Meta: U2FsdGVkX18BWes4PS6+NZHaB1XfwzGycEUkkdQ4k26AOCBNEX3CeENyFfAb/3Yqp2y9CSrp8D3KUx0cZPD432uimJ79rFwkCM7UIIhbMiX256UDPstCaTvyBCvTuGoAXYkg0KqflxloiFaUaKNiPQrrpA/jVH5ZlNsD/7zX/bLWm+Macm3WiM2WRolQ7zPsFVQ+W4RfWnM74B4gBdORXfubcgv1ig5Wxhx0qznJmlBSuoLBQg/5/gMYJYRolR90bIyZMxpywx6zyyztmy08cpUgEQuZK3+1p5IxRCELIYpoPnmj1yBj//DeCUZ7sdauIJ7X/Y7QFmHecubRzM3X+jeCIWWDzlKknH6cHFDVbuaQNmv8iac0z5KMwuYz57NxvSs5jAMMFMxzIv2z/0tMyU1kEoCwYikVxgfz/yIl59veaL4/mjAosisBD1wI8OoLC2nfWVU3Wlwrfc5OzNTdWOJ/e4oklDDe1OYTSfDPD40NFy1sld2E6mZWBaZh8sw6Zbegco50qVDMLjvcj8NKMnDWwjgJINY7X43/M0XuQuPbpt1iAbKSedMKni+rGWW2zDIAFNmRlPYK3ZkInWK/fpsf8I223GA9T6U3ab+pQ1AsDyWtLaOjJu7+KaDusejDX1MZ6ShmJdT/lJaWC7IKP2h5p9lvfuePRF8AlEa9kcFeK8BzYZlkFAq094TXPxFFO+P+mjpdltTXrDtvCrqTTD2cjpL5n5qlvDGBruh/gILNzBipXpyvr+Og/sCYmUb2U1HWF+XG6BrTBJ0f/CQKqSEpi7pqcyL2Yf0/f11NqQF7yP558R0soJ1XgZ6oHyYyIoD0Z0DRWhL0AMzU4EO29+TS0qw2K8QlUVWQQPy6NqEmL2ZHq9IaskbA1JEMczQE1sV5wCtt5P17YKfqCRprcSRREjbbXD0Lj3stgzpBLgaOjp//1kKlW2uZNgmtQ76x7UZVxuyPIbrODXwieyJ
 gwbgzQbj
 8B+/JgvwhGlcitGz3/7wOkQwuMyV75FDwsMdLRbVRIOf1vgiEyox5ygjkzNDBdRRNQOhD2vzpD1b/yHgdSjldX602DbHPq2KPEch1tvKEWtKpd8/jnk71iBiFVU553tXc0cf78JdRajucxWiUcyWRx2HErZh0H2UaA13Xxp77B2Ok9Q8iPXRcef0JPTW13R9i+9ugQJfTgMU7r4eQtJXSn1S2GejIrG5dY/Qf1T/FtQ+LkZASiUYcfHZ6/+B3vcVIM0Ny+aMzXlR5+7NNU2PwBWzoXUf9hwuJ66h21xzkDFZysGoEUKGLmvpEsQ0Ld0yX0JGjOK5qmoO1jPt8/rJYM//Ke+P9iA+mr8WOAnMG/JA96tM3scMKT3/ddGqA9/arhTWVc5VytHXD1vBGVvnZswgBdfRvZvz5pQkYiJAXaRTb89wA/HCVPQMe07jfqgi0FMeSHCpuYikk28w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> On 11/2/26 12:21, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > The default helpers fallback to pud_offset(), passing a pointer to the
> > stack value.
> > 
> > Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> > but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> > pointer to the stack value like the default handlers would.
> > 
> > With this patch, Drop the arm64 custom variant that did that. As it documents:
> > 
> > 	Note: reusing the original pointer means that it may be
> > 	dereferenced the same (live) page-table entry multiple times.
> > 	This is safe because it is still only loaded once in the
> > 	context of each level and the CPU guarantees same-address
> > 	read-after-read ordering.
> > 
> > Do not document this, as the double read will be removed in the next patch.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
> >  arch/arm64/include/asm/pgtable.h    | 23 -----------------------
> >  include/asm-generic/pgtable-nop4d.h |  7 +++++++
> >  include/asm-generic/pgtable-nopmd.h |  7 +++++++
> >  include/asm-generic/pgtable-nopud.h |  7 +++++++
> >  4 files changed, 21 insertions(+), 23 deletions(-)
> > 
> > diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> > index 763c5a411d64e..b391f325670f8 100644
> > --- a/arch/arm64/include/asm/pgtable.h
> > +++ b/arch/arm64/include/asm/pgtable.h
> > @@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
> >  #define p4d_clear_fixmap()
> >  
> >  #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
> > -
> > -static inline
> > -p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
> > -{
> > -	/*
> > -	 * With runtime folding of the pud, pud_offset_lockless() passes
> > -	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
> > -	 * will offset the pointer assuming that it points into
> > -	 * a page-table page. However, the fast GUP path passes us a
> > -	 * pgd_t allocated on the stack and so we must use the original
> > -	 * pointer in 'pgdp' to construct the p4d pointer instead of
> > -	 * using the generic p4d_offset_lockless() implementation.
> > -	 *
> > -	 * Note: reusing the original pointer means that we may
> > -	 * dereference the same (live) page-table entry multiple times.
> > -	 * This is safe because it is still only loaded once in the
> > -	 * context of each level and the CPU guarantees same-address
> > -	 * read-after-read ordering.
> > -	 */
> > -	return p4d_offset(pgdp, addr);
> > -}
> > -#define p4d_offset_lockless p4d_offset_lockless_folded
> > -
> >  #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
> >  
> >  #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index c6a5a43899b50..019c3f074b771 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -39,6 +39,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
> >  	return (p4d_t *)pgd;
> >  }
> >  
> > +static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> > +		unsigned long address)
> > +{
> > +	return (p4d_t *)pgdp;
> > +}
> > +#define p4d_offset_lockless p4d_offset_lockless
> > +
> >  #define p4d_val(x)				(pgd_val((x).pgd))
> >  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >  
> > diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
> > index 4e5aaf253b6a5..1dd5b165234be 100644
> > --- a/include/asm-generic/pgtable-nopmd.h
> > +++ b/include/asm-generic/pgtable-nopmd.h
> > @@ -49,6 +49,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
> >  }
> >  #define pmd_offset pmd_offset
> >  
> > +static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
> > +		unsigned long address)
> > +{
> > +	return (pmd_t *)pudp;
> > +}
> > +#define pmd_offset_lockless pmd_offset_lockless
> > +
> >  #define pmd_val(x)				(pud_val((x).pud))
> >  #define __pmd(x)				((pmd_t) { __pud(x) } )
> >  
> > diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
> > index 6c9bca78047c4..5a2b0a81ae197 100644
> > --- a/include/asm-generic/pgtable-nopud.h
> > +++ b/include/asm-generic/pgtable-nopud.h
> > @@ -47,6 +47,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
> >  }
> >  #define pud_offset pud_offset
> >  
> > +static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
> > +		unsigned long address)
> > +{
> > +	return (pud_t *)p4dp;
> > +}
> > +#define pud_offset_lockless pud_offset_lockless
> > +
> >  #define pud_val(x)				(p4d_val((x).p4d))
> >  #define __pud(x)				((pud_t) { __p4d(x) })
> >  
> > 
> 
> This commit seems to fix a real issue as reported by sashiko.
> 
> @Levi, can you identify the correct Fixes: tag?
> 
> 
> "On arm64 with CONFIG_PGTABLE_LEVELS=3 (CONFIG_ARM64_4K_PAGES=y and
> CONFIG_ARM64_VA_BITS_39=y), gup_fast_pud_range() passes a stack pointer as
> pudp to gup_fast_pud_leaf(), turning the post-pinning PUD revalidation
> check into a no-op.
> arch/arm64/include/asm/pgtable.h defines pud_offset_lockless() only when
> CONFIG_PGTABLE_LEVELS > 3 and lacks a folded override matching
> p4d_offset_lockless_folded().  When CONFIG_PGTABLE_LEVELS is 3,
> pud_offset_lockless(p4dp, p4d, addr) falls back to the generic
> pud_offset(&(p4d), addr), which under <asm-generic/pgtable-nopud.h>
> evaluates to (pud_t *)&p4d: the address of the local p4d variable on the
> stack of gup_fast_pud_range() rather than the live page table entry.
> CPU0                                  CPU1
> gup_fast_pud_range()
>   pudp = pud_offset_lockless(p4dp, p4d, addr)
>     /* pudp = (pud_t *)&p4d */
>   pud = pudp_get(pudp)
>   gup_fast_pud_leaf(pud, pudp, ...)
>                                       munmap() / mprotect()
>                                         /* zaps or write-protects
>                                            live PUD entry */
>     folio = try_grab_folio_fast(...)
>     pud_val(orig) != pud_val(pudp_get(pudp))
>       /* reads stack p4d; always false */
> When lockless fast GUP on a 1GB PUD leaf mapping (such as a 1GB HugeTLB or
> DAX PUD page) races with munmap(), mprotect(), COW fork() or
> __split_huge_pud(), gup_fast_pud_leaf() re-reads the unchanged stack copy
> instead of the live entry and fails to detect that the PUD changed before
> try_grab_folio_fast() acquired the pin.  Callers can then retain pins on
> or write to an unmapped or write-protected 1GB folio, causing memory or
> data corruption."

Thanks. I'll add with

  Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")

where applied pXd_offset_lockless() with stack value in the generic implemenation.

-- 
Sincerely,
Yeoreum Yun

