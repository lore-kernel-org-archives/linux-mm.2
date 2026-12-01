Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D148606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfVV4lns
Received: by kanga.kvack.org (Postfix)
	id A82346B064B; Tue,  1 Dec 2026 12:23:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2EC16B067D; Tue,  1 Dec 2026 12:23:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9448D6B067E; Tue,  1 Dec 2026 12:23:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 70F836B064B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:23:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EEC3D80F7E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:04 +0000 (UTC)
X-FDA: 85496084688.20.F9789A3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 571C320004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:03 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfVV4lns;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796145783;
	b=dxwFNYLLR5o+NlTvZs5lyiV2NJoVJVVdxjfsV/WkMpO+pjUDIRTHJgjYhkdTXfNb9d3MVC
	fSkUB8HbBEE7dfXAFuQP58a5stLzHx1QOYe6S/vxfzLofaYV2CfcT6MxUY9IZS2I0wEtPn
	0hlvQp6LTt34DOzU18owZBkiycprLYU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145783;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ypjc5/W3upbWN4rnrPXGgVRtQXnlp9uefy5l6SGeccQ=;
	b=RU5ljRhMIVfQXkyyM+cFwCdbiVyxyRxIBQJ2dwoBifLjKkoPdcC/LDZhZRMf28YxyTtSmm
	YpMkuXlP758vze0K59Ife7AO0r785FjY6+Y8bMVWwdBpUAuuttQihEFni1vBqMzUqwDSaY
	jvqb9Yfe6rrfuFvbgZD96WwXPxyxt+o=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfVV4lns;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB5DA62635;
	Tue,  1 Dec 2026 17:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A531F00931;
	Tue,  1 Dec 2026 17:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145782;
	bh=ypjc5/W3upbWN4rnrPXGgVRtQXnlp9uefy5l6SGeccQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfVV4lns8JglzyzvNcL8GtSbFQPHo3uDaUTBUo/FqNB0AdEzdZhzGN4Kj9Fp1t8EY
	 tQtCWMCAD1s0InGHFJ4ygfV3r5LKRg4aSQ1cNpZQMYR5zLwycSb+RE2tkdrBynUtmh
	 KuPwwOjFX/yu38Q3GCA5eiucmfzeHholC28CgKX96Jgczxsxyr1wa2q/Rze2D2oeVX
	 AuyepWf+7BMirjN27+A3+iJa67kpEWq3r2a//bizSzIDRfktC9d7HMsun8NjM/J3QW
	 vuI3StBL/qQTEg30YhziXzS6Xtc5q309348b2w/xK1VBXovNPEM35LU0zi4OWVCQ/W
	 V/t+H0gOwJlaw==
