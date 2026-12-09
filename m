Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67F4B606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXeBhZWd
Received: by kanga.kvack.org (Postfix)
	id 14DEF6B05B4; Wed,  9 Dec 2026 13:21:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FF1D6B05B5; Wed,  9 Dec 2026 13:21:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03C126B05B6; Wed,  9 Dec 2026 13:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CF42E6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:21:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A429216047D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:21:36 +0000 (UTC)
X-FDA: 85525262592.03.0D90D7D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 00F52C0019
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:21:34 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LXeBhZWd;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796840495;
	b=liBE4B+ywKISBGl0pvj1SLIF+iO4Nqd8G18MhHSdiIvWJUpgKHpkBVEKozDm4cETP3UgL+
	gn1hQqi6CBSEc0MQpTKa0tVM8w9U69m7W+n2B4lVaxJ1F4+Nt54TKvu1GYfZuUw0q/Zci6
	O9hb4u4oJYUFJiYihXX2kTsNz6cngFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796840495;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qVVHmXezO7XR3EgC+5eel2/9Te0nqKiO82FNi8nTJI8=;
	b=QPidgL66Nil1Ph5wKSRyrsY7ORbxZDCXp/x5xLOL5bH6ns/mGXqCPUrfd7DcxcFcMC+UJn
	tPT49fRS+XwwDbbeJHrMl4mL1FRuivfV0R0f1f1ArJ4ARd+2+FJrhvK+5szZEif8WkJRJJ
	q09At+N/dTDsF8Gse6BzZJ+h3yYM608=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LXeBhZWd;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D7134022C;
	Wed,  9 Dec 2026 18:21:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A26B1F00936;
	Wed,  9 Dec 2026 18:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840494;
	bh=qVVHmXezO7XR3EgC+5eel2/9Te0nqKiO82FNi8nTJI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LXeBhZWdoCKlbsQ7z6RMS9cP6O4uCWlT3Yzsj/nnk/2r4T9e6DXSwhlnUCQJS5d45
	 nQqgMVufpbcOjowZurNvGcgyGFeYQAHsr9k49loxQL+q5EN5GXOUTHzlPHBsGtFd9G
	 E2YoCxCCTalAVMg8gc9cenXzmO9gE6sNrIIvn8J+QIAEqsNxk7SrNCJO/rJcuh/n61
	 jX/56hks+ywC8g1BhbW78RylfsZMwTZV5RZYfU5CDKtD4kyUUspwlZRnczQN8VyqP7
	 3baYSgsrihLnxZWP8BT/su+2NCATMEv6l9D3UoZ+gF1/iI4XA+u7nMkyjnonpLMDZO
	 HsK8/XSbC8QZA==
Message-ID: <sashiko-outbox-259353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "SJ Park" <sj@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Enze Li" <lienze@kylinos.cn>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org, "Randy
 Dunlap" <rdunlap@infradead.org>, "Yu Zhao" <yuzhao@google.com>, damon@lists.linux.dev
