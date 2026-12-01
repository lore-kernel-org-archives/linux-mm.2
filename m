Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FFD0606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Miueg46l
Received: by kanga.kvack.org (Postfix)
	id 896C36B05B6; Tue,  1 Dec 2026 07:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86D716B05B7; Tue,  1 Dec 2026 07:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 783BE6B05B8; Tue,  1 Dec 2026 07:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 51C596B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:18:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC35880477
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:18:13 +0000 (UTC)
X-FDA: 85495316466.30.F1CF329
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 131DD16000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:18:11 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Miueg46l;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796127492;
	b=3wkHhrKDBMh4iTuIoATFFCg69HEko3Vx6VGzUJIjDbmy5DgbLVD+1Ai5to2AfLhcogS0o3
	sYIZBKFcYYE0vaGdlHPHPjDGV6KniiukdPd454qNX8KTU9CVtxrHMWdRbSKj5OqhpeSao4
	7kn7ieTo/gXz0gUM8GNMClP+ILBGNqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796127492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nSZEFS2LgWzoXqf0dmgnyl/rzt/Yo0ess2LbdsBiYnA=;
	b=6oM72FHOULMoDE1ZO1Ajh1R5HvbqsXMoYHWJDdOMHVasU9GqFc4me/jrkWEZ73i3WzsWzG
	/dJOHb+QZ314V/8cioQsb5f22QE1RgeF5atmRqZ/HxlMUFHupy+ApV14DB8wqmmG5Yyb4F
	8TQ7dJjywlZxZzu5JWG48RNGDKfuxgI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Miueg46l;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5286440787;
	Tue,  1 Dec 2026 12:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360A21F00893;
	Tue,  1 Dec 2026 12:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127491;
	bh=nSZEFS2LgWzoXqf0dmgnyl/rzt/Yo0ess2LbdsBiYnA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Miueg46ltyqSTPKixW6jb0g1MueYJsgsXuyPpxZQWKSicbq3sdjLbcyQAe+w7clQo
	 YbuKEF13agOOIkNw2N+5PlbKsz4VV1GF3dvkNqMli6M8PUL2UEToZ/m3ZA+DCsH2Mt
	 syZTPUev0tR4yyWCnMdNxZ6qte604gpmNh/8S2wHapiK/U3eGWY2Q2nzzRedTr63VF
	 uGDY1cPvvAiS34VqFbunvbQW0szaUP8CgbmUs1A7Kcb0rjctyr+VGXhWtwiell7j+L
	 ck0BXqyRyxGRO+Tygsxv/YsQaC+36zjl6i9StsDVCNnBZEtNbSYH78g6QBZM8+3TSF
	 jywAljUByDY2Q==
