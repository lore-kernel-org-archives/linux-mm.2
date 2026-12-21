Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68319606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4JSxQFC
Received: by kanga.kvack.org (Postfix)
	id 136036B05B1; Mon, 21 Dec 2026 01:41:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10E916B05B4; Mon, 21 Dec 2026 01:41:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0237F6B05B5; Mon, 21 Dec 2026 01:41:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D15AF6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:41:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C3314C144F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:15 +0000 (UTC)
X-FDA: 85567043310.16.C16BADF
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	by imf13.hostedemail.com (Postfix) with ESMTP id C814B20008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:41:12 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V4JSxQFC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797835272;
	b=3GvSwQSkfTZIl9JjHy5I5XCEpXtz4PiADYiIT5Ld+pin05eJ/HTcpA3rM2ou2TAZRow1jt
	0RPDd/zILElEE5jnRVRFmLWgKITzHfNP156z0rxyLil0M7Luesye9NmdvceDyDvhuXdC/G
	MeDhKHbvoE7BMc6If1sPeUZFgRPRHmg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
	b=icqF7s3avUL6R4xj1ns+Md5+q2xm4i633s/j1bgoRc9S8yFEBRYOzbfWYa1flrEmOUyShp
	VbdG4VewDDWVhaOqBVwb2B/4klqpjIpyIHvl1sgsTo0tByO74rzhiGydCB/Gt2GidZrwUV
	yYE4+M0C2z7xIvbi14WGoF5r3oarVIQ=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V4JSxQFC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c565597922so80134e87.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835271; cv=none;
        d=google.com; s=arc-20260327;
        b=ZTkf2R7dInG+OoLMpv2j46DHfQbz8nwawePP1ER2sE1aPW1vTMv47iY++ytkgbgshL
         IlqeLjdlTgm686nF6AHQr2sThC9xAEBJT4Nufu6+U28vJS6n9TxQIM+lM4yVBlIMsIVZ
         V3Q5PVPLQ6Sf5nx3V/MyFtnefv6furucZBAT1lD47a4YBU1OBJ5GsicI97sGmcFubkgh
         dNgVOse3wpTAU1smZRlTKs1lDleplJDx+t7ozeDntQWYS2w2GUdw9mChmPmZOlFrySlH
         iK5atUrnuqfOZ6lc2VhF9Ho4r/V55yBdfq9P8UL24ZtjYqzixlCV3GaYvXWxG/zss7m3
         42Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        fh=1m+anxvueDsm3NuL1RjF8TYbW48wOb0tsNwwANhMaC4=;
        b=P7vmfgZoEfiz4dcCMBDuwezP/8jhJSZ/zkS4iQRCTafeOPAfYRlprZR47PdXSP0GHa
         3rWzjtOIM5Iuum0qcWCVgujzL/+Orrjrrg0nsyLKwaX2/eKDhFtEsCsf+OJ7nur7kI28
         ZWg5xzv53tO5+J9SmmGZXdacA3X7mxRk3jpd8ujyVi7+7OX6x5qmB3bwg15wvT9pxt7u
         hm71zShMbDemBkhfemP0T/Wiij4fLHQ0vlZlhAuvSPE8U4QbPYBlm8wA/T6gI9U8f4pS
         +OrR9lQVOd9zufC+YB+sFcOOVSqBGVDJhoVwa4v9E/HZYB1yCstpEDByCU6aFmDH1Afe
         +TUw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835271; x=1798440071; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=V4JSxQFC6a5TcSl8eHoHS0LhnooOWvpDWXU5uymJD4hjX8XFcxbxYBXuoiBXyBqn1y
         jwlaMoHNYRNFRDKVUpIL0tiB0xTOExLW3uz8JJigkt9DzaDNrOiJYg/2gQo6567n+vp2
         l7CS9INfBiCJqhqcqGMy5XBC0MjnPdHZm+LoAakJF0tQUflt8FmIje7aPcdruquVBy+O
         F25RBTyXhkQsaPYNS+fH+Er3+H5nerAUpJEKbYUe+NGV8gmgdDhlx/Lio4qU9o06h/q/
         lU9Q2hWrjtl4FELcSUJNCVhqvjdUGv2+amotmKFp/MjeNbGIgGbtfqoL5I6111IV+fk9
         UIbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835271; x=1798440071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q35iuUsuF7v7apzf8F/QFrwPwdszbv6DAVI3/FlQYQo=;
        b=Qn7+AAGmlRoDiaKlfjp0/zNXVwOHS2ISc3+d0h2GQrFFJIGD98Nn8YGEmR6kdE9Edz
         cG6yTWeGiUMlAOyCHaRz/njhiYVtEhiNu94CYuGCsOjTf+BHwFA/BctIfxV5FSL1cIQr
         XqK1t/SViJY2S7Qyth7+NdRuBD9wDduAqYUiqZv2mEmbtMfhOh+hyFsV8rPGXeGYyXof
         C5/HFNJnEBX9xPsTiOnq5rqTB8Ih5ygVMNcGpFK+X4NdEDqJQYBqwkhBEEKVItvM+Len
         c7Ji3ASVxJp4Guc/ff+bnzVBhr1gIau3tS+zB0Z6Ir2Iq0Sdl2afz62tWrxa0+J8sYn+
         5hgg==
