Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D8EA606A323
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcabOTjK
Received: by kanga.kvack.org (Postfix)
	id 4201D6B05D8; Sun, 27 Dec 2026 06:30:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D0896B05D9; Sun, 27 Dec 2026 06:30:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 299A36B05DA; Sun, 27 Dec 2026 06:30:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 028226B05D8
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:30:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4B33EA7F9B
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:30:21 +0000 (UTC)
X-FDA: 85589544642.18.B2DA0D3
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf19.hostedemail.com (Postfix) with ESMTP id 49F3A1A000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:30:19 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rcabOTjK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.128.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798371019;
	b=PfreFNtOwkHCduikrGb0XTbHrjazcZhVqM8XSjWq9c4ApPYnFHVNPhnw+9cQlBgc5GM3h+
	9o8atEdxuEv5fG8I6/TyeXqnxkQrv8ojM0PXzIXnYxiccYMU/Vd3a9j5zwj4AtR3U4q7CH
	GMcgN7AYu3qmWI9VCkngK2CMTF8KN0E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798371019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
	b=bbOSWWkOF5Gi2j4kPjbhDQ4KazQA4i8pcQW8F5qX42RvPacX9eFjFL5ag2/V7wkVx2tVb+
	PxO7tD6Qjd+ANbcPkOhWyUbZTo+axSW5SSj5t0hMBxIAqlGyA4VK6zg1tjBaAJSDnXCvPt
	bwPw8+djg7lzgGNGbyj5qFNmDAy9cos=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rcabOTjK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.128.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f7e93005so37312947b3.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798371018; cv=none;
        d=google.com; s=arc-20260327;
        b=J+RLhjbSMUXkgBGPG6PE3Xmz/rjXxK33MLGG2Gg4DCu6Byg7LPge7PQT5R7FlWaNcR
         O98QLlOtrgQK3pNO3lM0zE5ga8nOGs2v1SmQDHGXlGR6QFBwJT4sescEqZ0KTP8ClfrG
         xntmmWNfKRG/BbzhRvoJHyj+Oz9L4dhwpegpxH1dw/p6NCpbvJJZz8jNylbEwZdg/Xde
         mX16AX5siwMYMsF7bOHWt/1vsN/XpoWdfPsfs3KZP4wFSHOcdWeuKOGWXoi7Sv+B4cRt
         hgd0Siu6LOcxzVSEzxSu1RueVTVvKeCTfVJZfRwyRUr/izn/iUw0A1ACtlwor/WH8RtG
         st0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        fh=2IpeQ4lfWykUp2Tbqv4Zloe9CfDB8OyEl1f1/H/H+UA=;
        b=GhxYempbvOkAXj1l202WY+I5oPPxo7ix4oaIyfUJleqLOs1jmKeAza3QRo7Cyuu1sF
         dVy4o2QvMyrRe5WY8dWy7cCKoNWAR+v/0QoWI9NN8L9ETrEDz2MtCjmKWW9BKXHaRLFv
         fQjI6cXs5pYgo7giBU+PVD9MAEtTllYHAxQ7GyvkRD57OBzsz6Ke8bKoWE6klyE2Bpeh
         RrhJJF7KwKdF/e/FqnK3kArScUOgCwEl6km4d6B0CJgqECp5oBkMEEQCWxehObsUI4Av
         z6K5+WzA/wCQKbe2780d+hKe6VXin1GNFgNumqHwX0xj6VCkvoexBh7CusJSmolIky8r
         y+xA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371018; x=1798975818; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=rcabOTjKofz1Y/BtKTN8epT3MExHw5Wp0EzYC/+HpAog9qHb9IF8vP1cdrKo+eHu+w
         ajWZUeeMPYUnhvKC3sWHpf6nmg89SnSy0VuYa3P1Yd0b5SFGpYz+O4HpQnGZirBNlQmf
         aDs01HTpPbAmrA0A9q6iXfOaz149gcDyGrSLHGFcBKX2cQPu1fCxvY920e2npZmdjme9
         BfWPEa2Z7myqkTM7wU16+iypnftiPzM+TVcrXr6H2gp9KUQCCdRcHkKuDk94lsYIDcxf
         ZkEVHMTrZGjgYLrh8QYljUiQrnwxa+HKXql36UqTauFrLFR7BfeM+zpfIvB4Rt/9zUP8
         b67Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371018; x=1798975818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=xCApssrPoc83XAk2ZZw7sxPUk0H7L+tDxnJ0WDmtOyEMRtg1Eluy3mama8NHTPXCIf
         pLrMyHDf/A00DnfR1zKSYaxuZDCZX/y1214BPDaRyW9oEpdPWD0kKO3rYmaEXmeu2aTh
         2kwDmvzpxFz2ANeKQNN0n/L0TtFCLo/N/OGuKY42qnPck53eN8xs1m771hsIhDGmCT0m
         dGfZSOCnFRNFlcBLA4LTZ7LCnfsfaz8hEFRnYG0mrHRgY98sIXLklavVQUMUtwREOXP1
         3klR/u3EViCppyKLlbQkfbk6OOBEMQzz7/74liOTYE1+zrVWWe3pEbKYg4ZocJqAD3LE
         tEEA==
