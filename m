Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4AC7606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JES78nqG
Received: by kanga.kvack.org (Postfix)
	id CCF3E6B05B5; Mon, 21 Dec 2026 01:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA6D06B05B6; Mon, 21 Dec 2026 01:41:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBBFA6B05B7; Mon, 21 Dec 2026 01:41:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 90EEE6B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:41:22 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 056D2121392
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:22 +0000 (UTC)
X-FDA: 85567043604.29.80F9556
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0CDA240003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JES78nqG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797835280;
	b=SKVsTOE7PXDxut1jiXw7RMLquf4eIQJayEaKpMeo67EDXMwkQbWPPlqM0g4ILMhkUeKHux
	t8Hoer4pZ8XwnltquyzDXP/Jo3AxMjnLV4SLAntKN0Fyl7MpN7H3GD9sMN5bLcSflGUrUH
	a7AnOJvIjYryuJ+dmAJEA89M/oT/LZA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
	b=rRfoX44BPxoQECmpm7oC5bpz0YiOzoLZD7wRLl0v1wxm8ysF4tFWGV7FHSX8YJPucL0cgW
	RVNERrkWIWfatiCPtQqM+V28mm//l3ABzF/nEg5QiaUGsJjAWdrY7bR3eYQRwE7c6F9yHk
	Ms2Rbf5tpxaVpJPos6iAsvUyyREMfKk=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JES78nqG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c568849c81so2484956e87.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835278; cv=none;
        d=google.com; s=arc-20260327;
        b=XW6Oj4iwUDZNCuSgLgCKOQUMudTVJQKHlUKHmI0piW6KgRfK7FkzEMg7KijOu4a18h
         AxOgU9EeqYrDNdWdSRVKLGuzaE5O6VDMoTWwlDen5BMnS7irfY/+boG1s9Ki1K4+T80k
         HOnZypzKXXw0itnedXmknZDBENWfN2s2aOQ1BmlXct8nxqIGGbUAI/KstcKrV7M/n6le
         phJqY0MrSQMgtXF8yeW4pQShZKpR8oZyAl+JnHadJSYDZ2GqFneNlgrHOfPAXZ3xXjii
         N7MqQFMjlKtR+2mUh2fDp8Cv022I40mRodv9bTHz0rVuj9d0Aq1v3AkkaZzM/IA9USBI
         FVYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        fh=gdCs56P2wSS+A8fb3pN0zWyqEJHLcH02ztVsPXeUDis=;
        b=ZxqGR/2naYwjYlkgVBxKizo+fxrp0Hq5K/+JNeJOhH0g4Kr7JlUXk39NBjboN6Y8Uh
         Pmbu62C8A6IGk1MwK7SjGd8eZg1/N2gpNLEHVk4+qhc1599Mbi3sRrfCTPCR2hRC/nKB
         wfvL9jNc8QiOPgVqZ6sPpZiRl8VRQqoXDP6n9VOU/R2XWTgvnJDOdDs38+lW1rz4WWqX
         AfN8IkIdJUg4qCIYKgsLXPBmXOrXeG2v3TbHon3WC5PEY6V1BgGsSiSQSKU6sEZsOjme
         4eMPiDfbXcJL5K05b2UnntZCexbODbrpTYPWMMmV10s6ElLRpy0xg6cYnoxaDkD2/CaB
         xrbw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835278; x=1798440078; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=JES78nqGw/dXn+A+Oehpt2ORmXpnUWdCeFstW7pNYaNoHppMbwboKmw7NdAOGj0xNr
         TPlML2iLv0KrGm4RkP2ZqghMv+pU27VA3Q2MGVh933MN54LsPSZSp+J2b2IPEePLnqDq
         59IpLTW8mOuLOTV9JOQdOi6O/1oIBC5NKVpwfiQxAvQFXMGqLmMw6fnbI0j3v7cd4rfD
         rYV6NLd4F0HE1wSDYrIv71Y8IbFdbGIAuPyMQxwjPhaC4IzQuP4RdtzSRFj9RNVin7qK
         uM4EXc1/GRRgFqNEkhLfDL08bYbRNvr7hiSlAeDqkbcNxqFDCBbm+X22pJi1SPRQrVqW
         ZkfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835278; x=1798440078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=XwERcr7k55WHGw7/gNG2AA9yQHhZ0yEOv0tNbea+ksSJvPe88DglLn3zU1s6SV39F4
         fF6weExuaaE4ifdfCkJYlc/srmgp9R3LVFs3p0jh7XKw7j6+IkvjpBo1SGbln+S5yoqu
         kEQrA8MJ186sHfSkkwPr+kOPcJDWVfbQQ1p8d3B7L74s+qAkf28/W8PM76xAjGtwX5Ey
         sIlBygHaHcQ14OqDN+Utm18bk/VkgiZyRbQNawF5U7jLXmounu0QNzGoMvYutwOJ0pzg
         bYQaQ4r0/u8HMlc2JuiYVxbHaL64zsmYOwbZjoAJt9ls86MkAyY/VxBgfEksItqJfszv
         54MA==
