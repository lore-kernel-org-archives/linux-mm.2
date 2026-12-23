Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66C17606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9ClB5pR
Received: by kanga.kvack.org (Postfix)
	id 2A19A6B05BD; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 279596B05BE; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18F006B05BF; Tue, 22 Dec 2026 22:22:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DDC776B05BD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 56A46160523
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:04 +0000 (UTC)
X-FDA: 85573798968.01.08A2F70
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id BE8E218000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j9ClB5pR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996122;
	b=h75Qv23bXqCgxLWVwtHMexx3fLf1YtH3iqBwrpNcMwf5KJvXOaF7cZvyl8xWoFmSnfFZ+M
	K64Pce2J9c+OapLaGdPHMvV7/Xklof9/XCjWUtJgdHARKjzy8IPRPGjRnXos+6yuXooEoY
	onY4JtAxBWhVHo61K+Ki1mic9QqTgXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996122;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7f0IhfpLI3eJ+soJIasM8NhefcOxlaGGcb9id/sO4K0=;
	b=n1JLd9MCoBwQxhzq7D5/fcDCxGbruFCVE4c80wmkddPJBT9xIj6zaRc4cFvxoC8hOzNGcb
	oItxUplfuRrZX07FUinpKs+IH096aY1c9TDKGTb96hRgO3pW6IKp/CiX1YauiUa3ecHlNy
	wk8ktXaT7M+YyXFSSYewXFlCd7simQ8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j9ClB5pR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 190CC60A6C;
	Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7465D1F000D9;
	Wed, 23 Dec 2026 03:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996121;
	bh=7f0IhfpLI3eJ+soJIasM8NhefcOxlaGGcb9id/sO4K0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9ClB5pR7PYCCcYblp8RjuC0ou6d9byxAN6/dVTQhNPYPH5cR1RWocTBZip3XoSFa
	 Es4VDtyFuVu1KTZe2TUGCKYxRQnIJb1QAH9LIjBu5LErE98wb5t/qxLMWWtQcBHTwV
	 gjyOunkc0IbmXVW4o+3GSxU0RFWHII826yc25gntaaConAFo8tYuISTIAEq0T8kFr9
	 q8jzj6D60kqtUtnhrdWSaiEZ/iiZenl8CNbuFjKO3Tkt/WM7xNkA4uwFr/jD8baplj
	 4M6JEq8967ALy+BmlydJ9IdVJLY3pAvC3ioInK3Gh4ZoFoxOHnGEKhWcI7+ts4VUTu
	 FQoa8g47cRIXQ==
