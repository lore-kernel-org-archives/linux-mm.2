Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2A4E606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVuzE61J
Received: by kanga.kvack.org (Postfix)
	id CF9E76B05C6; Tue,  1 Dec 2026 15:35:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD1B26B05F0; Tue,  1 Dec 2026 15:35:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0D756B05FB; Tue,  1 Dec 2026 15:35:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A5F26B05C6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:35:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D377CA9095
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:35:31 +0000 (UTC)
X-FDA: 85496569662.05.D657C2A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 08558A0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:35:29 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UVuzE61J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796157330;
	b=hP/bvuiN7y4gz5MaeCzQvb6f6yrRubUmGUJkTHKqYSN6pHS/zgoWLC6Un8AQvT0YHIxWE5
	XKDvmtd3fOt7yvzxocgMDw8luXe0gzgqjh3tZ5lWuVfX5dLFxWNGCO7b+j+7w2Qj2H0QYT
	zDhMtSt37slu+oTRgh2eUGuOBjEaLnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2NvDflHy5Eatozczql3pPkyNv1cVzpXU3Ei1dEq9jmU=;
	b=YvebI15LI2FsvWu/b7OTtN6yVlhyHU6TvYnvoNBY3nReXDSgrLJM2aauqPFn0gqXkiYmAT
	iqav4QIMxMqsqzm5S0SQdgTvEoDtfVaLBpNCSXXGtNUAXh6/IKs55lLhYlJ9hokRTLJb1I
	0Z/2xrDQkV9ybWPZbR8gTSHztSXncUk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UVuzE61J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C03B403CD;
	Tue,  1 Dec 2026 20:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3721F000C1;
	Tue,  1 Dec 2026 20:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157328;
	bh=2NvDflHy5Eatozczql3pPkyNv1cVzpXU3Ei1dEq9jmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVuzE61J51BotqD2EILYuwFRzMv2Lt+8b8IOoAtmeYPfWEgy0WviAH3qTKq3oM5bg
	 ct28gGcmMqmXND93E/842zki2s53L3pWqrUQ8ce+tRD7+T1Eif7NUWrCu/MU5Woe8S
	 s9T6HCMoPknjNbe+CITkAPGNPLR6ZtTTHkD13b08aFRWv/tjp4hlI7tLyk7hHMVq8D
	 dbWGXpQQ5JDKstFF4e6jGvH5c82oSbQAO/20EE6bRZrrhojQCr4gVR8blaGI1yuhiU
	 wqUxuXJdpcMWsrxV7ITAS37uBUh3/+3np1QCxO7nRZuSsxQW5gzaWpt/Sb3Vps7Ewq
	 wxmKSGJtGkb3Q==
Message-ID: <sashiko-outbox-244214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/19] mm/mglru: make PG_workingset helpers work
 based on folio LRU refs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhenzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, damon@lists.linux.dev, "Ridong
 Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261202-mglru-fg-v7-17-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <20261202-mglru-fg-v7-17-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:35:26 +0000
