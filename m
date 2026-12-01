Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48004606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R762YUNP
Received: by kanga.kvack.org (Postfix)
	id 238896B00EF; Tue,  1 Dec 2026 06:48:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 211166B05B1; Tue,  1 Dec 2026 06:48:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D8C06B05B4; Tue,  1 Dec 2026 06:48:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D25426B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:48:25 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2309CA8BB2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:48:25 +0000 (UTC)
X-FDA: 85495241370.12.A2FDED9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4991D140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:48:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R762YUNP;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796125703;
	b=OKzyJMiyA51BbgaA9kVbe3ZVfa4aIb/S6ALj69VwoXZlf+HjR5/38U8ry4nXkRWaJ502pj
	l2vdS2/I6LJpQUF7dVUkPVhqDseS9PjcJ3yZk6R0kDW8CHOw6wZH7e6+LdcD13rAvU4lKy
	FDC7k6xtABCXS9YDlo9t3lIcTrTpNgg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796125703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MJTFFLAwOe1K6UT6MyUCjIq1u+cd8bSLz+QimRXsuFA=;
	b=feHnIuRzwydmF96ekV8a1nsq586Y/mQpMqpt9zXuGFsHxHErzTiAg3CgOxz6qhk2hEOm2e
	hMaIaf2RXnqy6t7r9dry/ywvDfCrWOjzSgWWwE2m5bNIxBduwuOwXRctzVEDbTvXGKGdRi
	tzjOrsMnOAlb6ol7P/QifXXIdhtsmyE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R762YUNP;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 773656249E;
	Tue,  1 Dec 2026 11:48:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A6D1F00899;
	Tue,  1 Dec 2026 11:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125702;
	bh=MJTFFLAwOe1K6UT6MyUCjIq1u+cd8bSLz+QimRXsuFA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R762YUNPqRz+01X7NkyAxVC5U6WCskklxmb9f0G84Dlcq5sBjamI1EioqaohbjYFU
	 6L7/zwuatHXYT4ehDMUgigpAnslExmrzz2x/9sS+YPD6ufLBTm1p74JC3Ure2IolKB
	 o5Z/GgxVlWhXkDwXbpUB5PMtiSaTsAK2plXSfhQup1KuplHVEp8VxcT87fDy4yHsaJ
	 bOq2ixDEomREKoxtkIOMFkDrQ4b76huLgFFY5a7Itd+ZEYeJuU5nIlbNfFEDY1puSR
	 05PCYlcFR9/+OARdv/jBBrz3pwRQbOkdU3dNXt3tuQaY7wIwB0E2rUd/oacZN4Z+1+
	 8kZsbm+l+yEIQ==
