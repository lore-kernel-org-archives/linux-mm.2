Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A3B6606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y06N4BhH
Received: by kanga.kvack.org (Postfix)
	id 4C5226B05B4; Tue,  1 Dec 2026 07:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49CD16B05B5; Tue,  1 Dec 2026 07:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B39F6B05B6; Tue,  1 Dec 2026 07:18:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1DC566B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:18:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4654D80E1B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:17:59 +0000 (UTC)
X-FDA: 85495315878.15.A7AA4F8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6625620011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:17:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y06N4BhH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796127477;
	b=0MZ/FISOMFGnIZP77geawi/eCDdma/P5vl2g3oFLZjmmZJ7MzmKKkOeOS+4VL7neUxlwlN
	zrqrqeW3SSXtACWiEcO/febyTBP4TADiS9nI6dPhwE0KwcWmEFjYsDCsM8vM0KYArsQtub
	8OYJ/mvaMjFrJFosLbY/C/rc0n/hed4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796127477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y8AzVCSrGh2vuEYISCUd474CYTH6nSHTbAMDw5Ni7+w=;
	b=sNrgXUKmmyR0tzL+NDQ2dNdUCImuRjDv90l25I/XMgMFmKSbvrdKjecY0PrGOqL72a4434
	81ctlwL5iLazeDzJimBclPf+Gq68mWQqVGykaGd/v+ghzXicX/vhYgvYL1xWMyteRB5uZ+
	1xNdNgZLAve9mr/AYoIv3MZ3kQNUHfw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y06N4BhH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 904A543BAA;
	Tue,  1 Dec 2026 12:17:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030E71F00893;
	Tue,  1 Dec 2026 12:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127476;
	bh=y8AzVCSrGh2vuEYISCUd474CYTH6nSHTbAMDw5Ni7+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y06N4BhHwH0fpQmpSDL1Kt9SukdlTxdXkUtsqvD/OFV0vKIsRgHWZdfhHkzNJxcLz
	 B16SHcrglOAcuXkSYj+jTQVKRcEVHVT4igFt/36MepNiBal5FP2gt4iHgm5nPEgZkP
	 U/AwvIiDtZEoufWcI3YTve3QSmW4nHoeFev+0bceIytvUBm5AQbjZxSJPuyTHmAxRf
	 D8X4YUVa7nl4VUG2nBeF9L1MfKjYGEllTwfWY11lA5Pp0XKbvsre0jSrJZKo868VGj
	 3p8lQZyziVbdbp0P1H8hSv7m3yOKgZyLEtnqQ7xfw2LMwjXO9YuUhiBfsHBIyxcVEa
	 w1GijUumAObsA==