X-Forwarded-Encrypted: i=1; AL+hErG+kaC0FHDGhXyl+0O/kfgxlhsYKRnjDG03geEtoVtr7pExX3mTAx2/GHWv51BiKbC8FGfOJCY84w==@kvack.org
X-Gm-Message-State: AB4q+uGpUV6qNe+62IultV8znez+xncyASwTjtkCToJ2iKRITe8JSSsT
	tpAHHVBKAu7fMQyZcwNnEnWQiX/f/7BiLssmw0Hug9Xsou2i4G/dSuBNVZCsYnKqhlG/1TutVMB
	Vc2r0hhWL6K48omnRyHsjkylEUgI30b4=
X-Gm-Gg: AZFdTZfUaHWU4T09JW8EfG4MXsqSzyDquIKaFvJW9i0XUaAbIAMrC/Cma1zPwnba709
	6fN5bgmquAhAnDMnpZFHflMpTs8KOxae1HwkacuG2jeSqwRAxm0vJWFrK7bESa5HGXeitzkh53z
	1x/NuZGZ9wgLnSeJT7jWeUI7TD08ykUUal6yVVxnVbvrqis9mu+MQcwAaVD3ItMjFdxVwGnT0nP
	jwS02XGmSD+B4j5SdzNFmbwM0D2kWRjidJ1ADhOARddfMaaCghG5dXmHgomhkMKf/u9XaLLo3sU
	LK0GzgFhItbRl5/nJdBRl+SW9vz/bBh1okbEa8GLibl2Ovc6++Z23PHbtCNRlAZf+/AM2JAqVN0
	ZdJChdKmK8WfCqDEV7zEYixPyx0hLgEX515wNdcVtTOSjWzkpQYZf5eHjdg==
X-Received: by 2002:a05:690c:a1d8:b0:8b7:d7e3:b1ff with SMTP id
 00721157ae682-8b91937f116mr33186037b3.68.1798371018208; Sun, 27 Dec 2026
 03:30:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:30:05 -0800
