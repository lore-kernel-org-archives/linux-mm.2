Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E802B606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hXxDoJZi
Received: by kanga.kvack.org (Postfix)
	id 0A3C06B05B7; Tue,  1 Dec 2026 11:54:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 054A96B0616; Tue,  1 Dec 2026 11:54:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E85B96B0618; Tue,  1 Dec 2026 11:54:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 82F476B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:54:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 25C6AA07D6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:54:48 +0000 (UTC)
X-FDA: 85496013456.05.B10C43A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 58FA740009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:54:46 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hXxDoJZi;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144086;
	b=EedKZu0pwb0JmPIR+ej7xxsibAxzoBfUAY2zLy5Ee3OJkLCiyjWk8NxIm9bOHcFWwG+o1g
	5W6nX4Ek+jANKOs6+m03kRcYtdcqzocJKEN0wpjRNy7BzsuxkbJ87cUnxlJsKZAK+wDrs6
	fARuMGrMyZA/ujmwj6BrQr4BrrIZ14o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qHxk33l36ZzVHvEoLNN8D8ihVgvAQtmi/pbmRO8+zdE=;
	b=NxcM3zVfz6g0GIfR7QDB+2WQO7zc8QKD30vjKFgGAr4OEwW5+Aktl06bksthBdUP3PLU6F
	TYDSKjPTYJb0gYrCnUv0kP5XCk92JtD6a9FZ9qquTfS6uuYZSA8fxQyB/qXPMrThFqaQP5
	ZWl8rOf14WvQzE0Gyx7ivlJXA4jzevg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hXxDoJZi;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B4CAD1575;
	Tue,  1 Dec 2026 08:54:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1B4F93F86F;
	Tue,  1 Dec 2026 08:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144085; bh=cFe9TMHh9WtOSGnA4q5C28DXv31d3jsD2yPgnP91ZcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hXxDoJZis/nUL3+ytZXmisp33MYjFnwDlVqCluUFniJ+xqnSd72jUqfH74tfUu6e4
	 JA6fcAwWvcne/3b7Uy9ya+BOu+sFbikVOClLPpqWTFBcFF0SGQSHVJfbbfnGG/QPNB
	 DZrLlzRGk8JtnRZ3ZjO86kwgpBCh7IEjdZVPwkE0=
Date: Tue, 1 Dec 2026 16:54:37 +0000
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
Subject: Re: [PATCH v3 16/20] mm/pgtable: optimize pmdp_get() and friends for
 folded pagetable levels
Message-ID: <aw77zbn3RTJxSOWD@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-16-456081a8ed0e@arm.com>
 <ba298ae0-6c91-492a-a230-6d1e127df419@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ba298ae0-6c91-492a-a230-6d1e127df419@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 58FA740009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: w3f6cuk9j8h5hesjzk7hf1a4zya4r9tm
X-HE-Tag: 1796144086-345468
X-HE-Meta: U2FsdGVkX1+Uo23H5gQiVDHU4HpZv11/MFiCzgp+Y7xEHCRmt+HNmtiepOtc9q9UXKibyMN9Qe3ctRcKJt97z429Jlq7rVRBW5GF7+AFAk6eDEhpEdrJ3eDzGbj5KGCyxxXiBnBqNiNOfjuJ4Hss65We6gtBIRQ/IeiUsIB3FZmcCta6Enk1jIeGLHCXGJ48xQHYqi1Td0A55WKdbQotma1tTzVnqXu6/SLrcYJOInRkfVtOKWlpPnABIGHbHQyxX2DC8lHDJP8suygNQE+IdJPEuSQ44WWL9SnY9Of9BYDCu79jkYkObVYS5HuT1gzayBeFqruh0DVphkHehv8j7ks3gOKkh975ErzGthjlOBvgTWtCQASzrzhbrAkl8m0BUj3VkswIIk2fZMQNE02iGj1qxQs/4T+XHQNbkBj9FZfZCHOg4FQsHZ+ATgTsWtLI24Bqi5W2QUustW58BiUII1r2aTM0Xqf1eT9XgawRfNosqFRew8qb58FzYTUvjY3vLc20Oii/zOaaL8PxciN86adabAeqQuPVlfmQGFPmoAEcFXDVWK8+hwG4CBfeS4EWE02cli4YUAGr3O1E4jC8t5+vOVrrn9LZEfSiaQILJ+rLds1P6MhTW81Z4fzdVHXLKxoxi8nOopKAjGN1UymMEaatvk1qhe7i2ft0zkHpdcH/s+OUJdjeHSyGLxncKPKixvxR3AD6eeWjGwbwMzHQlgYY0N7pZKGb93s2m8+UP4SfwmNK2AhrRA4CWmKh0dF6YuOv4wajRG9fenzB+WPFGs9Hl25/hNXYzqna+foZ5B9InNyuS22A7n0Ac3Ur4lRM+JRZLuw+FM2mv3GimoYej6qYBc6h+lUP/oqzLg1o/yi6kSBFX2GGn/wA/6biOCWJanP585xsJtwotHmiL6kJu6CPC5l6OqGVCYW8SUb7xVQ9m/gn2HWTaasYfPpcDkhHhvqO4Za/8uLxA3YZXXU
 k5WBbq1N
 9hK3z48FvPfIcfHgPOSqQBsUHGXJFBIc4Q+gqlS4LWNT4QXIb0Re/24fk+yU2otvc+/qMM3ATsPKOqfvZWlvLMx36G/nbHvsOLISzltae/qUWdkNoFN4E6zYy0t1SkeoXoP6FWuQpp0qLYwRkg8hXmuk7WRq7iT8ID+Yw6AIRkYmFDltxlnxPTxT1aExJVNib9U6xb8FUwB4JWfFh/OO9ynfYs5SUGDY5bGBKsplFTO93EvwAt8Z/3SFEDP8QBPap7K5kWqWWtKhfH5qYTDaSKCLQUFKAe0pPoOsUTkJpD9iyEyCy28lYYcry7r6LWSDQfKfoTDiwPK2ODzx5K0VxY8uN5UjUH9tHtpGRGzHLEJrdBpZBbhl06RewGamgO56zBTfBERmjvN5gytbizzaIj565di+QUSxIXxCwIouE+g4vreFgTlTW6yEeQWV/2pp+YKssZSIF+l3Rjgdkp0L/6vizSFwRx7UmuoaAA4GhdLgcxUo83u54lrKX5Y9hwxx+vFIxBC+X8EY4hSJIxiQfiffdy11NPrepgZfqW+fzRiRyJIFAHXXCJhzE7BzB+mjA/Nv9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:06:18PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > Using pmdp_get() and friends in common code on a kernel config with