Message-ID: <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
Date: Tue, 1 Dec 2026 13:17:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 18/20] mm/pgtable: disallow calling (pgd|p4d|pud)_page,
 pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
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
 linux-openrisc@vger.kernel.org
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 6625620011
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: i1zkjiptk1djp8wje55wbr3n58b538ee
X-HE-Tag: 1796127477-714380
X-HE-Meta: U2FsdGVkX1+C3GsorLSIN8DFA7jk+980ij4yFQugJs7RAsbgrD2pvTqH+Px6sF0TACBERteDc5g7UnQHXhVpS4N2RYFlwzX61LULzld9VIMj/FFxMtynB0uOHmJ25z2p1Eu9l5//YRra8jQxRDXGtHp/Hbia4zeCnuf5VzlkHJnyKNuRvRfMxUSCuDO5VCXVdYvZEV9qs5iizm2Rk3Oi0IZrf2J5aqaIKDu+pKXi/Ylcn6hYPG/O3erqFbCmk0FtxOwdw6nH/E2ie0/zdBD9lYTNIMYuBA94L+M6aREaaE4FZ7Sr4+a4uMPMw4PlpDBbjERFIPpRwXV8ueo7Z6JtMAAU+neUVq3GhySt14pohcBdyYSv7rqxLa9ZpUS2pQi2rb9EeY+IUCe5QbjGN7jEXjtQvCMaEa+ECwwNMEHqWrF7GEexlyiJwykxIgIi/7DNKZxhrUoV/eligjc8cTKEVAisKzTDvWUuxG1ooaHkTcQ93fGtRJpbPf83rCZdadMkVPjoXblhqcg/O3bgtc4W4DzgKEAuftK8E7/ljylBSKeCtyTP9nSqcbd4SaDbwrSJdRF88MnJSIFJ76HmqNZ8o+EviEptTH8lkEkljTH7uDce79LPDn4ECssdV4ZNlMv/8y/Gq3v7xa09d65yxZbhOOjoHQfwyRto68C+ObYEkzRJKGWvrA7ff+SWqJhcy+F32G2atdJOw0kHKjyIrRO9JWPkgnDrFCEtx0qgB+BRy8DJbydJgNHhi+wIPpj7cKGpe5W5qH4E8MujIJRxdCK2efG1Ct+b6Mx617O8M9J2gJ61LdZ5vuBA/0DBtqv2XQ9GGVJj4u0mkpImGJXOfAuFMVs+IQNUXC94P0iwVUOHg9qlADClH8l/e7LJRhiLO3GVP8h+GJA9KC6gqbew1Ll6q564gbkeNoiE1WcNOT2I6kYBElmofx8HiyKTLYbIWWFbp7DCfuJOFZbp/IhnZNj
 k/+Wu4cr
 vEu7Uh43XKo2EOQ/p7jdRea6kgzkHJMgfdeUpMUFQlSNzMzkqZ+re8sXsdIxPNbvSfTEcvFLWGBTEKEwB/zGpy0UYlwNw6gjv20Ea8OZwOKw7zocfXam2Vo6xbBYzM+m99vo8qt24/tCQexYl4QoNq65CEACzdRtyfsYjvsEaoEHkOiusqGR7xI/9FHOu8xd8m6jorP2KqaHcDRD1V28zlqpRQU0LioH09loHbbxOR8NCwi4Nt7PZgBn7kZW403Rbs41ZVMN3VNF099tUFZSPRCXJjQFEIpXRo++DFF/3izFDgkA/17pOf7PlDH34pg9FLugaHGlj2O7pAK1rdl4P2QmB5aURMsssYJQtrKCI2uH58XVecTOV/RRaIs/0OKXXXHx0eoJpRpXmD56o0MHb0r2rWLchCYrUUJv1gJkDAazFbVTV11riWcPPpEGMf0mOlIMI4GySp2m1BwTMLYhbPzlXSt5JP6fiaRFo9GdgG4BoWDkJgzDP1bT21eD4BGV3O5MJPQZ2JQmPZ6YqG8+3O3KIxMT5nN/tn0XwbSZDcDZ7XBCqxyAyknErXPedyb4KcUs2VgrTeVbe/xl/v72cc7CpPcTTX1oEoHsifB7kfzNEk00=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> From: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
> returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
> differently than pgd_page_vaddr(*pgdp).
> 
> Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
> dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
> This will catch most abuse of dummy pXdp value at compile time --
> so far there were none, and it better stay that way.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  include/asm-generic/pgtable-nop4d.h | 8 ++++++--
>  include/asm-generic/pgtable-nopmd.h | 8 ++++++--
>  include/asm-generic/pgtable-nopud.h | 8 ++++++--
>  3 files changed, 18 insertions(+), 6 deletions(-)
> 
> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> index 2d86325235da5..d2dccf7542da5 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -70,8 +70,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
>  #define p4d_val(x)				(pgd_val((x).pgd))
>  #define __p4d(x)				((p4d_t) { __pgd(x) })
>  
> -#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
> -#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
> +#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
> +#define pgd_page_vaddr(pgd)						\
> +({ 									\

I think we have spaces before tabs here.

-- 
Cheers,

David

