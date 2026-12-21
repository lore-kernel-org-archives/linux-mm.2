Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C16A606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9nznz97
Received: by kanga.kvack.org (Postfix)
	id 10EB76B05B0; Mon, 21 Dec 2026 01:41:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BF986B05B1; Mon, 21 Dec 2026 01:41:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF0196B05B4; Mon, 21 Dec 2026 01:41:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE9E76B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:41:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9D0AC1413F1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:09 +0000 (UTC)
X-FDA: 85567043058.08.422EF05
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf17.hostedemail.com (Postfix) with ESMTP id A595940002
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:07 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y9nznz97;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797835267;
	b=AarakIlsWB3xLwIlV8aiEN2cMzFQZMYqtUbI3Q1KhyMqs1xO2F11ywx8vliQZlF/FUwBn+
	C0x5XX1rU5KYfgt3RixfVdxiw4MXNz9gHeECPLWplU8rT6q7qON8kMtUeGXsIpvtpSYIHL
	SClqvYc7lU/gxK/O2f6++j5W0uZvhj8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835267;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
	b=UEct7910CJAu7qkUHfymqY+ZXmmgKTVqgfmjamCcMiIp5UyktN87sskB0WLyNGz201ulJu
	dbF1jpUcTz1c52w09cAsfX1mM5Qqni7TtkpkyPSmzEKI3awgbM48HFENR4b1GTYyLaAKt+
	Xj0EZYBBzKef9mq/ezY9pGHntJxQriI=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y9nznz97;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2758827e87.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835266; cv=none;
        d=google.com; s=arc-20260327;
        b=VA6GBXZ1zrbsnZKOYktW2ZB+EZDW+QzT6Ebnj2QJx9w3i64WxDZZNjhilyRZy4OZo+
         3eMcFGqS2TYv0aw1GdZEO9OWHUrv2kK8Ujz2MMp2vzpoz9oN6yb8nC14c4OBN/IeyMqL
         ji2ZPOSRtIPHYPJn+D+WQ4zLTr9/pspc+BhzWX7byHtoH8Jq4qG0vATI8XEVF6ypvZvJ
         +9vFJOGJeKePrFRAuw1pyJ4g31sdjWX/J20wi1NYY9v0uhCUe/hx7BsHPVj54F+jyTC2
         Gleq5F0CM7082LMI3iUTXPTYEKJ5taQ/yPelTZLCFvLJEBGb4fUFnPPoJ9/ceQBXJPg2
         aJHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        fh=quZcxmuGf4DhDO6+JNFrk4Y8aZfTrAe77PETIu3i4eU=;
        b=gfOBZs4ePTVo1rMBSBXe7ev2SMJ/96GaPYJwnogV0BUPu1TIfKpq2JhEKb03t0/IzQ
         gkrNd+AjlPPcR5zOdk2sWJjim4lYm+Y3B7Rz8Lq6hjRJBDI8y3Q3m/4RpVeqCdQ0NP+X
         0HMl1SnDNmAkoxhQCzUabqVwfO7Z5adTghBTsiOvaUVl7qbiGMsIIqbGIFw/sCD7TSDD
         xhcF4fz8CK1qiWiV5ztQh5gz7fxYovCKzCyU0co0GMvg2NDyp7euJptlk7hhmx7Tga4k
         nHH/jVgIJxAOkMwhsKzwZhdExou8Z9qDdL0J/22LHJjKEjMuhI/EKFfD1H7HdhVMjwbT
         IW6w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835266; x=1798440066; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=y9nznz97dXagPXQuPcsEryrs1F+zXgAXTuFRlH1du2AfuSKWeonw9b1dwn5FC5b0KH
         oVbh9NAmafqR1w6CfgCY2VfqBFMXUiHqb7EFFOf0UzYWRaPs+HXfkLvr6u8JWR/E7nch
         hIDKVFGA9oskcxgYmTXz0BI8nhLwRARs4IUQzq9ioAY94grEguO80fKwlBpcw4z8ISkf
         TT2z1L3riHGGyvRf56kMrgq9qTO/mIFSDhEbRSuAC3dwHk4bpJjpogyNFP5iCbjloJt7
         JITbi51PbSIO1tGeaYjrTe4daLzXUxXVzpDW3v1t2ttKemIOtAcM2tPPNZM1KPemeRGG
         p6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835266; x=1798440066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=zVQ1wXWB4kIvL1FVuiAmT93JXDAp5+Jxmc65Pep71kQL9nl/rjI9pE+t3P6hmkSP6f
         XW/M1C7Zmqd8cesXyHGHUptWYWwXTBa/xdkePGaWTIY7Kz+nqRrgCCtHU+/E0yNzc3G/
         gzqw848FQ4WTUDmFzjA1T2yKvXrZ80N9eSaZY3o69NaOlMX2kbwOoG86z+xWD0uObMBY
         Jb6EBMGOWGGPN+G0+xhsUN/CpnyQXrHccuOPK/ccku5175r1I6oucKimtSl0ddoEamqJ
         f0BsoFyYzTebkq1aDI62UI2GyYv3ZjgXF9RbyRR8L/Cg0KttPQ1kHDfeNVty051StD1M
         puYQ==
