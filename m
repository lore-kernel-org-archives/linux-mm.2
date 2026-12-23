Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D171606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNV0WLSa
Received: by kanga.kvack.org (Postfix)
	id 8BCCE6B05C6; Tue, 22 Dec 2026 22:22:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86CE66B05C9; Tue, 22 Dec 2026 22:22:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A9E96B05CA; Tue, 22 Dec 2026 22:22:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1E8096B05C6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:13 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 44627140557
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:12 +0000 (UTC)
X-FDA: 85573799304.14.C953524
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 308BB180009
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JNV0WLSa;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996130;
	b=wc2NZdv+vFrVGbYevNInpaHsrD8V/5TqC8DBJwuaBUUX99E39r1Dv6LFrAKk1AX58l2fFH
	Z4cXStS7esXb0txRc89U2j68/Fifpx/xi5n6KC671jeR9IM6Ejzb5S0ynTo0PeQhSw+mOl
	zj21kO6flFgkaTI+4D1BhWz3ZazjssI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996130;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UCSfqM1dWWmtADcNX0B0fW3mf7X/mX4Y9k460pVsEWk=;
	b=lkh+OyVqr6YXKG9n57oxNhORw8kVBWsO42cBbF+hM70d6+HG39zCYkr7Gcs63q30dR01+y
	Mx56KqsEKtbWEIbvVQKdiXeQyPJfUuoViB4Fi7l5BjWAfWyBG8I8kZvrD2OFnvyTTTNA1/
	orfiBzKH1PgJiRsmt5seBJT7WiKsE8g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JNV0WLSa;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0239441814;
	Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6D31F000D9;
	Wed, 23 Dec 2026 03:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996128;
	bh=UCSfqM1dWWmtADcNX0B0fW3mf7X/mX4Y9k460pVsEWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JNV0WLSajAxUAvSMFnNLcEI7bFLlqudX9se2r6F1xuo3/aNsmY5H70z7HP+e5rmvJ
	 Q/9T2dDqreg4eOnkymYHIv14iXxS1pM8/fkmG+0fycJFtW0VC+zirg+hhoKVdiW0Qp
	 mwnhHqHhuCYUaQHMiXGkaZQGSCYdeVso7QF32hVpOfFadBkrKGx3gTq8Ia3Gd7Kp3c
	 lMzGHLjD/b398w+mENJtVjfCH5XJPJX/YXr/kvS3V0fC7duA0Njln4tYKQmZvHSIT1
	 cwZxggUDXd7KvWFNNzxXgEx3fcFTKwO1Mih7QeCOHc1WCW66Ck1V+aJWsdsWWxEnHI
	 BpuP7s0dNf+Fw==
Message-ID: <sashiko-outbox-285374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 36/45] maple_tree: fix ma_overflow and ma_underflow
 state setup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261222031645.121343-37-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-37-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:08 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 308BB180009