X-Forwarded-Encrypted: i=1; AL+hErGEc4gbSxZhGbafaQCLouClj7sWqfzn96ofJq2nZLzedEo2JYHiRWgBaiMijUNjdWoXk4PpAIOtdQ==@kvack.org
X-Gm-Message-State: AB4q+uEhbKS/gEHoaOTRPCBHCE2cTM5lQvVf2MmPTMwo7dnLPfpWW61w
	3Ht8ANWsAfmllZ1ohyGnfG0rbYNEJRBX9hAoKHEKts1fEv51CCPnHENzXfhRtD88szc43J+IBaj
	FfsEqsRfWUD9tw03hOVHtSSR0h4c+fUIQlQ==
X-Gm-Gg: AZFdTZdyKuW0C/yOCWvoad3tISDCBhnAxfGtgkwoH4J0oyLgT6Ds8gFoclsK1tDU+ZU
	znwuLY725iQGp0encDWDEERd8HSUQvMPDBTFUcqkfE7xPCYEPVqyhbzbl8eC23p82RDbfYIhxhY
	WlDaV4eaUW59RxuZodb0Ero5IRVfs+gYasNF6YsyN3Sv061E3spcTEuGtzKJvbbrqON0iaXOJNU
	o/IV1gdGS7mgM5LNF7O9wS+KPv+O4grI6AABYFDwZiZcW/SG4NNA+KxrxcJpJPHe/hZw43y96UQ
	xTDzysw69D8f+eo2bLNOooyDdlsP2Mha9BWKiFEr87sC5Sp+M1Su1XXM8W0qmEyZ8mJ2uv/lDPj
	8+e69qq5K0yd4CHTX78Rog8dTI7acjoKVmpRh7HIkAMYLzbMSR75gzwKVLQ==
X-Received: by 2002:a05:6512:3c8c:b0:5c0:c5e:3d7 with SMTP id
 2adb3069b0e04-5c580a62711mr1504943e87.52.1797835278347; Sun, 20 Dec 2026
 22:41:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272555@kernel.org>
