Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 160B5606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ks0CUO97
Received: by kanga.kvack.org (Postfix)
	id 3E2636B05B8; Thu,  3 Dec 2026 15:12:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B9D56B05B9; Thu,  3 Dec 2026 15:12:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D0336B05BA; Thu,  3 Dec 2026 15:12:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C28286B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:12:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8BBC5A013C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:12:19 +0000 (UTC)
X-FDA: 85503768798.12.4956D89
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8D80E180012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:12:17 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ks0CUO97;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=jthoughton@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796328737;
	b=wQYOqwNyrg/Zto5CxsqqoziByRsAlGKSQBHEclTU+t33E9EVrwFy0CUxdZ0zZCB6s5B+Yh
	rBcc9emc6UTq8ZIvLE+ruzchUIgr3zF0ROQXrnlrHP3YdU+CMUcWMBadesPsXwwivAuHk3
	vvYUvRBmgJe2o3qVWAyAG1A8Do1oO94=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
	b=xV/DqHIkFxo8BOpnC1mY6Xhbb7qQoOFtWWFggW6kbPBufJuxt9EnKB0Npvtcd2IhHgM7If
	EIIz9krEgV1f5C7x6vfN6PkOePG/RZ8EGP1h3dkMA67+awf5L0PLljylahc2gH4yNF08qY
	+3AFkpKyzIpuUbJsk29aI/op/DyFgTw=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ks0CUO97;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=jthoughton@google.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4322d310e7so54025566b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328736; cv=none;
        d=google.com; s=arc-20260327;
        b=PFb9hldWEivpSdKSAD9mOuU/0eZ+Kqj3TK1Z4IFaTiBXzJfQI9he/4RvMhq3TihzTq
         yHptsa/4O2Z0XRjOyR/vG2zfUxwaghcOy/RsqGtciDz8QGc2oIFPlv+sk1IGBgAVr/25
         IrZu0bp5FXoK28xJYuIzoTxh6OEyxgcRfdlnYTy4HaVaWmaCh9ZsUGt0i8dGBnRmHIxM
         Vm6SbyMbEMMb/+iTbWma0EHaEwkMYMETX9fAEv1sPAqd5dV6Mq+jGGMaf4KAkNrwhlv7
         JHP/Y1gOBzN6+sJuTSj1fU2+FOxEFkFwqaU2DdPrX+Gm16PqyoOD6WDVFxlpp9e+4gqp
         sobg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        fh=PauE8flPOvwToqrLTWKygz8PBaoIWi0LAwvJYShPKbM=;
        b=rayDQVaJaJll+JYk3QkGZTRCt6X/VSbzpPeIO9pOUFXFcsdCFGLVNMz1xIyHSsod1P
         lmlSUo8aNqgNwvnh61D08KGGlCzrdmcgJQ8IC79XzMuPpa3fCYyIiI1AWBAB5MtDp0va
         bRez0nfiBmJzDFlt6g8ZnITymz+PlGEoBCbXz7RGsIeWQ/1JBH51TWf4GIdneSSiD8aW
         gbo3zttC2FEaOt0zs1++wRhbvhROMDzt8/YvtHsU+VCA4F5Bm1xnR8L0cE3m0xhh0C+Y
         UzW/+x/4Cmmk92tBhgCEiADaugysHQZcApk0wHGO1u67phLSN/7/bMhhzztWaH+NpP0f
         Y3GQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796328736; x=1796933536; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        b=Ks0CUO97id6YOUYAjrv2lihKVHjJVxSJETEoyEAZFkskmiJmTY5GdaDvS9Qvf/p6LW
         W/EWygaGIbd6isjfkti4VFofuWImfFauT2FNUNPHW0VNNKDdfixyxrUB/Vc8OeqOIF+D
         3ORkGo8q7HZiiBbm/MqZHi9DsDkrOrU6bLbn/jyyJ37+Aks9ZkorzLl6ef4Uj0BzdrRW
         PQPNkkPdXUBw7xyGLbNkDyEju4DZZPFa6PGyl72jCBRw8IiJkL3WbZVZOobt6XfVpeUD
         C/1PClpPbIlKVQq5G+M7h5GIHEnno44E3IcMZtzR9uqQYlzRY0y8n59RtwU+vrtXxmST
         mSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328736; x=1796933536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agI+6gKmt6iF2b3HKG0Loc3eQ3s930MH5sTnfADahZs=;
        b=I6POQudkegDD1xdJdzgIA4jp/WOIkMtQ0Eiy4suGIRMpI9xCYUZb5eNBr7lo1QuCwO
         eeZGAEpefchlIRBk0CA4IfO/snafqc1OFhOrhC1VRiIwOEuIBrc90x2tMEY7CQLyxZY4
         IVGn3JoPTport7NI8qGqQgHHcNjjZxQI8/VharFrAyhhn5rmT5tvpmDOH8r9BAS38hRc
         dIs5sv4u8ThNR44HrOT9CPugYEpWF7x4K1ItvQzJwwvvIu01p9euLC/Zw1I60XpY8o9h
         zGZVKhQAK9p1DgZTD1Wks03n9p0a3MMHzJE991R1+70REJyGMnhayOwIRKb2gNv0JdhZ
         XWBA==
