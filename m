Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78B7C606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITO4NYVq
Received: by kanga.kvack.org (Postfix)
	id 62C916B05BB; Sun, 27 Dec 2026 06:20:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 612C06B05BC; Sun, 27 Dec 2026 06:20:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 519F76B05BD; Sun, 27 Dec 2026 06:20:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F3DE26B05BB
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:20:26 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 621F512041A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:26 +0000 (UTC)
X-FDA: 85589519652.02.5D61DC1
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5D9C6180005
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:24 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ITO4NYVq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798370424;
	b=N4nb0mxclDC/16W+fi2h0dRBflQ/NcK0uMSWTgoxnbD+seQlIBHRh0/4I1il4JnuIZrir5
	JGoXCwbRGuotuPARuVI9bFiv71pDLloazH/sY+unObzs5FIWcSJf5d04zVnWpOjN+bpUCF
	FHwo6F4rH3GFtAiGwURGXTu79547TCw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
	b=LbdXQm1mIHBtVpwsxNuL0rfZKN+VrsQQZa1AMGdzGeG7NaueckajZPtbXwsbmLg+lW035K
	CYJ3/0XsW0d33TAusRfWqOUYWVA4pPkb9lEIOkcze9UsLVS1IE/HaVYbDuqYuYcLO0C3NS
	h0uYPxqbCMH4TE+XN9TLlhCKGpv9ldA=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ITO4NYVq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so1691846e87.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370423; cv=none;
        d=google.com; s=arc-20260327;
        b=IPV5ZhSLVzzH7TfUC2LEEhVy473pZ+1JqbYyvlym9VPxL5C8T4GKFhSpWEVLw2/Jjg
         VvjlldBrOviQSAfvDtBMKuIE2wPVRfcRsg1N97ZFtyYC6SlDnJPwLDno7nVrHvGGPwuz
         SV9bpWanbfpwttet8lxFPki8bfNG//ToYUnBcI1cw+DBS4EM+FuSNz13UhNWkQcJBT72
         L7p5PAgdKC2o86Rr8pRp9rVGOSUA6Ifb8OfblMoDQVUTCwGOL5MIsaLQirlcFaMmZlxY
         IzsMyLWdlBeYG/4EJ5HFXAnLdpMyZFxPKDRIhK0U63lDTzBoo+UwIUVtKTLsUHgc3iKQ
         Dyxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        fh=pP0wrMy1v8hm3aBEivmSpIh8r+G69ZhHBHCiHkUpxSI=;
        b=iEnQsnq5Ey+Btm3wNLu8RUM7LFKTSt+OEeOzwcAe8SFWc5GhjUqqB/JgdtC6bioW3X
         P6udaskRcC12USBNd7omky1paTV+bsJELvfdXqIX0rD08iOhR/Ckreq9lLuEMtM4xBra
         OKHkuMYZyNJw6bnRoGLqgDCPQtAI+yBGndxFWfh+LoOKfbvUMyyIc15r8zC2W8WHnLOy
         yQOO3GJraLgYXzWoqBKmytQRC7p2U1q/9o7Gk0AtLxap3MunlT9IeePDNeKNZiPmJOPT
         ic/ZzV+7XXeDfc/7ipHQzkJuO67X0RgIDCCOY+szFbZlge8ojLHQZe17Vn/8zkCbb6u3
         0jTg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370423; x=1798975223; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=ITO4NYVqwyGUB/u5f+RE14SJ2BsJFVlWsD6+AjuzahOaygk1ZBWI8XkBEYhn5+Hz0v
         oeHwinzd2Fycz6cuh+0QvcItsWFZN2fQ2mw2NrcgOx1JQpsg+DTmIOEa8fbv0/ihn8mx
         aV9u9pHzwxXbFHAnLOiJdmcl1jkXtkgOriuv+UWbNKtjkZCZwQQ0zG4U/EPBbWd809s/
         9K6sO6j2+tV2NFZPQsi37nwXJkWgQ0YXIlMpowNCPxjEnlemxN2KIlhplxnwwPijm63f
         WGi57Oizl8Z5g8iz66qNqupZWbcfqBwCuvsZ9kTPCDLKAEwxWx5NVwgktxB57qAnm7UZ
         pehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370423; x=1798975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=pofaKjmLDWY+wgCAJD1RaJ2G+54Op83/7xPmlJ49uZF+qy6Al0ZCf9YxEHtAjEqp9Q
         UDgVbk+7uKmko/m2CUEH5u27ihuUjqwIUmkabvaUbSoY/Yi+7JHyZhpDBTznmPqpZn4A
         cYdis9DxWyIxKYXS5Xz9Ak3w6uHn5VwuUegDH7W7lzE9qwE6Kfe2MnIo3g4ePo+y+Gfn
         SijNHU3udsD1f3HZi6jYgqh5lQCylRhj1e/hb1gZSm8AAFIqhcnwNsV6lYMUVGHmz0qy
         6ryN1/mrfok4oOfQwTtrnraN1FrIniT07+1dOTXgpIHSfKV0bMV8VGFYM/whsq5rjMJX
         yyYQ==