In-Reply-To: <sashiko-outbox-272555@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:41:05 -0800
X-Gm-Features: Aa3M54pSc-E4D52CjlCs5WUQFZqOrYRgVehHAcz8lf1rlsOOkFx8ws7zTER6nSg
Message-ID: <CACpmpoe63+pA4cO+55SJ4YP3qtNanuK6Y4XKssieZRAchJbAoQ@mail.gmail.com>
Subject: Re: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 4dnr6xabrc7td6bmbw3rrrcaegh1xjrh
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0CDA240003
X-HE-Tag: 1797835279-844087
X-HE-Meta: U2FsdGVkX1+uPxfd/h1a9grBU9cCU9BjO9JarWT1lw8Tbt0qQavKx/xnY0dBNNTYaNMNbLzRX/y5/uoWyndfoeC46h6ejjhiqyYbMMeuZReu6wnmFvPccC04PIKbi8G8OZUo03yyAjxAFfnZRZggb+uKc9CKECf3YmrVP2IOylaNs9SmFNcFrnktK0Qh3EtfMhoqLu06/7rADN4tnrh2PqFlLMqgwUNt4glPA+Nqp8sM5DdZ49V5deMGD/CKk2Tq/dio1LDiGM692iAqCC9tfc70xFg3EAMme55Dz+v5vnt26v71uifZBfLrejDP4bdSY335pgcY2gUutVNX8JVtuyUd/GMjR3mmai1hpi1B6SXQVjl3gXQdzIFNmDPKjR6YhGHwaXIxHldLx7p/E+AizwaEzW4j9mT5jYACEqw/dRGbozlc7nc6W1pAZoeF5RA6xqa/kJOLk6vNHex1i1gx8Rxq5uNn+TgKZdiJWSsN3tf6D36NFIP4vhP7sQOWF0O50ArTRTg3VcptMtlccEf7hqBa0819bUH7ATcGaOsJTICERtBSA4lq+G0fjFYupPVJGWACIRdn2btZ4PHy6AVvLNc79rFgvn6SuMFvfZJWMyJUDa+nhLJcdVpZ+zvySmTtT5bjOQJHUDLnbpCsTyWkTnvClcxkE13PDtFBl5MF8ANzo66gwA5v9lgrweU8gHmexdkF9dB81RVooTfrmlXfKU6mdTlYrMvFIHlxQsMwWZJodyDnVBjHb6UJQ4dazJRCEzp+5LvC1PznfE6nlUnzUW22cOt3oBKNmyoYqbOo5ypOo3q03NasREFP0Nota5B2ZO21DLNh8Qr+kRDeG9fWawIKHfg6J3/zfUF2F5YMHPl0v1wYQRUMK/ixBqRxIck1RAfoUY0f8ZcqoABaWBsYC0rzNDp6qTXxdFuOyt90AnIQUghIIYv/KhjtGyTj/XIkyy+yellu3WFPRYmKs2M
 KdOW+CGy
 zX6hD9JGlCwymOWy4ykelh2noBbuFGqm/ifsVhGpf5pGMIn2HewrFr+63w17WGGtpYJizaLkQQA6Jsru6obuK/JLIywczT+x90q55D/DYRRyAGZFHd+U6Xx3/Wb1Ail2vlcYliwmdCoff8EpYj5z4fqVLv1O34zmnjjNNU5TiV/srZ3M2YEQMEqj5zPqW+Ew0VngE19jrXc2J2J3HO2n90RaPEsJy+RxE6gzFqVp8Ij15v4IfV/WzsbV0AEXKwjwgLoavHr1V46cBTo8p1kLaKFV5DQ4fysvZIdqOolgpCGvLmrUtPJkEYt/pmISjqWezGXsuggFUlATe6Glg+QLEKnl1TpQ2Kr8KCudBSHN2xeMnOa9nn9Zl/wjSSveLbcH5K+xEG+Itw1RAekX+VWSrJsbjXUxugeali/1m3ZX49Dljv5YPiEonPv3CaQpXxKHTQ/NJ+B5duWlNSrBnncwHB1jVSUpRtjMWwui0yWfZCmM3+pa6P1zw13qyr01NJkxYcZNH9YuCv7Fx8vEb7D1+eA8mDnf6DFN83Ts3pfN5Rupgtu40UTJxcUniopt704ER8XptGOz8/aV/a/CbsNifp1boTVpwsLByDb7S4kWLpHqMegKF7fWLbo9/Qh3alEDZzXunpz/SdIzjokyS0p2WNlRMFxA9p8ZhiQt4e1UONLdAB8sf6BfBfz9ZjsvTBcKLTn4q/orfe33DIYGBhTY9OShfLxkRjcbOUkFL5A+plon03Yk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm: zswap: unconditional 4x per-CPU buffer alloc in
>   zswap_cpu_comp_prepare()
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> - [Low] mm: zswap: commit message contradicts struct zswap_comp_ctx and
>   prior commits
> --
>
> commit 00e8ad75811c7554f6a00feab8113f3824291c73
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> two-phase batched zswap_compress() that compresses pages into per-CPU
> scatterlists and destination buffers before storing them into zsmalloc vi=
a
> zswap_update_entries().
>
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
>
> [ ... ]
>
> > When the first phase finishes, the compressed buffers and compressed
> > lengths for the batch are available in the acomp_ctx->comp.sg_table->sg=
l
> > scatterlists.
> >
> > In the second phase of zswap_compress(), a new zswap_update_entries()
> > iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
> > acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
> > compressed buffers to the compressed pool.
>
> [Severity: Low]
> Do these commit message descriptions match the code and earlier patches i=
n
> the series?
>
> struct zswap_comp_ctx has no sg_table field; it embeds
> sgl[ZSWAP_MAX_BATCH_SIZE] and buffers[ZSWAP_MAX_BATCH_SIZE] directly, and
> zswap_update_entries() indexes comp_ctx->sgl and comp_ctx->buffers.
>
> Also, no earlier patch in this series allocated multiple per-CPU buffers;
> this commit replaces u8 *buffer with u8 *buffers[ZSWAP_MAX_BATCH_SIZE], a=
nd
> commit "crypto: acomp - Add API to get a compression algorithm's batch-si=
ze"
> states that zswap uses the minimum of zswap limits and the compressor's m=
ax
> batch_size to allocate batching resources.

Thanks for the catch! I have updated the commit log to be accurate.

