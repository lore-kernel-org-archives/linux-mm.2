Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 326C9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSiLnEc
Received: by kanga.kvack.org (Postfix)
	id 5D3606B05B4; Tue,  8 Dec 2026 01:02:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AB426B05B7; Tue,  8 Dec 2026 01:02:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C19D6B05B8; Tue,  8 Dec 2026 01:02:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9F596B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:02:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 51F2AA898D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:38 +0000 (UTC)
X-FDA: 85519771596.29.7118B47
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5B42314000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:02:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yHSiLnEc;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796709756;
	b=iGrT1M7h+5+hYydgn/knmygk4u1zZ3AYAvF14L5h1Aj9ssfvf4ssbwtzapmSx7YouY1NWX
	CoSpsyVwm6nlxoYdcWX/MoP7K3lDXXunrGzrfkRER5GjT5y3vmoIw1KvDv/0oBqab7Ap/W
	jZCNcMxHA+ml93DoXhAnyp1yTaXkFNA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
	b=ExM7WaMaosYQaSorD3sM9fSxZIkEzx68PBtUz34/LAPHED5c4m/g10/fNEMsSUuqVIX+cY
	NhQdEcojSfEfKLmJpN0eaxRY1Qp8+m2OjaGeTomnoODPPiwpCHIeYjydXUv18simzxijNX
	U3Y54TBTOwbHSCj4LOXDGWv6NEjgJ/E=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yHSiLnEc;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so35645341fa.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709755; cv=none;
        d=google.com; s=arc-20260327;
        b=hCpkaz/SG1El9dBV6MwAmM8OxW4tyYgB3BdSHX8thkYtS/p/rZzQTpMMeiuBY0R9Lx
         Vt8r5j/W6CgZb85CkgNWC/oCKFp3PglOSsPlGRbVSCvnaLZhLppOOwvBdtSw6q0uNaUa
         Fa8SGuWfiFa4y9eBIQA5ILVnJF6mYy441rvwxwVc9PXZ879OudW9sGO4a5KaQx8KR4kv
         ENzSAr08/mCDAF4b4Ctx0qgTUP4Mt/YBj9aI68aw/sYqMfQJyAI6ZgwNt3RIygk8vFio
         75UVnm6KBirmg1FEmtwwvQKCV43MhFLeZuFDDkVwk1mkH6RzQjkMhdUwitqU2EyKIX1j
         L4WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        fh=q0tTrCBOPxS1KXJAUy+z8CkPWpDA0wk26pUgtyLvi2s=;
        b=N/ae6Lh8TzidRrlezR5PzQWARlJE2zFjFZvFTp29QQnR42gTEvcYphf3w7B2CYa4oQ
         oMb6uDXXPRGfUopqLCEjIbBvf0PrCVqkTJlBsNJqw0KCZS1zQS6MxhnSLPEkyn5DOiRF
         AQBX8f2VlVA/UdsdxGpfkCSm+5tlnibohiiMBHh1y9F1pk6an9fNLoTWdvBa/+kIFoaV
         q4mVtzOcgpmpklkr6jhI3iv9IU8PFT/Q97De/zfccFZz/upZn9xkH3fi22Fmz8rln0jV
         iY0qpTzFRZbx2M9ZUA67Ei+imiZUgTbnw6QA+UaO162/sAEc4dKpObY4d1N7vmfbFHz5
         HElw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709755; x=1797314555; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=yHSiLnEceSNdzZzfqJu/GRITNnZmxsyD5K2a+3qDWeH/gRMsGo51p/8T+gbuI+bxMi
         dVQwAlhd/Cv2weEMcKHREoxFN/EzIRgtSNLvOlt5LaP8Z7NpJ0vE+byvltBOLHnCxqIY
         /PT4qtUBn4nnQOvqSHdpPdVsR6H2hLG9Gz++hrhkycnPBg2IbtTiuzn30uIISb0EfBjd
         wPvhI4HPOQfx1taKpdQO9ewSx8z7XY+n9b1xGJCUXccVxEecz71Hxdt8ojqjA9XInpPr
         urGRuP5Ey/d6iLSuyTGP26CVfYgBqMBrSppV68oBmThbF2vn/XP5O8MylMcZi6kzogdv
         fZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709755; x=1797314555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=TvGGbFMncOxh7kzV2U291flYtQ73zk4LK7nF61UtmQq/5b2ID14/TLJ1UCAJkfqUCV
         uuL6rlJG223TyM1UMl8StCV45GLT21pFIj7dj1fQFU/M5ehaJYiIExJfkh4dFqk8mKUt
         jvAf1/IUqd+q4/wD67zUCDaGQK/QlRgtwOIFr+NnPDOvue7cqXSQlHoohwSJtHZi7Cex
         63ix8uGyK51PmzmJzuz0SHM49jcU8suSNtQmmmaR8Mr4EcQ+YP8xmxkuN0N48ZNeAeLm
         ryPIyobpw3SQdmxUk4lQpq7qOQxh5nTz1pwRKcNxq+P3b7ZOYliJ56iHsr0l6qedyEAx
         zV7Q==