> > folded page tables is suboptimal: they default to a READ_ONCE(), forcing
> > the compiler to actually read that value even though it will not actually
> > be used afterwards.
> > 
> > This was recently reported by Christophe Leroy [1] and block conversion
> > of more common code to pmdp_get() and friends.
> > 
> > (using pgdp_get() as one example)
> > 
> > Most of the code ignores the result from pgdp_get() on configs with
> > folded page tables entirely, as it's hardcoded:
> > 
> >         pgd_present()==1 && pgd_leaf()==false
> > 
> > Common code will just treat it as a "this is a page table" and call
> > p4d_offset() or p4d_offset_lockless() for the next lower level, where
> > the obtained pgdp_get() result is ignored entirely.
> > 
> > So, return a dummy value and avoid any memory reads.
> > 
> > There is a catch, though:
> > 
> > 1) If code calls pgd_val() and somehow relies on the data, it would now
> >    see dummy values. The code really must be aware of folded page table
> >    levels. Fortunately, code usually ignores pgd_val() completely for
> >    page tables (with ptdump being one exception when calculating
> >    effective permissions). it's checked + fixed the x86 ptdump mechanism.
> > 
> > 2) If code passes the pgd_t to a function that would work on the result,
> >    it would now see dummy values. The only concern is really passing
> >    the pgd_t on the stack as a pointer to p4d_offset(). Most code that
> >    would do that, should actually use p4d_offset_lockless(), which
> >    handles this properly. it's checked + fixed problematic instances.
> > 
> > 3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t obtained through
> >    pgdp_get(). There was once such case in riscv code with set_pgd(), which
> >    is fixed.
> > 
> > As an example, this is the generated code for perf_get_page_size() with
> > PGTABLE_LEVELS=3 on arm64:
> > 
> > Before:
> > 00000000000052a0 <perf_get_page_size>:
> >     ...
> >     52dc: d53b4234      mrs     x20, DAIF
> >     52e0: d50343df      msr     DAIFSet, #0x3
> >     ...
> >     52fc: d35e9a69      ubfx    x9, x19, #30, #9        /* pud_offset_lockless() */
> >     5300: f9403508      ldr     x8, [x8, #0x68]
> >     5304: f869790a      ldr     x10, [x8, x9, lsl #3]   /* pudp_get() */
> >     5308: f90007ea      str     x10, [sp, #0x8]
> >     530c: f8697908      ldr     x8, [x8, x9, lsl #3]    /* pudp_get() */
> >     ...
> >     5360: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
> >     5364: 92746908      and     x8, x8, #0x7ffffff000
> >     5368: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
> >     ...
> >     5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> > 
> > After:
> > 0000000000052a0 <perf_get_page_size>:
> >     ...
> >     52dc: d53b4234      mrs     x20, DAIF
> >     52e0: d50343df      msr     DAIFSet, #0x3
> >     ...                                                 /* no pud_offset_lockless() and pudp_get() */
> >     5318: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
> >     531c: 92746908      and     x8, x8, #0x7ffffff000
> >     5320: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
> >     ...
> >     5334: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> > 
> > [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 8 ++++++++
> >  include/asm-generic/pgtable-nopmd.h | 8 ++++++++
> >  include/asm-generic/pgtable-nopud.h | 8 ++++++++
> >  3 files changed, 24 insertions(+)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 019c3f074b771..acd62ee233536 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -34,6 +34,14 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> >   */
> >  #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
> >  
> > +static inline pgd_t pgdp_get(pgd_t *pgdp)
> 
> I think we should pass const pointers now for all 3 variants.

Okay. Thanks!

-- 
Sincerely,
Yeoreum Yun

