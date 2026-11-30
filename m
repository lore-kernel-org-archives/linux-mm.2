Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEF9C606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TNjn/uSD
Received: by kanga.kvack.org (Postfix)
	id 802386B05B1; Mon, 30 Nov 2026 05:53:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B1626B05BC; Mon, 30 Nov 2026 05:53:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A08B6B05BD; Mon, 30 Nov 2026 05:53:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E07FB6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:53:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5D9BA1409AD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:53:32 +0000 (UTC)
X-FDA: 85491474264.05.32BD3D5
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 57D8A20008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:53:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="TNjn/uSD";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036010;
	b=XcPKO2jOVVv61qQ4PbfEiwfE03MUpVt7K84JGvsbbwR0n/wIJ69Uq9LRlXAbBzSdT//jks
	GGy1Sl+JFAJjlf2Mcex2qqLocNYhozeQBix0v4ZXUgtWom77WvrPbJ4BAIWor7J/ClKSv/
	pvvg5JTud8W257pT2de+FkUsTKvKmuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D+XS/w0MKcHHdiRBxRptTlWvzWKssfu80FoyNrHITgA=;
	b=PPp/IJnlBxtf8IEv8ZmAk3Y4byxxY+RwbXwcWZJB+9HOSvqWdxPZJG/rEPOodQROLdKozb
	mdmsCot/I4MGQYFYhN63T4v5l1H66Nk2QjNGrSRvcqIJVWhwgEqhUn8TNcVjfVICxI9dxh
	Y8KknyMsL6wOTPQIYx9CisunuhAnK/0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="TNjn/uSD";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2F2A41570;
	Mon, 30 Nov 2026 02:53:26 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E90193F86F;
	Mon, 30 Nov 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036009; bh=Ryi2s9HrMMuchlnGN8lRhvOpZ3ite1RsIzJY2VpdCZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TNjn/uSD9SYxY57/opVHk76VIm7Ez/oRWUo54joc6S31V0lMc5mn29th4IHgw+O2+
	 7UkUz4OGgVOIKYdIQ7G6HnvU0DkSk/7xC9Q8KP3OQsWhfJYoBLGeOqqkaE5i8EdMoR
	 Qmq0l6kZBSmD/WdESWyB4nvbni9Jct8WaUIg0KKA=
Date: Mon, 30 Nov 2026 10:53:18 +0000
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
Message-ID: <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
 <aw1AzFgKKoBU6X2u@e129823.arm.com>
 <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 57D8A20008
X-Rspam-User:
X-Stat-Signature: wyrog8bhy8xifjhrjfgnprju8sidn6sw
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796036010-365587
X-HE-Meta: U2FsdGVkX188IcQxcEUA9QgX4r31J8B6I0BMAiGYVj5rf/QzYdWTMFhGMvDDMipxhQQvA0/xsCL+G06curCzvvrGFvisJzMOPzaO0POKMmF0AXr8fQZaWazHStvSsAagi3RmXmSNN0qmNVO5Olh1MAktxUrrl7XA3852tteK30ifw3T9nVA14UG77ZFgvYcO+pLsHYEfY6u5a6Rz2uWUGdNckmCbPc9YSn73eyBrIlscTR0bY/rGkRnoWJdVjG3jv8PoyO6B5hgbYKwdeU/jwi+DmQ9s4QY0cPWa53BSHBHrIWtSRHNMZqUBlqZ1dVWhXv8VekdwoOxHu8aFOkTp8GKV95FV5ZvDA/jlJ8L5X4yS6mWTQWvRKufhE8SaKa/z7iyZWq88j6zPbaUaAetO88f5xmH1KC7N+qpAhnysbvec1iAH0sSkOg3b0uEljQ8w0rDX6vB7Ea0iRE8xZZ6bIxTHAME0zj0ItS6adveZeb1Z47GarkUSuWZMjK2NgqTENXhIoe1TYmJens7WKmZyICYtvBub0A/A+R17HK+P/tNeHtpNL2U4HTYLwYchLa4RxdgTKVAHIn6YzkKyYDPwYS8aPzsLz9cKU+kxHiQswjvkYEc63n+ADsOK27lYJ5Ivhkvj+UIOOgpnHucAbV46N5jrZC2kgM40n5gwRr+mW2mewkEMFc6d1D7o8/bEc7Gv0xEP8l+KJvGJ9LTZ1KJlEoWRQXB5DgjKJMBi1ggdNnezCE7ekYcls9XxFKYLc1eaxLfuScG3n+wRTz9OZZHiOrO7I6Y+b5p3o+t6lrmHH76/EdSlmUQ+yxcU97w1KKgWNwjIl1FpRei49YcnDo5QgyX/xwjoffmGkPHqZYFR28kT0ckfeCeun1UEM1Q7bSROdSlY3dhcikiDk1Ekh6yJYjkM7T+QqB0dlpryMSzfisNNT2A0vKyUEQKELXsefw5PD7EJN9z80NjN1rslluc
 Xr/kTuNk
 bcKGlRdl9e/0pxObcPeMPAHkVvEh1FbMLVOFvy8+LKIYe790gkK2q7E/TrPisa+ZSm/BPPB+LnlnqaPR3jbDoQKl52EP4iPUO9WfKBbygOTwcUz/PRBVMjk0cSGv3l5LBBWulCmI+kqa3biMNRcyV8qK2wp0ceQE2Z7mmlBI5J2BVtXuTFs1OElFjaLxYFbO3bP9d6AOXe9NhOARfNGkV2LaLvNweLnROG7jkCiRoN1tbj9Fa+HH3sPyGRi0iqo1NJcRQH0VEAyKvrfKE5QNMyVROWjyfttykVj0fOpzH47tp2bMVn6kXt+FEPA162njWljoPFGew2Te3j2ColiEw5y8JKZfD/qbR1u1Q4nIC07xGKEga+EBJK2pW1EHC8MpZKDbNyI4MmK2eyLmGDvheFdwXSrQxXOa2f5YC+M4iVb+XRCkx302LgLZw6E3LbpyAeXbBAFI8zqx/S9M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:40:18AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 10:24, Yeoreum Yun wrote:
> > Hi David,
> > 
> >> On 11/2/26 12:21, Yeoreum Yun wrote:
> >>> From: "David Hildenbrand (Arm)" <david@kernel.org>
> >>>
> >>> The default helpers fallback to pud_offset(), passing a pointer to the
> >>> stack value.
> >>>
> >>> Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> >>> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> >>> pointer to the stack value like the default handlers would.
> >>>
> >>> With this patch, Drop the arm64 custom variant that did that. As it documents:
> >>>
> >>> 	Note: reusing the original pointer means that it may be
> >>> 	dereferenced the same (live) page-table entry multiple times.
> >>> 	This is safe because it is still only loaded once in the
> >>> 	context of each level and the CPU guarantees same-address
> >>> 	read-after-read ordering.
> >>>
> >>> Do not document this, as the double read will be removed in the next patch.
> >>>
> >>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >>> ---
> >>>  arch/arm64/include/asm/pgtable.h    | 23 -----------------------
> >>>  include/asm-generic/pgtable-nop4d.h |  7 +++++++
> >>>  include/asm-generic/pgtable-nopmd.h |  7 +++++++
> >>>  include/asm-generic/pgtable-nopud.h |  7 +++++++
> >>>  4 files changed, 21 insertions(+), 23 deletions(-)
> >>>
> >>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> >>> index 763c5a411d64e..b391f325670f8 100644
> >>> --- a/arch/arm64/include/asm/pgtable.h
> >>> +++ b/arch/arm64/include/asm/pgtable.h
> >>> @@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
> >>>  #define p4d_clear_fixmap()
> >>>  
> >>>  #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
> >>> -
> >>> -static inline
> >>> -p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
> >>> -{
> >>> -	/*
> >>> -	 * With runtime folding of the pud, pud_offset_lockless() passes
> >>> -	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
> >>> -	 * will offset the pointer assuming that it points into
> >>> -	 * a page-table page. However, the fast GUP path passes us a
> >>> -	 * pgd_t allocated on the stack and so we must use the original
> >>> -	 * pointer in 'pgdp' to construct the p4d pointer instead of
> >>> -	 * using the generic p4d_offset_lockless() implementation.
> >>> -	 *
> >>> -	 * Note: reusing the original pointer means that we may
> >>> -	 * dereference the same (live) page-table entry multiple times.
> >>> -	 * This is safe because it is still only loaded once in the
> >>> -	 * context of each level and the CPU guarantees same-address
> >>> -	 * read-after-read ordering.
> >>> -	 */
> >>> -	return p4d_offset(pgdp, addr);
> >>> -}
> >>> -#define p4d_offset_lockless p4d_offset_lockless_folded
> >>> -
> >>>  #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
> >>>  
> >>>  #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
> >>> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> >>> index c6a5a43899b50..019c3f074b771 100644
> >>> --- a/include/asm-generic/pgtable-nop4d.h
> >>> +++ b/include/asm-generic/pgtable-nop4d.h
> >>> @@ -39,6 +39,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
> >>>  	return (p4d_t *)pgd;
> >>>  }
> >>>  
> >>> +static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (p4d_t *)pgdp;
> >>> +}
> >>> +#define p4d_offset_lockless p4d_offset_lockless
> >>> +
> >>>  #define p4d_val(x)				(pgd_val((x).pgd))
> >>>  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >>>  
> >>> diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
> >>> index 4e5aaf253b6a5..1dd5b165234be 100644
> >>> --- a/include/asm-generic/pgtable-nopmd.h
> >>> +++ b/include/asm-generic/pgtable-nopmd.h
> >>> @@ -49,6 +49,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
> >>>  }
> >>>  #define pmd_offset pmd_offset
> >>>  
> >>> +static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (pmd_t *)pudp;
> >>> +}
> >>> +#define pmd_offset_lockless pmd_offset_lockless
> >>> +
> >>>  #define pmd_val(x)				(pud_val((x).pud))
> >>>  #define __pmd(x)				((pmd_t) { __pud(x) } )
> >>>  
> >>> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
> >>> index 6c9bca78047c4..5a2b0a81ae197 100644
> >>> --- a/include/asm-generic/pgtable-nopud.h
> >>> +++ b/include/asm-generic/pgtable-nopud.h
> >>> @@ -47,6 +47,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
> >>>  }
> >>>  #define pud_offset pud_offset
> >>>  
> >>> +static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (pud_t *)p4dp;
> >>> +}
> >>> +#define pud_offset_lockless pud_offset_lockless
> >>> +
> >>>  #define pud_val(x)				(p4d_val((x).p4d))
> >>>  #define __pud(x)				((pud_t) { __p4d(x) })
> >>>  
> >>>
> >>
> >> This commit seems to fix a real issue as reported by sashiko.
> >>
> >> @Levi, can you identify the correct Fixes: tag?
> >>
> >>
> >> "On arm64 with CONFIG_PGTABLE_LEVELS=3 (CONFIG_ARM64_4K_PAGES=y and
> >> CONFIG_ARM64_VA_BITS_39=y), gup_fast_pud_range() passes a stack pointer as
> >> pudp to gup_fast_pud_leaf(), turning the post-pinning PUD revalidation
> >> check into a no-op.
> >> arch/arm64/include/asm/pgtable.h defines pud_offset_lockless() only when
> >> CONFIG_PGTABLE_LEVELS > 3 and lacks a folded override matching
> >> p4d_offset_lockless_folded().  When CONFIG_PGTABLE_LEVELS is 3,
> >> pud_offset_lockless(p4dp, p4d, addr) falls back to the generic
> >> pud_offset(&(p4d), addr), which under <asm-generic/pgtable-nopud.h>
> >> evaluates to (pud_t *)&p4d: the address of the local p4d variable on the
> >> stack of gup_fast_pud_range() rather than the live page table entry.
> >> CPU0                                  CPU1
> >> gup_fast_pud_range()
> >>   pudp = pud_offset_lockless(p4dp, p4d, addr)
> >>     /* pudp = (pud_t *)&p4d */
> >>   pud = pudp_get(pudp)
> >>   gup_fast_pud_leaf(pud, pudp, ...)
> >>                                       munmap() / mprotect()
> >>                                         /* zaps or write-protects
> >>                                            live PUD entry */
> >>     folio = try_grab_folio_fast(...)
> >>     pud_val(orig) != pud_val(pudp_get(pudp))
> >>       /* reads stack p4d; always false */
> >> When lockless fast GUP on a 1GB PUD leaf mapping (such as a 1GB HugeTLB or
> >> DAX PUD page) races with munmap(), mprotect(), COW fork() or
> >> __split_huge_pud(), gup_fast_pud_leaf() re-reads the unchanged stack copy
> >> instead of the live entry and fails to detect that the PUD changed before
> >> try_grab_folio_fast() acquired the pin.  Callers can then retain pins on
> >> or write to an unmapped or write-protected 1GB folio, causing memory or
> >> data corruption."
> > 
> > Thanks. I'll add with
> > 
> >   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> > 
> > where applied pXd_offset_lockless() with stack value in the generic implemenation.
> 
> Is this something we want to CC stable and merge early?

Agree. But I'm testing build on the latest mm-unstable again.
After above. I'd like to send the v3 series with below commit message
for this patch:

  mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables

  The default helpers fallback to pud_offset(), passing a pointer to the
  stack value.

  Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
  but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
  pointer to the stack value like the default handlers would.

  With this patch, Drop the arm64 custom variant that did that. As it documents:

          Note: reusing the original pointer means that it may be
          dereferenced the same (live) page-table entry multiple times.
          This is safe because it is still only loaded once in the
          context of each level and the CPU guarantees same-address
          read-after-read ordering.

  Do not document this, as the double read will be removed in the next patch.

  Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
  entry rather than a stack copy, ensuring that concurrent mapping changes
  are detected when the pXd level is folded.

  Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
  Cc: <stable@vger.kernel.org>
  Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Or, do you want to post this patch separately first?

-- 
Sincerely,
Yeoreum Yun