X-Forwarded-Encrypted: i=1; AL+hErGhHMAlWpWKZVZsdYSRcZkDzktJERz74tdnAZeETttO4a532wikzbYFpzAxeZzAT3WK11aVsWX9Fw==@kvack.org
X-Gm-Message-State: APuU4Z/ppu509pw/d7qD59cWqe13GiRd64J1D5PDQ/AoHun/K6MjRPr9
	pgA2iem2NSsJxe3u7ZGhrdlSWp55d+fZa1tztWIv2zjyxCiUa8e2G/mHTL9AhNptjn+4u3Lfgmo
	xIC+jWFFy/C1MLrI45uzRkAtuaZ/NWowBsxlIiUa4
X-Gm-Gg: AZFdTZckCERSGHogEMAqADNRp+RlmDimz/ypHkYcZZG30rMt2l+rOr14EGzz892MUYy
	MQLjsXZSSnNFiwp/nHudjLnmqf94xllvBPxVCuXUfpzhfUDStG+IIxyo+ZLdCdmi+2TC4pEKSE0
	nD+ViSIsVnJgEzsPvIj6WRgfQT6yPIqRD1Lpe7LqPHo8xJsyh4JdzRk4b15+149GcCmr1OgLSXr
	M7+JaZQ4JKAFkbUj7eqLCXBitRlBTY5SGOF08Vinmo1TXC3z8f4Y3lSI++te2+DeJkgtOqtTwk2
	YkFlHl4hCHKBsY3cVgn0qfcjkkduQDdwkqFCJrJIGqfJXgXBwOdv3Xjfe6H70W+tpqx9gI9NhfM
	t4nTTaJnR2FBPlsGDI8/eQXZBDLezYVgX9ouun2QNFO3zZ4Q/sAXFnlZwPdqtnaUnBIEPPdcRiG
	8p6RQn4kcJwEwoVP9zW4hSGgsbwrUbiQLnIb38tTxEhTPbfKqTM62yhm18iIBWeWkpJK3EgYmvB
	1ihz9vapBYw
X-Received: by 2002:a17:907:72c3:b0:c52:4ab5:f6b6 with SMTP id
 a640c23a62f3a-c524ab6091cmr265562766b.44.1796328735644; Thu, 03 Dec 2026
 12:12:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com> <sashiko-outbox-245274@kernel.org>
In-Reply-To: <sashiko-outbox-245274@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 15:11:38 -0500
X-Gm-Features: Aa3M54qiYALM3bzWKMxC_Z_HKeeSX8kz7UGr2zACi23XuuUuLrdCzKNKqfvS594
Message-ID: <CADrL8HWFdHGz-Ug_fnOaLoLkGip5fK96WL_B1BBU9ajPH85O3Q@mail.gmail.com>
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
To: sashiko-reviews@lists.linux.dev
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, David Hildenbrand <david@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Nanyong Sun <sunnanyong@huawei.com>, 
	Yu Zhao <yuzhao@google.com>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: gkixcarjr7gy7hrdira8i44wy4e6nj56