X-Forwarded-Encrypted: i=1; AL+hErEyXKtiJT8x2fftO76JTZdOqwnNLdhK2FNsL7LI94g4ImvyLEclki1CHj+VsjcbBLGEDwNA7WAZMg==@kvack.org
X-Gm-Message-State: AB4q+uHW6IZ5QXryGIDC93KHHiJ9Xxro697NnRQgBe+fCO9QG0mSWo41
	Bh+0EPhLxEAhr866V+wVAkGcgQC8eg5hFsjHL1S/VbSPR6dPstEIyCHcMw5+lgdSEeolzcib7AT
	HtB6NaAhTOudkCTn98Qjblw21UB91nx8=
X-Gm-Gg: AZFdTZeSYFjGigJFpZGcKh1zC0UhPk4uoe5UC30lVwyeT+KF70iUgYOYhfDV8rsIHeN
	05P/gRB22x4MI2jf9ps7Uxw79Sg33MHfvEePxhs9lmDTUrfGX2aY66LaKUPcWAmQWF1IkZy3hwl
	TyifSz9txQQf+gHdVEUNNmmDL1tDcVvo4MYbdiEVJc19zD9an3Upvo6yUM5H4z2HX5AV66H5m0j
	HkM+Pmgwhz7hoF07AT1lrwmb+DJJbc9L8GPrIsxwaCzqXuLFFkReK+PgR+DiMX5EDCj4v41p+Ux
	d6G0KYem3u4ZRYrp1JqOI4n75lVzEXlp9J0BsyvDRoBy8fMsUiOcpGd5GzsibyJQjLhfLS+M+9i
	fJXwbyQqJEsf2PrJojtacjKaQhkLzi9pDjPL0LS4YmU8Yx5mzXSr8pJqOJK6F3HwC6l9W7nQWEU
	vkSYM=
X-Received: by 2002:a05:6512:3d0a:b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c5a3d09ef7mr3413686e87.32.1798370422590; Sun, 27 Dec 2026
 03:20:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283882@kernel.org>
