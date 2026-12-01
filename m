Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BAD9606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmTh+wg4
Received: by kanga.kvack.org (Postfix)
	id 285AF6B0648; Tue,  1 Dec 2026 15:44:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25D2A6B0649; Tue,  1 Dec 2026 15:44:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 172FF6B064A; Tue,  1 Dec 2026 15:44:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7E186B0648
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:44:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DB5A181080
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:44:00 +0000 (UTC)
X-FDA: 85496591040.13.75DADA1
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id E8EFF2000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:43:58 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RmTh+wg4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of shy828301@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=shy828301@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796157839;
	b=TsEHjGQeTpcptL2mo078KjTAcecnXMlu2a0gzeAr0ltxIeHQP/JCBFZKdXO6es047WFew8
	5etgFZUiLifSTDI42rG7QDRXfChUis8vuxG9+E/vzwZk0+m9DmUsMJESeCLjSxk3jO9G1A
	ptnpEcyjbdqJmdbUOulJZpVgqpocg5w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
	b=XCiKiL4nfxcezUHxDEvAS9T5iNP4UMk1VnJoJeK6/oi5FMVjiFTkWXo2EWLlUOkuDRDBEW
	S14kqdBAnq+dBGT9AyD1dnY7DoIUk0fhle5m9rc3EcTK5dJgp9bwhze4hzcrzscIE29Z2j
	3VseS8LrlHElhaa4twzQhISpZTBo7qo=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RmTh+wg4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of shy828301@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=shy828301@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1962035266b.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 12:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=JsHFtMB/afn40BeAo4ELT/WoRXCC2tsS3HXIeRvmkIaT8DJ+9mtmyelS/Oi1k7kjjX
         KlWzuHCjW3vLQFjY74mTsyWbXAkwCsV0XGwsljLGhHGk3o6FX4LSBWF1HHuQUtBMehL8
         /ZFD8U4zRW+p9rhuPU6xGsuXJUqT8W3kemLGcxnAsEygmNgyTKlzr1nqQxLbCDtY/IeC
         7hln+0XPXAjD/bd92aYOma3tTgi8mLRe/SrEvhegQ0w/xwzYMrNBKlFOvGTxcqbKxJ+R
         uiucXY4STp7vMLXqffjgUJPa8jjWuw9kWbF8h51E+UkeJbpSB/QLzK8SlINgD6cVntEi
         ZFFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=CQuOyear4m083pkgM9raYoQlzinwa4FLLlDQCyT0lgc=;
        b=TOU7No3n5w4SiOLwEMKJLZ52qseDm931SnjM8pFA4ILpPAtAoMKHhBys++YMD3S+05
         wag9qb/s7xyaq8f+GMJMXEWT2Xr9PBGPyHNHnw00eKh1zHejePQjeYbQvRGiHSfhDji6
         +Iij7krxNckUh40JsUHquJp6Zng67jq8f6njN2zMZjvCIWY9bHQVCatGK4oIKR023S6i
         j03sYO8sVrnxxz/3D6nJoBmj7jKjBeWk7T1IJX1AbuCHHmGYLpiJN3Qk0unJfOnlqYzc
         2RT7aRw+4CWGK6RRi37DfP6ITavd63qS/PZrL+buL2sdLfcdP5u1nDGemBLl6DLBKp5P
         jnrQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=RmTh+wg4PQiv6iSANjxcJa9bW5fKRWk1XVGLL2Zntt5dsGF7pLj01OvOnXVYy1XKRy
         voy1/SeGXZllhGy7nflcbtQKT1sx1wCH3NkVG5MUlBW90wESYBfl54nGV1JiHEEe6adZ
         5PTVrvOjvyf57GnI1NBN0Fn8AQhqtbEV/YTsvmVDNGmd8uTOgv+s4UQGdUvdfWRj/nWy
         GEdZkcmVdYyl8F9Y9SqqAaZP9Uc2RPEzQOvJebkKNynlCi41OHK81q/Va45BxUb3vpiN
         lVsynm2HoLmh98xAsChZpe6PFXwvmbbEXn0lKyps2srr4MVGyoiGeyKhdGoxs0znMUwy
         km7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=tPHKYpmwSPFAJS4CkeH8bJ6QDot1smJV+0wOsb907+9uSRvbp2TdagzobQB5fbDMca
         EGxSwO/fVbrZWzLk9XmjIhs0FYA2ZmjDpIs0aa4+plHLyTg2Nmyt17ATEtX7ZDWfyR6c
         YEkXYhEzMdG0HfFc0DFLHTF3BCvV0qkYoK2/VvwnMDprAsCUA+wEM3jrPgKsrdvOiOgY
         84B0m9Gk0P5bfmmL6hAp17FCcIwPQKmJ9Y3RhVqZP5nVK//vE05B0GJ7qJO1e5hnMFJs
         db4zQSZSsZts4Wk3b6/3B42IAtBAOML4WeHJUQwsH2Na1KiXAXeY5OMMyAA8wgSCYCY1
         RaQw==
