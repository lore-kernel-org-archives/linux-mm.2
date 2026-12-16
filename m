Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B87B3606A329
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coRima66
Received: by kanga.kvack.org (Postfix)
	id D52F96B0668; Wed, 16 Dec 2026 15:36:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D02A06B0669; Wed, 16 Dec 2026 15:36:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF1386B066A; Wed, 16 Dec 2026 15:36:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 96D376B0668
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:36:16 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C102120B22
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:36:16 +0000 (UTC)
X-FDA: 85551003552.28.7514843
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2D8071C000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:36:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coRima66;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453374;
	b=oG4h1DmRtzEsVXbF8MChRqc/W6lppfBhkD/D5phFazFGHnZHvsLM+OPNSXMOaH/r0afHOZ
	nHDcAvczYHPGT6pBDEYRk5eneBDCLfYh4qOfrev8ik0xDjRg+TKsXdFGVx3O+cjEqw2FXh
	UFqKiB+5HwNkaKKyQAMYGoin/qI0xjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QhMlFVcj5aZmPShSj3F4nGhZ49pEMW6NFZ0u9THcwr0=;
	b=xwY/ke/aeUjsmSDTs7G7tYHQEWQJH6nbU8+0Qthb226mYZA5nnFHZUpjBhb9lCUwDoHg1O
	bC+quss1QGKpl1YwRhe7F8JExIZh/wcaqyXd93QwPDpUPm9ud12WRuf4IKuLkQzAOWo9iY
	tjmz0+VKY9cn3/YMneySLQ28onNMw58=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coRima66;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A4F24691B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDD71F01566
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453373;
	bh=QhMlFVcj5aZmPShSj3F4nGhZ49pEMW6NFZ0u9THcwr0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=coRima6667xfhu8UieP0XX2ST9CNjXr8b3b4LdMfShOTm6h0Lk1+5tDdUpj7EZNgA
	 vXGZWtb+uHk5opKUqpKdJIpb5WIsudSmiQhkm4xyNrAPeYIFgBwN2aQhBsyl3BTikc
	 iyCuVr0POGPTEt6OgiAmBc9pCJDd228uugxd/1Y6BlPYlOg+WItnkrceiEkmJzb5kw
	 F7u5YGKdwBVA77upEuR7NJCkOPXGzrS9r8wg/ihyVQFdNoHSEOG0i1Hcu/dHKsvgoP
	 vNQoRrOmvIr4+tNuTynjZguFNFVkKB2JNpk9yBbpcuypSv2Klx5lpWnhJG1G1GhmKA
	 cd+wCGuqnUs2w==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94de109e147so8027585a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:36:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyo1/LQpIvCo3sWkXPtPMJlkniSA+ZBrpczb3DNynT9cOB1RiuByDPBfnMfRFby/HdtOp36ZMdZA==@kvack.org
X-Gm-Message-State: AB4q+uHQzegmkHGnrofqBdbJ/igX1fZJC/ooXBfhW5WnQEKIjRGUfQFU
	Nm/CDIVy882PNoxhjSDwj4rKMoFIfns7GZ+0mMDcmL0A8c3w5hpMfIubZRJZGR+wxdzZmwmU6ZH
	obNKqyQbmSUcO7qQwjFAm2PP5djjEXRU=
X-Received: by 2002:a05:620a:179e:b0:94a:ac6:8f1b with SMTP id
 af79cd13be357-94e6aa52311mr240222285a.16.1797453372606; Wed, 16 Dec 2026
 12:36:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215094233.2328761-1-wangzicheng@honor.com>
In-Reply-To: <20261215094233.2328761-1-wangzicheng@honor.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 04:36:00 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
X-Gm-Features: Aa3M54qCbkRPL0KWnE8lX07xyprI8HkCO6OHySZiLMxgV_U9MtgpIRJEdB2cLls
Message-ID: <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: guard the raw PG_referenced helpers
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ji Zhang <zhangji1@honor.com>, 
	Tao Wang <tao.wangtao@honor.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 7tqr34pbc1nmuhz8hmhq7awpgekj3e4n