X-Gm-Features: Aa3M54qIR2oAUwtZWxpGELzE7Zk6IqN4WslkGuQtiRX5cMkurNNghqqGohDpLqE
Message-ID: <CACpmpod_hMFFi5inZ+d3XLuGPM2ErwXVXedyiBqUYw0NUOAGPQ@mail.gmail.com>
Subject: Re: [PATCH v9 00/10] Batched zswap_store() framework with compression batching
To: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, kanchanapsridhar2026@gmail.com, 
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ox1rci1ei86ooyhbunj5z6ixdxx8xnd7
X-Rspamd-Queue-Id: 49F3A1A000E
X-HE-Tag: 1798371019-808339
X-HE-Meta: U2FsdGVkX1/BmgT22agCKD7FNVl5K0mwG1NLY1x4oJhnop6WGddpnmGd1QcXriAH1EmMUpYTUDb2WoU3gt+g2k4Sr+4s8e5EFvvbEONWJwk2otpCwTQBDtfArXd+EPeje4D4HmRJytahcHuE6hoWwrDOINTnfUBvcWRpfGewPk4mKNDbQ+dUEEctX6iF9wk9nLioOuzdMHkfnG/IpWwBns5YcGuiSnbC3EzXa5KL093aENWsdt0YaBbKQhzTyp4idmegdLudWKT7TqOWtvoKe3x0HD2tiC6de4yU431c+3btLczizqnGZcxIPWwnq3NLSfOuJbnxSZ/rixkYlMWmJUiOTigGmQBe8qrc4Hjcw6tDQo4ZxWIn6lOERSfSP2Z2ke03bPv78AN19l5gjwE3hng9yO5aQyCv51I2UGSGcfnD+6Xa+CRZlTqgCNFC5zyzVycT4QPKiuxp1b3kjHvc147GKUbBvwY2346peasDcq4i54OyHEWu1RmA/Bqo5mtd4eR+KNW+xgWLNKrbksopSSrew06afSuC/6XGy/fbIH70qVoTOyb0MC9XTHO6QaPE9c6wGkApXaTlS2RSiOYY+hL8a5+E04wpTEdq19h5HF2/MJhC+n75acWBo54BadVZXRbPD0XeoQE0GVMWakGnNawrHCJ4Y/+5ZNhekxQukhXaxBDev7E/IzAOZ4b4eKYQCWpLK8pTCYG9tVz7C3Jiv+sg3ers90WDUUcf55YDlrcsYqHtZRD+CJqQttJr37B4DXRmk6KrJAHtO66y3XNiT7+C4p7Bj+oT9qfIMOJ5Gzrjap/V3vnTU0o2Znl0ayG2SvS8wlEfeBbO7D2qv71X9CQTbcusi7BmidRd+Ny+J74tiHvivKduPyy5rjL/Rq9zX//HKuoQELGJM1wNCHieRHezzVTNt99UTOealOPgHhudVOQDNlOcX57SKV6W3aP/HPj9WirmNV2UvNdd2Vd
 4Rf4t2/r
 d7cXpHO/bpQYWuXbgIfS53OFSYQ5kjx2E1KSTaLkXyiiGvi4D3zE4BSX8aDLjH/snnbfgNzEpI1ylx+/i+N9byJ2jW4ai6/9I5qManY7QoIfjvS0akmtY9TTmoqyjPJu2gSWkcZkpQ0F0PgRCfOX1EEvabxIzmDh0H3pHoX/bfQcEbK611ejK3/RlTgvT28f2a8av+T3wRqHGyx6z6bTwCXAgQEfjJeDcfx34KDJtGC1G8sLHhzZo+qCMze4AtN0C7SmzX+L0p+d+M5O3/jg3sNDgYNpBoFwSYcQmqqFdQJuDFDI2VVRx5FBPJITDgyHsO6U9gui93RSPjYecRS6IROQhbOkTpQMw3IWWSDgMr75h/WPA97D1+c2rjXmzl5D17IKh82ilNOTQt4SaXWZF5tCN1lBiNn1hMTwTv9qO2TKRQBP9XYAJHVoSXDho5GkQSaq9ykN5czoTycLYkp2Sfn38qkl5lkwT80PJRMLc7Lwy+sDeBdv7vIdiy2HZGUpWcnlzdoPyKZBH4+0RvvrYoC8bP4bJk/3j5anmlHCklCwCnNqHEc4++K+/6DzTZSEVPCogIcsvLItI/ZXofe6249qsC1bvcNyHO9wx+cOwF8uAU+trGchcCM2IBkciUfF3mbkodNeXaDRR/N2QsyplJd4uhUh2g5R432YBJN5qRmHlBX62gRAEmx9PJQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 3:22=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> v9: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[...]

Hi Herbert,

I just posted v9 that should address most of Sashiko's comments on the
crypto_acomp patches. Can you please add Reviewed-by/Acked-by, based
on your code review of v9. Thanks!

Hi Nhat, Johannes, Yosry,

I was able to further improve batch compression latency in v9. Can you
please add Reviewed-by/Acked-by, based on your code review of v9.
Thanks!

Best regards,
Kanchana

> Kanchana P. Sridhar (10):
>   mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
>   mm: zswap: Store the folio's node id in the zswap_entry
>   mm: zswap: Store large folios in batches
>   mm: zswap: Batched objcg charging/referencing and pool referencing
>   mm: zswap: Batched entry initialization and xarray stores
>   crypto: acomp - Define a unit_size in struct acomp_req to enable
>     batching mm: zswap: Set the unit size for zswap's compression
>     request to PAGE_SIZE
>   crypto: acomp - Add bit to indicate segmentation support
>   crypto: acomp - Add trivial segmentation wrapper
>   crypto: acomp - Add API to get a compression algorithm's batch-size
>   mm: zswap: Batched zswap_compress() for storing large folios in
>     batches
>
>  crypto/acompress.c                  |  81 ++-
>  include/crypto/acompress.h          |  79 ++-
>  include/crypto/algapi.h             |   5 +
>  include/crypto/internal/acompress.h |  11 +-
>  include/linux/crypto.h              |   5 +-
>  include/linux/memcontrol.h          |  15 +-
>  mm/memcontrol.c                     |  29 +-
>  mm/zswap.c                          | 734 +++++++++++++++++++++-------
>  8 files changed, 772 insertions(+), 187 deletions(-)
>
> --
> 2.39.5
>

