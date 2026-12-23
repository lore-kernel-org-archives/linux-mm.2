Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7BCE606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGdsXpUQ
Received: by kanga.kvack.org (Postfix)
	id C182D6B05C7; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B52DA6B05C4; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F3816B05C7; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6937E6B05C4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 879D680563
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:06 +0000 (UTC)
X-FDA: 85573799052.16.EC1AEBC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id B944B1C000C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGdsXpUQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996124;
	b=Q4+exO3tEF50+brSTxAXBIL5At8elgdW7UqT8aivBmhcpLAhTtg/yAhJzpu9hvjiGXDH52
	NNCRhPsyUsIhniC1WPiXhgZ7WIuP4Zu1uM6QFsL/FWYxB84fuHjg+d83kPv1hndHd0lz5Z
	cO4Tp9D+wy13ETEe089FGvzGIfJtBPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996124;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UFvfnasxSNzPZE/A/mufVxc/q4l7+p30SiPcHBpW7Yo=;
	b=N5CEDgL1aafiUqbB7EDYLEJjJum0z/ULBZTIRl+XnQITiAbwXBLxEdgAEybtCuZqETe/Mh
	k69Zc2sw/ZuUFNL9AneMV7sbHQIiuCIZ4P1ylXZvM2WMR1Bg8A4hYMUTGocRkbB+zWhFPS
	Mrb6yrV1yykU0CtFQUOH5iKpLj2KDj8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGdsXpUQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 131954029D;
	Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A0B1F000D9;
	Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996124;
	bh=UFvfnasxSNzPZE/A/mufVxc/q4l7+p30SiPcHBpW7Yo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGdsXpUQVIOAoPYlre23exDEP1pgzJMG4Gx6OUVoc1rtmI0qIglcJ0wTOmnd49bYg
	 pAdRn4crZXwHHAkCbi0f8UifXvbD4ctcHy14Fq/U2qxKYjGaHSL3hd4ldBaNZxZc7X
	 k8ICYuqyambhKa9fIRbjXyIS1zpxvFwwPnYJxl+yJZmUemv1kGf3rW8bprDQRMkVt0
	 VjKFu3xQMdrgruu6QHvU7+e7Px01ZGqXCNiamBjK5WY000/4IWrY+yWe6hvI7uLppC
	 P1bs3RHDM8z2Qahn5EJ21uAuCF42IbwmpMhXSbZFx/WyVyhGS9SeLfXWFJvPrNOjju
	 yfoYHLfBvN2EA==
Message-ID: <sashiko-outbox-285360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/45] maple_tree: test active state reuse in
 mas_empty_area*()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-23-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-23-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:03 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 9tkq965u9uob113mtwhp8snw7ow5osou