X-Rspam-User:
X-Rspamd-Queue-Id: 2D8071C000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797453374-476507
X-HE-Meta: U2FsdGVkX1+topipzz5CyTb0uoCMn4e6tN3K692IqGDNwLNyEPIDJhvfX5IpC8iYFnNEOPYbJ9bwG4aiGkE7qy/0C837t2tMQpgTctJ9sYHdxzTYvgcZLPrn3cJgs21Q2vtlRO3XWu9DchsnPZ18GoP4WphcntLnGBMADI0fuDUyKCVi456xqSKy3ESRD/TfTSwTQOXcAgFTCF7l1NEe9aFUY6VEaYAEpApwvdxJXtOwJLawGasd1pv+8RN5fTA7bGYB1v2A4kjTC1plPA+/pF/HV1Ijhoy59W8vIE+Fz2thW6W0fybVuZC2qf4MJAXREIJiZgK4gHiAL5yK21SpZwEdDfp58XP+KQpm66V7kK0t9eDyrfttafBfjUCrsIxNDwEeNbIZnusxP+aWkghms6o/1t7KWyKKueegofp3mJRYdzYh0pj4024zP/fDz5nlzDs/Xrflm0X+vn845i614WueF6oWs2Ht9aFIQFt3Z2Ciz7g6kd7xWjS+9BnociTdsWOapO5S9jNZwDKjfaDCrYBGfurMTe2Zjg3nY9xHSKCDNLTrq294pp2+caZSYvdG+QOR8svQylFnYFY2dJHy+5hR8bPkl5FJBkQOQMwuGIrp0+Zk95EZ5cnrXhSJQUb4xIq4gag1QTsm44bNSvVvPo5L6b1kFQdu8glhAWe/X6MOjCy6RCM2kJlRrAuDCvOXB8aYptehNiY6rir+2ZnGDLUafBWvVFURu5BvDWZxGYVCUaHFXSuoG9uvsuUdhVqN3u4g5wbR9Lm/EynU62ZUUimAJIdkutC8V3DbnZZisfqHKnlhxqMMNOBohWq4tJEe2dUgwDFLEDPSwpWqzTm5thcuMWEvcob1j1WZRyEkXEq9wM60VndPZC3AxEM0Ig8ZC2oQbOBBX6UquSAr4U0VoCOQUY15zIuDatfphQ2daSt5Lb9U/klwU39wV3SnzBk+hrR9SJ/QaEAmcBL/lrI
 FAchz33p
 gqVU6xYhbBA8HK3BYzpEFSeFqkc81/WW0nZTmziEuHCyGTqHP1Dtk4391aCIeB/zsBwec85YPTOyf5OsHpgmtQkwDVdbKcTAQAVKFBNAfLxULdvycjFVGRVBWsYG0hlUf0SfzeQYxC427IvmRMoxiBDCzFT9c0cndJw0TtribTptxbYil6n9vmYYSIIE4DICVV9cTP3zU9jwPDX4URroDOBHZLlP9VxWoI4m1LsfRwGeGo9SWpXYsx/w8/rXF0XfVOPsccfVuJTK/QXm4yMRz1LFRQWdc3m+ZKUB0ymdzPx9K4zt8wPMRG1u5JFG89LekjQibe+GavpK+ZsXOuWMQmxyCfvqkiSVj5WZHPWjuTrRzjmPToz25FgGy3V5JYd4Dqlgq98nHkRuAbyDhqHd/oKYVxuRtL+0BSUec/UenesEc1yTyue1YHNttAvEswZTz3m9FRqeJt6EQZ38M+TPGx+L7G4qnwvfXEqtPUhcLsirQKF0iGqNkry21UxdES9+xLnckpyNK/UbgXesq+lE0nhgzLN0kr0vufmIV9ZvKm8pC7lSMLuL3oZ3npULURj60QmnI0ZcQzN0Bo2H2PC+9JKJqgaTmwl9gYvnGlm+appX/fS99uN1SUGTb3P50vLvbQuGrqcsMoenrBQ1WmvvgmXBy/vmzqfLJw4qX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 5:43=E2=80=AFPM Zicheng Wang <wangzicheng@honor.com=