X-Forwarded-Encrypted: i=1; AL+hErHIzAeKCGNfU5wpHT+vEhsPXV9Z2o++dob7HouCF4zC6mwfHlvQyQUTu23CUAPxugDT33npHMBJeQ==@kvack.org
X-Gm-Message-State: AB4q+uEarrxJFZou/SpFHsm+9YV4WWddV55yymlbbU2E02iBkQmis3T/
	3GNK5URdbG6TCVh2TfQwh3KBZDQoF3oKa4VUepfPQeG/q8FezUkCr0CBlglxLkXWTqJeDgIbQnN
	787nSLvThYoKPXzBKKxT5mZdxhsn4pdw=
X-Gm-Gg: AZFdTZcWIYmfKoDfbvsAcrlfdBLgiJfu074aR7ye1Wpx6Kr56gIJjC2eZH1xGNhn1uW
	lQF+Lmq2YfJvJ6AH+Waqj26rMe++5eYHy5eGLp0f9NWpTUpLQ/I12noX8xVp/svqfMUVME867B3
	BkZopAL2EkL0wZWdP+rZIHHgaNk0JzB1mi8AYyJ9M666e69fugriJIjGkzwyTLBo8///LVCjcxZ
	K5lZDaw6zx6Yve2/Xm117IeWhUlDHyNAktWhwt2VnspzqH51mxBSv/g6iRe+5ktvtNq0GQtnje7
	H6un64UfHfrOEM8/B1iI5welHqPAFh5sR4iV8IYbQgictzFzJDubqKVeeHnHvgwkWLVkgvLafsG
	8wgjtbFayzydO+E44fitWSVKQ5cRq90rvqBgLKDCm3g7URqhU8rCMWUjwaw==
X-Received: by 2002:a05:6512:31d0:b0:5c5:1094:9149 with SMTP id
 2adb3069b0e04-5c5808bafc2mr1120864e87.9.1797835265511; Sun, 20 Dec 2026
 22:41:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272549@kernel.org>