X-Gm-Message-State: APuU4Z+CIw6dQW2RzEUILhI8a8GnMjClVbzK6s+pszrXgzByi4s1lM4y
	L/kaLhg5hMCQ2sROycoZ1ZtDyboeaCtHJamt0B/tNBINRyuoLwwpOlRyVnqEi9vreAU07xJgVQQ
	crbuTn3NLP1XHMjrD27iAM6RGdf+VMhk=
X-Gm-Gg: AZFdTZdncbKzKiQvRObGEte/x/7bGkcBGNCU+PGNTbSXWXr3zOJC0e/FFIuim545QpA
	0GNBst5DJPCG+rNgD6mWPAqHbp++2nY7/Zpen3k3Z8rZRR7mR2mgmhyxG1HoDq7tNRdaNBfz+/N
	TRAVwRCl75I0sus9uUd52l2bZok+SRorK/UsAg6XY1E+vowcSfaOpxzczIGJlD0xbYJmtHOb7uP
	kMWugaCm4yhFHT3/uGw9lQdpC0V+xtkdu2A3VMrHAUCueQESjauGU00PjPO+C5P1JC30mdUsNq/
	twTgpgPznm5H96EXUKbnVP4mYRGa1tw+j55dmaqpwDmj7Uam5fzVdsCPEtuXaHF827yvek1hxA6
	pV3klYb0HFin7JZFIFB8fxvLJl8g5zNK2
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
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
X-Rspamd-Queue-Id: E8EFF2000F
X-Stat-Signature: ie7goyrnxbd9pnm9u5g819m7th5knih8
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796157838-14998
X-HE-Meta: U2FsdGVkX1/JhjCbpOfWZGItsfD7g+PKuAYGm0dHQyAqLEh2KU9wJ3ddmb020kAhJz69d01oNotB9yuJpOh2eui16XC0F5VGPoNo4+IeDSRHeie6vsXyvCtJooA5Y2O1jSnMF6bWItjBoXRYHwRFP7hx0SlGVbSz3gk8bXk8PhAsUsEpg6YTgC1i1/3V2TirFHgXAmnd6xbnsrnvhlVtycmatu8hG/Y9vwz+rHZh79ta2+2BUX3vpq6mW1r4JKKUwpaNMAsJvO6EyhReKDLsKz7n9ERkfZ9/T8JzpRtaxZdD8ocqnIXlbnbzLpWhzj81yjqNojMyef0hHFMWlaSMmU0RsrBp0V9KysUfzdXaYS+P9p9nN5PvHzb22LZFvJqSOkQUYsIYime5HGgvIUqNfVFSP1gOcEi3sVw+KgjrzCyqsjr4wPvdQTbHVhonFfVVZ4GUqWX0iEWN9ExDt0GqjLlkLJygUdrwqdzEuEubjA5ZBUmiURmJn9SWGEh4Y607R9wbc8ALLjvXZcBGFTbVLCBLORj+qOMAgexYS6JQXT8b1yjthcOlf6ZRnnjimWUkpGJcrGMDaAXKbukqRAIzuqG6bD0w0Df5kA9VhHrtsU0LQJEUa7EOuuu8oFzK0N9VWbW72zxKuBBwkQ/TUlmvKbxDj9mt3vA0hoTZ/3+J1h5nvDxyH6YIMtx8g7qKYrW952RRTDrCm7Y9EcRXNaDqWIovHLGPKQ7AxOowmDN3jf4lBq6q8WBLaqg/Gt+jfRTV3HftXkIXSvAYPDCrxME3drYvJQsjpywVKnK0/S6+JHIrRS+scQAsNMm+KPiUhzNUtqZ5yUbdkmrP59jZwSnWvQtkhFDunaxQNuNSBfHuTIjnjI/Xg5GUBaFfVspM/wiSD+EvAKGUqeS6fUuBUzZfayCGAXWsTz5DECcf8w+LB6/3JAL1K8MJDRyKZj9HEcNM8m3pfXMejrvh5Pg2gkl
 7FFFSM+b
 dnjaI36Jc2MCkzwR26LH8kjzcnLQQYy0Ej5xaqOASVS03vnAA2DmGX9cPofjGW8ry008bo8+FNeqgFtU51mhiESGN1ipbMvLR8EXDBFiIG81lxiKLnBnJ0OpukvaXgyPiNMg81tO+Vjd3C+DND+mZr8/PPIw8tszqsm7HxA/uwql6N8Q4Dx3MRFdUOzjkIaN1habJeq7QQpJTddypIiyQtVPBrPgF1q59hjzNmsqh87fIucum+cqEb7UUWol/PcOXuQiNfWz00/Ouz5lN7spXgXI3018jdVgJWgOK7zspAcbllcD0FZqWR0cssbg0d3hBcTkQQEgIyLuhpGolOLbc6AX9DQZ4b2FhGdYPbrooOOcKtI6zOovuSu907dyXDBk7ktWRj81O1Xda7+nzOXH7t7I+L3x8AdLQKLKpOwSsjtF9ibM0g9tIqQ7JRhgyRXta7ugFnFKx7yCAHmQ6UywBvbv2wDN3m72uvkn6kn0AgbewPr0Mp24vVYcOFd0aFXz3y9Cp+5ybuLjYIAKRS8/UJb42JiNc/sPWPSk3oVDCkwRTc468yDir1nsMZ9ZyC2UJTFy07QcO66HQSEmBIRyQpILVoegoQDnSmyr9CKWS8ZZ7llwb38Rq6K+DotvM7ViC58+pqNILX5sBJI87KfhjsvMl8g/Q5qRYiISHzp1W8Isud2NdVwHraktwALAfn4o/vIq2NrSsapr8JmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> The core keeps a counter of the direct map entries at every page table