X-Stat-Signature: 1y33zi3qmhs67b5qer9qiyorf38ucoi7
X-Rspam-User:
X-Rspamd-Queue-Id: 08558A0015
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796157329-890104
X-HE-Meta: U2FsdGVkX1977uYWK3EIYKFngb8vpvv8iXmVvndIOYFyPOA6PrtuWq3JqVyoPWImyNR5MkVyKGr8shnf3tcEZ0JMY6EYaAkm/DII6Ri8Bm7fTRd2//aehzibcawFLiQWAnfhERqNsn5y2GMGq50R/e2rCwmDrcEYO0HHogHTtzil/Ds3+vnegVnVE2mmw/fbUU+1WJRmdnKuRsfSKY/UhChs/jZlZn3cBZLugJLsQ3NDyuU+Cdxc2vaaVw26W4n/kTRXWJ8WNhSPU3v09qkQ3odTk1PVYC36w2hUDiRKieWJkCCjS7+4nIfdrgZgKdkFqq2bFxiTwRHxTsdMHfQJmiH3BAh+0NENWX1M1wJXpFbhhVjtPIqOFEkOLf2Yx0aFMpwcqjIurA0xRMLHrm9+J+1Mg+9rzjQZtJqJuVYM70P2zIO/N92sW18BrsBYkpEJI8IrhCUjee+pcpInxH2Ej8DBYZ8rbByQNefYgicDZ2KcmyCxjPX8YXs+mv8mcotMR0IRjFXIaZdGGakTI4bcGPD4/Zb3LMPTYVeqC2hmIZgBLmMeL2iCq2EVXfceImfCKojegMZYVJ45dyoSc0XrmV8O7U9yVIl8AJVLX+vYw9yYIxNYa0nO0KaDVNi77ulcYuRwrjShLLd58OWiTH8fvAyed8AIyO9vEXFMBYpGnODSCGsbrd4zsPUVhLqeOiel9E+KTa8jUyuwASgy45veunrG9/F6cptFVlIdum1ITKSAG+3d3AkBqnpB/v7hWJ54U9C0a+iGI2oZ80hy/XtEcBE5EVCuWfbP98ZRsUmjk+JOO0zS5VsuNr49nxBTsSoOgDAiPTJ8vnS6CYO/ykMRaF8qFErnKGcFa33zXxustdQoeSta7ZkLMTTNjjNSanYUeHKPiNuXplSyW+7PTi7vpESMJ1iLdEop4Mh6d+3XwWKISHM8cLEMFWnKL69WjR+c2uW650zaWy1CH5fpRBL
 LiX/KRgV
 CUGXniCm0VYI0Uqyb/hoCveDd0DtpMtstQRFBXMaSwdFXVfnm2l4QlK8qLQvKb6aQ+F05Pcw+HqJjADeIbNi8yPlkw/JlMaTMn7whJK13rMGy9WZeR6nJxJB3ARq7LPjkrH3YRkq5RptGtjGCZungG7XB15yhdsF9dbzAImMyVhPJgtaMMs6h5iblvKdzUiQ904q7gHdyVoF26OogXwvzAH4zPohwxeaeM1ZF7qw4iBOV0lwnDjKhxo8DJWpr5AIia+fbNAiK1kyKiXBT1+cAzc+7v29Dc1DGuq893LuNMhajRjAv70sLnpiqS+tq/x2ZkppylujQJjKcFkuLkvzHJgPx33/senZI1ccKSvMOTsn1GzZkpfK3JEJ41kx34XVndZGLR/G1ZU70RxKF74Z5lLEINpdDFg+hwPwaroAKX049LpRy2eqkRKz9aUMlkc0HjMJ1Gk5CHzOd+sX5sgohurGuHyL+pQtD8VJYtoqHkwRlm5/Q4lhHTMKMuWMveQyOAJy8k27JGN131czaQsUjn/PRC3Yy823oWIiCZ4oS9fhe0p0PPpFoZx62ubiLN/WgSRvbNLuBHbZrzEEzm6VBDWKhQSz6HABoKrwazobRvMv3VA/UpcVUA3ug7i7odPpsJZL1q85Y33kMpxjazK5dx2aQMdUGAljCSmEbbYhUrpvUpdlXvWgxi9/cKvbNiD6eV0xAklEfFBJi6OXwTT8tbngecRyO2i5kl+pUdVT7ojaAcROksHjx55ekmeqnB1qudIcvQYMotMazO4fjSYAK/XVdK7e4GFgqZw16lxm12i8lhgEVX0RSN6i5X2DsnI+xY22jIc9LO5dmNazSuBs4etBUXDBpfcGA66hHz0gJhmphUZa/DBpN2wlFtiAq7Vw4B+5+zyJyCQmYsELplbhRlhV+1YmP6N3wJEMHFbVUTz0lBoE0RxTL2Lz2hIJtD98MnqH84GOxL3otiu7uiw+8FQRzPBFu
 cWmhFNkL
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
- [Medium] mm/mglru: race in madvise_cold_prep_folio() calling
  folio_set_workingset()