In-Reply-To: <sashiko-outbox-272549@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:51 -0800
X-Gm-Features: Aa3M54pVyEtJkImVa2yk7QnRnS-YGTvPdIo0IPRpnEarcziuLR_tO8rM11JiJ0o
Message-ID: <CACpmpodEwcUKcnHTxhgCd1KTec9MY1-GisuogQUGNtPKL3Q__A@mail.gmail.com>
Subject: Re: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: k9sehi7ujh9iqgt8nyr9njif7gdtan5r
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A595940002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797835267-234192
X-HE-Meta: U2FsdGVkX1+lF/EVljlvPFZYQFr7xETDtNAybV5vIHMOnJnmdetnKc1Rl5229BQ/jXvEo39+If64kBMxt4DkmmU+1GfsXeCKYoNqNmW/FmhJZKvDW0/eekxu8mkMRPgbp7SQTY60QkU5djVjwa2FifSxzYdPflkkDhfPDdmBVZYEa/vwREXTnzPsREhPFjruiMIFUT3Q8uyO+WQcZk1soWybLunhtf2Jh03nfGwL/9zDrm3DbhNgAJBMv1J0jk6HXlH5FLJ1Gey6bIz4KDSWjCk4Vf5xIFEEeQjc0cUye/QGQtHbTsYRoi38W53nab0riM/otWqF1Z7unoGSSHGYxHjMNo66r7IvXU78ZEF/Vss/LrvwSw2HyCYvCNi9/hIeW5Jg6O/pLg4cx1fS2w+Ts/GDChqxTycMAzZdbZy3QMHoZzBRW97vSjbb9uEv0UQW3ZFFatNi8mDPKpJGyFLBhL0e8zH0Owg1SfY2gx7wkvou7QrM/k12XA+hN9qdIfSvETjSsHgPicuatUomgnEYC9s9HlxNPghPW1iRE4yCec+GF1QyPVwK3G8IpMtg0fb4wJOKEcGBpEr0sXGNhktUGC8M93OqnE75MdoaX6GbLld0db9W5c05l95OFofuHEEyDoeT0gxt+ZSyA55GL8E3TFKG1+vmDJa0peuxTDRZafGcKCEmKBGHiLNnthuZqEhMgbjEcpSOrOaV/zI90R7YtGtpQs72BG1TsvBQAUb6oC+WWGU5h6yyYV0i8uTujQ82qRJ8rY09+zlhimNe4myXOOpb00AgTQvU9rFAiY7A0ZWtz9NNW1Qhcg5uHq9oYgJFe3vWwiRXJ4kRH7a3nybTqhnIHXSOaRtmfyjTHrf6te/KqtBYL5c3PtuFba1F+sT6HwFA24c22C57QsO6G+8ebpXHvhDw4E55X5xS+Y/RBAwYXxM/c7KTa0miXj3GKtqgn2xBzHq1/8ZLFh4ZPgJ
 vuj+WNmW
 tJiXIsUmC3iwuA3g4GtFMgluXLrc/TK/evHw/g1/AcGt0O5DGAp6djWUBndlhbNt/rjsdDxr+1+19c9fCkGtM8D7nwz1Zq/vS3Yjnp+1e6MJdCebOYJwmK8yhSoTv63ibaVZvPwom7qMlN52VhjcZzQjVjDk2AJ5NKjKIHBuG550ZWlOV5PELuYc1TSjR4jnwcUIdEOTQ0xUs5w1evtDJl39z95ua5qu+K1Ds4fpIiS8OQmmwxg+iZ7ZLaexx8sZl7M553iYwxZann1KrpeTfAEVdyWz6PTY2QhSaYXYa1VK4Gzbp2tOOGH3kcAyvwEsaNWPnjHRArMzTMXBnxierK6y4t4oRFeanxL1+0yn9b2a6CmRdUZO2ztwFmoujVDdDFIO4IEpA+UcC9kUTy5K45FJMUcEMfeKlalSXab0YOYf5SFzLhI7z2ALe4/fB0Da65sdc5hpMDYhd/gLsG++7BZN1BPm5HNo26ygb7jLXALAnPHRR+aDmL5H4aOwZ+IawpSbkJeIad8K0SQ4fV/elYcsY3aROV4V6mP5CNVtX3CKexsCwKsf6jSU5m8QSX2esI7pxpcC3gDzKlM3q3qw8uPyQWwo4cQbM3kT319JvAPCpixCeRrT3fVGjzbpYEgrvZjBxNy/JOWIlugSXaTKpfj8ewGOPiR1mq+sN7/C+CrEiMnx/Wh7FfM7om72eztTl68Fr1BqZ5loSQWmtzkVLnHFVvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: zswap: partial-batch xa_store() failure skips refcounting