> level. A split moves an entry to the level below and counts a
> direct_map_level2_splits or direct_map_level3_splits event in /proc/vmsta=
t.
> The counters start from what the architecture mapped.
>
> arm64 never counts its linear map, so the core finds no large pages to ta=
ke
> a split from, and the split events stay at zero.
>
> Count the linear map when it is created at boot and on memory hotplug, an=
d
> when memory is removed. map_mem() maps the kernel alias and the KFENCE po=
ol
> before it maps all of memory over them, so only the entries that were emp=
ty
> count. The split of the linear map at boot, when not all CPUs support
> BBML3, bypasses the core, so count its splits as well.
>
> Report the counters in /proc/meminfo.

Hi Mike,

I had been working on this a couple of months ago. Please refer to
this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279=
-1-yang@os.amperecomputing.com/

There are three tricky things for ARM64 if I remember correctly (my
memory is a little vague):
1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
for them too.
2. Memory hotunplug. The current memory hotunplug code doesn't handle
CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
the direct mapping entries.
3. Locking. IIRC, x86 protects the counters update with pgd_lock.
IIUC, ARM64 should need such a lock too.

Anyway I don't think I'm going to have time to work on this. So please
feel free to take the patch.

Thanks,
Yang

>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/arm64/mm/mmu.c      | 28 ++++++++++++++++++++++++++++
>  arch/arm64/mm/pageattr.c | 13 +++++++++++++
>  2 files changed, 41 insertions(+)
>
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 40c5ac95f574..c415b81fb6f3 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -160,9 +160,19 @@ static void init_clear_pgtable(void *table)
>         dsb(ishst);
>  }
>
> +static void linear_map_count(unsigned long addr, enum pgtable_level leve=
l,
> +                            long nr)
> +{
> +       if (__is_lm_address(addr))
> +               direct_map_count_update(level, nr);
> +}
> +
>  static void init_pte(pte_t *ptep, unsigned long addr, unsigned long end,
>                      phys_addr_t phys, pgprot_t prot)
>  {
> +       unsigned long start =3D addr;
> +       long nr =3D 0;
> +
>         do {
>                 pte_t old_pte =3D __ptep_get(ptep);
>
> @@ -179,8 +189,12 @@ static void init_pte(pte_t *ptep, unsigned long addr=
, unsigned long end,
>                 BUG_ON(!pgattr_change_is_safe(pte_val(old_pte),
>                                               pte_val(__ptep_get(ptep))))=
;
>
> +               if (pte_none(old_pte))
> +                       nr++;
>                 phys +=3D PAGE_SIZE;
>         } while (ptep++, addr +=3D PAGE_SIZE, addr !=3D end);
> +
> +       linear_map_count(start, PGTABLE_LEVEL_PTE, nr);
>  }
>
>  static bool pte_range_has_valid_noncont(pte_t *ptep)
> @@ -274,6 +288,9 @@ static int init_pmd(pmd_t *pmdp, unsigned long addr, =
unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pmd_val(old_pmd),
>                                                       READ_ONCE(pmd_val(*=
pmdp))));
> +
> +                       if (pmd_none(old_pmd))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PMD,=
 1);