Message-ID: <f6d66801-bed7-4dfd-8fc8-70ccc41c5f95@kernel.org>
Date: Tue, 1 Dec 2026 12:48:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4991D140009
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 7dizkrun1ari447a1knbwgq35n9muxe7
X-HE-Tag: 1796125703-356870
X-HE-Meta: U2FsdGVkX18nXmdIoJgoplHHLzo53nLBfvr6FMsgRZEQleByPVDCzxlbKwd2HQYQKl807tC4HOQrd0z05VSgR7fZy6kqXIAdgtFO0KiplxDHNPGud/5i8mJDAtjfUGF0IPjWOpXpttup0xvcBqhB9Gk6gv6WRmMg9CIliGP4Ja03JNLuttJmuzgLM5tM4Sehw1YxH6kjkQsNW5ajEy9QXwEzuGRnhqbeyDFfbwy4A8MzYS6az4jDYLTi6E65m4ZD6p5MBtYiaRsSL3cGrM5W/5edt0UYN9yL7Vng3rt9NUZBWTtHxasCZZItXt31CWm8PKht1MEZPISlcPgFJhSBoaX5AST0o5WyfwFeWrvKl4WdRyA/N8142LnoCxV1M3HnptHaoIIsZarx0dUk/n9fFYndD5zkktBgkEyoO4oHYVT9YDUf2qEpavfHyTDhR47Tv6c+9I6JGBXOxor3UtCVjNyr3hbJoOtO5b8T0pT9qXqrIdvLhHSOaBHmoPC7ZhQTvjJgRMH4BF2Tcy8vV3X62yERdfcyCMP9PiVc5qGN1MfKc+PQ1E6OhKkqsehzd4kKdYKGSmwHwRJcBppo+248xd9okyHS0G8/zBOPINhWNnHg/O1Ym/9dqhOwVjVu8J7oe/nuPuuSFMlgyDwY2AryuWsLL5Bk8CI61UGrqe+IYkCU4ivSmogEPX90RBGMDbfp6eIqnfLAfcu4Wf/dGIYwlv9LJrWuh9VFmeeuNFMaO/muEZvil0UaHD3bsrhNJdESmMK+X5RSUaeNQ/piJjdiq0fFOMPw4+SYZvQNRvwUFisZsvlu9NoQd47i1l2pbeLGxuWI08BErxLxDoS8tg71IDp4iEd75s3154hKbe7XoA8Q9RtmRb/ZmUryGlsEt3TbKl+RvPX0JBiD9Wte0cwQryQnS/LvxzqLaB6kk64mN0w+76SlFjw5WEQmI3TH9ygyLYqA/R1pR3xuKhmcLMN
 KJAPrhCC
 y34ZfYE3aZ+LtoQGEmELY9yF4jzd+TiEeFVnRddqkx6jEEReyuDUiiaRlJM46dHDTtS4h7W85QXiJe9fhGtkfjsUx0FNqg1ZBaqtVoveln8AkvzH+J2oGqmNUWp2fX0AgVajEfr+PM4dezgTKuClqKIOy3c1j7oA31UD24bvlMJfzPBVzXJ8aiidIYJ7txZo4eYY8CoFvF6oCP9OxH1lLN+L3Y3u6Dp2zmMV2r1SJ6E+ZEGISzunEGXnCUUJwV2Gc/h47KB0dSjN5bmHZO+mdPX7uEPR8JAtHuxAEac707fgl/ZnDDmZv6zzjKQYbm2n4yQXUGmVO046SnTWy4u050nPfyefUdK6Dr9L1U0bn11FcWKjALW86wSjUQ9puWUXuuP772aksDKO5+7NljuwhPvsSvW3dN5kgArdCKju33up6IIrzlzr6OGHNT9rnqEw78o3Z36bC425fH9XEvxt7AdTHM3McQmfv9mDgrtfYqkQ7ZF4Ueq1DzxkeQu4gBjrMHny2yOgbG3A+Mu6ctgHEtgVhW4LsCKhc7kfcKFTrNsCr+YoOm4T7K9wDwEkAKiY/myhSOYe5Fbo7RK2cn1Qeuw3o7Wut//tC2vKliEoa2v86ZTSZbIyomIEl/YTTX3mYYzL/wG8A6liH2++UtIZr5qd9Df4P0i136aHCM4STAmLFsWFtQOW8ORfQVS7YZ9GV1Oz62FIMwFEQR685C1WUzlcPyBdwKegCNfiiRR6DBXEG7DWxYhZuI6g7NrEKzZIwVZT2KtyUdsgoAGvTpisw9cjmpQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 