X-Stat-Signature: y7gkgucr6i4xpbza8bnueafy5p5yobon
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996129-155976
X-HE-Meta: U2FsdGVkX1+X0zkFuTPQ+eVBay0EkBWZTd+xF00XePu3zxxUCQ4NsJMYqBlfjHcpAektML4keCfML5MyhfihXk9TZHcoGbrT8AcwN4eWaIQJOoRj+GYGbdxdNr0nTjdHkcf7TpY4mJmEE5czhL+wMi35jWbNvIkRwVZuzvlhIOlRuwC3B+GGtB3qmQTvnG4O/UTxi3eg+Y4R3LcSkrh+SRuUWy9OwZ0kKgJOuzRvRMLsHxu6ZNOu0S1skBm35SJgavcxEBRvFU6yTFziobPGPN40XDF9WQ8wh123t9lY3Eah4WQSyIGm/z13KTeMiflu5e/M2k4STpE+YXWGSZcrvItKcAE8DOLbEMGERYqy6x00PXKMdocd4eX3y921VBRRL1gakxik9qXXZG/O+dLT/5wQAnV9hgjuYtW0+ZL0DxCFVWD8gdxugtxlK1LfPx7tHfFmDWwY236RQjqONf5tHFObWh0tHRuis2PGDEVW6qDiGpHn/TsNh3DaiepzHKAEeNAIAKOZHaOVsA/cKDVCeiPrD7+9/bC5d09uLmZ6DoKU1/R8kXzBqZnrLvJE86cYLeE/maMfJ0cKZ/0zQTfW8JNgC0UVy+jX/Bm/L2sF1TbUByIQZiZE/cVmDs7daQErnrct2bZqkiYuZESPvMTxMB7lrlQ+blQ4ccWgnJTG7LDurxLI9tJtmzdgb0ap3KU4JpA4eF+6Fp0MAOUKvid1iAyk7rh2JNObJYCcrsehoE0SJXIY/ynbq7JqdElYTVCf28hw/pOF/W604vzWOvuDDWjudtEcyqy8g2a15iTD9E7rBv1h0IjkbpQRlXrKgXqBpbKy2SGUkMv21rNA++ytGpOezirkdSvQx0NuOlOgoKakuYHLI9GEY0zbUK8q6O+yigzB+MbNI6J6eNk4cTFVIESMnWhq+KrOkkP93hAcVUjTuIAj0+tiRfDWAWNfigrw3Ti0/cB30/q0HbFJwKT
 6vp3Nrqa
 NJ0KZzhw6cDN/RmfC36xvKWWKBRBBI9lkF48tO4ZB74HFciTMpXVfiAGtIhKRrzDbX7ygxfOhMXKzDMIZhV4YRdB/AKqIfoCfrXs74wDagzJZXMQWJ9ffMfJnZGx5vjEKx+B+/xeXOrkNpYdW7r0qBjzT4AYtoHRm/TgyOtytcZpGUfwLna4uTEaeKzie5XKu+KVr8BFLbDLj8UqmRtLZJ3LuN9e3YoRYOONhE3IviFt4JE/BwPngkAgjy9zjkDlpCA10Uq7B6s6NZHtukUZVW9D7ye3BkPqPMkPb2dr4oUfnKrJFvxPg422N248VDvV3v6qnTrlq4wQ7EEA+bfS4QB3lFMuIjo+wH8NzqtBaNaNXIyQefApJFjvtPRMzQhruLN5beMe2xKqeq6s/1wXG9YMck/cqUwr/0FPATGbXRNNFI9TmgNB8MGAcPhb/I7om/7utHhlNW5LJjOeUj5f4STKRdntzslSkuG4SgHJfYnkGKam3YdINwdpW+J3gqr7h6ITDL+oQQiGCvVnytyfnqPyS+xSd0Qg2Xlm5ckDdMdTh7P0gQf8wnZfAUQgBeTFw3h3llhsBdYMExauubkGsyaEj9PVhtDcuiDMxIa3qJ6426TgnljOwnMELw33ZoK/MUSu5LnJ5Me+CYqgRnPNq7XpgcLeBcPNntmxnLP8OGuMlvkr4UWKU9V3TYZeejVhah7jVjx5K4QLInfRoeUCKO73l0t8+v7Oh75a/56kubm4vsd661H8BSogvpZmrW8LC8szHXlQ4nBdBzb/JuDkYqETvVT7hzxkyHm3JpOf1Yzah/myuHoWB6neMxJ3XTepZhdLEQ4DWt4V0lesgYIkMZShnRK9T6HvSL3LKyKE4/w4Kk2Z9ATDlYTjx7bWsESUUftGMyhdtPiOTy2xqy4V1E3sRoahY6qLzwda1n90WBSbpFSbvIMsoEdMKHNi/LWzAOOdWfY34TBwftOqVK8bwbdoCrw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] maple_tree: post-walk checks overwrite ma_none in
  mas_next/prev_setup()
- [Medium] maple_tree: ma_overflow walk on mas->index can return entry
  below min
- [Medium] maple_tree: mas_find_rev_setup() leaves ma_active when index
  < min
--

commit c5fa4ffa9b604428cba2ef6b668e68603e3a9c5d
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: fix ma_overflow and ma_underflow state setup

This commit updates ma_overflow and ma_underflow handling in the maple tree
setup helpers to rewalk when falling back to ma_start and to adjust the
boundary checks for min and max limits.

> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index 965089267babf..4949428eb8155 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c

[ ... ]