X-Rspam-User:
X-Rspamd-Queue-Id: 8D80E180012
X-HE-Tag: 1796328737-43193
X-HE-Meta: U2FsdGVkX1+bIHwwrE7A7ZcOvQU4xxxjONL5tZUW4mmksGEDEybzd2JhQburBk6qGeM7Imlpg0i9fpiXQCCdRycw5wjq1NeaT7cE+27i9QOJiPLGVtEx1yrnKsN+EZB65YcnvUd8JfIzCS6H9K+SL9hGvgyCV0MP3a2DCOx7mGqtMFSPzn8ITJkKu9PFtfcDq9wzad9ZCOfh9TKy95M02s1k95dXsDjBpvSDlX/Fj7mGWCrqSOyJ2AbblSsN8iUMOdeG1tW/gzHZ3UAO/WxgOerLhfy07rATrp3MKlJO4tlrrMoMBfp8u3b+w+v/a+v8quJxPNYJvv6wPcNGt6Z5joMqX6fEg3FsHBvol0/R58uY0YHsxmN941JKBGXr2LEaZJ8luVMobgc1tX8h0FZ0Jk8Cm+uw7krKuGNB8FlaOX+oT5/uIWeeqNllPMqtY/0teGpO/9FkUUfdx015Fph54WOpe3k1o7EFefrbHRWZk8QV4YcRKCE+x4atFbWuYJCz1C/zWG1qiWwD7vtm7OGGQ6/xZPKfNKLu5cjHscvtRAvT00m0OagAGJym2/be11JrYVSkT8Dr8MJxRwGbOe2m712EVTyJKV9vbXiMnNCTyJNF9M23FHsq0Qdh7Qc7eHYCYvcsmvEilNGIX+vc7yNpxxeLUjsdJmJKR4l5Wgu6yNZNx6X6N8hPdHZ9de77YYb7tpnHTObol5LOqjTgm0X0aSR7ED7wek96XFLRbYG456K4dj1nTagKx7aL5cdvvatOsn0OzqN4v5zbuVc65XPNNEbgQl5DV0AMDF4jgQM0BLDW9QiDM/lPJ2ee1lB0Vd5FOh2r81mGTUggSL0zrVDVgtSRLUbO4hwfdJopnbzNAg8AbIvMqaCjP8Vq4DVta4h8tNzykUuYST2lMeuio7CywSLEWhhJKB/5GhVlUOnQ6JDLCozBuHVRx2pj0bCuSjHsZeLDdfkkDqDQf+UAQH7
 OjrfYdiR
 kfzTlNGFcaapeeeYcoF+guYz/3UreK9OJyKNP4pKXjE/l0t4iCgheSCBQm/GTmyPS4h5d0wZHDIHLRQyjid7zue5pSsAZ+ODVa7tM0vVG98WqzQD+LnvzOT1fmH/8Gw8PDMCNtWma5JgRzBiMB3RdQm3WmzjZha7j4mZ3kXR99UxAw7QVW/5Mwwg0bwbVazJALA5ANg+D29juFexSwovQKqGnybyLLG6J+8UBfgHJUh9brPP85V0f57dmpKaVNE9LpTuWSOemy15S9VGRtRGcIufg67EOYOO66k0Yv3JgQGJh7bCd5foEEwEhcq0fPnaMPtiBMfW176SGEkxiYERhjwufdHr7V04Z+/5tB8+wSMcWfA1/8SrbowfPjO1p9yGJEBdFd9QTL9ClkkuNr/XGMbm/ALahJrQmERjz93vgaztrizizCU9vbfXaQdAJK+OBOc3YKFTjxOz7orxmncMawE1bBzZ6ISowIEL2RsP5IxL/oZbb6fqi6WKpl/Fi5kjpbPh3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:20=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: hugetlb_vmemmap_optimize_folios() locks rwsem when no
>   folio is optimized
> --
>
> commit 871677a9222b058989a147e4c2acde5f983b9645
> Author: James Houghton <jthoughton@google.com>
>
> hugetlb: Optimize bootmem folios that were not pre-HVOed
>
> This commit calls hugetlb_vmemmap_optimize_folios() in
> prep_and_add_bootmem_folios() so bootmem folios that were not pre-HVOed b=
y
> section-based vmemmap optimization get optimized, and adds an early retur=
n
> when no folio in the list needs optimization.
>
> > diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> > index 8ec80f4501234..df145776aa6b8 100644
> > --- a/mm/hugetlb_vmemmap.c
> > +++ b/mm/hugetlb_vmemmap.c
> > @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struc=
t hstate *h, struct folio *fo
> >  void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_hea=
d *folio_list)
> >  {
> >       struct folio *folio;
> > +     unsigned long nr_to_optimize =3D 0;
> >       LIST_HEAD(vmemmap_pages);
> >       unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
> >
> > @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate=
 *h, struct list_head *folio_l
> >
> >       down_write(&vmemmap_remap_rwsem);
> >       list_for_each_entry(folio, folio_list, lru) {
> > -             int ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags)=
;
> > +             int ret;
> > +
> > +             if (!vmemmap_should_optimize_folio(h, folio))
> > +                     continue;
> > +
> > +             nr_to_optimize++;
> > +
> > +             ret =3D hugetlb_vmemmap_pteify_folio(h, folio, flags);
> >
> >               /*
> >                * Splitting the PMD requires allocating a page, thus let=
's fail
> > @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate=
 *h, struct list_head *folio_l
> >                       break;
> >       }
> >
> > +     if (!nr_to_optimize) {
> > +             up_write(&vmemmap_remap_rwsem);
> > +             return;
> > +     }
>
> [Severity: Medium]
> Does hugetlb_vmemmap_optimize_folios() still take vmemmap_remap_rwsem for
> write when no folio needs to be optimized?
>
> The commit message notes that this early return avoids taking
> vmemmap_remap_rwsem for write when all bootmem folios are already
> pre-HVOed or when HVO is disabled.  Because down_write() happens before
> the loop, the per-node padata threads in hugetlb_bootmem_struct_page_init=
()
> still serialize on vmemmap_remap_rwsem while walking folio_list.  Checkin=
g
> vmemmap_optimize_enabled and hugetlb_vmemmap_optimizable(h) upfront (or
> taking vmemmap_remap_rwsem lazily on the first optimizable folio) would
> avoid the lock acquisition.

Yeah, this is a mistake in the changelog. I'll return early from
hugetlb_vmemmap_optimize_folios() if !vmemmap_optimize_enabled or
!hugetlb_vmemmap_optimizable(h); that will make the changelog
accurate.

> Also, hugetlb_vmemmap_pteify_folio() checks vmemmap_should_optimize_folio=
()
> again after the loop has already checked it.

Dealing with this involves a decent amount of churn, so I'll leave it.

Thanks

