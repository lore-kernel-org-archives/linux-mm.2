Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A4C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV/FDrI0
Received: by kanga.kvack.org (Postfix)
	id BB99C6B05D1; Fri,  4 Dec 2026 01:44:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B91F16B05D2; Fri,  4 Dec 2026 01:44:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA7436B05D3; Fri,  4 Dec 2026 01:44:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8656F6B05D1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:44:33 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1E472C0202
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:33 +0000 (UTC)
X-FDA: 85505362026.02.DACE2CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 26DF140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:31 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oV/FDrI0";
	spf=pass (imf04.hostedemail.com: domain of chenhuacai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chenhuacai@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366671;
	b=OhthuzmpKYgfxtSFAB49lXu0jCtf6Fw+Be9lVOyK27vXHwBxKu5PUnar0+uS4hD03UYpkh
	OrEXiWAZFog01tu/hR1t9T6pDzyZp96l8OqcGTK36N5UISt6JH7Chv7+aNe0VKMhujlL32
	7PQjpGNlAT9ltWfCBMuRR3lsywA2rqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fQHShunakhpSuRWnsxGHgdKDQNOHDHx59QQ67KCXaEE=;
	b=5Is2rhA1KlV9Gmk7rjhLGvsw03PhBPQ6J+YRlGw7lqC7RU2Ip4LUHHVOC9nDtMxhDsT6m/
	GQa0qbJqP1wqqra085mFjbEndkGfJwS+1uoGKZe6lLcdsmoUc8wEYid4Unn+2nLUy2qtAz
	fJM6h02bsJxrWD1m5gg7rvZiLhW5xso=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oV/FDrI0";
	spf=pass (imf04.hostedemail.com: domain of chenhuacai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chenhuacai@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A25545708
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6DD1F00897
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366669;
	bh=fQHShunakhpSuRWnsxGHgdKDQNOHDHx59QQ67KCXaEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oV/FDrI0M5NrOeUZrdl4jKvh1z7WBGUAMX4CM6sYzw54s24joTDX9RVeQxXDs4vfH
	 esFo0Iik3o2TNnAmfyYBwA618uNTV4amhqnY3Kb5L6HzI9XYPnxbgIz71XJkbzDmbe
	 pgoH9PmSGeT0m3rGxUn4IaFo1jIBz5LW1DMROXiw8xf0nYF2y37uMn9quoY7XNA9MO
	 aYdQEfUkl4cbaBSckJZiezlOkK7MTIhLTWbmHMFWfhYSfEc0fML78mKhSy+dNgB5Au
	 8iiHEMn4XgRziMkXzh5AWrGOixG65IQbl7Ee4woDmQxBaq8MPotiDq+q30/h+Us8Qe
	 GUd82HCeZ/BMQ==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so869188a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 22:44:29 -0800 (PST)
X-Gm-Message-State: APuU4Z8FW/qyK5YSVAsSg3xgBbfs9k0SubgPrqulOwG10EsCsZtpHlSa
	d+VvoaIabG1oDS1xn/9qMj6D8sCBfpSD6C+bT6U1U4Wo6ZRd7Bn7G0SQSC2xrUhggClN7KjrfNz
	hkbahVvMl8lQvAucggF+1kNE79z+HmX4=
X-Received: by 2002:a05:6402:ea9:b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6bcc125d7e5mr678132a12.31.1796366668130; Thu, 03 Dec 2026
 22:44:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 14:44:16 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Gm-Features: Aa3M54pf2O-3uzoF9Wjy-wDBfdA0cNtFZtyGUb1z5Q0z6-5Ym2GHGbaQyAe5d1Q
Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Ingo Molnar <mingo@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 26DF140002
X-Rspamd-Server: rspam03
X-Stat-Signature: d3q9qetsox84pbtui6sok5qdrq6adndt
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366671-494946
X-HE-Meta: U2FsdGVkX1/OX/fvFeo9j2XMRQQWoUC7d8/oAjMdszfabqLdVva/fhpEN3w7zcE3XKm3jkd6YIeieuZ2HsyXkhqZwMXUZH4P0IFvp9V+w1ihdBUjkcBfC5LYc+bb2ygqtzWys2UTFNTuqJSrZKXQffOxkA83fMIJl5amCNZbUX2GB/gb1laWNnyy3tDdY216ugbHoM0STOxsOPQWlmZ7NpnxWr+TuvciBJ7Zd/mV55NG5IphRC+Ece5b9sqUHEqedbab1UYMnBPSL0AfcLgoWjjMq3Pte2Lji6glNy6gV9xRIeOEB2zuPb+gIqRrDKDUkIxXYkXDUxoEmzp1+CD1deNoTxfBodZhE6sDvvgw6k/0aNMr9ZWflfo3GFCJ+343vuD0meeFamZWgE6YNsuwFltcvkrlNZdNAikGlOoaIIAMKWRqc8L2yocGply756b++09T+2YU6bzjAWKzcoh8oRw+pDr0gjSzuLyoHx3B2IJya6SY/IVkTNQEzF6SiuaXTyusbgEk5p+Oyap2/cJqDbJpiLDLiRqv+L+DrAcdaFxbQw2bMZuWFZDVYTAtjp7mppyoiuvjbHZlj8bwO0aTM0/IRzGWikpGuKW7w74WNJ4VAsWkPNggjrmm7L/Xhd9trzft5PB3cvFy1l5b+znLNYnewvljQ8Rsxa6/7MG+PcM36ge2NDIdyDF+ZV3qLvHqkDTY5+h2YQArRawerMOhB6HtCT0yG8yVNSIYnJr9PnqKtdL9Z3e2nsjpH6iLXQYZCqyuN8xzPyL8w40QfWjsFANjsPPxbS0RC6tkYS8AmdqWf6H4y6We7nqpmWsg0RH7d69fzujrUuy2qB86axnOWOlHTs8bGAz2v6ly+ZlPgIXY4pHAIQUVI+xHt8Td3AZFLZpQwU+5QX0tuXa+gWlIb7F5gs6L96r7EPr6IeSZDbxnnSfFUZonXjXVZ3gWyubUzxLwrWYLtAyATex58Pu
 ERBRBvRb
 c2rd6BDEvm7V0g2kn7IM3CxMDjVDlkSvZ2mOKk7srMvbdiOTf974wXsafdI0v5+h3wR4oI0lPLCm7O5IMq5pIqkMcgVLEH0MvwWtdo/ILQRbbx+r3G/lI1J2EFm8uU3DiMZzAEXYKmAc0BkgRVTQ2GJEnOejfV9/lxgaO1rAdxe2mKvTHfcRJyhK8JrFaEidy32RmwqI4Ymn5neruipz/UKMDW4/NUFAgmN8taWYPlWTD6QZGF1vtDMPCHLo20/vbhplP729Ca4fUZefSHuUrhxwfNkAnFFHzA/0qjy7rp2lAgaALrbVNv0R4adosojU7udS81uhLBub7ariusxmRMZlQx5SThyRaNGKtiNKu3kD/ZfpJaVoPiUFI4myFSXjeSRiDrcYXluqE84mqfp6POSDThmD4ErPJuSNbtsKuDHlTo8HpKxQNgjDijKSj87GVDPjr9zDeDUrEWD6lBoIHykE8jihrCORuGlil1Xcu4lWFK57ESeHCc+wgfWKB/eeLEikiD2SLyzL5MYLJVnAxoe45hNsBjOhBUUfkiOhpOFv/EE+V5fO9r5ziK0l7ZorCsrz1ZnKZlx42cqE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Mike,

On Thu, Nov 26, 2026 at 7:19=E2=80=AFPM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*(=
)
> APIs to allow coexistence of hibernation with KFENCE, see
> commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
>
> However, LoongArch does not have page tables for its direct map to begin
> with. It maps the physical memory with a hardware window, so there is no
> way to change the permissions of an individual page there.
>
> Protection of KFENCE pages is handled outside the direct map: they are
> mapped in the dedicated address space area and their virtual address is
> explicitly set with set_page_address() to keep page_address() working for
> those pages.
>
> Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, althoug=
h
> without the actual ability to modify the direct map, secretmem becomes a
> limited memfd and does not provide the security it promises.
>
> After the rework of the temporary mappings in the hibernation code [1],
> there is no need for LoongArch to pretend it supports direct map
> operations.
>
> Remove the set_direct_map*() implementation and stop enabling
> ARCH_HAS_SET_DIRECT_MAP.
I want to keep it.

Yes, for now LoongArch does not have page tables for its direct map.
The major reason is PALEN and VALEN are both 48, which means the
virtual address space cannot cover all physical memory in its direct
map and have a vmalloc space at the same time (unless enable HIGHMEM
for 64bit, but that is a disaster).

Things will change, new generations of our processor will support VA52
or VA56, then we can move the direct map to the page table mapped
area.

Current set_direct_map_* API needn't change, in future the direct map
will be above vm_map_base.


Huacai

>
> Removing support for ARCH_HAS_SET_DIRECT_MAP effectively disables
> secretmem, and memfd_secret() returns -ENOSYS on LoongArch.
>
> [1] https://lore.kernel.org/all/20260917-hibernation-v1-4-7f7dfae3dbe0@ke=
rnel.org
>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/loongarch/Kconfig                  |  1 -
>  arch/loongarch/include/asm/set_memory.h |  4 ---
>  arch/loongarch/mm/pageattr.c            | 60 ---------------------------=
------
>  3 files changed, 65 deletions(-)
>
> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
> index b5ed4881d3c0..bad699e2847f 100644
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@ -27,7 +27,6 @@ config LOONGARCH
>         select ARCH_HAS_PREEMPT_LAZY
>         select ARCH_HAS_PTE_SPECIAL if 64BIT
>         select ARCH_HAS_SET_MEMORY
> -       select ARCH_HAS_SET_DIRECT_MAP
>         select ARCH_HAS_TICK_BROADCAST if GENERIC_CLOCKEVENTS_BROADCAST
>         select ARCH_HAS_UBSAN
>         select ARCH_HAS_VDSO_ARCH_DATA
> diff --git a/arch/loongarch/include/asm/set_memory.h b/arch/loongarch/inc=
lude/asm/set_memory.h
> index 4bb01172fbc2..64c7f942e8ec 100644
> --- a/arch/loongarch/include/asm/set_memory.h
> +++ b/arch/loongarch/include/asm/set_memory.h
> @@ -14,8 +14,4 @@ int set_memory_nx(unsigned long addr, int numpages);
>  int set_memory_ro(unsigned long addr, int numpages);
>  int set_memory_rw(unsigned long addr, int numpages);
>
> -bool kernel_page_present(struct page *page);
> -int set_direct_map_default_noflush(struct page *page, unsigned int nr);
> -int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
> -
>  #endif /* _ASM_LOONGARCH_SET_MEMORY_H */
> diff --git a/arch/loongarch/mm/pageattr.c b/arch/loongarch/mm/pageattr.c
> index a728db40f9e0..7283059d6e1f 100644
> --- a/arch/loongarch/mm/pageattr.c
> +++ b/arch/loongarch/mm/pageattr.c
> @@ -156,63 +156,3 @@ int set_memory_rw(unsigned long addr, int numpages)
>
>         return __set_memory(addr, numpages, __pgprot(_PAGE_WRITE | _PAGE_=
DIRTY), __pgprot(0));
>  }
> -
> -bool kernel_page_present(struct page *page)
> -{
> -       pgd_t *pgd;
> -       p4d_t *p4d;
> -       pud_t *pud;
> -       pmd_t *pmd;
> -       pte_t *pte;
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return true;
> -
> -       pgd =3D pgd_offset_k(addr);
> -       if (pgd_none(pgdp_get(pgd)))
> -               return false;
> -       if (pgd_leaf(pgdp_get(pgd)))
> -               return true;
> -
> -       p4d =3D p4d_offset(pgd, addr);
> -       if (p4d_none(p4dp_get(p4d)))
> -               return false;
> -       if (p4d_leaf(p4dp_get(p4d)))
> -               return true;
> -
> -       pud =3D pud_offset(p4d, addr);
> -       if (pud_none(pudp_get(pud)))
> -               return false;
> -       if (pud_leaf(pudp_get(pud)))
> -               return true;
> -
> -       pmd =3D pmd_offset(pud, addr);
> -       if (pmd_none(pmdp_get(pmd)))
> -               return false;
> -       if (pmd_leaf(pmdp_get(pmd)))
> -               return true;
> -
> -       pte =3D pte_offset_kernel(pmd, addr);
> -       return pte_present(ptep_get(pte));
> -}
> -
> -int set_direct_map_default_noflush(struct page *page, unsigned int nr)
> -{
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return 0;
> -
> -       return __set_memory(addr, nr, PAGE_KERNEL, __pgprot(0));
> -}
> -
> -int set_direct_map_invalid_noflush(struct page *page, unsigned int nr)
> -{
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return 0;
> -
> -       return __set_memory(addr, nr, __pgprot(0), __pgprot(_PAGE_PRESENT=
 | _PAGE_VALID));
> -}
>
> --
> 2.53.0
>