> @@ -5216,13 +5217,23 @@ static bool mas_next_setup(struct ma_state *mas, =
unsigned long max,
>  	case ma_overflow:
>  		/* Overflowed before, but the max changed */
>  		mas_may_activate(mas);
> +		if (mas_is_start(mas))
> +			mas_walk(mas);
>  		break;
>  	case ma_underflow:
>  		/* The user expects the mas to be one before where it is */
> +		if (unlikely(mas->index > max)) {
> +			mas->status =3D ma_overflow;
> +			return true;
> +		}
>  		mas_may_activate(mas);
>  		*entry =3D mas_walk(mas);
>  		if (*entry)
>  			return true;
> +		if (unlikely(mas->last >=3D max)) {
> +			mas->status =3D ma_overflow;
> +			return true;
> +		}
>  		break;
>  	case ma_root:
>  		break;

[Severity: Medium]
Can this overwrite ma_none with ma_overflow on an empty or scalar-root tree?

When mas_walk() returns NULL on an empty tree (such as mas_prev(&mas, 5) th=
en
mas_next(&mas, ULONG_MAX) from index 5), it sets ma_none and mas->last =3D
ULONG_MAX.  The mas->last >=3D max check then always triggers and replaces
ma_none with ma_overflow before the mas_is_none() check below.

The symmetric check in mas_prev_setup() under case ma_overflow has the same
regression: mas_walk() sets ma_none and mas->index =3D 0, so mas->index <=
=3D min
overwrites ma_none with ma_underflow.  Alternating mas_prev() and mas_next()
then oscillates between ma_underflow and ma_overflow instead of ma_none.

Guarding both post-walk checks with mas_is_active(mas) would preserve ma_no=
ne.

[ ... ]

> @@ -5362,10 +5374,18 @@ static bool mas_prev_setup(struct ma_state *mas, =
unsigned long min, void **entry
>  		break;
>  	case ma_overflow:
>  		/* User expects mas to be one after where it is */
> +		if (unlikely(mas->last < min)) {
> +			mas->status =3D ma_underflow;
> +			return true;
> +		}
>  		mas_may_activate(mas);
>  		*entry =3D mas_walk(mas);
>  		if (*entry)
>  			return true;
> +		if (unlikely(mas->index <=3D min)) {
> +			mas->status =3D ma_underflow;
> +			return true;
> +		}
>  		break;
>  	case ma_root:
>  		break;

[Severity: Medium]
Could mas_walk() here return an entry strictly below min and skip valid
entries in [min, mas->last]?

Relaxing the guard to mas->last < min lets mas->index < min <=3D mas->last =
enter
mas_walk(), which searches for mas->index rather than mas->last and returns
*entry without rechecking mas->last >=3D min:

CPU0 (RCU reader)                 CPU1 (writer)
ma_overflow at [10, 20] -> valA
                                  split [10, 20] into
                                    [10, 12] -> valA
                                    [13, 20] -> valB
mas_prev(&mas, 15)
  mas->last < 15 is false
  mas_walk()
    ma_dead_node() -> rewalk 10
    lands on [10, 12] -> valA     <-- returns entry with last < min

The same regression occurs in mas_find_rev_setup() under case ma_overflow, =
and
without concurrency when mas->index < min <=3D mas->last has not been walked
yet.  In both cases, reverse iteration violates its min lower bound and
silently skips valB.

[ ... ]

> @@ -5660,18 +5680,23 @@ static bool mas_find_rev_setup(struct ma_state *m=
as, unsigned long min,
>  		mas->status =3D ma_start;
>  		break;
>  	case ma_overflow: /* user expects the mas to be one after where it is */
> -		if (unlikely(mas->index <=3D min)) {
> +		if (unlikely(mas->last < min)) {
>  			mas->status =3D ma_underflow;
>  			return true;
>  		}
> =20
> -		mas->status =3D ma_active;
> +		mas_may_activate(mas);
> +		*entry =3D mas_walk(mas);
> +		if (*entry)
> +			return true;
>  		break;
>  	case ma_underflow: /* user expects the mas to be one before where it is=
 */
>  		if (unlikely(mas->index <=3D min))
>  			return true;
> =20
> -		mas->status =3D ma_active;
> +		mas_may_activate(mas);
> +		if (mas_is_start(mas))
> +			mas_walk(mas);
>  		break;
>  	case ma_root:
>  		break;

[Severity: Medium]
Does falling through to the active label leave mas->status as ma_active when
mas->index < min?

When mas is in ma_underflow with mas->node NULL at index 15 (on a tree with
[10, 20] -> B and [21, 30] -> C), mas_find_rev(&mas, 12) activates mas and
walks to [10, 20] -> B, discarding B.  At the active label, mas->index < min
returns true (yielding NULL) without restoring ma_underflow.

A subsequent mas_next(&mas, 30) or mas_find(&mas, 30) then sees ma_active at
[10, 20] and advances to [21, 30] -> C, silently skipping B even though B w=
as
never returned.  The same status mismatch happens from case ma_overflow when
mas_walk() lands on a gap with mas->index < min.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D36