Message-ID: <sashiko-outbox-285356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/45] tools/testing/vma: test VMA_ITERATOR() initial
 range
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>
In-Reply-To: <20261222031645.121343-19-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-19-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:01 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dqmyd58zs3xiwjwxzffa4c5opuqkmopb
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BE8E218000E
X-HE-Tag: 1797996122-24022
X-HE-Meta: U2FsdGVkX1/Uq1RXae5aS1T/KYt58ZwJ+GlyEHgFEahL+iNjyYmHomCZkJ3h8suX1IWdvoit58p4yHWyIHd5lU9kHX2XJkILMLrQWkjg7mjGWVgjqHJLbmjxSsI+Izrk6ZvKo9WP6zxbmG1lRG2TC4LX/m7vjm68jb3alDLK6hLUH4JR8UMOZYwRE8OIL/Bq8Htv8NvTZc9/nV1NRoQ1NIXMPa1svnVmH59+FLMiFBWMDFiU14ovunR2fspVM7zKbH1L86q5E222z/IwamPXX1pP9FcFDi07p/zQijHbIDuG9vMlkz1275OTVwIQNIJX0/NIVHAVXmAeR0r61QOJVt9YCZq/bHx2PhTyLSNbei8CUMseud3sOFHsgppq68HKXGlQ7uLGjEqQRVF/4j0raSmanEBvyN4epv5GS+Foo5kAIj2IAMpdu8gM364HGB+gxWsQwROAU+BiYRUSYy6WFiPpSfeGSAms8JHGPWXSjhNERC15pMOfx9smaba1JBLi2KvXdA5QeS7jGfY+bCHdeJ60gj532408qganB9+pLGQ8xfXBJ9S/kF3KT3Vz/eQVQeM/pUnMjAMg2O0h6COGL31X/8vDLsmfAFhhIYujxXdRjdmXeta6rn2IGw4Y+H8u3yxbC+R1Ta13fqAVvqFMEl/IX62BJqHqrPOVCo2HQUbrs7cvV9DpzJwhjj5IGQm9En4y9tYWO6nZtWaug2O4omJWE04s0vp/RSppMspFn3yVVoDoXr8ekrXQ+Y4PIXIv3VhWu1XHESBPR06AWu82uCwem7VhIeHuZIlGTgCXZxW1aTD2MihaeeMqAjtVNvLfzAAKlEcxX+Jex+oUtGOrcz7FfF3/Gzk+fNOpqn1Mfs7mDsOYf+4baki5yJfLKDRLBgGDB7sBYqhfLA2s1QyDHoclXdCA+cK7hgc9AUUp46Y+4eoAQaovsZc+N2eA0gPmAGlZO4m9SO7QDaULGSu
 rl+BQMzR
 BPnoxgXiMCR0YIUiedtb+w1r+v8hYwnYo5faXFjlbRWzLB0kvpa6eSL0VWyQ58yHbNdUhNJSkXXc0sp9lFxrv7tCsssolyUIcbypWDSuijcSFeWCWmdQFsc0fU/TOemO5q3GxVb3cgqJoT4ddOKP4nCsHu7S+gmP9YgW8HB+4Ljt4PXeWxi++RBwLVY9gyS05nphOiA7JQppf+VADLA8No8PyRE7JrzpKuO7mUaY9slzJPa80Jrc0lex/W7KgzpgTb7rUGtnx0uUP473loEnvVCV8TZJwtURoPAdS9aEPZ+VduYy7sYqzgUiTx6Mvc95mO465LdiLwY24hrVFVv1oHddfrAqiTP2dW/3SAuBV43F5Tr5UlnwvS6uUd+B+dGtYn/8QtnKG9zlTWMuiMzUcEjRgElgvG2DFfwYp5NyRvXNGz7LEQvT5N4tCswUWcGC5WWVFsJohSmTryGMk+ZJZv+B05i4npGNw2SVdvjfQb3gDJG+WIHIax6lW3YopTnnv1gwQspj1FgoqtgKSfg8Qa1u1bIMnEPcF7k7bwsuwJ2OHk0s3HzFXvNnoL6Tdz+1jyoHerV/o99vY97oBZGTSzyb1pnaK0EC3EVU3IMVdFWeMyWfWQMYPvEpUahJYV56Le56i8wcyHAI9zG+W6Inam+2j7hxlRjCoienXm7x7tOrVtcX/hWccvJ7MAZ2a36A7ow4CVbtLj3pYexQEzKtv0ShGBhIx23cer1JLyq8WYGfCwPLbBL2pq0h+Jy5kYwQnVpZMLgJ+Ehe9o+IkRrCYmina5uUuv4RzsIi60XhFPRvsHeJNzRVFCAzKZhq0ay+isco7E1Gm41OIVF66Lm+/pmcDivYY5RqLWUr9Un9KrrVNoczOYy5jt8UX69KaI2E7bI1K+gON77oLQ/w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/testing/vma: test_vma_iterator_init() omits max =3D=3D addr
  boundary
--

commit ed2df78221c4356a4c1a8ed6e23bbb1cdbdad849
Author: Liam R. Howlett (Google) <liam@infradead.org>

tools/testing/vma: test VMA_ITERATOR() initial range

This commit updates VMA_ITERATOR() in tools/testing/vma/include/dup.h to
initialize .last to __addr and adds test_vma_iterator_init() to check the
initial iterator state and range limit behavior.

> diff --git a/tools/testing/vma/tests/vma.c b/tools/testing/vma/tests/vma.c
> index e973e0a6d1a82..3480cfb8bce85 100644
> --- a/tools/testing/vma/tests/vma.c
> +++ b/tools/testing/vma/tests/vma.c
> @@ -681,6 +681,34 @@ static bool test_vma_flags_count(void)
>  	return true;
>  }
> =20
> +static bool test_vma_iterator_init(void)
> +{
> +	vma_flags_t vma_flags =3D mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT,
> +					     VMA_MAYREAD_BIT, VMA_MAYWRITE_BIT);
> +	struct mm_struct mm =3D {};
> +	VMA_ITERATOR(vmi, &mm, 0x5000);
> +	VMA_ITERATOR(vmi_clean, &mm, 0);
> +	struct vma_iterator vmi_init;
> +	struct vm_area_struct *vma;
> +
> +	vma_iter_init(&vmi_init, &mm, 0x5000);
> +	ASSERT_EQ(vmi.mas.index, vmi_init.mas.index);
> +	ASSERT_EQ(vmi.mas.last, vmi_init.mas.last);
> +
> +	vma =3D alloc_and_link_vma(&mm, 0x4000, 0x8000, 4, vma_flags);
> +	vma_set_anonymous(vma);
> +
> +	ASSERT_EQ(vma_iter_next_range_limit(&vmi, 0x3000), NULL);
> +	ASSERT_EQ(vma_iter_next_range_limit(&vmi_init, 0x3000), NULL);

[Severity: Low]
Should test_vma_iterator_init() also test max =3D=3D addr (0x5000)?

The commit message says the test verifies stopping immediately when
max <=3D addr, but both vma_iter_next_range_limit() calls only pass 0x3000
for iterators initialized at 0x5000.  That leaves the equality boundary
of the mas->last >=3D max check in mas_next_setup() untested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D18