> wrote:
>
> Under MGLRU, PG_referenced and PG_workingset are the low two bits of
> the per-folio LRU refs count, so both bits clear does not mean the
> folio was not accessed: refs 4 is 0b100.  Treating them as independent
> flags has already bitten twice [1][2].
>
> folio_set_workingset() already warns when called on a folio still on a
> gen list, where the raw bit is part of the count [3].  Do the same for
> the PG_referenced helpers: move them from page-flags.h into mm_inline.h
> and give the four mutators the same guard.  folio_test_referenced()
> keeps reading bit 0 alone, warning free: it is the classical LRU test,
> folio_test_lru_refs() is the refs-aware one.
>
> shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
> referenced, but folio_add_lru() may already have put the folio on a gen
> list by then, so convert it to folio_inc_lru_refs_fast(), which raises
> refs from 0 to LRU_REFS_REFERENCED without promoting and does not warn.
>
> lru_get_gen_flags() is built with CONFIG_LRU_GEN off as well, where it
> returns -1 unconditionally, so the guard is a no-op there.  The other
> callers never see a folio on a gen list.
>
> [1]
> https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@ten=
cent.com
> [2]
> https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@ten=
cent.com
> [3]
> https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-17-9a20fce0c70d@ten=
cent.com
>
> The changelog was prepared with AI assistance. Verified with x86_64
> builds across CONFIG_LRU_GEN/CONFIG_DEBUG_VM and QEMU testing.
>
> Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
>
> ---
>  include/linux/mm_inline.h  | 44 ++++++++++++++++++++++++++++++++++++++
>  include/linux/page-flags.h |  3 ---
>  mm/shmem.c                 |  3 ++-
>  3 files changed, 46 insertions(+), 4 deletions(-)
>
> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 01cc4da50da9..b09b2054458a 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -261,6 +261,50 @@ static inline unsigned int folio_lru_refs(const stru=
ct folio *folio)
>         return lru_get_refs_flags(READ_ONCE(*const_folio_flags(folio, 0))=
);
>  }
>
> +/*
> + * Raw PG_referenced accessors.  Under MGLRU this bit is only bit 0 of t=
he
> + * folio LRU refs count, so the mutators below warn on a folio still on =
a
> + * gen list, like folio_set_workingset() does.  For the classical LRU th=
e
> + * bit is the whole referenced state.
> + */
> +static __always_inline bool folio_test_referenced(const struct folio *fo=
lio)
> +{
> +       /* Under MGLRU use folio_test_lru_refs(): this misses refs 2, 4 a=
nd 6. */
> +       return test_bit(PG_referenced, const_folio_flags(folio, 0));
> +}
> +
> +static __always_inline void folio_set_referenced(struct folio *folio)
> +{
> +       set_bit(PG_referenced, folio_flags(folio, 0));
> +
> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(fo=
lio, 0))) !=3D -1);
> +}
> +
> +static __always_inline void __folio_set_referenced(struct folio *folio)
> +{
> +       __set_bit(PG_referenced, folio_flags(folio, 0));
> +
> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(fo=
lio, 0))) !=3D -1);
> +}
> +
> +static __always_inline void folio_clear_referenced(struct folio *folio)
> +{
> +       clear_bit(PG_referenced, folio_flags(folio, 0));
> +
> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(fo=
lio, 0))) !=3D -1);
> +}
> +
> +static __always_inline bool folio_test_clear_referenced(struct folio *fo=
lio)
> +{
> +       bool referenced;
> +
> +       referenced =3D test_and_clear_bit(PG_referenced, folio_flags(foli=
o, 0));
> +
> +       VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(fo=
lio, 0))) !=3D -1);
> +
> +       return referenced;
> +}

I'd prefer not to increase the LOC in mm_inline.h any further.

Assuming the shmem.c change below is handled in a separate patch,
there will be only one remaining caller of folio_set_referenced()
in mm/vmscan.c. Could we convert that caller and get rid of
folio_set_referenced() altogether?

Many of the remaining helpers could probably be moved to mm/vmscan.h
as well.

> +
>  /*
>   * Referenced at least twice. Unlike lru_refs_is_active() this is not
>   * bounds-checked: folio_inc_lru_refs() evaluates refs unclamped.
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e23..e9ffee7f5e2b 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -544,9 +544,6 @@ static inline int TestClearPage##uname(struct page *p=
age) { return 0; }
>
>  __PAGEFLAG(Locked, locked, PF_NO_TAIL)
>  FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
> -FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
> -       FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
> -       __FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
>  PAGEFLAG(Dirty, dirty, PF_HEAD) TESTSCFLAG(Dirty, dirty, PF_HEAD)
>         __CLEARPAGEFLAG(Dirty, dirty, PF_HEAD)
>  PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
> diff --git a/mm/shmem.c b/mm/shmem.c
> index eba2a22af9a0..ea824ae5c513 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode,=
 pgoff_t index,
>  alloced:
>         alloced =3D true;
>
> +       /* folio_add_lru() may have already put the folio on a gen list *=
/
>         if (sgp =3D=3D SGP_WRITE)
> -               folio_set_referenced(folio);
> +               folio_inc_lru_refs_fast(folio);

Could we handle this in a separate patch?

>         /*
>          * Let SGP_FALLOC use the SGP_WRITE optimization on a new folio.
>          */
> --
> 2.25.1

Thanks,
Barry