In-Reply-To: <sashiko-outbox-283882@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:10 -0800
X-Gm-Features: Aa3M54pnsLteyxdmkJANo7fvCiP2zJ6O8SiYrOoK7TEFXe6QDteAr0NEUEJJyPk
Message-ID: <CACpmpoe+sM5a_UjFtkBFp0oi99is7BY8SsXGZ=BuCbSn562qag@mail.gmail.com>
Subject: Re: [PATCH v8 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5D9C6180005
X-Stat-Signature: awnx6t4fqqz6c8ty5ezq7ktxp9kn4xye
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798370424-35067
X-HE-Meta: U2FsdGVkX19/eADPESZyqDaEQDwxcriw3orbrJGJtyujXL+OtTpnHaQVbA9Mv8bejQfwoJoaKeH/mVaRHxh/Gu18qvpcEZPI6OYWtHjh8oSRtfwXUFphw1BTCBC3uE3uYy/x4XBl2zsyKgCumlkClRdd+a2FNd0tH4Njpuh7R17sxiHE3BC8VBdpAYXHE3/z1s0FhmkJBbwcQ8Ek/3VRuu0qeSK0J733osUKjHGpMfqfwE4WTIG4ME6D4A08SUm67Ae7iAMChcbxRQXunzBQFyhV1DbA8fR01uUmtZq/C6e2bUcjfiTEEqVbe8MS0+tEfMGucbY0s8wtNqGjbfR5doOCeWdM5inZea/9/Nx5YvKYq0D/raDSqzWwrz+FkFf++BxUX+GPDOx+JWvshGqtl5RxvzO/QtUbpY9fxlR/8V3244HHkNFAUvsbiRCgUrcnaUsMv4re70GomwGmuQs0ehTJQTGuX6S7yT1axTYviJxif2HQ7xhCEz1nfkhsqI2y7tspshp/khl0Zj+tPDSgmSGY0CGRJQBoDOSN55ZB4kpcFXaK8ICruc4kNdzqCaAuR6cg1jn3pAI617IHiJNX1k79RVTB2a3/TKPwxv6N6YoL2JOVXNEfVXb1Fw4bwOxHQnmk2QhVSfa6jG6U4BkYsHIhdfN2EqFhzTpteK6EGIj/IGP/bGQD8E9Ce+/U59efAFu/XMRq1ebriwnUFSY/CYpV4T7iSGRiC151bweiZg9A6f1cJWzTWBDbJkxr5d+0+fRV6dvMt5dS8ax22F82Jo3vpUEsJQtxBTjxAp6M+7WGoHzGbxVDGLAPWcQwGVIkybq4HLV83WmL2RFWvKQDZBmBLHbF+nyICHSMrM29gnuVU99dZw45H3qKctXx6hH6ZLf5hltwS5brmSzBI74Zukz/y3JSNFU8lt2OQT0HcKwFicpige+D0aLvy9BDuzD1B6LGny+uQ130xKWn8Gw
 uwhGZLW/
 /At4efnmdzbmvymxjcCOhynZmQ9sv1bm/xTaVXxZVlhw15LGDHu4S17iUxBprD7NjcBIDcjb9JOiZ1XFNiaHiQOWEZlyzaDHvESRnanzu5ReIDFzTq/qDg4Yap56l8jka8DyFrwiC3TJ32wT8pXhwLWRoif9AuBqnFHBooalf6KeMZ9ZtHCGycnwdqpRgTlataBxlt2Eqqh6+1FMajBkjgKxRfD2rNZqQkrmZpQH229t53K2wnUwNb+xZoGaqJOeBinoLfZoMLIQx67yyh0oPznoW5OetUR988IZbQBqieuaZzypnnfL3AsaKvOmXUl7h6q3E8STXilyXVM0RxtvxkImDSopJiHhHWgtxrESi+XmW3hOwO7M8iWMp4zV8SRi7VY23DFxNlJpfKncdTW9SYjGplRyebTofWT2dFJohqaMh7Xpo+Ef5Qr6gpuPBMZF5uLzKzfSv12VFiUiUshQWuPATgyMA3z7yLyun71c7dSEN0mGwaZtHJVEF86JGT9fjjLcStZ5eP62rg0iNJdk00tPbv1rHbZhgGq2l5Zzmm2ph0hvluqFL/MA0E8pWr8nV7a3uJWdJ8vhUojxVkJ5M3sYdYjckAEYU7Za8OckSFNnTUCD4hEpMD/78imtggOraKpXyJiYCDX3si41iPIhvbdeVCfL64QRSOoSEMcLLo3asb+n4f8Kvr0Ddrr1MbxAIVUF5xqEqzhUFhNltHWQFFln4yIVAv+/C2voBhO1/97xwIyM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] mm: zswap: missing SG_END and stale sg->length on partial