--

commit e2fb2c7a825775390cc63d4b84ea016b798c9ab7
Author: Kairui Song <kasong@tencent.com>

mm/mglru: make PG_workingset helpers work based on folio LRU refs

This commit replaces the page-flag generated workingset helpers with inline
helpers in mm_inline.h so folio_test_workingset() checks the folio LRU refs
count and folio_set_workingset() warns if called on a folio on an MGLRU
generation list.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 65bf16503b8bd..4dac237f5f57a 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
[ ... ]
> @@ -559,6 +574,21 @@ static inline void folio_clear_lru_refs(struct folio=
 *folio)
>  		folio_clear_referenced(folio);
>  }
> =20
> +/*
> + * For the classical LRU or isolated folios only: with MGLRU the PG_work=
ingset
> + * bit is part of the folio refs count maintained by folio_inc_lru_refs(=
),
> + * a raw set would corrupt it.  The warning below catches folios still o=
n a
> + * gen list, the classical paths in the switching window only see off-li=
st ones.
> + */
> +static __always_inline void folio_set_workingset(struct folio *folio)
> +{
> +	unsigned long flags;
> +
> +	flags =3D set_mask_bits(folio_flags(folio, 0), BIT(PG_workingset),
> +			      BIT(PG_workingset));
> +	VM_WARN_ON_ONCE(lru_get_gen_flags(flags) !=3D -1);
> +}
> +
>  static __always_inline
>  void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
>  {

[Severity: Medium]
Can folio_set_workingset() race with lru_gen_change_state(true) when called
from madvise_cold_prep_folio(), corrupting the MGLRU refs count and
triggering this warning?

Unlike shrink_active_list() and workingset_refault(), which operate on
isolated folios, madvise_cold_or_pageout_pte_range() calls
madvise_cold_prep_folio() on a mapped on-LRU folio while holding only the
page table lock:

mm/madvise.c:madvise_cold_prep_folio() {
	if (!lru_gen_enabled()) {
		folio_clear_lru_refs(folio);
		if (folio_test_active(folio))
			folio_set_workingset(folio);
	} else {
...
}

If MGLRU is enabled concurrently via /sys/kernel/mm/lru_gen/enabled,
fill_evictable() can move the folio onto a generation list between
folio_test_active() and folio_set_workingset():

CPU0                                  CPU1
madvise_cold_prep_folio(folio)
  !lru_gen_enabled() -> true
  folio_clear_lru_refs(folio)
  folio_test_active(folio) -> true
                                      lru_gen_change_state(true)
                                        static_branch_enable(&lru_gen_caps[=
...])
                                        fill_evictable(lruvec)
                                          lru_gen_add_folio(lruvec, folio, =
...)
                                            /* clears PG_active, sets gen */
  folio_set_workingset(folio)
    set_mask_bits(..., BIT(PG_workingset))
    VM_WARN_ON_ONCE(gen !=3D -1)  <-- warns and mutates MGLRU refs on-list

Because set_mask_bits() unconditionally sets BIT(PG_workingset), it
modifies bit 1 of the MGLRU refs encoding while the folio is on a
generation list.  With the per-folio active/inactive accounting in commit
"mm/mglru: folio LRU refs based active/inactive number accounting", if the
folio reached refs =3D=3D 1 before folio_set_workingset() ran, setting
BIT(PG_workingset) bumps refs to 3 (LRU_REFS_ACTIVATED) without updating
the active/inactive LRU size counters, causing permanent NR_ACTIVE and
NR_INACTIVE counter drift.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-mglru-fg-v=
7-0-5965a96d86d0@tencent.com?part=3D17

