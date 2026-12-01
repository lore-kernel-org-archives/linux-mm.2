Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD2C4606A332
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOpRpDba
Received: by kanga.kvack.org (Postfix)
	id D3C396B0681; Tue,  1 Dec 2026 13:28:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D14306B0682; Tue,  1 Dec 2026 13:28:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C29436B0684; Tue,  1 Dec 2026 13:28:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4D86B0681
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:28:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2941040F60
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:28:58 +0000 (UTC)
X-FDA: 85496250756.16.15085C9
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3BBE620008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:28:56 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KOpRpDba;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796149736;
	b=8Fu3uiXmf+76MqCdtuq51mTRqRS70dj1wqX3VSipuCsPIfEJfaLt/5UeSQIDgQUgf09yBT
	GdEukOe032VDyc7e02gc7Ss1/rct23+y4wNY1AgzCghxt29TLnCnHSbANRboiLAvHa1f9L
	1SsgMwRZphqdl5pSgb+BhOM4duYcyT0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796149736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
	b=Q//+Db8dxGleWPVhyVErekzgAcqDhIro445zWJBTtbgMguBIaGVytdwzDQ09YCxwTTvtAW
	8zBn+2pwxEyUqCmmDSVlOeRfLuIt8K+IzmznYYJEgb63RcCOenvZKXNFvmqsG+U9i4ZSRM
	aiFyRWKfv9ePrwC4waGEFcdHw12s820=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KOpRpDba;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso739863866b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796149735; cv=none;
        d=google.com; s=arc-20260327;
        b=eMEff3xoipr2fmvQEO94xnTbPS/OypSadnlz758Cfy+fIY8PKuDV7GNr7kWDLlzLiw
         YQgEA5Dbko8Wc5K7a2c+SdIAvrj3ao+DjFU+4my1HZYCIiZc0kez9AFCOcnJukmPMYb9
         DdMqPCHk0XRlViogvDneSlE2qcLrmtInBo290vC0gBTBNTbPjd7akknPu4KPdm6weTnO
         2BZsoBcoxv0+sFDEizvy0G629UxDXRlNwu846EBEorU6Szfoy5PvRdPmSwxYTMF1JOMx
         vNAiqWyrg074YuHC0j1+hOT4Eh+ylNEhcbDHHgU0kYdUcybpHDkvyYmKoibLPXldFElx
         z+0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        fh=aeUgo5tO26BOvI+dB15Jx68m9yedj9daZTDU0EM+G5k=;
        b=obxi2IDxBQ+feTdSD1xenodrDcVgFiFwYC5U/U5MtCjeilfoISADwDvsR9oBaJjHNK
         vhQp1hasu5dZUFhpo3CLWtQbWZmWhKB/KsmsQtjD5gmqv03u5nXtW05bjyNyYOLR+OPh
         M3SRMBDGaNxCJwUDrxmKnf8AqmFMFk62dcyX6kRiTXNO8hNDjFXW9qjicZraxjilAJbJ
         stwx9y7y19DakszWLZBhFYJhGiEJEK4221J+ndqipKjrhCrC4jdKzyWPX0bllkpNDEab
         kc3FyP/tZ0/FIr49Xz1za+DupwYbG88hoAhPV4Kgth6RRfXQ0tfKbNDHsOi97lL0cM4v
         2nPg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149735; x=1796754535; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=KOpRpDbaBBOeSbNdzPFFHPaA5Os6pZ1Y0fAXTcCNZjchNnV/QFDhyEAo3i/nD0bFJz
         QjFkEmDw0/HMsnq6cRINOH2LJUG/fBqBdCTiukECmTMl0nLJ6ogP/DlM8k/PUCbPZIlt
         2VV0zcWynllgj+zSxVibJQ3mdYoTMvCzZmGNvlwklDrDEaz3i9FUu2Q/3V81BqORX/lC
         P87dl/MIOp66ctwmTG4RdFB+L56hft97KToYa6W0vtN09uJKtsgU9po1xjqvQ1jswfK9
         7ohOSilAvaRdZ1K4pi0yt9KfpT4IdQ6jO9cgDlqgkQ6I9lDOYUPbippe3Uur8tbf1pmQ
         Sz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149735; x=1796754535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=iPhSjAznjNyJyz/lr/PA47rsvENUOjI1jFQ/H4Ur/SZcFxRg+hkoEaIs0ysEzwv0wY
         dGDtjKzC3goGc3dvBz5UDqYd7/BFCC8dBHvWlBa1PYTJPdh2+YcCX/2zR7Yvwv6xqKw1
         sl0jsT4BR2bPA7ryiX2VC3iyFTVciLoxvJf65bTZlHICco4Fpdddl8gxmMo/JWxrz2uu
         f8t9CqxsE1KW1uz0L8ZagbZ2Idei8//QS1ocYuOWV8thbIVaVSBmw2SKZm0Xuxpmz2un
         YS61mv5PQwJeRii8DBgsuAlYLxBjPlY/a1z577Igkwsej65gSmu9lNfRGGg9EY8eNYlR
         d12Q==
