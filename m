Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A5EC606A31F
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 11:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc9nbJCZ
Received: by kanga.kvack.org (Postfix)
	id 6C4C16B05B2; Fri, 25 Dec 2026 06:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69C486B05B3; Fri, 25 Dec 2026 06:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58B5A6B05B4; Fri, 25 Dec 2026 06:00:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 354916B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 06:00:47 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 886FD140D3D
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:46 +0000 (UTC)
X-FDA: 85582212492.03.C5344E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 78E5D140010
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:44 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bc9nbJCZ;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798196444;
	b=5eXyV3sAlaHH4AGx3teEFIjPrleut+6+CI//981ws7d0BQDRFLAT734KPlP90RGyJt1YS6
	xAYPM1gDViBghJJRr4rMZ097SuL7Bq6uK39gf58DKcKD1o3YU3TJHVWiYdWvgwFmJCpCAb
	hhXb0gt3/yUc0DqOI6jmMdTx6i4lIsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798196444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JQe7N6smEKwkbf3pqUXWe7U3krK8l2QsEbTc0ZZQKDE=;
	b=pAyK+2DvYQ/0ntD4WZo6n+RlezOGly2HQPUZo910svwvZvt1yomI2vmbpJcwKqAUWW9i6K
	URH1IajXiXdq31x1e5cTmJjotzxHhbr0pVGANmo8v8wCD9A5WctJ8xMedgWwcYjL5jZgxN
	yPGNZWAmuptTTBj8KG0GxncPCGrTM9M=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bc9nbJCZ;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67F7644511
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1D31F00936
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196443;
	bh=JQe7N6smEKwkbf3pqUXWe7U3krK8l2QsEbTc0ZZQKDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bc9nbJCZ7yZVvXuUvUw/oX55l3ICEHmc4C6cUUROqJNoiC3JkGnWHNpVX6DQ9iCnS
	 8T1e07tuEhSsTFBJzEHSM1raN9qHStkvrVxroqB/8s4NfsdAQrakkxi3260N+NVO7J
	 2VAcJiYbJ6PxdkhfPou+LFO43exeBg8WRRQfOyLsVRV6QueWls22ZPdJk6Cr4JH/0b
	 9yfb4c8ZlLT0y1D/jUMcdd73l21mSic35wcIeyW2ivGoL5QNX5PXorS6fDR/XxJJFm
	 VldYqfm4M5ILeT86L+aMNBiAWa4zrCOYENe7WAirJdd8bq1ffUoG/ygOZhBngpX/AR
	 cV286Pc2n3AZg==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c95320a9fso472406385a.3
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 03:00:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTrVWk9TkhVGf3qLhrSBbJqAebmErmccIp9if5aLAshm0nGfS9s/17fWn61lCmVFTAgbw1+KV+Dw==@kvack.org
X-Gm-Message-State: AB4q+uHRwpw8YqiK8yLDpCeD7JwxNMdZlRW9KZzmqkk3wdrTgde8ffG1
	7xdyXTCGVV4Wnf706Ng2IV7jiayrcpXlcp+eZC8T8PK24rfkbuJeGXHUVYC4lhq2FclPogm5/a8
	7/dcHpPDHFfr1AqNpPs8kod94FR/5kBQ=
X-Received: by 2002:a05:620a:40c7:b0:94d:7587:2d63 with SMTP id
 af79cd13be357-9562ad920d0mr2089056985a.37.1798196442566; Fri, 25 Dec 2026
 03:00:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224063133.2723749-1-vernon2gm@gmail.com> <sashiko-outbox-287951@kernel.org>
In-Reply-To: <sashiko-outbox-287951@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Fri, 25 Dec 2026 19:00:30 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
X-Gm-Features: Aa3M54oayUbbOlLXsWHV6YXw7aHhNJ8WbUMcJnBkYdB2Kx-A6uSlD49vv5mCtmk
Message-ID: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
To: sashiko-reviews@lists.linux.dev, Vernon Yang <vernon2gm@gmail.com>
Cc: akpm@linux-foundation.org, kasong@tencent.com, hannes@cmpxchg.org, 
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, yuzhao@google.com, 
	heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, 
	Vernon Yang <yanglincheng@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 78E5D140010
