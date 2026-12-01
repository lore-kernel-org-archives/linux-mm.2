Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1EB7606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0m2Q8um
Received: by kanga.kvack.org (Postfix)
	id F13D76B05D2; Tue,  1 Dec 2026 12:06:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC5776B0631; Tue,  1 Dec 2026 12:06:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB3816B0639; Tue,  1 Dec 2026 12:06:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AE1A16B05D2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:06:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3FF99160F67
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:06:29 +0000 (UTC)
X-FDA: 85496042898.24.1DE9E13
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4717118000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:06:27 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Z0m2Q8um;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144787;
	b=CRBh2czXjFt8E/tIFuVDJwG3lFOJ5kZKAw7wxBEtqvAAz8h+FDIrkXRdVzi9fCPT7F4Wal
	1pQ/TdS331sCxROvPHiyPf2kK7iv4cVOEaliszd27BFzSaRV8xJn3tVRmrhRcmQOKtySxv
	Y8ihKmZlpFuiooE8kgM2h+/YX1VOV4g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BhdSrCPdjN99Up2ONqm+Ert2q5uzijxbATr1ASXeqMk=;
	b=RijL89dsa1opgXjR/OwkEVcL9PzirCHrmL+9TMIZh+nGEIEjRrmQUV3KNMdpW7pFjMMC+Z
	3PJbHXzKn0boBpjRbAVnz2mh5O2FNngHgizsmDfBtEjAFNhWdR4GAbtLHrFREagE8KNst7
	OzFeFE3MW0V7jMnNtraQ/0U9i7YnTfQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Z0m2Q8um;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf06.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 51EA21516;
	Tue,  1 Dec 2026 09:06:22 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76ECF3F7D8;
	Tue,  1 Dec 2026 09:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144785; bh=nXpxQ1h2mzY7gGqbzp7orKn4OOEmc9KFR938cA2GjjU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z0m2Q8umhaxmMv75FfKEOPo9DpmdINztTWcmbqN9V+v0rJRb8Bz2Hd8NzE9LyPOcg
	 Om1QRjCrlIx6a9oVMIS2ZU2haethTpX7i57kQpd3wNg7We5oovP32l7Pi5/l0jWbp8
	 tfL5fRMYuDRBznlD4vedzw8vJoLalvt3CH1OhuLc=
Date: Tue, 1 Dec 2026 17:06:14 +0000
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
	linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