X-Forwarded-Encrypted: i=1; AL+hErFkPeWKdHIAUiRIqfYmb9QwQNaCeLeUz0ts+ERclv3qzkD+k2FQQ844/J5hjd7CRewRQucmWDP+Qg==@kvack.org
X-Gm-Message-State: AB4q+uHrAN6vksUt2OO7amC9pCM9EO3X+otVLmW0ew1rznljMSSiOQP2
	dx9K1YHIoBwuFH/yyBrEMXdvUbZIayiJ0OcmPJwS9XfiUClfFJUFqqlI4YnaeM8C/kilarjJAiQ
	PVlzHzyl304KNDgPJnBIuzMyXUNDJ0AI=
X-Gm-Gg: AZFdTZdLFALt4OObx+eifW2AQucd7cy8gZbIEAs1lvSr0eBG9inmUsBZyXsyXxwt8UR
	ePlu7juxN8J6hnVH0rcN9D1RuMOtdaRDVCW2bJ3ZxbkpjKeducb3dOM8NECSdSdmCVXH5a1IqGP
	Kb1khsNfPk7M7v1vKQA16dHUkOBUSQtORVhNGGuW54GgfNMEdlQNgnPqEq1CK3viEcWYIbdLi/R
	e24lo8A5YuXpNqtDyesEHdAvL7Pfo+S/YUdpMiKGcCrdsljPodC+bD5X4mh5wrx4KjZ4/sIHraS
	osZl8URBs7PmlaAhwvzKlbXTajbaR3Op0MDeHaU/jDePsKiT1s+rUCpebTJXd2w2XCH525YbyoB
	w5OihOUuywxudpqke5Q6JtavPNiQEQ1oPVDDi0w2QLGoEUu6rjMDAb9SCFkw=
X-Received: by 2002:a05:6512:3c8c:b0:5c3:a142:baac with SMTP id
 2adb3069b0e04-5c580a8179dmr1393449e87.55.1797835271003; Sun, 20 Dec 2026
 22:41:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272553@kernel.org>
In-Reply-To: <sashiko-outbox-272553@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:58 -0800
X-Gm-Features: Aa3M54rY9vnDFzOrMoWVCS6SGwbz5MvgL0xC9mEgZ_-QuicDbw_IhQ4637sQavg
Message-ID: <CACpmpoc_uBqyiZdLMP1wiOiEQT7G-8C-hwrr5RHdkvEx1QyWcw@mail.gmail.com>
Subject: Re: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 5qorhf613yn65duqkaim441zgtkagpbx
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C814B20008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797835272-507175
X-HE-Meta: U2FsdGVkX1/mnk5WukKvOGGfgUFZP9BSBgGmyBB227tGkX0YG6LRtpx40c6FzRi5uLVwIP2CXj3v7o4cbRhLmhUodwWmT7ZM4V64FBjBPK7Sznw0/XUYM7mbSA32wXQBuSnpwJYh4Ki7X1TnAmEAZdVGVyZmtxz6jYD5dLYuPmYquoS7lO8qgyzQB5nCUjimunQZOXFSoi17oTC4wJhEz728f9R43Nve0CUQmV/FqjaEmMjDD31/ezjq7XlZYgc8hpZBFhakN1PidIQePfwf+H/DFRnx36frhr51Rphj0SECEFE35Sl9AcIzIJo5dcQdVAPGn4IG6EzUFbbzSpS+DiCxv7HhtSvPzrqhe4J3xkkrqtKVsklJgiR+11MatZCq2XushSdRTOfhy4Mh7DaXkSlIuwe30EQiQXwLcCWDb1nyDO9f8gYB5favMgexZNYZQsRMgyvDUlNVhzagotmgrFIH7+hSK5SL7lvDKYsXwS1UfsbvrwU1Gnl4G4xAARhCCe7nBaVJRV6I7H77lOf8siHCoHknjyBIZV1vc10EWmHlCIUxCCXwpRLYhmCd/4tdF4BS3U/dit7T6pKJ/lCT6IuuruyzkqGpSdgvvWUUoyX80D8rztZ0Q8lSXmJYji7Jf8KHs8fEHm6WSHOCzlhjkjuzkbPG5EcBJUX7c3p3d9k4s71ShbDfAhdtTMlDku+Y1u8l+k0tc/BCbXMMg2V306KkOB6t2uYXjeadiRpsjgkmpwZXguQjuXnzxzV0/DPfomITBbklaqiDLiys/VERndu0hGRGOdRif01IivFe++/PA9ciOMzRQTeUPN0yTh9L49rv2smTnR0U+fsYV7ymTW2nTm5PN/3Wm/4XJVmPodUGzxez3roGuqtjPVvef42toYYO3VTc7eHHtxt38iFOFaHvGtjpGixUVLNaIjW/jQYQaQQ/hKufKztLbXZy8CWIJie0/0HKXa3HBV6ziDo
 yh/dLwoZ
 Nl8wPExeEF8MDzrORd7yDwEIGmjIVki4uwGBVPaCP8ir35ylIuInD3B2cXNursqHdJzA0pmnbfQu3xNoGim8AMzKCv0/3HoAb6s7kNf3pRa5xHekpYLNydaeKpRhr+XGiEUZcHoCxsCfQ1yfhPWPQDspYB8zO4VW4RdEq8JA0kr7UOyEbfhhAoIMLA9lrMqPZz0g+J53hcRTcwEpE6bt5GOveaYmQRbPaayWKJVyhnbqE95lXmDLzteNPoJO/AZWzM18Ii5W0BVSJTfR/tHSOQ9vP4imwwseU8WIGWgwLtE9ywlY73kzXWEq7bEVWuIe7LYQiKkhqkamv9zMkB7TSk1MzOPknqYVJfgJ9boQRxtZ25oPEAam9fDds3g083cTqtyOjMP/INoHTmXhEfR5s3Q/QjWdoyq3+YxfmtH77n+avV228Rj92P8R7JLyP8WLPbr6izkfXQSXVM25ZmgfwRk/HAoLPaON5aJxVTES4TzqX5acblwT1zTSS4CqOO6a5FYgL/lvGb8ola5cQeUG3KO4uCnp2u1e29pMN073yUJxbehSCaPJzv67rdem20hqV/+ngwmSJRVAB849d8iTUZ0ss6La99IQ9a6YXBa5bbgD+T6Vb0/XoAsqc83ef7aUT5tMiQnYA0Otez4glrNg00dIJqYzLCby/dH/fFfDA8Gz/PBD+gcCA9wdvYyIle9MUef49jujHG4+PLVth3VBhLMZO1PxhFiSbUgPE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> --