X-Forwarded-Encrypted: i=1; AL+hErGxMmaP/rHVXa0V0Cihs3j2dA0AaEA8pI5zsRBdr0eKb26/bYCy5rL4GOUguKoFR0wAbSb+X/uR+A==@kvack.org
X-Gm-Message-State: AB4q+uHqeGIz4/AiM7QKNwoAMNuuUaO6VJ7bSVWzFK8dbYTItABhzGlb
	ZHV+1gzbra9GGHpI7r+4KxLkBMfzGTyn5vbOkXQras8TXObh00kuODVzBtGkKuEVILiLS11chBU
	L7o0F31/fb+BDsV6uiJxFWyr8AGtJRb8=
X-Gm-Gg: AZFdTZeWW2x0Gx3bDfq/KPmgrfvMk7mYS0Sv+xbHEj5s5WIddJ9Z7pF+nNqDQGDGI+q
	5fyEMZQG7PmkaMResS52FC1bMGqIm+gAej/Hf2YPPreYkY/bULrU4EvvLmOUvhshQkzj15FPBXW
	sRJxjg4B9ZtQoKNdqxvPGUPzC78d4xB7+ZRi3H4zdtvhp5VDCJ5bTFJCHKeYSoDMAAFD4kfb/dr
	3Vm1ruJBrwDMS9ToDOUej85rOys0zP97oQlYNlbIhoeN9W4m7ItCMmyzryaVnUav6YRiXaMbw2e
	XUaRJ7ycejPH3kxp9DFZga/77V9aaOfSZePTwdiUmdBN8QFF7YqLE0yrz9eaUsW+m2A4FZHFKXm
	3UhCbq8o+z/cBFRpMp+0eGf9urKYZWLgyOBBcj2YYDxuXD4JnW+GQHtynZQ==
X-Received: by 2002:a05:6512:2241:b0:5c1:57dd:513e with SMTP id
 2adb3069b0e04-5c3861b513emr3478719e87.42.1796709754637; Mon, 07 Dec 2026
 22:02:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244917@kernel.org>
