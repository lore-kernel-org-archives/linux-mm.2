Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97B61606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kv1DkqnK
Received: by kanga.kvack.org (Postfix)
	id B66E36B0635; Tue,  1 Dec 2026 11:46:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E3D6B0636; Tue,  1 Dec 2026 11:46:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A54426B0637; Tue,  1 Dec 2026 11:46:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 853A06B0635
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:46:37 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1920980F3D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:37 +0000 (UTC)
X-FDA: 85495992834.26.ADE0971
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1DB0B20019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:34 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=kv1DkqnK;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf03.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143595;
	b=YgOHOgBYkR2iDjvb1oa2afZfIeC2sY/rYgagUgykIhgxuJoaAVn3wFaOSTIPwGOCYn6m6t
	PZ5rrjU2h9V6qHLYpN4Wl8KJfPI5fImpvkFanMUXhEct7KlIyu+NVdb9lPryTfIzOhxEGT
	yJgLu5KjoMSoqXVTKaPHltIPO80nT/I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143595;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4pavwt86xqAYd72//FCZZP1KeoGd6FWNKtgMIpfXmpI=;
	b=BiNIP8i6ziowOafeTB6+ZfBy/njZ4fK5PrRd7F72VYbHYU5Hh4Bzor5zqlGIeOa0pt2GHL
	v4OTzwXRyH20wHMFxsAwp7kVrztuRe59mbXeXOIS7qlOtqfr3+dILLXdJ5QfDbBb3+YfBz
	u9qYF96bnscmgE/HmsXPftMGF3YVIMA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=kv1DkqnK;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf03.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 183F91575;
	Tue,  1 Dec 2026 08:46:31 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 829A63F86F;
	Tue,  1 Dec 2026 08:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143593; bh=HBwOXgsyPVz/eYMt8zzMU1pslJ0XKapSYgWC/a9W8WY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kv1DkqnKp/k+A+J7RRK3zAR4o1fuHXMfqM9psuE130G0sJ0sCA/iNAdeoxiP7mDyN
	 TSQYzroHHctRt0r01QrTE6TEgSVpa1n5WDbCkjpHYinYNJJ3neOdiKRCDAfLQyoVtK
	 pHtmVrdhBg5pvYbO0f0gSDMcg98lpwXKsTVn+vr8=
Date: Tue, 1 Dec 2026 16:46:24 +0000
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
Subject: Re: [PATCH v3 18/20] mm/pgtable: disallow calling
 (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
Message-ID: <aw754IB94ksFBfLE@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
 <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 1DB0B20019
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: chp6ejyoon4ejh8ucinc4cgo9mh4kym6
X-HE-Tag: 1796143594-821804
X-HE-Meta: U2FsdGVkX18JZn4ruEAs4BWbesZSyf/inaXDngiQHVvZ/4Nt1OmpVTXIEC0hBCcjyRVvt8G0QbfAmxSBzTb5do+1aDY3/pLZwgnaBwSZOSzdzD4/NaPstupeH0bSRfph4anJP2VmkkK6p7ml/AI4MVy536VX0xt2l8p6Sg1i3DKHY78+Gf5oA0zMoD7tDOeZcSaLP7EOo0gAZM6ER/u6I/gmMu529iA1V44p4MUGFwX/E4M2nDoVvYpkKJUFKLLx6HWzyik6rQy+NDhkIb3/B7jCFJ6XQMC8qbE29YFvaryFnpZ/WJN2kABp61BQnonlqO0dbTxck+x+2O9aRws4QDz0e82h4EE/Ra7qAN0xaSXlEXUz5H6BH2T72aZWUtJuU6PE2/z+sSy7M49UJcwnSy0tjVBuGI/tTjtlXtmK5SyZ5ZHF0IzR9YfY0e0/fVFHQFWOnKJmmMUaahSwPj95j922VVOd2hUgZzbBj4M8lUevDfi08Slv791SnBOuegZuFTfI4Rv/SoAwLURKxy8VgmiTESgPhk5nlZYzmt4Lh05tajh3gHEFI+kR2sDPYN9q2HJ64QkfRokDgm82bSU/NS6YNu8P97UsGlKUSm3aSz4GHSy6/x4i9Y4U98Yp4j9DbGCEceHKdcipc7evUSTXC/s1pjlqJ0PFUaUdtpS+DaPAQpn3OY+LqUCLnxMS4lUiQF5SQRDVohBh9CjGrN28D4Z4caHMKNZyK834MQiuXOn/3Mww4EEznbZAhMoSrx2IMLBPzUSIJ8W/TkonZFRJY2ce4UBeXTsA16ByLETCmOfbPbajUiyq+tTJ3gsSVXOSnEOvUX+QPUQhEgbm4meuFwGeFfJHPfO4epTAz+6I485e4YXy63nKt24R5QhK8LyZctkzjk8dToMEWmRc+BBbaupgnxgnhcKk3bMnRnZ8EmfpiB7q5EpZdsAcjYNhAdjHGilKoA99jDw4OTnnkkz
 i1OjRq7r
 /8GKKvQHNX2B/TET7bxfcMyK8hAiZiTNBk7l47TdKixWXrHwzSp0gJK4bjEvyAaTTBAAyXw52XpFtUKhQSKdEx/D8J2Q/YDsjVep+piisHyt1ZV1rcBsx2hoyC/T7DMSIs2/6d0pt7iKKwlGpUdslN4iPoyY2qUOp4KYkYaWSLBvQAiKF9maCHVru8ypgwOI8sXqtZNc+31NUNcPtpqfDOIXKcu25GTCvbHMsu9eKiL/HTycROXCaqfqB2LBa0Iusy6iTXcgQFMVXLWUiu3t0O/0WkgmJYZwwEvk0AezLv1MWUjyxfuC/IS8BzGm5Cuquey/leQYJoeQL0JLGChLTlI/CZ6SN6da2QDbpLjFxug2+4bi12F//lojfp7Si2W9GfeLGcdm/ffxh7vi2MM+2Yzs6DhZoFUbfd0QA6OLtykM3BnnrIrpI+7gwBiVSkpuVxZWu7FM7qMuxDD7NaWns8HAP74lChvP/OFFYG1Ifu0LDfyWBTdg7vaxfwicjRA25QAQP1VaeT+puWaXDDrRHNU9kZAtfXb4OVhlXNutyLYgEynjDN1CID6kMHfOJ/DqjSPun9pfYEjANnF8tOph/uEMz7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:17:35PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
> > returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
> > differently than pgd_page_vaddr(*pgdp).
> > 
> > Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
> > dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
> > This will catch most abuse of dummy pXdp value at compile time --
> > so far there were none, and it better stay that way.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopmd.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopud.h | 8 ++++++--
> >  3 files changed, 18 insertions(+), 6 deletions(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 2d86325235da5..d2dccf7542da5 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -70,8 +70,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> >  #define p4d_val(x)				(pgd_val((x).pgd))
> >  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >  
> > -#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
> > -#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
> > +#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
> > +#define pgd_page_vaddr(pgd)						\
> > +({ 									\
> 
> I think we have spaces before tabs here.

Good catch. I'll drop it.

Thanks!

-- 
Sincerely,
Yeoreum Yun