X-Gm-Message-State: APuU4Z+zh/aSxKLw6tZ4B/qY4xNyKmNH+XPQSQoFDyql48qDhomsLouO
	y7FNe/25PBaQQiC9pmVmKCioDydyeSpUFk4TGhOyLCUVe6594Zj/YMGAh6f8664bLXo3lXGzkll
	oS4U0SnxlL3CShit88XDE4lrVP+yEzw4=
X-Gm-Gg: AZFdTZdj1UIEduxkzlnM/XyemDYiEQvv0PIORjiWR7ncNmYDOxqG56kMJ815Jc1CnUb
	ypa7Ei72P0VNxjtp92HCV60NPvt6FQ4+yzmnc/eu5qidRGnvYlWEQ9u9aZQv4u300CAQ/4rDhtb
	DvHREKMQ+Zn5cUiXFA5PVFXFToK9l7iQahJkUQN4Yp8fsg5V8fibcQSRVlReQq/5eUE7ImGFShf
	cI/fmBmSiDGBDOZbcYQxWx4Ka6+w4OUcTKZ8XvGhJlH/maY2uFdVVnOr3TQTX6CxlsVqRPl2o0Z
	uILlPvDBJZH97O5BgtTz6wCXqTIr/EALV7nVUJJHdqXmP6I1q6cqYFe+rwPo2Q14wn0BdO+wuV+
	W1jm0Bg0W4TP9DCXvw6j2+zoThAniqrVoDB/Mpkgviz95V6Ajd25x3BfuMQSkAlLxSJbiKVo=
X-Received: by 2002:a17:906:1c11:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c513ab38967mr2208813666b.49.1796149734380; Tue, 01 Dec 2026
 10:28:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-14-8ffea39934a6@tencent.com> <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