Message-ID: <aw7-hocRLIL3rjid@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <f6d66801-bed7-4dfd-8fc8-70ccc41c5f95@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f6d66801-bed7-4dfd-8fc8-70ccc41c5f95@kernel.org>
X-Stat-Signature: bi98uszfnots3my7pwjqgu857aeckh8e
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4717118000D
X-HE-Tag: 1796144787-228160
X-HE-Meta: U2FsdGVkX1+Dw9V1zPOmKU7wpUoepZI+3QvV5tdtsGMnEzB7KtaASLbqmfaJex+RGbbOSXcEPW5D9cKudp9q4wZDpN6kUmMbYbZnEvhucFpu3EkhDy64iOmX08rRbSZCNmYqOrsRLcosYQ1QZRhpjRuS28lpe7A/TZZWmFG+w2OaMW7UQA661497yz3vawRxiqOzCem3tLA1IPQz6Emo/q2V9rmTuyDBqPrdUJY4onWJkrpQs9DtCw1oRQ9KQ+ToOAgUsEKtlSgDCxVbBkFCeIRu97zPtUtkSDkVXJcb5bdT2Yo019Ldvlqi0RzmxccElT3eiC7WgjU932FOc77QmSRPbn/zmVL2DIAVgUMGPW5+oVRKlmLgIWIxOAsnC0MJx9ayjENz6Mr69PUxHqrgAMKTWYMhPXRylHFhwCnG6U94lsM0/P7QzoGb54W8OsCkeT4OJCTDu3NTmJEcME1yt43UA/dvjStbPvD8PcToa6CCwo1XmHGTUJPJWqQWvr8dZFD1NpuvIRxs9xVbLjjum/TojxSHiA0wS0EtXR6mHIa/RwU7g0P5pxjGafd4FbplGYM3SLPr1ie5pTyK9V6WSYV4D5DHRV8Ooll3KPLWpmbYjKYSI03VDo7AUOm/Z6VMrkl4c8OSvsWpIt0G5qou49AEp8Vv4hKA6QtmRaqCXxLfyGg3xTI95wFZgdCnyEwBRf9l631GkKLl7zL2v/vsNLArlnYykpahDlYDuYWP+vMVWqmYlcxbPuKcRivylEnYKY67203n2YEHvLt0LaPUflrnxd0GRFJRK0OvP46cSnShHHR5K69qrJ/nP1GH2d3pgaZQ42XJySKYNKeNyHAK4JvQfKxihmbS/ARNXzhZ7Nhu+FvehNlLTcpGUvDWePbEAcJAWhdlyhLUTcsTaINflNDfvs0cCQN34wZjVVl2linTl1FqmbHdsuVHzGNja7uOfoumipgKOfTX89jIB7g
 ZR/PKgQU
 S/nKKIiWjTnhkO+rIPeaHJDpBtkRW4yA2P/fZoC9mpyh6GMFrS8f5Rc+IGnCBRCgDqU/496sSWpMTaYaJTt8P43JFf56fBj8v/ZEAk8+RydGO8YfFwfe0MiY454UloMfZWdndH9UDeFn0hMlEuBRb+l8Gu7N7ct+4oTbyWozAUcl4bNTtKSPcQY+z20/lX9/6ZYeWrFLSkuFq7LNhGyeD396y+hwLaWtOcel78Y8Z+6ESRXdW9SsCn6sXlWELOs4LRjAoULkYvxBpwu4GpMBai701qZUyL7XMTnIJXV4H1Jj/63gmYXb1OfUFRKHgt/RM85yf0o8QN/8RBmkNhRiVKrxVULyKKGdSxvukSPbecXZ/xUQoOxZ3bKscmLwgeWSdbUP5hLqfjmK66y4XYAjk5ybCAuQWOrnfRa/m+t5z4SlN06FZduI0uhITm/Cb3Nx2PNeqevzz4cJ99MUY9www1086BO/pg2cl/XQRtKBA4uwqHyXj827FK9L5UIGCfUJjx53MUXe5a+7z2axgTsP4+yCswA06KXUZk3w9I1b0DBEhk+gmBPBBofwjdSy/AbqqaBcTn3bAU9OuZN+B8Dm4jJPMu6E9auSTIB7DXGnNi2SqGh6Ib8YvXx0O3WTmqeURcz9NlIiq5vhUFRIIcVLohXK6BVvZMlXyy8VnKEbfaiBOiT4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:48:05PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > Using ptep_get() and its counterparts in common code is suboptimal on