>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b456ff12cecf4..c0073a3569c0f 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     acomp_ctx->comp.compr_batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                                            crypto_acomp_batch_size(ac=
omp_ctx->acomp));
> > +
> >       ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->ac=
omp);
> >       if (ret)
> >               goto req_fail;
> >
> > +     /*
> > +      * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> > +             acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GF=
P_KERNEL, nid);
> > +             if (!acomp_ctx->comp.buffers[i]) {
> > +                     ret =3D -ENOMEM;
> > +                     goto fail;
> > +             }
> > +     }
>
> [Severity: Medium]
> Should zswap_cpu_comp_prepare() allocate destination buffers according to
> compr_batch_size rather than unconditionally allocating ZSWAP_MAX_BATCH_S=
IZE
> buffers for every compressor?
>
> No in-tree crypto compressor currently sets alg->batch_size > 1, so
> crypto_acomp_batch_size() returns 1 for all in-tree configurations.
> Allocating four PAGE_SIZE buffers per online CPU per pool quadruples
> permanent per-CPU buffer memory (+12 KiB/CPU on 4K pages, +192 KiB/CPU on
> 64K pages, kept for the lifetime of the pool) and expands
> struct crypto_acomp_ctx per possible CPU.

The idea behind processing ZSWAP_MAX_BATCH_SIZE pages in large folios
as a batch is to save latency, as the data shows.

>
> For order-0 folios, the two-phase loop and per-call
> sg_mark_end()/sg_unmark_end() also add overhead without batching benefit,
> regressing 4K zswap_store() latency across all percentiles in the benchma=
rk
> above (29.203 to 29.345 us average).

Although there is a slight impact on zswap_store() latency of order-0
folio with batch compression, the overall zswap_store() latency for
both, PMD and order-0 folios improves wrt mm-unstable. The minor
order-0 folio latency impact of zswap_compress() can be more than
recovered when this batch compression framework is used for reclaiming
a batch of folios from shrink_folio_list().

>
> [ ... ]
>
> > @@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int c=
pu, struct hlist_node *node)
>
> [ ... ]
>
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     bool dlen_err, last_sg;
> > +     unsigned int slen;
> > +     int err, dlen;
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], there is an unresolved Nacked-by fr=
om
> a zswap maintainer on this batched zswap_compress() architecture.
>
> This version keeps the same two-phase batched compression path and
> unconditional per-CPU buffer allocation even though no in-tree compressor
> sets alg->batch_size > 1, while the ZSTD sys time and throughput deltas
> remain within the reported CoV alongside a 4K folio latency regression.  =
Has
> this objection been resolved before proceeding?

I don't believe the ZSTD Sys time and Throughput improvements are
noise/variance. Please note that these improvements are seen
consistently across 10 runs of usemem30 reading the Silesia
compression dataset under 100% memory over-commit, hence represent a
lower-bound on improvements that can be expected with real-world
workloads.

>
> [ ... ]
>
> > @@ -1728,11 +1915,19 @@ static bool zswap_store_pages(struct zswap_stor=
e_context *zc,
> >
> >       zswap_init_entries(zc, pool, objcg);
> >
> > -     for (i =3D 0; i < zc->nr_pages; ++i) {
> > -             if (!zswap_compress(zc->folio, zc->folio_start + i,
> > -                                 zc->entries[i], pool))
> > -                     goto store_pages_failed;
> > -     }
> > +     /*
> > +      * Locking the comp_ctx mutex once per store batch results in bet=
ter
> > +      * performance as compared to locking per compress batch.
> > +      */
> > +     zc->comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> > +     mutex_lock(&zc->comp_ctx->areq.mutex);
> > +
> > +     ret =3D zswap_compress(zc);
> > +
> > +     mutex_unlock(&zc->comp_ctx->areq.mutex);
>
> [Severity: Medium]
> Does holding comp_ctx->areq.mutex across the entire store batch regress
> contention and reclaim tail latency for large folios?

I have not seen any regression with usemem30 reading the Silesia
compression dataset, only an improvement.

>
> Previously, each page re-sampled raw_cpu_ptr(pool->acomp_ctx) and held th=
e
> mutex for a single compression and zs_store().  Now, for sequential
> compressors (compr_batch_size =3D=3D 1), one mutex hold spans up to four
> crypto_acomp_compress() calls plus four zs_store() calls in
> zswap_update_entries().

Please also note that zswap_compress() latency improves due to the
compact crypto API for batching, which minimizes per-page SG list
setup. This makes the mutex lock optimization viable, as demonstrated
by the usemem30 Silesia experiments run at scale under stringent
memory over-commit constraints.

>
> As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
> decompression requests"), stores serialize on this mutex, so high-priorit=
y
> reclaiming tasks (direct reclaim or MADV_PAGEOUT) can stall up to 4x long=
er
> behind a running or preempted store, and a task that sleeps and migrates
> stays pinned to the remote CPU's comp_ctx for the rest of the batch.
>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D10