> This issue was recently reported by Christophe Leroy [1] for ppc32
> preventing futher code conversion to ptep_get()/pmdp_get()/... helper
> and the same behavior can also be observed on arm64 when built with
> 2- or 3-level page tables
> 
> e.g) perf_get_page_size() in arm64 with CONFIG_PGTABLE_LEVEL=3:
> 
> 00000000000052a0 <perf_get_page_size>:
>     ...
>     52dc: d53b4234     	mrs	x20, DAIF
>     52e0: d50343df     	msr	DAIFSet, #0x3
>     ...
>     52fc: d35e9a69     	ubfx	x9, x19, #30, #9        /* pud_offset_lockless() */
>     5300: f9403508     	ldr	x8, [x8, #0x68]
>     5304: f869790a     	ldr	x10, [x8, x9, lsl #3]   /* pudp_get() */
>     5308: f90007ea     	str	x10, [sp, #0x8]
>     530c: f8697908     	ldr	x8, [x8, x9, lsl #3]    /* pudp_get() */
>     ...
>     5360: 90000009     	adrp	x9, 0x5000 <perf_prepare_sample+0x548>
>     5364: 92746908     	and	x8, x8, #0x7ffffff000
>     5368: d3557675     	ubfx	x21, x19, #21, #9       /* pmd_offset_lockless() */
>     ...
>     5394: f8757ac8     	ldr	x8, [x22, x21, lsl #3]  /* pmdp_get() */
> 
> Though PGTABLE_LEVEL=3, since the pudp_get() still remain with
> READ_ONCE(), there's redundant load for the pud which is folded.
> 
> To prevent generating suboptimal code, make pXdp_get() return a dummy
> entry for compile-time folded page tables, make the helpers such as
> pXd_offset()/pXd_offset_lockless(), set_pXd() validate dummy entries
> at compile time to catch the wrong usage and prohibit calls to
> pXd_page() in pgtable-nopXd.h.
> 
> This series does not change the behaviour of existing code that directly
> manipulates folded page-table levels using set_pgd(), pgd_page_vaddr(), and
> related helpers. Those helpers continue to behave as before.
> 
> The new restrictions only apply to code that adopts the pXdp_get()-based
> access model for compile-time folded page tables.
> 
> As the pXdp_get() can return *dummy* entry, some of code using
> the stack value where saves the pXdp_get() could be a problematic:
> 
>   1. Passing address of stack value where saves the pXdp_get() result
>      to pXd_offset() for example:
> 
>        pud_t *pudp, pud;
>        pmd_t *pmdp;
> 
>        pud = pudp_get(pudp, address);
>        pmdp = pmd_offset(&pud, pud, address);
> 
>      (e.g. host_pfn_mapping_level() in loongarch).
> 
>   2. Using the pXdp_get() result to use as argument of pXd_val() and
>      to check prot without checking pgtable is folded.
>      for example, x86's effective_prot().
> 
>   3. Using set_pXd() with pXdp_get() will set problematic dummy entry
>      in folded page table like:
> 
>        set_pXd(pxdp, pXdp_get(pxdp_k));
> 
>   4. Using pgd_page_vaddr() to get the first-level pgtable.
>      passing dummy pxdp_get() for pgd_page_vaddr() will return wrong
>      address. Therefore, make pgd_page_vaddr() and pXd_pgtable() to
>      trigger the error for improper usage with folded dummy entry in the
>      generic compile-time folded pgtable.
> 
> Thanksfully, above cases are rare since (1) most of usage using
> pXd_offset() with result of upper pXd_offset(), (2) it's extreamely
> rare to use pXd_val() for non-leaf entry in the kernel,
> (3) is to handle the vmalloc_fault or set the first level of page table
> and (4) to setup early page table and etc.
> 
> Therefore, properly handle this uncommon and problematic pattern, and
> document the current design of compile-time folded page tables.
> 
> This patch is based on mm-unstable.
> 
> Future work
> ===========
>  - print_bad_page_map() and show_pte() still prints dummy values
>    instead of printing the same content for all generic compile-time
>    folded page tables. We might want to skip printing dummy values later.
> 
>  - We currently catch abuse of dummy values on the stack at compile-time by
>    relying on constant propagation by the compiler. Usama's work [3] on using
>    distinct types for sw vs. hw PTEs could help here as well."
> 
>  - Clean up vmalloc fault handling by synchronizing the vmalloc entry on
>    32-bit architectures. This code is almost identical across architectures.
> 
>  - Unfortunately, the current design of compile-time folded page tables appears
>    to be internally consistent but confusing. For example,
>    when CONFIG_PGTABLE_LEVELS is 2, p4d, pud, and pmd are expected to
>    be folded into pgd. However, the architecture code uses set_pmd()
>    to update the top-level page-table entry, even though it includes pgtable-nopmd.h.
> 
>    In the future, it would be good to eliminate this source of confusion,
>    possibly by treating all folded upper levels consistently as dummy wrappers
>    around the highest real page-table level:
> 
>          NOPGD
>    --> +------+           P4D
>        | ptr0 |-------> +------+           PUD
>        +------+         | ptr0 |-------> +-----+
>                         | ptr1 |-        | ptr | -------> ...
>                         | ptr2 | \       | ptr |
>                         | ptr3 |  \        ...
>                           ...      \
>                                     \        PUD
>                                      +----> +-----+
>                                             | ptr | -------> ...
>                                             | ptr |
>                                               ...
> 
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> Link: [2] https://lore.kernel.org/all/20251113014656.2605447-1-samuel.holland@sifive.com/
> Link: [3] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com
> 
> Patch History
> =============
> from v2 to v3:
>   - rebased on the latest mm-core/for-next
>   - add fixes tags.
>   - https://lore.kernel.org/all/20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com/
> 
> from v1 to v2:
>   - fix docutils warning.
>   - Link to v1: https://lore.kernel.org/r/20260921-dummy_ptxp3-v1-0-cd40cf68242e@arm.com
> 
> from RFC v3 to v1:
>   - Drop and rebase for CONFIG_X86_DIRECT_GBPAGES and use the Dave's
>     patch (https://lore.kernel.org/all/20260902194718.E1FF3041@davehans-spike.ostc.intel.com/)
>   - Link to RFC v3: https://lore.kernel.org/r/20260902-dummy_ptxp3-v3-0-5d8f5b17c25c@arm.com
> 
> from RFC v2 to RFC v3:
>   - repasre commit message
>   - move ptdump_pgtable_first_level() into pgalloc.h
>   - skip the huge pud operation when CONFIG_X86_DIRECT_GBPAGES is disabled
>   - docuemtns compile-time folded page table
>   - drop the applied patch.
>   - Link to RFC v2: https://lore.kernel.org/all/20260722-dummy_ptxp3-v2-0-d9e4bad31e0a@arm.com/
> 
> from RFC v1 to RFC v2:
>   - Restore slient fallback to next pXd in set_pXd() and pXd_pgtable()
>     and add check whether they're called with dummy entry.
>   - Add some comment for returning first entry of pgd in arm with
>     2 pgtable-level
>   - Link to RFC v1: https://lore.kernel.org/all/20260713135614.1618183-1-yeoreum.yun@arm.com/
> 
> ---
> Dave Hansen (1):
>       x86/mm: Introduce helper for checking direct map 1G page support
> 
> David Hildenbrand (Arm) (13):
>       mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
>       ARM: mm: make nommu pgd_t a scalar
>       ARM: mm: make 2-level pgd_t a scalar
>       ARM: mm: remove custom pgdp_get()
>       LoongArch: mm: define pud_leaf() only when PUD exists
>       MIPS: mm: define pud_leaf() only when PUD exists
>       mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
>       openrisc/pgtable: drop __pmd_offset()
>       mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
>       mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
>       mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
>       mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
>       Documentation: mm: clarify behaviour of compile-time folded page tables
> 
> Yeoreum Yun (6):
>       loongarch: kvm: remove stack copy address of pXd in pXd_offset()
>       riscv: kvm: remove stack copy address of pXd in pXd_offset()
>       riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
>       mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
>       x86: mm: use pgtable_level enum in effective_prot_pXd()
>       x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()
> 
>  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
>  arch/arm/include/asm/page-nommu.h           |  4 +-
>  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
>  arch/arm/include/asm/pgtable.h              |  2 -
>  arch/arm64/include/asm/pgtable.h            | 23 --------
>  arch/loongarch/include/asm/pgtable.h        |  2 +
>  arch/loongarch/kvm/mmu.c                    | 20 ++++---
>  arch/mips/include/asm/pgtable.h             |  2 +
>  arch/openrisc/include/asm/pgtable.h         |  3 --
>  arch/riscv/kvm/mmu.c                        | 20 ++++---
>  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
>  arch/x86/include/asm/pgtable.h              | 14 +++++
>  arch/x86/kernel/cpu/common.c                |  2 +-
>  arch/x86/kernel/machine_kexec_64.c          |  2 +-
>  arch/x86/mm/dump_pagetables.c               | 18 ++++---
>  arch/x86/mm/init.c                          |  2 +-
>  arch/x86/mm/pat/set_memory.c                |  6 +--
>  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
>  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
>  21 files changed, 369 insertions(+), 140 deletions(-)
> ---
> base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
> change-id: 20260722-dummy_ptxp3-3741d78cc70f
> 
> Best regards,

I asked claude for patch description/cover-letter issues/nits and it pointed out some
things.

Can you double check if anything in there is wrong?


diff -ru a2/00-cover.txt b2/00-cover.txt
--- a/00-cover.txt
+++ b/00-cover.txt
@@ -2,35 +2,35 @@
 
 Using ptep_get() and its counterparts in common code is suboptimal on
 kernel configurations with generic compile-time folded page tables.
-By default, ptep_get() and its friends expands to READ_ONCE(),
+By default, ptep_get() and its friends expand to READ_ONCE(),
 forcing the compiler to emit a load even when the value is not used afterwards.
 
 This issue was recently reported by Christophe Leroy [1] for ppc32
-preventing futher code conversion to ptep_get()/pmdp_get()/... helper
+preventing further code conversion to ptep_get()/pmdp_get()/... helper
 and the same behavior can also be observed on arm64 when built with
 2- or 3-level page tables
 
-e.g) perf_get_page_size() in arm64 with CONFIG_PGTABLE_LEVEL=3:
+For example, perf_get_page_size() on arm64 with CONFIG_PGTABLE_LEVELS=3:
 
 00000000000052a0 <perf_get_page_size>:
     ...
-    52dc: d53b4234     	mrs	x20, DAIF
-    52e0: d50343df     	msr	DAIFSet, #0x3
+    52dc: d53b4234      mrs     x20, DAIF
+    52e0: d50343df      msr     DAIFSet, #0x3
     ...
-    52fc: d35e9a69     	ubfx	x9, x19, #30, #9        /* pud_offset_lockless() */
-    5300: f9403508     	ldr	x8, [x8, #0x68]
-    5304: f869790a     	ldr	x10, [x8, x9, lsl #3]   /* pudp_get() */
-    5308: f90007ea     	str	x10, [sp, #0x8]
-    530c: f8697908     	ldr	x8, [x8, x9, lsl #3]    /* pudp_get() */
+    52fc: d35e9a69      ubfx    x9, x19, #30, #9        /* pud_offset_lockless() */
+    5300: f9403508      ldr     x8, [x8, #0x68]
+    5304: f869790a      ldr     x10, [x8, x9, lsl #3]   /* pudp_get() */
+    5308: f90007ea      str     x10, [sp, #0x8]
+    530c: f8697908      ldr     x8, [x8, x9, lsl #3]    /* pudp_get() */
     ...
-    5360: 90000009     	adrp	x9, 0x5000 <perf_prepare_sample+0x548>
-    5364: 92746908     	and	x8, x8, #0x7ffffff000
-    5368: d3557675     	ubfx	x21, x19, #21, #9       /* pmd_offset_lockless() */
+    5360: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
+    5364: 92746908      and     x8, x8, #0x7ffffff000
+    5368: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
     ...
-    5394: f8757ac8     	ldr	x8, [x22, x21, lsl #3]  /* pmdp_get() */
+    5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
 
-Though PGTABLE_LEVEL=3, since the pudp_get() still remain with
-READ_ONCE(), there's redundant load for the pud which is folded.
+Although the pud is folded with PGTABLE_LEVELS=3, pudp_get() still uses
+READ_ONCE(), resulting in a redundant load of the folded pud.
 
 To prevent generating suboptimal code, make pXdp_get() return a dummy
 entry for compile-time folded page tables, make the helpers such as
@@ -38,24 +38,23 @@
 at compile time to catch the wrong usage and prohibit calls to
 pXd_page() in pgtable-nopXd.h.
 
-This series does not change the behaviour of existing code that directly
-manipulates folded page-table levels using set_pgd(), pgd_page_vaddr(), and
-related helpers. Those helpers continue to behave as before.
+Existing code that directly manipulates folded page-table levels using
+set_pgd(), pgd_page_vaddr(), and related helpers on real entries keeps
+working as before. Only passing dummy entries obtained through
+pXdp_get() is rejected at compile time, and pXd_page() can no longer be
+used for folded levels.
 
-The new restrictions only apply to code that adopts the pXdp_get()-based
-access model for compile-time folded page tables.
+As pXdp_get() can return a *dummy* entry, code that uses the stack
+value holding the pXdp_get() result can be problematic:
 
-As the pXdp_get() can return *dummy* entry, some of code using
-the stack value where saves the pXdp_get() could be a problematic:
-
-  1. Passing address of stack value where saves the pXdp_get() result
-     to pXd_offset() for example:
+  1. Passing the address of the stack value holding the pXdp_get() result
+     to pXd_offset(), for example:
 
        pud_t *pudp, pud;
        pmd_t *pmdp;
 
-       pud = pudp_get(pudp, address);
-       pmdp = pmd_offset(&pud, pud, address);
+       pud = pudp_get(pudp);
+       pmdp = pmd_offset(&pud, address);
 
      (e.g. host_pfn_mapping_level() in loongarch).
 
@@ -74,8 +73,8 @@
      trigger the error for improper usage with folded dummy entry in the
      generic compile-time folded pgtable.
 
-Thanksfully, above cases are rare since (1) most of usage using
-pXd_offset() with result of upper pXd_offset(), (2) it's extreamely
+Thankfully, above cases are rare since (1) most of usage using
+pXd_offset() with result of upper pXd_offset(), (2) it's extremely
 rare to use pXd_val() for non-leaf entry in the kernel,
 (3) is to handle the vmalloc_fault or set the first level of page table
 and (4) to setup early page table and etc.
@@ -83,17 +82,15 @@
 Therefore, properly handle this uncommon and problematic pattern, and
 document the current design of compile-time folded page tables.
 
-This patch is based on mm-unstable.
-
 Future work
 ===========
- - print_bad_page_map() and show_pte() still prints dummy values
+ - print_bad_page_map() and show_pte() still print dummy values
    instead of printing the same content for all generic compile-time
    folded page tables. We might want to skip printing dummy values later.
 
  - We currently catch abuse of dummy values on the stack at compile-time by
-   relying on constant propagation by the compiler. Usama's work [3] on using
-   distinct types for sw vs. hw PTEs could help here as well."
+   relying on constant propagation by the compiler. Usama's work [2] on using
+   distinct types for sw vs. hw PTEs could help here as well.
 
  - Clean up vmalloc fault handling by synchronizing the vmalloc entry on
    32-bit architectures. This code is almost identical across architectures.
@@ -123,5 +120,4 @@
                                               ...
 
 Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
-Link: [2] https://lore.kernel.org/all/20251113014656.2605447-1-samuel.holland@sifive.com/
-Link: [3] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com
+Link: [2] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com
diff -ru a2/01.txt b2/01.txt
--- a/01.txt
+++ b/01.txt
@@ -1,26 +1,29 @@
-mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
+mm/pgtable: define (p4d|pud|pmd)_offset_lockless() for folded page tables
 
-The default helpers fallback to pud_offset(), passing a pointer to the
-stack value.
+The default helpers fall back to (p4d|pud|pmd)_offset(), passing a pointer
+to the stack value.
 
-Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
+Let's provide variants that do exactly what (p4d|pud|pmd)_offset() do,
 but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
 pointer to the stack value like the default handlers would.
 
-With this patch, Drop the arm64 custom variant that did that. As it documents:
+While at it, drop the arm64 custom variant that did that. As it documents:
 
-	Note: reusing the original pointer means that it may be
-	dereferenced the same (live) page-table entry multiple times.
+	Note: reusing the original pointer means that we may
+	dereference the same (live) page-table entry multiple times.
 	This is safe because it is still only loaded once in the
 	context of each level and the CPU guarantees same-address
 	read-after-read ordering.
 
-Do not document this, as the double read will be removed in the next patch.
+No need to document this, as we will avoid the double-read next.
 
-Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
-entry rather than a stack copy, ensuring that concurrent mapping changes
-are detected when the pXd level is folded.
+Consequently, the rechecks in fast GUP now read the live entry instead
+of a stack copy when a page table level is folded at compile time, so
+concurrent changes are detected again. This affects the pud leaf
+recheck when the pud is folded (e.g., arm64 with 3 levels), and the pmd
+leaf recheck plus the pmd recheck in gup_fast_pte_range() when the pmd
+is folded (e.g., arm64 with 2 levels).
 
-Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
-Cc: <stable@vger.kernel.org>
+Cc: stable@vger.kernel.org
+Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
 Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/02.txt b2/02.txt
--- a/02.txt
+++ b/02.txt
@@ -1,12 +1,12 @@
 ARM: mm: make nommu pgd_t a scalar
 
-As pgd_t is returned  from a function, like pgdp_get(). pgd_t shouldn't be
+As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't be
 an array.
 
 There is no need to match the actual arm page tables, because with nommu
 there are no page tables. It's all just in place to make the compiler
 happy. Making it a scalar will make the compiler happy.
 
-So let's just use an u32.
+So let's just use an unsigned long.
 
 Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/03.txt b2/03.txt
--- a/03.txt
+++ b/03.txt
@@ -3,12 +3,12 @@
 As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't
 be an array.
 
-So, just use an u64, and extract the right 32bit value in pgd_val().
+So, just use a u64, and extract the right 32bit value in pgd_val().
 
 Leave the STRICT_MM_TYPECHECKS case alone for now.
 
 As an alternative, the STRICT_MM_TYPECHECKS approach could be used here
-as well, but using an u64 looks conceptually cleaner, even though
+as well, but using a u64 looks conceptually cleaner, even though
 pgd_val() gets a bit more involved.
 
 Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/04.txt b2/04.txt
--- a/04.txt
+++ b/04.txt
@@ -1,6 +1,6 @@
 ARM: mm: remove custom pgdp_get()
 
-Now that pgd_t is no longer an array and rely on the common
+Now that pgd_t is no longer an array, rely on the common
 code pgdp_get(), which is a static inline function that returns pgd_t.
 
 Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/06.txt b2/06.txt
--- a/06.txt
+++ b/06.txt
@@ -1,8 +1,8 @@
 MIPS: mm: define pud_leaf() only when PUD exists
 
-In include/asm-generic/pgtable-nopmd.h, pud_leaf() has hardcoded
-to return false as inline function, but it misses the "define pud_leaf"
-part.
+In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
+to return false as inline function, but it misses the "define pud_leaf
+pud_leaf" part.
 
 To prepare for fixing that, define pud_leaf() only when
 __PAGETABLE_PMD_FOLDED isn't defined.
diff -ru a2/07.txt b2/07.txt
--- a/07.txt
+++ b/07.txt
@@ -1,8 +1,8 @@
 mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
 
 Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
-that it's missed to define pud_leaf() before, allowing architectures to
-unknowingly overwrite it.
+that the "#define pud_leaf pud_leaf" was missing before, allowing
+architectures to unknowingly overwrite it.
 
 Still use static inline functions (type checking), and while at it, just
 use "bool" as a return value.
diff -ru a2/08.txt b2/08.txt
--- a/08.txt
+++ b/08.txt
@@ -1,12 +1,12 @@
-loongarch: kvm: remove stack copy address of pXd in pXd_offset()
+LoongArch: KVM: Don't pass stack copies of pXd to pXd_offset()
 
 The behaviour of pXdp_get() will change with generic compile-time folded
-page tables. To prepare for that,  rework host_pfn_mapping_level() to avoid
-use of a stack copy of a pXd and pass it as argument to pXd_offset() so that
-the folded entries value is ignored.
+page tables. To prepare for that, rework host_pfn_mapping_level() to avoid
+passing the address of a stack copy of a pXd to pXd_offset(), so that
+the folded entries' value is ignored.
 
-Replace direct uses of stack-based pXd values with pXd_offset_lockless().
-And there should be no functional change.
+Replace these uses of stack-based pXd values with pXd_offset_lockless().
+There should be no functional change.
 
 Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
 Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
diff -ru a2/09.txt b2/09.txt
--- a/09.txt
+++ b/09.txt
@@ -1,12 +1,12 @@
-riscv: kvm: remove stack copy address of pXd in pXd_offset()
+RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
 
 The behaviour of pXdp_get() will change with generic compile-time folded
 page tables. To prepare for that, rework get_hva_mapping_size() to avoid
-use of a stack copy of a pXd and pass it as argument to pXd_offset() so that
-the folded entries value is ignored.
+passing the address of a stack copy of a pXd to pXd_offset(), so that
+the folded entries' value is ignored.
 
-Replace direct uses of stack-based pXd values with pXd_offset_lockless()
-and there should be no functional change.
+Replace these uses of stack-based pXd values with pXd_offset_lockless().
+There should be no functional change.
 
 Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
 Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
diff -ru a2/10.txt b2/10.txt
--- a/10.txt
+++ b/10.txt
@@ -1,4 +1,4 @@
-riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
+riscv: mm: use proper set_pXd() for generic compile-time folded pgtable in vmalloc_fault()
 
 The behaviour of pXdp_get() will change with generic compile-time folded
 page tables, making it invalid to use set_pXd() with the result of
diff -ru a2/11.txt b2/11.txt
--- a/11.txt
+++ b/11.txt
@@ -1,4 +1,4 @@
-mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
+mm/pgtable: redefine PGTABLE_LEVEL enum with ascending order from PGD
 
 The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
 from their intended usage.
@@ -8,8 +8,8 @@
 
 For consistency and cleanup, reverse the enum value ordering.
 
-Since there is no current user relies on these numbers to be ascending from
-PTE->PGD, so it can be changed to be ascending from PGD->PTE, in the
+No current user relies on these numbers to be ascending from
+PTE->PGD, so they can be changed to be ascending from PGD->PTE, in the
 direction of the page table walk.
 
 Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/13.txt b2/13.txt
--- a/13.txt
+++ b/13.txt
@@ -1,4 +1,4 @@
-x86: mm: use pgtable_level enum in effective_prot_pXd()
+x86/mm: Use pgtable_level enum in effective_prot_pXd()
 
 Instead of using hard-coded integers in effective_prot_pXd(), use the
 page-table level enum so that architecture code does not need to know
diff -ru a2/14.txt b2/14.txt
--- a/14.txt
+++ b/14.txt
@@ -1,13 +1,13 @@
-x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()
+x86/mm: Carve out the generic compile-time folded pgtable case in effective_prot()
 
 The behaviour of pXdp_get() will change with generic compile-time folded
 page tables. To prepare for that, rework effective_prot() to ignore any
-folded page tables entries, as it will unconditionally get called by
+folded page table entries, as it will unconditionally get called by
 ptdump core with pXd_val(pXdp_get()), and the value for folded entries
 really should be ignored.
 
 For this, introduce mm_first_pgtable_level() to identify the first real
-page-table level, move mm_pXd_folded() in !__ASSEMBLER__ and
+page-table level, move mm_pXd_folded() into !__ASSEMBLER__ and
 update effective_prot with higher_prot only when the current entry is not
 folded nor the first level.
 
diff -ru a2/15.txt b2/15.txt
--- a/15.txt
+++ b/15.txt
@@ -1,4 +1,4 @@
-openrisc/pgtable: drop __pmd_offset()
+openrisc: mm: drop __pmd_offset()
 
 The macro is unused, and will collide with a folded page table helper.
 Let's just remove it.
diff -ru a2/16.txt b2/16.txt
--- a/16.txt
+++ b/16.txt
@@ -5,7 +5,7 @@
 the compiler to actually read that value even though it will not actually
 be used afterwards.
 
-This was recently reported by Christophe Leroy [1] and block conversion
+This was recently reported by Christophe Leroy [1] and blocks conversion
 of more common code to pmdp_get() and friends.
 
 (using pgdp_get() as one example)
@@ -27,17 +27,17 @@
    see dummy values. The code really must be aware of folded page table
    levels. Fortunately, code usually ignores pgd_val() completely for
    page tables (with ptdump being one exception when calculating
-   effective permissions). it's checked + fixed the x86 ptdump mechanism.
+   effective permissions). We checked and fixed the x86 ptdump mechanism.
 
 2) If code passes the pgd_t to a function that would work on the result,
    it would now see dummy values. The only concern is really passing
    the pgd_t on the stack as a pointer to p4d_offset(). Most code that
    would do that, should actually use p4d_offset_lockless(), which
-   handles this properly. it's checked + fixed problematic instances.
+   handles this properly. We checked and fixed problematic instances.
 
-3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t obtained through
-   pgdp_get(). There was once such case in riscv code with set_pgd(), which
-   is fixed.
+3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t
+   obtained through pgdp_get(). There was one such case in riscv code
+   with set_pgd(), which is fixed.
 
 As an example, this is the generated code for perf_get_page_size() with
 PGTABLE_LEVELS=3 on arm64:
@@ -61,7 +61,7 @@
     5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
 
 After:
-0000000000052a0 <perf_get_page_size>:
+00000000000052a0 <perf_get_page_size>:
     ...
     52dc: d53b4234      mrs     x20, DAIF
     52e0: d50343df      msr     DAIFSet, #0x3
diff -ru a2/17.txt b2/17.txt
--- a/17.txt
+++ b/17.txt
@@ -8,7 +8,7 @@
 
 While this approach relies on the compiler propagating constants, it
 should catch most of the issues in practice. It would have caught all
-the issues were found through manual inspection.
+the issues that were found through manual inspection.
 
 To avoid build issues particularly on x86, where pgd_val() might not be
 around in some inclusion paths, perform the new checks from wrapper
diff -ru a2/18.txt b2/18.txt
--- a/18.txt
+++ b/18.txt
@@ -1,14 +1,14 @@
-mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
+mm/pgtable: disallow pXd_page() and friends with folded dummy values
 
-These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
+These helpers silently fall back to the folded helpers. With e.g., pgdp_get()
 returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
 differently than pgd_page_vaddr(*pgdp).
 
 Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
-dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
-This will catch most abuse of dummy pXdp value at compile time --
+dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable().
+This will catch most abuse of dummy pXd values at compile time --
 so far there were none, and it better stay that way.
 
-Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
 Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
 Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
+Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/19.txt b2/19.txt
--- a/19.txt
+++ b/19.txt
@@ -4,15 +4,14 @@
 compile time. Passing this value to set_pXd() could cause unexpected
 behavior.
 
-Prevent this at compile time by ensuring that all calls to
-set_pgd()/set_p4d()/set_pud() are compiled out for folded page-table
-levels. Make the compiler complain if these helpers are called with
-dummy values.
+Prevent this at compile time: make the compiler complain if
+set_pgd()/set_p4d()/set_pud() are called with dummy values for folded
+page-table levels.
 
 Since there are places where set_pXd() is called even when
 the corresponding page-table level is folded at compile time,
 drop the incorrect comments for set_pXd().
 
-Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
 Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
 Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
+Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
diff -ru a2/20.txt b2/20.txt
--- a/20.txt
+++ b/20.txt
@@ -1,10 +1,11 @@
 Documentation: mm: clarify behaviour of compile-time folded page tables
 
-Compile-time folded page tables are not necessarily easy to understand, and even
-people the were once familiar with the concept might need to refresh their memory.
+Compile-time folded page tables are not necessarily easy to understand,
+and even people that were once familiar with the concept might need to
+refresh their memory.
 
-Add proper documentation, including a nice diagram, for the current design.
-Mention details about dummy functions, including the recently changed pXdp_get()
-helpers.
+Add proper documentation, including a nice diagram, for the current
+design. Mention details about dummy functions, including the recently
+changed pXdp_get() helpers.
 
 Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