X-Rspam-User:
X-Stat-Signature: gn9j8n6yfozg4bndofxhqcazdoojjr8m
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798196444-242142
X-HE-Meta: U2FsdGVkX1/t9nPSh7uVbS6MC810aTng1J9LMFgQ542pxbNzRJ7wsRlnQLHxdhfzWJ6mji7okcBn9dvAbqo6i2vDRDTKxFfbupiNpXOdz//LmTowuq+KbJR3V0sCDCkq4xf4dJeE1vDg++GwdhUwmBdkO9iMbyZ3HU/WontU3Ttny44qG6a6HFLWSYAOSzxIrN8/EpedkkzurZAMAFzWHRG5kagQ0nWjjL0EVpSROt/oGiqNIHLrDQ0zDSn3gN1cEVyCoN6jSxzo9rL0aHfFOZpFAHOMn4ROVLXyOlBI5JqhI6qIt2Ce4v069dwt839//0OIjgDr8FON5QB+SfB+sSSVWKVDYpmvHlArGBJb9ZrNSn1UWpH6OZBm4Yhdv8NH5kqCHew7EdvA5B5Diy3ppFFIXJF4V5eb6HGts9VfwAhOAMrPiJGgL+kDgnPTwuoda2Ib4AHtN2KfC87TbfFUlqxzWjQI+PwvzDCJaM3sqiWu4CGuzSiTNPsM3R9ES2FHpIDg745g1jPG5LyOrFvcbaH52oegnz2Dv2SEApgD6uBVXpYHNT7x4pP+hE7Nb+0iORiQseh4o6Z3vAqqhs6Y13ll6jqD/OiUSmoqs0OlulC+/vNzJgaX2qQBIne9iJMa97lkeOIh8ZN+8aJ58RRGLBM1kM4dfSDmCwE7nYeSvyNI3Vbulwi4ygsdBcHTKSU8Nm7gRa0e+bc79qYPgdTkMLTM7uTsQ9sHEp6x9OF++8Mkjjj+TzEAw3L1miqRcm+XG7UcqekgElY3ThjgieS6i7fjgqKrbWLjQvDd2mno9Kverb8CbWWiDf2HC9J3TF0ftKQAaPz/krsB2lwIvgioWJY/4Ydx96KKdQiCr1VjY+kD281rL8RragM2DmzfmHtO6EUI2Jffpdfu5zbELXaVFEhLDlL/60QXg77uTkhKwCS6enLLcPLxMyTmpqtufx6QpKoygKgTqNlAxKfi2Qg
 q9kHTQGe
 qhEgykORZF5HC8sU9XlWG0tyxkjcf2CFOFBTr2ObZsGX5//oahbw+kzaxnIP8a9wLrzebDtXmeguMaLWvYTrd1MCOP7ZWL/XUp69UhusoOf5wY/L0pgpN+60BZwZ/eP6iEdDQOMwv6zWGIu4WvhyBrDhf0b0nP4Yg6qwbhNzC+tZ22WqKjkG42EMXoBZQJwoYmtX3cmfLacxHxvZ86RxvMs5L6jzwL4Oxw5z2K0LoqOjv8XyMZFQcv4mhDbpChB6FIMUEjdGlAc5Lnwcm6APZofcS6uOC8cZRflYANBCA8OgRjJqopRirHPWuREUVPx6Fp5ifuJAE+nYnT5pY1JByt3C1gTFeqOl8RglfOYoHv4W0t5rvtRufyoNG+IVjf6UTw940GvxDjToywLtzHaSFg4YP1whUh3zuCIJ7yRv5w+tmTOAr7HPWCMdYr7V1nAtRz6tfxPdVloCqQCiQXUJhfjkQ5e/0U/XigeXUsI74vIvbCw97716DBj+7Ie87OZ0CDS09Cu2WxkQa3D8HDWrRiqpdy728Q2hvoyNIqWBvKYLxxgP5aWSG9IAKb2ymObxxhJwhhbzXoNpq7GqIvtHlPwFct/j3ll62Ev4/LrwiGLr9mU9rY4CPT2PxHQPQKrNJuNwa73KaFzB95HtjHFaK+nTnq18MhXSQ72Mt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 2:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/mglru: update_mm_bloom_filter() feeds folio memcg density
>   to mm memcg
> --
>
> commit 0d7c66530014084b85b66c64bddf78fa0f9735a8
> Author: Vernon Yang <yanglincheng@kylinos.cn>
>
> mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
>
> This commit adds update_mm_bloom_filter() so lru_gen_look_around() record=
s
> pvmw->pmd in the Bloom filter of vma->vm_mm's owning memcg instead of the
> triggering folio's memcg.
>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index ca2b39ccb1f35..d8e2930420fce 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
>
> [ ... ]
>
> > @@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_w=
alk *pvmw, unsigned int nr)
> >       lazy_mmu_mode_disable();
> >
> >       /* feedback from rmap walkers to page table walkers */
> > -     if (mm_state && suitable_to_scan(i, young))
> > -             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.ma=
x_seq),
> > -                                 pvmw->pmd);
> > +     if (suitable_to_scan(i, young))
> > +             update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);
>
> [Severity: Medium]
> Can this pollute vma->vm_mm's Bloom filter with PMDs that its page table
> walker cannot promote?
>
> In lru_gen_look_around(), get_pfn_folio() filters adjacent PTEs against
> the folio's memcg, so suitable_to_scan(i, young) only reflects that
> memcg's density.  On a cross-memcg VMA such as a shared file mapping,
> update_mm_bloom_filter() still inserts pvmw->pmd into mm->owner's filter.
>
> When mm->owner's memcg later runs walk_pmd_range(), test_bloom_filter()
> hits on that PMD and enters walk_pte_range().  There, get_pfn_folio()
> filters against mm->owner's memcg and discards every folio that triggered
> suitable_to_scan(), wasting PTE scans and page table lock contention.
>
> Until walk_pte_range() and lru_gen_look_around() support cross-memcg
> aging, skipping the Bloom filter update when mm->owner's memcg differs
> from the folio's memcg would avoid polluting either filter.

This seems like a valid concern to me. I think we could either add a
check to ensure that the folio's memcg matches the VMA's mm memcg:

     if (mm_state && folio_memcg =3D=3D vma_memcg && suitable_to_scan(i, yo=
ung))
            update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq)=
,

or incorporate this patch into the cross-memcg aging series, where
both the page table walker and lru_gen_look_around() will be able to
handle folios belonging to other memcgs.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224063133.27=
23749-1-vernon2gm@gmail.com?part=3D1

Thanks,
Barry