Message-ID: <sashiko-outbox-243819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org
In-Reply-To: <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:23:00 +0000
X-Stat-Signature: 65cjctzsecwdj4xy8wmfjykkuqn6apqj
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 571C320004
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796145783-226971
X-HE-Meta: U2FsdGVkX18lgzte86G2lehYGM4SP3Qhp/jttaPRzLxQw3Yhb37hU5iL9s9PN4wZdRVrvTi/l40+ieHzipvktgEd5kZGrhZXObmyTe91KCc9p7eEtybZaXWvZgz1qQZr4i1I7bZu5CA24xCDtVpfqZwbOm+cyAm/dFCJs7lAmrq6GpY2N6RD8IFm2jUkX5dhcAl1E403I4GYVh4RaWzgMgE5ZQ3DV/0ioxPy/frNgN5M+t1O12mE3oiv3yqGHEjQW/GeP3dSCmd5bJT0uWHBFIktVDif1uaWjmoXtsLi3Ijs8Qa8tlsGC0XyWhyZKrgVOBcXMI4PbHoI/s7LyrWYTELPa6+EhZhg16wk65LX+V6by0XxITLGlGwV81ygqs5D5SfNvqU17ee7V0RQ4V+JDm6IcxF52W4IlxbQZW4DpPbfDpZ0WX9aolljAJlN1h1x3HLSYYssw9IV/NJ0Bm2MrEkxkILXUB7o8dJfhnfFLXmdQyT7TAntlXLrXmYaj2J75i4heKtWG4IYh68/p/c0+NhkdpDcfBUCplSavf4M0EofFL36cva/Ti1hMWgbq98cRtgOxT4EFNV7fY2T/DcgS0tZ2GbFYNY66NVZLex094irBkSYnwS47kV021UgpL4sGd6cM27cMLKAcOUrB7b/+4FVgEN3k8XksjIsNKliPD7vnWyEzDnda3AFHItL6iBZwzsKfHkDvz9x5+F0kDthpQHymb4mf0mCCPcW2XfezXYhDT+wmHvXC/kKuOIWk0NvB5pBIfyISikdV+b7nGF9EBdnDoCi0EwDBfkX/W06VzGEUTrYwAfKoa6yRF8eyoydIh9KSqA2QR78eD75RxM+N834aU9KNkqCNB8dd1MDKtcauVhNRTD4Yiw9XBHgJ9cCoi8irIbr6LAvRJtxcv4MMwHahGI0f2TFtpcAXtxYS5qpyrR2VSRzdRvYHt7/nHC6Sl9bZi1UnSrv2Edm+7J
 IOx1dvq5
 0d6naxoa0ys1elMpNKDiLHw+LcSRCtftG/0u3arcctBtTgEzMG/XMEQrtGmodqQY8sUl5zF5gog00B89rfB3nwhvEuzpCYvajVnRE3cOnBRhwHPtmztHyt2WUWI82G+HkF76VollpISr60psGSuKxkH26Tu6AXIWc28+zjYu1MiiCliE+dhcHsa2e33zsBTwfQKaQ2CNZ28ivQyo6uoIG08Bw9qh4NcOviybEeWCXCLWnOe5PTMO66CnPYjyrSP+Fxpcrh8Zd50ljYqfYNTyVsW3WCDKtFPw0Va3oDpZCfLohCd7XeLcYzEX4ye92kESRsvZjs3hbGAmaFltlg0hoHEmyjEdy8jny0Qa+EmrC7ETTwfkEJITv33ivd9F64M0br5BORT0vCo44Map8rscR0GfJIOea4JKJpEgiTGWXAdL6hy6qRBHi2YJL+Di33Q03MNDSEaLElb/fNtsXc15iFtYwT0RZoWOymMU/jyBB8uevuHUwhRewSLi0FHqNk4At8AtPtfw3UAOtaBRPqNGkjz/ArIJysKIA0KYAqr+ql7R/AoGZxXCZULZMTaGQ1qeJPa5alHbDkxGKkKJDqXf6ocQkIGUTHJ0gtHZ/wIzs8jTLMLT7Claf5VFHPjmdILe2gEabQOeL2vf19BCzBXzsJFyhqkyI3pZKgg9dZQshX3GCnuG+rLDsJPJm//iMBwppWGrYRv1994iW0Zo25jPPXm1chtz4miVcqG0JWDnTpfP1XX9sKoYOKlbBi5AFqmFC2T3IVjSd2Xr+2phIZpUNPG+F5O7qWfHJhjPW0mTW5FX5nJgXkmy/2wbKwSjB+YOMK4cC9ZpSUCRFnLFozNEhtdWbbaCg0yQEGsornsVO6LvVNZ2oQuxBQ4EE2wzqDdpxMkkYmlu0aS6JwDXbKG3BGgxjbwG/ELUyDjaj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/pgtable: accidental reintroduction of p4d_ERROR() and
  pud_ERROR() macros
--

commit 4f4710330321ad7b7abc216651a2c4ee859b7809
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables

This commit defines pgd_leaf(), p4d_leaf(), and pud_leaf() returning
false for folded page tables and adds #define guards for them.

> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pg=
table-nop4d.h
> index 9a912545a7b92..019c3f074b771 100644
> --- a/include/asm-generic/pgtable-nop4d.h
> +++ b/include/asm-generic/pgtable-nop4d.h
> @@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
>  static inline int pgd_bad(pgd_t pgd)		{ return 0; }
>  static inline int pgd_present(pgd_t pgd)	{ return 1; }
>  static inline void pgd_clear(pgd_t *pgd)	{ }
> +static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> +#define pgd_leaf pgd_leaf
> +#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))
> =20
>  #define pgd_populate(mm, pgd, p4d)		do { } while (0)
>  #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)

[ ... ]

> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pg=
table-nopud.h
> index 68df1a06b570c..5a2b0a81ae197 100644
> --- a/include/asm-generic/pgtable-nopud.h
> +++ b/include/asm-generic/pgtable-nopud.h
> @@ -29,6 +29,9 @@ static inline int p4d_none(p4d_t p4d)		{ return 0; }
>  static inline int p4d_bad(p4d_t p4d)		{ return 0; }
>  static inline int p4d_present(p4d_t p4d)	{ return 1; }
>  static inline void p4d_clear(p4d_t *p4d)	{ }
> +static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
> +#define p4d_leaf p4d_leaf
> +#define pud_ERROR(pud)				(p4d_ERROR((pud).p4d))

[Severity: Low]
Were p4d_ERROR() and pud_ERROR() accidentally reintroduced here during a
rebase?  Commit c970236c300f ("mm: drop pxd_ERROR()") removed both macros
along with pgd_ERROR() tree-wide, so they now expand to an undeclared
pgd_ERROR identifier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dummy_ptxp=
3-v3-0-456081a8ed0e@arm.com?part=3D7