>   compress batches
> - [Medium] mm: zswap: zswap_acomp_req_init() sets unit_size on async
>   decompress req
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
>   zs_store() for batch 1
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> --
>
> commit b6e414165320a6731088dc0d923d0100c67adb10
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> batched zswap_compress() that allocates ZSWAP_MAX_BATCH_SIZE per-CPU
> destination buffers and scatterlists, compresses pages in chunks of the
> compressor's batch size, and stores the compressed results in zsmalloc
> via zswap_update_entries().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index e84ef2739502a..f67a371c051e4 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -149,10 +151,22 @@ struct zswap_acomp_req {
> >       struct mutex mutex;
> >  };
> >
> > -/* The compression mutex also protects the output buffer. */
> > +/*
> > + * The compression mutex also protects the output buffer(s).
> > + *
> > + * @compr_batch_size: The max batch size of the compression algorithm,
> > + *                    bounded by ZSWAP_MAX_BATCH_SIZE.
> > + *
> > + * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compress=
ion.
> > + *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx"=
, each
> > + *       scatterlist in @sgl is statically mapped to the dst @buffers =
at pool
> > + *       creation time for fast per-CPU processing of batch compressed=
 data.
> > + */
> >  struct zswap_comp_ctx {
> >       struct zswap_acomp_req areq;
> > -     u8 *buffer;
> > +     u8 compr_batch_size;
> > +     struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
> > +     u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
> >  };
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], is the Nacked-by from a zswap
> maintainer on this batched zswap_compress() architecture still unresolved=
?
>
> v8 keeps the same two-phase batched design, per-CPU scatterlists, and
> unconditional ZSWAP_MAX_BATCH_SIZE buffer allocations even though no
> in-tree compressor advertises batch_size > 1, while still acknowledging a
> slight order-0 folio zswap_store() latency impact.
>
> [ ... ]
>
> > @@ -898,10 +921,47 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                      crypto_acomp_batch_size(acomp_ctx->acomp));
> > +
> > +     /*
> > +      * Only support power-of-2 compression batch sizes. Fall back to =
the
> > +      * nearest smaller power-of-2 if the crypto algorithm's batch siz=
e does
> > +      * not meet this criterion.
> > +      */
> > +     batch_size =3D batch_size ? rounddown_pow_of_two(batch_size) : 1;
> > +     acomp_ctx->comp.compr_batch_size =3D batch_size;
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
> Should zswap_cpu_comp_prepare() allocate compr_batch_size buffers instead
> of ZSWAP_MAX_BATCH_SIZE?
>
> For all current in-tree compressors, crypto_acomp_batch_size() returns 1,
> so this quadruples permanent non-reclaimable per-CPU buffer memory per
> pool (+12 KiB per online CPU with 4 KiB pages, +192 KiB with 64 KiB
> pages) since CPUHP_MM_ZSWP_POOL_PREPARE registers no teardown callback.
>
> Deferring zswap_update_entries() until all pages in the store batch are
> compressed also wastes compression of later pages if zs_store() fails on
> an earlier page under memory pressure, and evicts earlier buffers from
> L1d before they are copied to zsmalloc.  Storing each compr_batch_size
> chunk inside the compression loop would need only compr_batch_size
> buffers per CPU while preserving batching when compr_batch_size > 1.
>

I suppose we trade off the working set cache locality benefit in the
most common case, for "the wasted compression" penalty in the
infrequent zs_store() failure case.

> > +     /* Set up scatterlist END markers for batch compression. */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; i +=3D batch_size)
> > +             sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> > +             sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffe=
rs[i], PAGE_SIZE);
> > +
> >       /* Skip the per-CPU request when decompression can use the stack.=
 */
> >       if (acomp_is_async(acomp_ctx->acomp)) {
> >               ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ct=
x->acomp);
>
> [Severity: Medium]
> Should acomp_ctx->decomp leave req->unit_size at 0 instead of PAGE_SIZE?
>
> zswap_acomp_req_init() unconditionally calls acomp_request_set_unit_size(=
)
> with PAGE_SIZE, whereas sync on-stack decompression leaves unit_size at
> 0.