>   and accounting
> - [Medium] mm: zswap: batched obj_cgroup_charge() defeats obj_stock on
>   64KiB pages
> - [Low] mm: zswap: split objcg and pool ref batching into separate
>   patches
> --
>
> commit 98d5a2edab47c9a9c3aa9b95f5814a7284a24132
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit adds obj_cgroup_charge_zswap_many() and moves zswap pool
> referencing, objcg referencing/charging, and zswap page counter updates
> in zswap_store_pages() out of the per-page loop to run once per batch.
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..cfc888ba912fb 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                               u8 nr_pages, u8 nr_incomp_pages)
> >  {
> >       struct mem_cgroup *memcg;
>
> [Severity: Medium]
> Does passing the full batched byte size to obj_cgroup_charge() defeat the
> per-CPU obj_stock fast path on 64KiB base-page kernels?
>
> When PAGE_SHIFT =3D=3D 16, struct obj_stock_pcp's nr_bytes[] is uint16_t =
(max
> 65535), so any 4-page batch averaging at least 16KiB per compressed page
> has size >=3D 65536 and always misses in __consume_obj_stock().
>
> Each miss then calls obj_cgroup_charge_pages() followed by
> refill_obj_stock(), where stock_nr_bytes > U16_MAX overrides
> allow_uncharge =3D=3D false and immediately triggers
> obj_cgroup_uncharge_pages(objcg, 1), causing charge/uncharge thrashing on
> consecutive batches.
>
> Charging whole pages via obj_cgroup_charge_pages() and passing only
> size & (PAGE_SIZE - 1) to obj_cgroup_charge() would preserve the obj_stoc=
k
> fast path across all page sizes.

Thanks Sashiko, for the suggestion, which I have incorporated in v8.

>
> [ ... ]
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8343d0505b47c..66c6a1ae42bda 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -1668,6 +1657,25 @@ static bool zswap_store_pages(struct zswap_store=
_context *zc,
> >               zswap_lru_add(entry);
> >       }
> >
> > +     /*
> > +      * Each batch entry is successfully compressed and stored in the =
tree,
> > +      * and further failures will be cleaned up in zswap_store().
> > +      * Next, we do bulk accounting for the batch: grab refs to the po=
ol and
> > +      * objcg, charge zswap memory, increment zswap_stored_pages and
> > +      * zswap_stored_incompressible_pages. The opposite actions will b=
e
> > +      * performed by zswap_entry_free() when the entry is removed from=
 the
> > +      * tree.
> > +      */
> > +     zswap_pool_get_many(pool, zc->nr_pages);
> > +     if (objcg) {
> > +             obj_cgroup_get_many(objcg, zc->nr_pages);
> > +             obj_cgroup_charge_zswap_many(objcg, total_batch_comp_leng=
th,
> > +                                          zc->nr_pages, nr_incomp);
> > +     }
> > +     atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> > +     if (unlikely(nr_incomp))
> > +             atomic_long_add(nr_incomp, &zswap_stored_incompressible_p=
ages);
> > +
> >       return true;
> >
> >  store_pages_failed:
>
> [Severity: High]
> Can a mid-batch xa_store() failure underflow pool and objcg refcounts and
> zswap accounting?
>
> When xa_store() returns -ENOMEM at batch index i > 0, zswap_store_pages()
> sets store_fail_idx =3D i and jumps to store_pages_failed, skipping this
> post-loop block while leaving entries [0, i) published in the xarray and
> LRU without pool refs, objcg refs, memcg charges, or counter increments.
>
> zswap_store() then drops its own pool and objcg references and calls
> zswap_invalidate() -> zswap_entry_free() on those i entries.  That can
> drop pool->ref or objcg->refcnt to zero early (leading to premature
> teardown and use-after-free) and permanently underflows the refcounts,
> memcg zswap stats, and zswap_stored_pages counters.
>
> Later commit "mm: zswap: Batched entry initialization and xarray stores" =
in
> this series unwinds those entries locally, but this commit breaks
> bisectability on its own.  Unwinding entries [0, store_fail_idx) in
> store_pages_failed or accounting for them before returning false would ke=
ep
> this patch self-contained.

Good catch. Resolved.

>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], should objcg charging/referencing
> (obj_cgroup_get_many() and obj_cgroup_charge_zswap_many()) and pool
> reference batching (zswap_pool_get_many()) be split into separate patches
> with separate incremental benchmark numbers?  Bundling them together with
> the atomic counter batching prevents independent review and separate
> performance attribution for each change.

My understanding is that all of these were to be in a single patch:
batching objcg
charging/referencing, and pool references.

>
> [1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D4