In-Reply-To: <sashiko-outbox-244917@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:22 -0800
X-Gm-Features: Aa3M54o92ao5N-_bgYZCcd6ZDZytCI0Ya75S8Q-mzhamiBeLNcDAyZX-0OVocxA
Message-ID: <CACpmpoeaVadKG4KvoUHdjGp8PpkFmhZDSwm_inGgXRuAORyrAA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5B42314000B
X-Rspam-User:
X-Stat-Signature: dehagzb3w3gy7bz9n7x7s3n75i7fybj7
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796709756-485534
X-HE-Meta: U2FsdGVkX187QavLBUUSN5y3aDmRIg5keoyGFIlZ4xHZZCEK6ylfO0+YJ1cBwvbTBqbtJClVXQ8lpVd9DoWG+UbTOge0Rav1YGk3FF04FB1D/TLnaHPCLp6f0betm3jaNz01Srtk9a5PSwI7SO7p172toxEO0neqNy4JxMknZx0RiP4Pgr7Gey7KLoM6bGS8uwKYK5KYxeDKru0sVSR8pqrxq1w0TOKe8aM2EOnGqcnojALE0VR0wbeom4UtWL3i6YHBHbKstnywEegSLUaYo0F5LEYS4mXFXSfKKp2mREsS+kEFUvfV95CM1b/nb4wV0SbjBlo1I3RqZ83gdHx+OrTQ65M9Si+sP6izKRvPKt2UgeMWDBrVxWBDn5WlhHDmkLChXpnHM5h6stnVGkS4nASQwzyPP/Apee7u68+K9e458nFhhn28uI0fSAQKO87/BQFzuJPdr590hXB+gspV/27qqSkTFX2g12JfHjFTLp5jfat9GF9mO3BFXVw06rJNMnlrfIXHxy3XbjoSJlmZCFs/WhRZLUZK6mTIcUGHf5xBwQr5kSGKbosYuoSB8OTSeazeU4D2X4tnT1LEfEN+SCVF08zKS+lIUQkn4T3yuXf2s30vusZVsNGaiHYWlFjH863rB/KZdZGuDU1flNnc7WGaxdVStw01KzKRp1HLyWJvwKFFLcsZGdT2XLuiIKA+7PFmOiP6zGzt7gXz1K+aDo06cRtvArx88z7y+mGTgoaUjsjHn9M3cSwbRcOSMdWSnbc4JzMicvu1YwHwhqgJJZGD1LFumPDJz6vQQXPrfAmXQB3MpeYCqLEHI1aVHmnMXI8YQboK4A5nnqmKXrSblQ/NFzphUytouj09hIb6chpAp6llxrbnxT9ZQB9BzQ8GwMfSpdO641aZZajTSZ2DfEONZx9zZhubHOqnbyDFqNQXy/ST35b9jsszQoPirMKRhIu6sMb2DwF/nQek9LB
 Ffwpx8qN
 fZsluknWqo6sdJc6aPh7IUD6H9Mv0tcxUJH6dFK4D8FwgbkEX3VjE40g8XaFtghb89D5oqFOIIIXxXks+DHtiJsQvYcwPfdofUrKd40HNuMM7HqErQ4L541ynaH3EnjQ5sTFqd6jj5oNFHOIlbhIVn/CIzMDgQqC9eSLJqGmwoB2f9+5bU7zjYEniI5kxvIojnNf5k0Tv/6n71DceNawxqA5p4g/4ZoxNPyMaFH/kKvjytpppFyRhrZVexTcssabyfAF4y4uYPnNarVJMTjtDaAsK9P+bYQnxQjHB5IKiqoA5tqamN+fOFYOC8k64opUkwSZrv87zLW+Sqg9eUF5Y3C2N9mpp27cyyRFkS2zADE9yseRv9IrroOQ6NVBqfdfaOzg1oBFaPgDQaMPT7MAD7cEs7OfWrSEIl5cWa8s1OmVto84twaUXLm4r8CcB1LQmx87NhrdiOd90KiDuOAGmul1XnWpNTA4LAXm5i12qRr3eickV3R37paFqn7DmmomNDU1hiTN8t4Kc2U9grjL3T7UvnjNZBG/UIepX9u+d6+FDue501zD006RZsRswBEGHT1l6bTZBJ+7eL+x6Y09i4C8TqwbFFNQ7MR5NykcQmoqhaULv03qArSe+lLrMU52030cAC8ZVeujN7Drmc+QyEpdzr6qYh6CzdrNZFnh8H2gfz6J5wMagFU6R0SXPEPOXppy2usGXkD/Th0LdHG1sOEVDyL/6fxalPhgPsiOBa1H9BeI3zBPovhR1cwWH2j16m+lR/66SxoP3D2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm: zswap: invalid and unreset dst scatterlist lengths in