>                 } else {
>                         int ret;
>
> @@ -410,6 +427,9 @@ static int alloc_init_pud(p4d_t *p4dp, unsigned long =
addr, unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pud_val(old_pud),
>                                                       READ_ONCE(pud_val(*=
pudp))));
> +
> +                       if (pud_none(old_pud))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PUD,=
 1);
>                 } else {
>                         ret =3D alloc_init_cont_pmd(pudp, addr, next, phy=
s, prot,
>                                                   pgtable_alloc, flags);
> @@ -750,6 +770,7 @@ static int split_to_ptes_pud_entry(pud_t *pudp, unsig=
ned long addr,
>                 return -ENOMEM;
>
>         split_pud(pudp, pud, pmdp, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PUD);
>
>         return 0;
>  }
> @@ -771,6 +792,7 @@ static int split_to_ptes_pmd_entry(pmd_t *pmdp, unsig=
ned long addr,
>         if (pmd_cont(pmd))
>                 split_contpmd(pmdp);
>         split_pmd(pmdp, pmd, ptep, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PMD);
>
>         /*
>          * We have split the pmd directly to ptes so there is no need to
> @@ -1424,6 +1446,8 @@ static void unmap_hotplug_pte_range(pmd_t *pmdp, un=
signed long addr,
>                         flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
>                         free_hotplug_page_range(pte_page(pte),
>                                                 PAGE_SIZE, altmap);
> +               } else {
> +                       direct_map_count_update(PGTABLE_LEVEL_PTE, -1);
>                 }
>                 /* unmap_hotplug_range() flushes TLB for !free_mapped */
>         } while (addr +=3D PAGE_SIZE, addr < end);
> @@ -1458,6 +1482,8 @@ static void unmap_hotplug_pmd_range(pud_t *pudp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pmd_page(pmd),
>                                                         PMD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PMD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> @@ -1489,6 +1515,8 @@ static void unmap_hotplug_pud_range(p4d_t *p4dp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pud_page(pud),
>                                                         PUD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PUD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index a2f5266b77b2..5e6782ef4b6c 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c
> @@ -9,6 +9,7 @@
>  #include <linux/sched.h>
>  #include <linux/vmalloc.h>
>  #include <linux/pageattr.h>
> +#include <linux/proc_fs.h>
>
>  #include <asm/cacheflush.h>
>  #include <asm/pgtable-prot.h>
> @@ -16,6 +17,18 @@
>  #include <asm/tlbflush.h>
>  #include <asm/kfence.h>
>
> +#ifdef CONFIG_PROC_FS
> +void arch_report_meminfo(struct seq_file *m)
> +{
> +       unsigned long levels =3D BIT(PGTABLE_LEVEL_PTE) | BIT(PGTABLE_LEV=
EL_PMD);
> +
> +       if (pud_sect_supported())
> +               levels |=3D BIT(PGTABLE_LEVEL_PUD);
> +
> +       cpa_report_meminfo(m, levels);
> +}
> +#endif
> +
>  void arch_cpa_decode_leaf(struct cpa_leaf *leaf)
>  {
>         enum pgtable_level level =3D leaf->level;
>
> --
> 2.53.0
>
>