> > kernel configurations with generic compile-time folded page tables.
> > By default, ptep_get() and its friends expands to READ_ONCE(),
> > forcing the compiler to emit a load even when the value is not used afterwards.
> > 
> > This issue was recently reported by Christophe Leroy [1] for ppc32
> > preventing futher code conversion to ptep_get()/pmdp_get()/... helper
> > and the same behavior can also be observed on arm64 when built with
> > 2- or 3-level page tables
> > 
> > e.g) perf_get_page_size() in arm64 with CONFIG_PGTABLE_LEVEL=3:
> > 
> > 00000000000052a0 <perf_get_page_size>:
> >     ...
> >     52dc: d53b4234     	mrs	x20, DAIF
> >     52e0: d50343df     	msr	DAIFSet, #0x3
> >     ...
> >     52fc: d35e9a69     	ubfx	x9, x19, #30, #9        /* pud_offset_lockless() */
> >     5300: f9403508     	ldr	x8, [x8, #0x68]
> >     5304: f869790a     	ldr	x10, [x8, x9, lsl #3]   /* pudp_get() */
> >     5308: f90007ea     	str	x10, [sp, #0x8]
> >     530c: f8697908     	ldr	x8, [x8, x9, lsl #3]    /* pudp_get() */
> >     ...
> >     5360: 90000009     	adrp	x9, 0x5000 <perf_prepare_sample+0x548>
> >     5364: 92746908     	and	x8, x8, #0x7ffffff000
> >     5368: d3557675     	ubfx	x21, x19, #21, #9       /* pmd_offset_lockless() */
> >     ...
> >     5394: f8757ac8     	ldr	x8, [x22, x21, lsl #3]  /* pmdp_get() */
> > 
> > Though PGTABLE_LEVEL=3, since the pudp_get() still remain with
> > READ_ONCE(), there's redundant load for the pud which is folded.
> > 
> > To prevent generating suboptimal code, make pXdp_get() return a dummy
> > entry for compile-time folded page tables, make the helpers such as
> > pXd_offset()/pXd_offset_lockless(), set_pXd() validate dummy entries
> > at compile time to catch the wrong usage and prohibit calls to
> > pXd_page() in pgtable-nopXd.h.
> > 
> > This series does not change the behaviour of existing code that directly
> > manipulates folded page-table levels using set_pgd(), pgd_page_vaddr(), and
> > related helpers. Those helpers continue to behave as before.
> > 
> > The new restrictions only apply to code that adopts the pXdp_get()-based
> > access model for compile-time folded page tables.
> > 
> > As the pXdp_get() can return *dummy* entry, some of code using
> > the stack value where saves the pXdp_get() could be a problematic:
> > 
> >   1. Passing address of stack value where saves the pXdp_get() result
> >      to pXd_offset() for example:
> > 
> >        pud_t *pudp, pud;
> >        pmd_t *pmdp;
> > 
> >        pud = pudp_get(pudp, address);
> >        pmdp = pmd_offset(&pud, pud, address);
> > 
> >      (e.g. host_pfn_mapping_level() in loongarch).
> > 
> >   2. Using the pXdp_get() result to use as argument of pXd_val() and
> >      to check prot without checking pgtable is folded.
> >      for example, x86's effective_prot().
> > 
> >   3. Using set_pXd() with pXdp_get() will set problematic dummy entry
> >      in folded page table like:
> > 
> >        set_pXd(pxdp, pXdp_get(pxdp_k));
> > 
> >   4. Using pgd_page_vaddr() to get the first-level pgtable.
> >      passing dummy pxdp_get() for pgd_page_vaddr() will return wrong
> >      address. Therefore, make pgd_page_vaddr() and pXd_pgtable() to
> >      trigger the error for improper usage with folded dummy entry in the
> >      generic compile-time folded pgtable.
> > 
> > Thanksfully, above cases are rare since (1) most of usage using
> > pXd_offset() with result of upper pXd_offset(), (2) it's extreamely
> > rare to use pXd_val() for non-leaf entry in the kernel,
> > (3) is to handle the vmalloc_fault or set the first level of page table
> > and (4) to setup early page table and etc.
> > 
> > Therefore, properly handle this uncommon and problematic pattern, and
> > document the current design of compile-time folded page tables.
> > 
> > This patch is based on mm-unstable.
> > 
> > Future work
> > ===========
> >  - print_bad_page_map() and show_pte() still prints dummy values
> >    instead of printing the same content for all generic compile-time
> >    folded page tables. We might want to skip printing dummy values later.
> > 
> >  - We currently catch abuse of dummy values on the stack at compile-time by
> >    relying on constant propagation by the compiler. Usama's work [3] on using
> >    distinct types for sw vs. hw PTEs could help here as well."
> > 
> >  - Clean up vmalloc fault handling by synchronizing the vmalloc entry on
> >    32-bit architectures. This code is almost identical across architectures.
> > 
> >  - Unfortunately, the current design of compile-time folded page tables appears
> >    to be internally consistent but confusing. For example,
> >    when CONFIG_PGTABLE_LEVELS is 2, p4d, pud, and pmd are expected to
> >    be folded into pgd. However, the architecture code uses set_pmd()
> >    to update the top-level page-table entry, even though it includes pgtable-nopmd.h.
> > 
> >    In the future, it would be good to eliminate this source of confusion,
> >    possibly by treating all folded upper levels consistently as dummy wrappers
> >    around the highest real page-table level:
> > 
> >          NOPGD
> >    --> +------+           P4D
> >        | ptr0 |-------> +------+           PUD
> >        +------+         | ptr0 |-------> +-----+
> >                         | ptr1 |-        | ptr | -------> ...
> >                         | ptr2 | \       | ptr |
> >                         | ptr3 |  \        ...
> >                           ...      \
> >                                     \        PUD
> >                                      +----> +-----+
> >                                             | ptr | -------> ...
> >                                             | ptr |
> >                                               ...
> > 
> > Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> > Link: [2] https://lore.kernel.org/all/20251113014656.2605447-1-samuel.holland@sifive.com/
> > Link: [3] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com
> > 
> > Patch History
> > =============
> > from v2 to v3:
> >   - rebased on the latest mm-core/for-next
> >   - add fixes tags.
> >   - https://lore.kernel.org/all/20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com/
> > 
> > from v1 to v2:
> >   - fix docutils warning.
> >   - Link to v1: https://lore.kernel.org/r/20260921-dummy_ptxp3-v1-0-cd40cf68242e@arm.com
> > 
> > from RFC v3 to v1:
> >   - Drop and rebase for CONFIG_X86_DIRECT_GBPAGES and use the Dave's
> >     patch (https://lore.kernel.org/all/20260902194718.E1FF3041@davehans-spike.ostc.intel.com/)
> >   - Link to RFC v3: https://lore.kernel.org/r/20260902-dummy_ptxp3-v3-0-5d8f5b17c25c@arm.com
> > 
> > from RFC v2 to RFC v3:
> >   - repasre commit message
> >   - move ptdump_pgtable_first_level() into pgalloc.h
> >   - skip the huge pud operation when CONFIG_X86_DIRECT_GBPAGES is disabled
> >   - docuemtns compile-time folded page table
> >   - drop the applied patch.
> >   - Link to RFC v2: https://lore.kernel.org/all/20260722-dummy_ptxp3-v2-0-d9e4bad31e0a@arm.com/
> > 
> > from RFC v1 to RFC v2:
> >   - Restore slient fallback to next pXd in set_pXd() and pXd_pgtable()
> >     and add check whether they're called with dummy entry.
> >   - Add some comment for returning first entry of pgd in arm with
> >     2 pgtable-level
> >   - Link to RFC v1: https://lore.kernel.org/all/20260713135614.1618183-1-yeoreum.yun@arm.com/
> > 
> > ---
> > Dave Hansen (1):
> >       x86/mm: Introduce helper for checking direct map 1G page support
> > 
> > David Hildenbrand (Arm) (13):
> >       mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
> >       ARM: mm: make nommu pgd_t a scalar
> >       ARM: mm: make 2-level pgd_t a scalar
> >       ARM: mm: remove custom pgdp_get()
> >       LoongArch: mm: define pud_leaf() only when PUD exists
> >       MIPS: mm: define pud_leaf() only when PUD exists
> >       mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
> >       openrisc/pgtable: drop __pmd_offset()
> >       mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
> >       mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
> >       mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
> >       mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
> >       Documentation: mm: clarify behaviour of compile-time folded page tables
> > 
> > Yeoreum Yun (6):
> >       loongarch: kvm: remove stack copy address of pXd in pXd_offset()
> >       riscv: kvm: remove stack copy address of pXd in pXd_offset()
> >       riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
> >       mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
> >       x86: mm: use pgtable_level enum in effective_prot_pXd()
> >       x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()
> > 
> >  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
> >  arch/arm/include/asm/page-nommu.h           |  4 +-
> >  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
> >  arch/arm/include/asm/pgtable.h              |  2 -
> >  arch/arm64/include/asm/pgtable.h            | 23 --------
> >  arch/loongarch/include/asm/pgtable.h        |  2 +
> >  arch/loongarch/kvm/mmu.c                    | 20 ++++---
> >  arch/mips/include/asm/pgtable.h             |  2 +
> >  arch/openrisc/include/asm/pgtable.h         |  3 --
> >  arch/riscv/kvm/mmu.c                        | 20 ++++---
> >  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
> >  arch/x86/include/asm/pgtable.h              | 14 +++++
> >  arch/x86/kernel/cpu/common.c                |  2 +-
> >  arch/x86/kernel/machine_kexec_64.c          |  2 +-
> >  arch/x86/mm/dump_pagetables.c               | 18 ++++---
> >  arch/x86/mm/init.c                          |  2 +-
> >  arch/x86/mm/pat/set_memory.c                |  6 +--
> >  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
> >  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
> >  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
> >  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
> >  21 files changed, 369 insertions(+), 140 deletions(-)
> > ---
> > base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
> > change-id: 20260722-dummy_ptxp3-3741d78cc70f
> > 
> > Best regards,
> 
> I asked claude for patch description/cover-letter issues/nits and it pointed out some
> things.
> 
> Can you double check if anything in there is wrong?

Look good to me. I'll apply. Thanks ;)

[...]


-- 
Sincerely,
Yeoreum Yun