>   zswap_compress()
> - [High] mm: zswap: unterminated dst scatterlist slice passed in
>   zswap_compress()
> - [Medium] mm: zswap: unhandled request-level error from
>   crypto_acomp_compress()
> - [Medium] mm: zswap: signed int dlen promoted to unsigned long in
>   zswap_compress()
> --
>
> commit a77c5e5885be01b07e755de49f91856a93af9170
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches.
>
> This commit replaces single-page compression in zswap_store_pages() with =
a
> batched zswap_compress() using per-CPU destination scatterlists and adds
> zswap_update_entries() to store the compressed batch in zsmalloc.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8a80b6e8e2359..f391edb380160 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -947,6 +969,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)
> >               }
> >       }
> >
> > +     acomp_ctx->comp.sg_table =3D kmalloc(sizeof(*acomp_ctx->comp.sg_t=
able),
> > +                                        GFP_KERNEL);
> > +     if (!acomp_ctx->comp.sg_table) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE=
,
> > +                        GFP_KERNEL)) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for_each_sg(acomp_ctx->comp.sg_table->sgl, sg, ZSWAP_MAX_BATCH_SI=
ZE, i)
> > +             sg_set_buf(sg, acomp_ctx->comp.buffers[i], PAGE_SIZE);
> [ ... ]
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     unsigned int slen;
> > +     int err;
> >
> >       /*
> > -      * it maybe looks a little bit silly that we send an asynchronous=
 request,
> > -      * then wait for its completion synchronously. This makes the pro=
cess look
> > -      * synchronous in fact.
> > -      * Theoretically, acomp supports users send multiple acomp reques=
ts in one
> > -      * acomp instance, then get those requests done simultaneously. b=
ut in this
> > -      * case, zswap actually does store and load page by page, there i=
s no
> > -      * existing method to send the second page before the first page =
is done
> > -      * in one thread doing zswap.
> > -      * but in different threads running on different cpu, we have dif=
ferent
> > -      * acomp instance, and compression and decompression use separate
> > -      * requests, so multiple threads can do (de)compression in parall=
el.
> > +      * @nr_batch_pages is constrained by the per-CPU comp_ctx's compr=
essor
> > +      * batch size and the @zc->nr_pages in this store batch. @slen in=
dicates
> > +      * the total source length bytes for @nr_batch_pages.
> >        */
> > -     comp_ret =3D crypto_wait_req(crypto_acomp_compress(comp_ctx->areq=
.req),
> > -                                &comp_ctx->areq.wait);
> > -     dlen =3D comp_ctx->areq.req->dlen;
> > -     if (!comp_ret) {
> > -             if (dlen =3D=3D PAGE_SIZE)
> > -                     comp_ret =3D -ENOSPC;
> > -             else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
> > -                     comp_ret =3D -EINVAL;
> > -     }
> > +     nr_batch_pages =3D min(zc->comp_ctx->compr_batch_size, zc->nr_pag=
es);
> >
> >       /*
> > -      * If a page cannot be compressed into a size smaller than PAGE_S=
IZE,
> > -      * save the content as is without a compression, to keep the LRU =
order
> > -      * of writebacks.  If writeback is disabled, reject the page sinc=
e it
> > -      * only adds metadata overhead.  swap_writeout() will put the pag=
e back
> > -      * to the active LRU list in the case.
> > +      * Compress the @nr_pages in @folio starting at index @folio_star=
t
> > +      * in batches of @nr_batch_pages.
> >        */
> > -     if (comp_ret) {
> > -             if (!wb_enabled)
> > -                     goto unlock;
> > -             comp_ret =3D 0;
> > -             dlen =3D PAGE_SIZE;
> > -             dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > -             mapped =3D true;
> > +     for (batch_start =3D 0; batch_start < zc->nr_pages;
> > +          batch_start +=3D nr_batch_pages) {
> > +             /*
> > +              * Clamp the last iteration's batch size if the compresso=
r's
> > +              * batch_size does not evenly divide @zc->nr_pages.
> > +              */
> > +             nr_batch_pages =3D min(nr_batch_pages, zc->nr_pages - bat=
ch_start);
> > +             slen =3D nr_batch_pages * PAGE_SIZE;
> > +
> > +             /*
> > +              * Send @nr_batch_pages to crypto_acomp for compression:
> > +              *
> > +              * These pages are in @zc->folio's range of indices in th=
e
> > +              * interval:
> > +              *     [@zc->folio_start + @batch_start,
> > +              *      @zc->folio_start + @batch_start + @nr_batch_pages=
).
> > +              *
> > +              * The source folio pages in the batch are directly submi=
tted to
> > +              * crypto_acomp via acomp_request_set_src_folio().
> > +              */
> > +             acomp_request_set_src_folio(zc->comp_ctx->areq.req, zc->f=
olio,
> > +                             (zc->folio_start + batch_start) * PAGE_SI=
ZE,
> > +                             slen);
> > +
> > +             dst_sg =3D zc->comp_ctx->sg_table->sgl + batch_start;
> > +             dst_sg->length =3D slen;
>
> [Severity: High]
> When nr_batch_pages > 1, doesn't setting dst_sg->length =3D slen assign
> nr_batch_pages * PAGE_SIZE to dst_sg[0].length while leaving
> dst_sg[1 .. nr_batch_pages - 1].length unreset?
>
> Each entry in acomp_ctx->comp.sg_table->sgl is backed by a single
> PAGE_SIZE slab buffer in acomp_ctx->comp.buffers[i], and its sg->length
> is overwritten in place by each compression call.  On a multi-page batch,
> dst_sg[0].length advertises up to ZSWAP_MAX_BATCH_SIZE * PAGE_SIZE bytes
> for a PAGE_SIZE buffer, while dst_sg[1 .. nr_batch_pages - 1].length
> retain stale compressed lengths or negative error codes from previous
> calls on that CPU.  In addition, if compression fails while
> zc->wb_enabled is true without updating every dst_sg[i].length, any entry
> holding a stale positive length (< PAGE_SIZE) bypasses the PAGE_SIZE
> fallback and causes zswap_update_entries() to store stale compressed data
> from an earlier folio.
>
> Should each entry in dst_sg[0 .. nr_batch_pages - 1] have its sg->length
> reset to PAGE_SIZE before calling acomp_request_set_dst_sg()?

Addressed this in v6.

>
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sg_table scatterlists are s=
tatically
> > +              * mapped to the per-CPU dst @buffers at pool creation ti=
me.
> > +              * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and ds=
t
> > +              * buffers allocated for all compressors.
> > +              */
> > +             acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, =
slen);
>
> [Severity: High]
> Does passing dst_sg from the 4-entry sg_table without terminating
> dst_sg[nr_batch_pages - 1] with SG_END break hardware acomp drivers when
> batch_start + nr_batch_pages < ZSWAP_MAX_BATCH_SIZE?
>
> Because sg_alloc_table() only sets SG_END on sgl[ZSWAP_MAX_BATCH_SIZE - 1=
],
> sg_nents(req->dst) is ZSWAP_MAX_BATCH_SIZE - batch_start (4, 3, or 2)
> instead of nr_batch_pages whenever the batch does not reach the end of
> sgl.  In iaa_comp_acompress(), sg_nents(req->dst) > 1 forces a fallback t=
o
> software deflate_generic_compress() for all order-0 folios and the first
> three pages of every 4-page batch:
>
> drivers/crypto/intel/iaa/iaa_crypto_main.c:iaa_comp_acompress() {
>         /* Fall back to software if src or dst has multiple sg entries */
>         if (sg_nents(req->src) > 1 || sg_nents(req->dst) > 1)
>                 return deflate_generic_compress(req);
> }
>
> In QAT (__qat_bl_sgl_to_bufl()) and HiSilicon ZIP
> (hisi_acc_sg_buf_map_to_hw_sgl()), the driver walks and DMA-maps all
> sg_nents(req->dst) entries up to SG_END using each entry's sg->length.
> If an earlier call failed at batch_start >=3D 1 and left sgl[batch_start]=
.length
> set to a negative error code such as (unsigned int)-ENOSPC (~4 GiB), the
> next call starting at batch_start =3D=3D 0 only resets sgl[0].length and
> leaves the trailing entries chained to req->dst, causing those drivers to
> attempt a ~4 GiB DMA mapping on a PAGE_SIZE buffer.

Addressed this in v6.

>
> > +
> > +             err =3D crypto_wait_req(crypto_acomp_compress(zc->comp_ct=
x->areq.req),
> > +                                   &zc->comp_ctx->areq.wait);
> > +
> > +             /*
> > +              * If a page cannot be compressed into a size smaller tha=
n
> > +              * PAGE_SIZE, save the content as is without a compressio=
n, to
> > +              * keep the LRU order of writebacks.  If writeback is dis=
abled,
> > +              * reject the page since it only adds metadata overhead.
> > +              * swap_writeout() will put the page back to the active L=
RU list
> > +              * in the case.
> > +              */
> > +             if (err && !zc->wb_enabled)
> > +                     goto compress_error;
> > +
> > +             /*
> > +              * For each output SG list in @acomp_ctx->req->sg_table->=
sgl,
> > +              * the @sg->length should be set to either the page's com=
pressed
> > +              * length (success), or it's negative value compression e=
rror.
> > +              */
> > +             for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) =
{
> > +                     int dlen =3D (int)sg->length;
> > +
> > +                     if ((dlen <=3D 0) || (dlen >=3D PAGE_SIZE)) {
> > +                             if (!zc->wb_enabled) {
> > +                                     if (dlen =3D=3D PAGE_SIZE)
> > +                                             sg->length =3D -ENOSPC;
> > +                                     else if (WARN_ON_ONCE(!dlen || dl=
en > PAGE_SIZE))
> > +                                             sg->length =3D -EINVAL;
> > +                                     goto compress_error;
> > +                             }
> > +
> > +                             sg->length =3D PAGE_SIZE;
> > +                     }
> > +             }
>
> [Severity: Medium]
> In WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE), doesn't comparing signed int
> dlen against unsigned long PAGE_SIZE promote negative error values to
> unsigned long?
>
> When dlen < 0 (such as -ENOSPC from a failed page in the batch) and
> !zc->wb_enabled, dlen > PAGE_SIZE evaluates to true after integer
> promotion, firing a spurious WARN_ON_ONCE() and overwriting sg->length
> with -EINVAL so that compress_error counts the failure as
> zswap_reject_compress_fail instead of zswap_reject_compress_poor.  Placin=
g
> the WARN_ON_ONCE() inside if (!zc->wb_enabled) also skips the warning
> when zc->wb_enabled is true and a compressor returns dlen =3D=3D 0 or
> dlen > PAGE_SIZE.