In-Reply-To: <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 2 Dec 2026 02:28:17 +0800
X-Gm-Features: Aa3M54pTpAoHfuW6dSgL8Rb2cuZFIL4fUwOgcuHVyD-gV1RVIVWRU_bFaAmHdFM
Message-ID: <CAMgjq7AX66wi8YPqrkqaPQ30YwBoULT6RUEBVY5B+vRLHafSEA@mail.gmail.com>
Subject: Re: [PATCH v6 14/18] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 3pu78kb87up854h7tzoq8ykrxfr9hbku
X-Rspamd-Queue-Id: 3BBE620008
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796149736-965134
X-HE-Meta: U2FsdGVkX18aObuIMbEPB15KJqo3BHXkVo5Td71vTaparfMd97FvsRUfhb7Etl8zRGM4nTFLIFrn8uvGupRFRmS+7V+uJsubeOGijXmgh1iFkadW7n5bU0B/+L1jDEwZdMHiQoJwQlQUP1M+DXXUq9EyIpVo3XJ8FpkP1ML/0BMWw/1+oeGoTyU+p1imJM43TCRYPldbytk+bHN7U0CXYCKPLdIiRzRjB9fVsnarteVs8WnFL7ELAQa0opT1CqwaBaIzE+X94KCAfNrJEiUgoSDIYCZlfUQeByeVeMFu2AIa0U2/MjOlJHl/myJDUbwE234w0eK07lwhafSopG7WbMLFoLPzdom8CEFhrcFqWReUxzmk8l1vASUINffqiohnMDH6qFHABU3UTEfAV9JhLl+fmbNci6/bh961+EUluFeSjYCiW/RDeevCuh+tCfmj3pGYNdflUBfgil0RZ9BjHS1hD+IHcWfgX6eXQCheF8G7e6jnHjx074NrI4gBvtEAmjVCB+dM0ufQGSy4sv1PLUUAcXIJwNlvN/fmm2rSPr/S6ichTC3EyjKJyhdela6Ngx687NSSKFkG9bpk0KHR2Q13t5c2OBWgYqOQOg6EvXE8WNod7s0WgoCH8KZ+CIxc3hWRWlZcJmshS07ByeVAFKrxj4UHkZKtoCCUoWTDOK/0zqM8wr7DI8InE27P3aciahGeoQgm7jvjm8LD/aQ1g1er086/Kfibcjqy5C5e/9op1THcRM0JJmcXNxvQb7wBuKCOoIgO1hQe3cSRGncAuUQj1/9V9BpIY7xdMtmu3n3YPHomd6jWk3+qblDi7AQSGb/g1koX4BXJe0n4j+d90uPakSqYxdtM8w+di2RfQwVdOU82b70CaIXgGPxvnqKQ5s9EmAU570k/JBmDpQ1uZAK5+WctN9veBCj5ssoYgzWVUWzo399O16d0YzYgzaK+MTKUhnI6ppC1M6P9SK0
 n6HqsBN1
 6oCyz98YevazRGkjY1Byy72RgbvoFitb7VZKjIlZtHWs4fyyxU65STugiPIDBCCyVYibualJ3SrY1dJ2iFICygU4GtCO22ibUxQHbvV+bSh9TzL9lwArfN+5kSQhfDpXz3GpzUK3sJo5NFetOhvf/m1aoWyJLmQKYH2Gj92C3t6hhsT1mMMUEnAt9e25b9GMESGa+JHa79zWrEg3ZW0RLaZtKLFTxWKQmkkSINjjHfI2hM6xKo7lm+h1jurPx7uIYNNY7MmMlGNnXo6jjb3xXkgxOLZD4ZqxPx8W8zBtD7ZvzA4Vkaf6SJ3reB89IX0n6sdGu/NDvehMxuDg8yJ9ZNJjnhTb7wVgC+vFz7hJFx7C56fq7Nla4ok+nyJXPiUZKj+Ry7yvx9YRdEdJUmYZuinoKy57NiO4LNTUgKykNW5AppAmX1xLbIDYzngilz3yawEbBLksz1QPUEYpy+20+G34J//LROHCr7WRwm+8EjJzCcT57dvADOEN12rFQjobZm2FYY+Vhpl/SGjo8osv6Df7qWNeq3ACtCLvk+/RBVKCue/E8v6ASoxGotE3Ic1mTNNv+gaK2z6Ucw9fV2QOGwRfMhDPR05mhysm6e6fCAxGPSdWo6i6oS6hkeeJPHBTwbwsYIUhwM0Y8xvDImMsN6KbUAld+IiW6ue5pjqSLeuJFugw6fBa1PQixknxPUYLbZs/8ogOWiMn1esI+1NbzecfEYgOO7j0A/TezqUui/UXHHHOAWIJJk7zrkaKQzo+7vFf7udu18g7eFrgCj3kjktnLvXPJbD/GiIEsEFF/nURLYtUAsVosLdeGoSvRjw1JON8L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 6:10=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 11/23/26 19:53, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> > ---
> >  mm/madvise.c | 54 ++++++++++++++++++++++++++++++++++++++++------------=
--
> >  1 file changed, 40 insertions(+), 14 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index a36cfe98dd81..7e562e78d52a 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -360,6 +360,42 @@ static inline int madvise_folio_pte_batch(unsigned=
 long addr, unsigned long end,
> >                                    FPB_MERGE_YOUNG_DIRTY);
> >  }
> >
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +     /*
> > +      * VM couldn't reclaim the folio unless we clear PG_young.
> > +      * As a side effect, idle-page tracking loses recent referenced h=
istory.
> > +      */
> > +     folio_test_clear_young(folio);
> > +
> > +     /*
> > +      * For the active/inactive LRU, a folio demoted out of the active
> > +      * list should have PG_workingset so its refault is still account=
ed
> > +      * as a workingset refault, and the referenced bit always needs t=
o
> > +      * be cleared even for inactive folios. For MGLRU, MADV_COLD clea=
rs
> > +      * refs in folio_deactivate(); MADV_PAGEOUT handles refs after is=
olation.
> > +      */
> > +     if (!lru_gen_enabled()) {
> > +             folio_clear_lru_refs(folio);
> > +             if (folio_test_active(folio))
> > +                     folio_set_workingset(folio);
> > +     }
> > +}
>
> These are all not things that madvise.c should have to worry about. Can w=
e have
> some call into folio/reclaim code that will take care of this?

I tried many times on this and found it's increadibly hard to do so
without changing the behavior of CLRU globally, as the whole if
(folio_test_active(folio)) then folio_set_workingset(folio) here is
actually a "workaround" for CLRU, and we have two LRU...

I managed to reduce the code left in madvise here a little bit,
though. I think we can clean this part further, later. It will be part
of the work to better seperate CLRU with MGLRU, or making MGLRU the
default one.