>
> commit 2b30fa9a0bdf87b494e6352d867b6ffb81e41e06
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment compression wrapper to crypto_acomp so
> existing algorithms can handle unit_size requests and return the compress=
ed
> length or error via req->dst->length, and marks the hot-path helpers
> __always_inline.
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..48826c4f7e182 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
>
> [ ... ]
>
> > +     if (unlikely(req->unit_size && acomp_request_isvirt(req)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
> > +             if (crypto_acomp_req_seg(tfm))
> > +                     return tfm->compress(req);
> > +
> > +             if (unlikely(req->slen > req->unit_size))
> > +                     return -ENOSYS;
> > +
> > +             return acomp_do_req_chain(req, true);
> > +     }
> > +
> > +     if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> > +             return -ENOSYS;
>
> [Severity: Low]
> Can the second req->slen > req->unit_size check ever be reached?

This cannot be definitively ruled out, hence, if Herbert is Ok with
it, I think it is a good idea to preserve this check so it acts as a
guard before the code falls through to tfm->compress() or
acomp_do_req_chain().

>
> acomp_request_issg() is the boolean complement of acomp_request_isvirt(),=
 so
> after the -EINVAL check passes, any non-zero req->unit_size always enters
> the preceding block and returns.  That makes the acomp_request_issg() che=
ck
> there redundant and the following -ENOSYS check dead code.
>
> [ ... ]
>
> > @@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> >
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> >       if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> > -             return crypto_acomp_reqtfm(req)->decompress(req);
> > +             return tfm->decompress(req);
> > +
> > +     if (unlikely(req->unit_size))
> > +             return -ENOSYS;
> > +
> >       return acomp_do_req_chain(req, false);
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt() and acomp_request_issg(=
)
> bypass the req->unit_size check?
>
> Segmented decompression uses scatterlists, so a multi-segment request
> (req->dlen > req->unit_size) on an algorithm without CRYPTO_ALG_REQ_SEG
> silently runs through tfm->decompress() as a single unsegmented stream
> instead of returning -ENOSYS.
>
> Virtual-buffer requests with non-zero req->unit_size also silently execut=
e
> on CRYPTO_ALG_REQ_VIRT algorithms instead of returning -EINVAL as
> crypto_acomp_compress() does.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE on asy=
nc
> decompression requests, so hoisting an unconditional -ENOSYS check would
> break async zswap; validate crypto_acomp_req_seg(), virtual buffers, and
> req->dlen > req->unit_size here, or leave decomp.req->unit_size at 0.

My understanding of Herbert's suggestion is to add an unconditional
check in crypto_acomp_decompress() if req->unit_size is set because we
don't support decompression batching as yet. zswap doesn't
special-case for decomp.req for the same reason.



>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D8