Both issues have been resolved in v6.

>
> > +     }
> >
> > -     gfp =3D GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABL=
E;
> > -     alloc_ret =3D zs_store(pool->zs_pool, &entry->handle, dst, dlen, =
gfp,
> > -                          folio_nid(folio));
> > -     if (alloc_ret)
> > -             goto unlock;
> > +     return zswap_update_entries(zc);
> >
> > -     entry->length =3D dlen;
> > +compress_error:
> > +     for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) {
> > +             if ((int)sg->length < 0) {
> > +                     if ((int)sg->length =3D=3D -ENOSPC)
> > +                             zswap_reject_compress_poor++;
> > +                     else
> > +                             zswap_reject_compress_fail++;
> > +             }
> > +     }
> >
> > -unlock:
> > -     if (mapped)
> > -             kunmap_local(dst);
> > -     if (comp_ret =3D=3D -ENOSPC || alloc_ret =3D=3D -ENOSPC)
> > -             zswap_reject_compress_poor++;
> > -     else if (comp_ret)
> > -             zswap_reject_compress_fail++;
> > -     else if (alloc_ret)
> > -             zswap_reject_alloc_fail++;
> > -
> > -     mutex_unlock(&comp_ctx->areq.mutex);
> > -     return comp_ret =3D=3D 0 && alloc_ret =3D=3D 0;
> > +     return false;
> >  }
>
> [Severity: Medium]
> What happens when crypto_acomp_compress() returns a request-level error
> without writing negative error codes into dst_sg[i].length?
>
> crypto_acomp_compress() can return early request-level errors (such as
> -EINVAL, -EAGAIN, or -ENOSYS when req->slen > req->unit_size without
> CRYPTO_ALG_REQ_SEG) or fail inside a segmented driver's tfm->compress(req=
)
> without setting negative error values in each dst_sg[i].length.  When
> !zc->wb_enabled, jumping to compress_error only checks if
> (int)sg->length < 0, so the rejection counters are not incremented if
> sg->length is still positive.  When zc->wb_enabled is true, err is ignore=
d
> and the post-compression loop inspects each sg->length, treating any entr=
y
> whose sg->length happens to be in (0, PAGE_SIZE) as a valid compressed
> page instead of falling back to uncompressed PAGE_SIZE storage for the
> failed request.

This issue has been addressed in v6. Thanks again for the helpful code
review comments!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D9