In-Reply-To: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:21:33 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 00F52C0019
X-Rspam-User:
X-Stat-Signature: hu1cymfk3g3zxfs5d1454crtaekqac37
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796840494-584738
X-HE-Meta: U2FsdGVkX1+8R6XJADslkeLqlnvCDrTxHKqx76by4mAQhd4H6MX8ZjbMGM66CVvvr8a7pEc78ZMGuux8H8ITDyOHUSrlDjW4uWxri6NUcX3itpWsD281ziPMfWRd5epLd4dgmHNN+FyR2r37nhvjr0XA6/TliwB//RWzhQQURoe+/x2S0jM2GVRkL60mWUE2WMYlzhGkGvo+e0+gOV1orbjmU7dZzc92WetpswoaPzc/03g5RSvEI3ug5MbEg1xkOVzddhde4/fQipgHc19XmA+oQEXBHcW/I0tBrYAkL8ODHsKEGoH+VQCIAJRYmNkQ++uEwSmsp9z8n6ksqVVZF7ff14QNhbR1honHpyd6easxiQVyRgnH6H/ehGcKv2xExExdhRANFnfWTe8GChoiqUASkcIQG1AnELlIvW2nX0Ske8ZKAhHikcYMUhi+Spn1dJq+Z3C7B1c4NncLWVc0jcpEdYvtRz5yTV8QwIapa8AxMtDZo80sfKlEyg7ox+VmlGBRwRmePypYDUGoHZMneeXBsyjD/3Uz0d6PN9VPWg0FsQFZ6i/ozTaEjRuz/qCllUzjFhk3GalSC8MyI/y0ZlPUanxh/v04UPQMZelA6oZppD2qoND56NkcxyqB0xVwKuIE9p809Z3Hnk2yHwczZT4vs7sCwGiiFThLbDFaP6RPqzhUL6hE2o15UDyamSLBglDiodVAeiEIjmIxO6WrBK++A3b9rRE9Dml2t7yvXq0xB+mK8RUhX/mzJJH0gHe2cFKPlE2HX+D3QnJK8KT1zyPjLo7BjwIHkQhtPNqzMsbXokQHVMWkUGK/4hmq8AT14WuTQG9OjtbyM4kjKBV4EHjeHHhWfd3/NXsIXIQjUnpOnseUHgqdDphfEwGRnO8Z2CGuWRcP15ACVoNy0oJpbzVwuZmwFIxreZSYMrHcQYGGRvFYwAz7PtC/szykoVJgnFxw7txy8dS4xk9UhhF
 6EH1IFCE
 Tb9HPFHg06A0MSyJ6XX0S+2/gooQB5bUyhHifOs5496fziDU7Pnhg0Q6ADcEFeALE9ggGdXkFhS2Q9sjOa7XoBQWast/GBaJBDLSf5x0EcBMTjhYUgywFmhR8nkxMUbPCE+JsGTz+/XxrcMvd2Qu5+4MqG0/elFl1eNxcV2yf7aMYmxIf4rY52nJBYiRDBSYkrsbECGgZEY/RVrovCgVl3/mfmv0wWr5f6B3hPFX/o9gocCXOe4OFqt6Ihf78BCb4Lqb3eBNHRzA/lASotQoN9zJcqzyPyT58ioyoqibMM6DzahxAYyIDQE2UNJf7ZuPrRpofwmfGQSAzCXz3GnaOKagdt3KDSOAhQUR90QaTiLZg8d6UlLk9OgJDjTd8bZAzOzETrVuSJJ4Ch0m4DMmf22xKrDHCeMKcW+jS8CzLP5rYj+TIPVINkdAFucW2uDOUIZUb4AL+hpaiatOGSYzaBw3kLDYTdh9qAzxYy2iZwKTDPPXDspgq5V+Gawt211PB52fUYPzd6XITLdw/G6ntxiOuzw1w6HVCT2sHCXPFPVqYAfHHmt+XWxkn0hAyFzRNj5SP84vV3Ku5cWDT8rOyvqKdfbdhPYG+ZFpW10dvhtjiyj6Nn0N+BLW2tQcglS3xZN/XbjLP0+Am0roQZ6lcwHTzyYTqe2Fq/sYkaoXTrVwK0E7yMnFWYlCuyqKtOpC8ziDbxGWPrUnEr8J4vFBo5xl21IMzqSX8EKAvTR7lP5/RpHIqi8r65WhrVf8Cgspdi28PF/zGu8J2SRk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: open-coded page-flags and MGLRU internals in
  damon_folio_active()
--

commit e5396a64f49f4946ff16d42690b33ea4fc1823d1
Author: Aveline Noir <jm5905938@gmail.com>

mm/damon/ops-common: make active filters follow MGLRU accounting

This commit replaces folio_test_active() in the DAMON and DAMOS active
filters with damon_folio_active(), checking MGLRU reference counts for
folios on a generation list and PG_active for classic LRU folios.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da0..da63f23ad1e14 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c

[ ... ]

> @@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
>  	return accessed;
>  }
> =20
> +static bool damon_folio_active(const struct folio *folio)
> +{
> +	unsigned long flags =3D READ_ONCE(*const_folio_flags(folio, 0));
> +
> +	/* An isolated folio can retain PG_active for putback. */
> +	if (!(flags & BIT(PG_lru)))
> +		return false;
> +#ifdef CONFIG_LRU_GEN
> +	if (lru_get_gen_flags(flags) >=3D 0)
> +		return lru_refs_is_active(lru_get_refs_flags(flags));
> +#endif
> +	return flags & BIT(PG_active);
> +}
> +

[Severity: Low]
Should damon_folio_active() live in include/linux/mm_inline.h as a shared
helper instead of reaching into page-flag and MGLRU internals from DAMON?

const_folio_flags() is otherwise used only in page-flags.h and
mm_inline.h, and lru_get_gen_flags(), lru_get_refs_flags(), and
lru_refs_is_active() are only used in mm_inline.h and mm/vmscan.c.

Open-coding raw PG_lru/PG_active checks and #ifdef CONFIG_LRU_GEN in
mm/damon/ops-common.c couples DAMON to internal MGLRU flag layouts.
Moving this into a helper such as folio_test_lru_active() in
include/linux/mm_inline.h alongside folio_test_lru_refs() would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-mm-damon-a=
ctive-filter-mglru-v1-1-b58d16ab3f76@gmail.com?part=3D1

