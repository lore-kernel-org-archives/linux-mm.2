Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC00E606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gfJeda/3
Received: by kanga.kvack.org (Postfix)
	id D898E6B0632; Tue,  1 Dec 2026 11:46:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D600F6B0633; Tue,  1 Dec 2026 11:46:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9DA36B0634; Tue,  1 Dec 2026 11:46:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 45D946B0632
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:46:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C17A1C0FBB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:07 +0000 (UTC)
X-FDA: 85495991574.23.B84B50D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 12E06120006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="gfJeda/3";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143566;
	b=AWHDyXaM/A8oWfqlJhkdAnG1aYS5dc4/0zokjORNZQCOIkmF+YYTJUvVojEEQgN3vA8AW/
	4mt8JJ+RHJqUb5TkFQ+1fQzC4GPlXOZezhCt7i8wDCjVfHc3HLcGXOhqlFL0cOuJQ7dj+N
	aC1Hq+JgcORFDoCATAeEnkhsPQXCKLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143566;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MuGhybkqLGRmKQMdH6DO0jw+Sf7kKCerhnMldTaS6j8=;
	b=EjrkLXNKYU4tNqMGrvAxCefyIdp2tXt/MXw+iPyEWGfL6o+mGORC9MlnOYTqkEyyhs7ey3
	QkLig+iY/DPYwCAfwGH6N9Zjo5DRLvekJooNWarHAFDlLpvqIPYskWObzpi0wt1/X2pgsC
	8mVfTFKX8/DondKEu6Py88VnkPMPDWg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="gfJeda/3";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C5B321516;
	Tue,  1 Dec 2026 08:45:59 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 39A413F86F;
	Tue,  1 Dec 2026 08:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143562; bh=n6+PkDwSVCu7YyikERYaE9c3qP7ftCUkfRLzNFOk9v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gfJeda/3dQrB7nNOSSYaWMKsoeuWikVICPhncX6hZJjpz+J6zZ199MnEdUC3ECsUb
	 nc5eW0XCDd+ZMzgNu4rfL8bvnn61Pfg1ZgoujW+WS5gpAHTP8mCkGnZZGRA73MjY4d
	 OuydpMsUVQ4s2KGFBeDy6GO4F8T+TPEnMdjGIqD0=
Date: Tue, 1 Dec 2026 16:45:52 +0000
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
Subject: Re: [PATCH v3 19/20] mm/pgtable: disallow calling folded
 set_pgd/set_p4d/set_pud with dummy
Message-ID: <aw75wB_ykHtFOjTc@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-19-456081a8ed0e@arm.com>
 <713213d4-12a6-4866-bd85-18b42443e640@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <713213d4-12a6-4866-bd85-18b42443e640@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 12E06120006
X-Stat-Signature: ipzpn7hpr6s34ti3uyys4ogfe3nqc3sp
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796143563-373117
X-HE-Meta: U2FsdGVkX1/Ed0qt4UovjmfPKPahOPn0xUK+HzcA4iNxv0uiB3TZSWSAJbLZEb/oPscXg6n+3D0hKJXbNxj0/lpfa49mSItt3ynDuKnz1LVIVppLqVaxMTmFzCUvOdonOh3ICHSEgkRsqyr05ipVsNz8GQev50M6MbYHMPNV9ZAYe8H5ePMeNIbotYQJjJJuTFj9nXjZtoXMnP2qZogNt85e409gYHkPbOt47kyW60D1e9T5THpm+VZHJCTgEhf3gzb1Wa6BPM1Wkb5tRG7EPOpmGzZNWnNxGGPCh/h2xYXxHJz0YejQ1UHGaN/MCipi1fIkfuc/EZlyfLfPdnVnS4zjWiziKiRbp9fqc4oUwphOn17CCfpeX7kGMGUCysEKyZ3ElGgXXlHAEWHp6fnmkPhqVoeSn8nIc6jCr9qypEd9POC+xmaOD6YMpAhEd28ZIdHzzGEAeK6nE9d90Dd7YhzCDLO9mQn+84WXH99uDqqugaSOCIGg5AlL818QKu/En+oKacViqvsw0e68ThbUXPU6CbtpIBbwe5mrFarFdPVDVQ4twOTFR191Bp3RohnS/xLNMVM9p7AkJkaC/cEeWg05pjV03U357McHb/bKw+UpCiwG7UTctrGvIZDISu54Y4GNBbW0V18yDBxJC3AKVSEYatID00FsPI3Jkicwrl4E/dI2NqeEwzuRgM0HrVJkYKlhNEKC2e2eJZC4JkooI41ceHzE8Ob1MxhJre08ES7P2bxFzWfsSAttHODjZoPnQgZb60/7hHv/bSvXXxSiqC4+fBb5qBhWfWFT54rzhHWtk/+qRv8dolaDKjCZltRCDAo+uUJ1Ai0D2PaOeU8vESsKItzE4OIO0A//jgYMVx6TEYrv3ib7A0nSwN48bcH/TSieTYVNEtkrWVrUAf3/BkvlDKG0Sm6ONgkKJ+RCScZu2RTxf9UoHj9cg3lyLdB3/3WrB4AG+fYAsMq7REZ
 s46nSPiT
 LQgKj04Ib2er5tXdIUwPZH2qggieY8+5MCoEDr57sc8CnBikUCCjWXVcrnCjmlTBN4b4cfPrpx+OfqfjDLTPZMsgkm098JeIDW28x9GI33I8WIHSSNMeq9DHRHHFoaQOGEkqhrz5AeUHEsocj5Ambe7V4cnAZ5pP07+KxZG65/apwYJaSHjdnpuC1Zx97kV1x9/y8vWNiRQGvoO75lfmBntLK82/7R1VMCKqWKkAuAXVtVLJqD9vTltSEePA7QWQ0D+peXa8IuZkMwLngbDaIiDhQddl39TuZJHRd/J2G3QwNc8WtkMjK1WeY1FxzYlT1W2/+tqZu2l3jq/sqiPpvqykbCDPHmnQHp8jgGRcg9s+G5rEFj+gQPoMBtmSOc89/by+wbV5dRVqsey8eWAyeAR9/l6o1z7zmWbAVLeKLP6jjyKmAYwMatagzKopwc57y3XmZInXF/46HV2YcblBFwBQq4TdQ7b2I3wYLulxNUkQErF2Y7XbZHkGbfxu23/xD9vXN9OX+4PqXQJ8ws/xh/g8jWQKZj/6PsENuBIQS08J9N+OzO0sxlSTX3gTLIccc/+ghRW3qmZJv/ylLp80Azbd2VQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:17:54PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > pXdp_get() could return a dummy value for a page-table level folded at