Message-ID: <713213d4-12a6-4866-bd85-18b42443e640@kernel.org>
Date: Tue, 1 Dec 2026 13:17:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/20] mm/pgtable: disallow calling folded
 set_pgd/set_p4d/set_pud with dummy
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
 <20261130-dummy_ptxp3-v3-19-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-19-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 131DD16000F
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: b7rpriuc7xmwasuobhcxutpdfs7ygrfn
X-HE-Tag: 1796127491-874020
X-HE-Meta: U2FsdGVkX1/vlW1akJVCcn94TDKmWkIrMwekBbSiku1LeGeTbzIuo3yTw1wjedBHVMZ1iPVaOODlZDuZX85pDlGInL5VcVgfXK0G+iC0IAkr6HpyDmhn2paOImDI5AdMuM5Gqu5j7A9Ea6ORT58OOXoxIgx7pRpU3FATArlvrkPecZIVOTRJTN3eLB/W98QqvslWCjjTsKpy36Hjm1hArvAPIuXcu9t8/AFumTbzVeyM8pjK22SOqURYvvHEyK0r+LycTJ9phZeiOqdEvxF5QUkAYs4077V1mKpYO6ulUXXwPiW9RjHl8wH2Nrj9aSsSvySsRnnDuaOczG++9RyUjWpfWNBYHXFaebbhDrSvt9myDB0WGkFp2LlGrXbVvp+APh2YaYpRFBcpfojkfr/9QQ+QdP4w3lyj1t0bDBQz1ShiHuGf60UzoqjtRYhLvpgTblJU4VAzUAelGQ1luswywyv6EI7OZ7AnIYM7IxXovXTWkr/idh6XFORymCek3mV6pUda5UoQE1qp6iJPSp2C79e0+vIfoa4nd2OQaXPBnR6YmG21IfH+o36SI1gwiCr73ENgAqxBhmxcj2e0O0Nv6oGS6Ymu4ML6mxWNJsCDg3DCozfruLbcUJW6DnZGLE+iRH2b3MrvwaxKvaWbv5hdISNw3RPEvsAQ/REyBe3fkahoz7LSI9JD+9mJm5N6VW+RCa60d0dxBgi+WosY710+m1FjKfOU9dMNDd+mJHh2IM/uSWKB9Y/l6+uMY80enciNcY7RuQlgtJ3uIwrK8cAD53rL1URiq+e6TZOaru6+ShvIhuGrciaG2q7DceZWMBAF0TFrJqzBUnpfCqYyKeSVm+QLrtkVX9aqTLEmk4QetrY1SIbN4bnAuoz8BYIXaWigP4PsrrPiZJrfbBw6Czq3xaRdebwvdeGXyCUpK0pW2RgdwcG6uUU0h6iQeiu7T60uXivRPJODFkyXfrfSFoa
 zhqApvEs
 y1kLllY97VnmrjF2FY32ZqNyF1pLq7NUfBRUlbGh8GdWAmMrHLc5qJrk0wLnpRKuxXvyVqIm24lsJjxJ7QA1JFStHHKA506lmX8aEA+p+uVlfjU3+scShwyucTluQiXqYyw/ZYndZy55deSz9ieKnu4TqSNlSmibtSsjznHUD7WoRNF+aGMtzRPDQWaLn/I2eJNiT0x956nsB66UX6VG+nz13RX6jK4wL/NZdln7P5H+1ADNQRMwB9W1XuLcAnU6jqBqOsS65hNleKgVYYjF+jwGlCuoYf/WxFjXsbADG8ovPbdbWcTQgJLtMdD7qiQ0Am64ydj9knIlXsWLXM9XThJdTZ3VZ+KRAGfEP5UHpshikaiVlJyG0GHBT2zBcwk6f4ZXtzqW5ieJqG9eglWj84ZacFIAgggN5Xvh0JUpOlx57i8ZaiejOgVzZ39KKLYjia53q1p3LeiFHlI8Z2dOZZqGNkXiVYrKrqZ8PEzIEV7DEPJ4U6bK+1JHhrf7HN7XE2xWULk9ypml8TJORlmmE6wyEJkoPiecmX2KrbvMyIaMYT7z6P9iKeRC3zijhf/RV64pSOnrYrOD3cwH+TaGBgu8IRDNcbiglOl2odVjSB14uCLM=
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
> pXdp_get() could return a dummy value for a page-table level folded at
> compile time. Passing this value to set_pXd() could cause unexpected
> behavior.
> 
> Prevent this at compile time by ensuring that all calls to
> set_pgd()/set_p4d()/set_pud() are compiled out for folded page-table
> levels. Make the compiler complain if these helpers are called with
> dummy values.
> 
> Since there are places where set_pXd() is called even when
> the corresponding page-table level is folded at compile time,
> drop the incorrect comments for set_pXd().
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  include/asm-generic/pgtable-nop4d.h | 11 ++++++-----
>  include/asm-generic/pgtable-nopmd.h | 10 +++++-----
>  include/asm-generic/pgtable-nopud.h | 12 +++++++-----
>  3 files changed, 18 insertions(+), 15 deletions(-)
> 
> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> index d2dccf7542da5..12b01768134b5 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -28,11 +28,12 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
>  
>  #define pgd_populate(mm, pgd, p4d)		do { } while (0)
>  #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)
> -/*
> - * (p4ds are folded into pgds so this doesn't get actually called,
> - * but the define is needed for a generic inline function.)
> - */
> -#define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
> +
> +#define set_pgd(pgdptr, pgdval)						\
> +({									\
> +	pgd_check_dummy(pgdval);					\
> +	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval });			\
> +})
>  
>  static __always_inline pgd_t pgdp_get(pgd_t *pgdp)
>  {
> diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
> index 2afbf2d8659dc..11b04c1071295 100644
> --- a/include/asm-generic/pgtable-nopmd.h
> +++ b/include/asm-generic/pgtable-nopmd.h
> @@ -37,11 +37,11 @@ static inline void pud_clear(pud_t *pud)	{ }
>  
>  #define pud_populate(mm, pmd, pte)		do { } while (0)
>  
> -/*
> - * (pmds are folded into puds so this doesn't get actually called,
> - * but the define is needed for a generic inline function.)
> - */
> -#define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
> +#define set_pud(pudptr, pudval)						\
> +({									\
> +	pud_check_dummy(pudval);					\
> +	set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval });			\
> +})
>  
>  static __always_inline pud_t pudp_get(pud_t *pudp)
>  {
> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
> index 3264673c0c386..5ee8f1852cd8c 100644
> --- a/include/asm-generic/pgtable-nopud.h
> +++ b/include/asm-generic/pgtable-nopud.h
> @@ -35,11 +35,13 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
>  
>  #define p4d_populate(mm, p4d, pud)		do { } while (0)
>  #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)
> -/*
> - * (puds are folded into p4ds so this doesn't get actually called,
> - * but the define is needed for a generic inline function.)
> - */
> -#define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
> +
> +#define set_p4d(p4dptr, p4dval)						\
> +({									\
> +	p4d_check_dummy(p4dval);					\
> +	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval });			\
> +})
> +
>  

Extra empty line that can be dropped.

-- 
Cheers,

David