I have modified this to set the async decomp req's unit_size to 0.

>
> __zswap_decompress() passes a 1-to-2-entry zsmalloc input scatterlist for
> a single compressed page to crypto_acomp_decompress().  An async
> CRYPTO_ALG_REQ_SEG driver that treats non-zero unit_size as independent
> per-SG segments can fail decompression on two-segment objects.
>
> Setting unit_size only on acomp_ctx->comp.areq.req avoids this until
> batch decompression is implemented.
>
> [ ... ]
>
> > +             dst_sg =3D &zc->comp_ctx->sgl[batch_start];
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sgl scatterlists are static=
ally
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
> Can a partial compress batch expose trailing scatterlist entries with
> stale negative-errno lengths to a batching compressor?
>
> zswap_cpu_comp_prepare() places SG_END markers only at compr_batch_size
> boundaries.  When nr_batch_pages < compr_batch_size (such as any order-0
> folio with compr_batch_size >=3D 2), dst_sg[nr_batch_pages - 1] is not
> marked SG_END.
>
> If an earlier batch on the same CPU fails via compress_error, negative
> errnos such as (unsigned int)-ENOSPC (0xffffffe4) remain in
> comp_ctx->sgl[].length.  On the next partial batch,
> crypto_acomp_init_dst_lengths() only resets the entries covered by
> req->slen:
>
> crypto/acompress.c:crypto_acomp_init_dst_lengths() {
>         struct scatterlist *sg =3D req->dst;
>         unsigned int rem =3D req->slen;
>
>         while (sg && rem) {
>                 sg->length =3D req->unit_size;
>                 rem -=3D min(rem, req->unit_size);
>                 sg =3D sg_next(sg);
>         }
> ...
> }
>
> The trailing entries remain chained onto req->dst with ~4 GiB lengths
> backed only by PAGE_SIZE kmalloc buffers.  A batching DMA driver that
> walks sg_nents(req->dst) will attempt out-of-bounds DMA mappings, causing
> IOMMU faults or memory corruption, and sg_last(req->dst, nr_batch_pages)
> will hit BUG_ON(!sg_is_last(ret)).
>
> Marking SG_END on dst_sg[nr_batch_pages - 1] for partial batches and
> unmarking it after completion, or resetting stale lengths on error exit,
> would keep req->dst terminated at nr_batch_pages.

Thanks for catching this. I have fixed this in v9.

>
> [ ... ]
>
> > @@ -1730,11 +1931,19 @@ static bool zswap_store_pages(struct zswap_stor=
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
> Does holding comp_ctx->areq.mutex across the entire 4-page batch hurt
> reclaim tail latency under CPU oversubscription?
>
> For all current in-tree compressors (compr_batch_size =3D=3D 1), this sin=
gle
> mutex hold now spans up to four sequential crypto_acomp_compress() calls
> and four zs_store() calls in zswap_update_entries(), quadrupling the lock
> hold time compared to locking per page.
>
> Because zswap stores serialize on comp.areq.mutex, as noted in commit
> eb2cb0491cb0 ("mm: zswap: use separate compression and decompression
> requests"), higher-priority direct reclaim or MADV_PAGEOUT can wait up
> to four times longer behind a running or preempted store.
>
> If the task sleeps on mutex_lock() or crypto_wait_req() and migrates, it
> also stays pinned to the remote CPU's comp_ctx for the rest of the batch.

This is a good point, however, please note that per-page
zswap_compress() latency is lower with batching (due to elimination of
SG tables setup overhead, working set/cache locality benefits of
breaking down batch compression vs. batch zs_stores). As a result of
the cost amortization, the per-page batch compress latency gain
mitigates holding the lock across a batch of 4, thus propagating the
latency savings to zswap_store() from not having to acquire/release
the mutex 3 times, as compared to the baseline.


>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D10