> > compile time. Passing this value to set_pXd() could cause unexpected
> > behavior.
> > 
> > Prevent this at compile time by ensuring that all calls to
> > set_pgd()/set_p4d()/set_pud() are compiled out for folded page-table
> > levels. Make the compiler complain if these helpers are called with
> > dummy values.
> > 
> > Since there are places where set_pXd() is called even when
> > the corresponding page-table level is folded at compile time,
> > drop the incorrect comments for set_pXd().
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 11 ++++++-----
> >  include/asm-generic/pgtable-nopmd.h | 10 +++++-----
> >  include/asm-generic/pgtable-nopud.h | 12 +++++++-----
> >  3 files changed, 18 insertions(+), 15 deletions(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index d2dccf7542da5..12b01768134b5 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -28,11 +28,12 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> >  
> >  #define pgd_populate(mm, pgd, p4d)		do { } while (0)
> >  #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)
> > -/*
> > - * (p4ds are folded into pgds so this doesn't get actually called,
> > - * but the define is needed for a generic inline function.)
> > - */
> > -#define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
> > +
> > +#define set_pgd(pgdptr, pgdval)						\
> > +({									\
> > +	pgd_check_dummy(pgdval);					\
> > +	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval });			\
> > +})
> >  
> >  static __always_inline pgd_t pgdp_get(pgd_t *pgdp)
> >  {
> > diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
> > index 2afbf2d8659dc..11b04c1071295 100644
> > --- a/include/asm-generic/pgtable-nopmd.h
> > +++ b/include/asm-generic/pgtable-nopmd.h
> > @@ -37,11 +37,11 @@ static inline void pud_clear(pud_t *pud)	{ }
> >  
> >  #define pud_populate(mm, pmd, pte)		do { } while (0)
> >  
> > -/*
> > - * (pmds are folded into puds so this doesn't get actually called,
> > - * but the define is needed for a generic inline function.)
> > - */
> > -#define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
> > +#define set_pud(pudptr, pudval)						\
> > +({									\
> > +	pud_check_dummy(pudval);					\
> > +	set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval });			\
> > +})
> >  
> >  static __always_inline pud_t pudp_get(pud_t *pudp)
> >  {
> > diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
> > index 3264673c0c386..5ee8f1852cd8c 100644
> > --- a/include/asm-generic/pgtable-nopud.h
> > +++ b/include/asm-generic/pgtable-nopud.h
> > @@ -35,11 +35,13 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
> >  
> >  #define p4d_populate(mm, p4d, pud)		do { } while (0)
> >  #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)
> > -/*
> > - * (puds are folded into p4ds so this doesn't get actually called,
> > - * but the define is needed for a generic inline function.)
> > - */
> > -#define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
> > +
> > +#define set_p4d(p4dptr, p4dval)						\
> > +({									\
> > +	p4d_check_dummy(p4dval);					\
> > +	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval });			\
> > +})
> > +
> >  
> 
> Extra empty line that can be dropped.

Yes. I'll drop it. Thanks!

-- 
Sincerely,
Yeoreum Yun