X-Rspamd-Queue-Id: B944B1C000C
X-HE-Tag: 1797996124-30551
X-HE-Meta: U2FsdGVkX1910w5bhgFLuGWB8JjAIabqiVE+nGQ2+LNL45qrFpJTT+ns6XT1PCcJC9tM5ddAP3AN5KUruiFdB3H3NCpoWgj6lmbBTLIkHacsRllIhXGluchvBiPtsGhC3/ZKyriI88SSW1QVXHLQZsY4/vEwMN2cVWlolxrSEYOT0Qdu2ACOprpaAQqXnlhXcX2HODSix4pCJVPm4Mrn00Vxa+hwxdJ4n3k4OIQOM76HAOX0enpd9QP/Ng5HdPV9bIMfkJpLGcvpBp7c84LjUJ9Urw87spC3q7ZIbT0jHJh26Ahnc1GeXsEDgWNXnb83NUNGVhg4St/ZBl03o8F7oZC24w2o7XSko91RKJPT8U7Geen60lhgo5GkHIqD1eKy9YKjHd2MCsKLZmQHcYFTG2LI9Bni2SClcHSc7qVqcH1Y5F9WZVa5rF/QVZVdXRp7uAjXZiXKAIjUlNWB1jsSks8HfPQeun6Oy55cghfBG6Sl3KD1nqct22nDzOahNi/6XYnGvjYC0tX70B4ZThtD9SrLYPBkjI7A9oj6BQpqVAWVJlNioXRQ2t+qssVafp0SvLKgjQM7V+bNGa60SxhjB2NgpvIuSbbWsG5r6FiVfGEyVfjj8K+gN6UUe4ZtK5U8jEASchb+89FvdTnHDmy1aWfjxEA4RRiJsp2n5iY+8lfrDjWxiKnIIAT6umHiDYfVrJYE1wGugkxEMEjJDya3AbXJVANNLArQ5GpjnbQqXytZ4WpZw7tJQFkqwp9IZaxLWvLoI0Lb0Pba9cp0WBwari+HovyuZdxBFo/dbeF9eRneJklVDz9A6PO4kIp545tgxXdrUM57y46aXA8ypUIbx08nzgQZQdXbYDE6tHqzID75aQDyc+vHkMJdSoPZmDeCq4LnDlM1858uwfyxemNWWBEsDq6WpHYmYFDCZrWJjHLi93m/5buur5qpS1LQnSyclkY14z6vdmTadsP8c3r
 JfFLaRR3
 8HEll5QZBYKpGBO1Dz3tC90Nq2ugjyMr4yL0xt+OI87s8XAGBQqX9JL2BlbVtXcvZpE76McwWM6mKJzHax0g4GyvYhziGynRpW4IvtAIVRPlePpNQkVkrrGv6V9DBP0clZ/zbpdYFeZ5ZfobTKmLo4FvB2GDyIVR0JGj0KkQCZl9lFnIFe8ScmbusdCKZC+7ayq7iNQJ+VuCUpIDBEiXtR/xVKiboljPsvvTS3rlGF3Q77nRDopno6Zw2rnMpqXJ5jvkf2kBY2ErFKR4C07DNo/sHXFwuIgoDxIaHfB+hUMp44d0CW1IxLCvbJ77MtlsHNOkbjjjMdnSur2htgTA6ARM3dN3t6J+iWnM3ZQjsY55F1qnLq8Xx8ogj/Y2U0nX2DmgU79bqgnmOYDizgsNkgvCqEYQo06fkeFmeN6WQ/vZdDrGmVwL5Dx8U5vdIYVilYrj6XfA0saYaD/hbYe5xUk/h4v/vx2wMuxIx9DzTHOE0OaOadMPExktvDp6RqIUYFsS/Roye8udEDCDpwCpZ6YIx/7jdwnmMskD+2J+c3NvUOA2l6JnPbbiTcOzTa7ZfZPRdgD0rcpQQvHhpH0KwCphO+Cn370y/oYgwaVLNH6PsfGNm36Xlho8rpGu7fs/jCdXxTLlWVp5zgo5r7Gd/G1LgTKG1CDwJhOGBatlmkByiTJ022pEJAt+GrB3klN5iFdAeGpuc6SNOE1JyG//uMyYAX/lEB0E+3j8HFKYVNKYxoijd36Ewiumki6LhJdslh9gRqpk/POm26t5/QRPvzudaYS0pEeEXHmkI7M9JuDYi3d/MyJEBloIeIoQCZNxEk/sC9E7jpezVpiqgRyXnK8WIMzyn7Ypv3DzJg2TbguvDrfS/Ez7om1QUerLIv1QwfhVng9XFMyEmzQg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] maple_tree: unused mas_is_start() macro added in
  lib/test_maple_tree.c
- [Low] maple_tree: mt_validate() called after mtree_unlock() in new
  test
--

commit ef11acd44b600024951959c473e98898f282fb73
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: test active state reuse in mas_empty_area*()

This commit adds check_empty_area_rev_resume() and state helper macros to
lib/test_maple_tree.c to test mas_empty_area*() active state reuse, reverse
resume, cyclic wraps, and paused or error maple states.

> diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
> index 36b315a6811d6..5218b9e02651d 100644
> --- a/lib/test_maple_tree.c
> +++ b/lib/test_maple_tree.c
> @@ -56,6 +56,13 @@ atomic_t maple_tree_tests_passed;
>  #define cond_resched()			do {} while (0)
>  #endif
> =20
> +#define mas_is_ptr(x)		((x)->status =3D=3D ma_root)
> +#define mas_is_start(x)		((x)->status =3D=3D ma_start)
> +#define mas_set_err(x, err)	do {					\

[Severity: Low]
Is mas_is_start() used anywhere?  It has no callers in lib/test_maple_tree.c
or tools/testing/ across the series, and it shadows the static inline
mas_is_start() from lib/maple_tree.c when lib/test_maple_tree.c is included
in tools/testing/radix-tree/maple.c.

[ ... ]

> +	mtree_unlock(mt);
> +	mt_validate(mt);
> +	mtree_destroy(mt);

[ ... ]

> +	mtree_unlock(mt);
> +	mt_validate(mt);
> +	mtree_destroy(mt);
> +}

[Severity: Low]
Should both mt_validate(mt) calls in check_empty_area_rev_resume() happen
before mtree_unlock(mt)?

mt_validate() is annotated __must_hold(mas->tree->ma_lock) and does not take
rcu_read_lock().  Calling it unlocked causes mas_start() -> mas_root() and
the subsequent mt_slot() walks to run rcu_dereference_check() with neither
mt->ma_lock nor rcu_read_lock() held, triggering suspicious RCU usage
warnings under CONFIG_DEBUG_MAPLE_TREE and CONFIG_PROVE_RCU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D22

