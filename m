Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 867AB606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8eHr606
Received: by kanga.kvack.org (Postfix)
	id 026FD6B05B7; Wed, 16 Dec 2026 03:43:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1A9A6B05B8; Wed, 16 Dec 2026 03:43:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBACF6B05B9; Wed, 16 Dec 2026 03:43:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7724E6B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:44 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 37A8AC0971
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:40 +0000 (UTC)
X-FDA: 85549207800.01.E074A3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9236116000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T8eHr606;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410618;
	b=U66lwq1iFWsQUASGz/xkvM5yitg77XyvBxi5bzZMwBXQ+lzF0u7w+OqQ5t3w/1rxEOL09A
	i52xQuto91zXSFoaQQLVlSKxGcuV5iSzzc82yDKZk1ygyPAhYfATf8wLX5kkb+lUa+I7Lv
	gvIQ+PBgxU2AKQWijIrWDg2zVXWWIfM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410618;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=svfbYpGp2AQSxbGa/GzRXm1IaxWFQoLhtDE2LaOdKts=;
	b=Vth/JIz1MIPrf+dpuSP35tRr+mQ7F0CxHVw7yJlLqr8iukSb5O491xElKFrU1PR8Va3qP0
	Qh4/UB/FUWG9vE0c77WqpMYzfNChnWOkF5VSs1Qwl+obN1absMH8CbZaU4F62q7Jicrv5V
	fV7hRn/jvleZTYccI6wKhCls48GT73U=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T8eHr606;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2521E61DE0;
	Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539501F00936;
	Wed, 16 Dec 2026 08:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410617;
	bh=svfbYpGp2AQSxbGa/GzRXm1IaxWFQoLhtDE2LaOdKts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T8eHr606/dpDI/W3NJF1oLb/iSs76pD+5DOotytwXF30KhDxxKoBIUWNfIBCcIjZE
	 tHAPpAgbQnIOoDb2iYcq6P9aP8kMc+S4QNjjc83NQyaYG7Qbtx4CQLfQ8awrTJNw5C
	 xXvVvN+DIh2QqknFDqb60Tv6pw2VvWL5AXhcLZqs4oa/ikNIgF2T0hJ0ZTSV5vBQXL
	 WT/HMaXBMlssQBrObHeMmyTBpM8YeXvXTuQZv1xv11em2poqdQ496HcltZLFhdFoPJ
	 kgbuAIpFnUvuY9BMcK2g3KC6T4GPgMEcgJWX9L8U6B4U09EQCx0G7mTrCJibbCnF4b
	 8Eeub0UNxaNvQ==
Message-ID: <sashiko-outbox-272551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:36 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 498wbs5ayx68nod899791c8ngr3kmxjq
X-Rspamd-Queue-Id: 9236116000A
X-HE-Tag: 1797410618-261948
X-HE-Meta: U2FsdGVkX19ZQPthYT37M+PvlahsC0nhdi3vTwSgdbJEoObIHJwxf0B6P28J6/6jhXzKkcxblFYE6tN3lckWuHIaQ/y5p9WR+8BjxzPaM7g0V5czOtkXpVRqU0ZUL9EY6BCJo0wOxWpK9jUGlmGKHZ9nisfjfxKm3YeOa3QsC/uBHMRdbLfSPzSm51+yGNJKUp2FJn0RupPOmOd6LJsWPyDziMm688bs3UkimL88nC9NSqOSpUh6wUIob97+GaC4hwEFykHLAI7B63UMlbtWydJt11JuMIEcj7NiMN9w1h8/gA7R+IV5Ma2r+2FRXDpsc9FZCRUVg4NdKUWEzv6EOGhckxdRvZf5W9MlazCWzaDLu2PdD3hlu5X460t67DJL881IjsMDIMvzSVvuycFlGrlCUXbXFzEie814Cl0k/MYTVkoI5eOwW/5OJBBi4nIvRWqC//SBsqcYprE93GCwOajZEkKgVsJ73IfcsdRfEDisIbK9atFDDYcBSdQxSBaRPNnAjWdR4AdhxoRC8zPVOhgZ28bzDMXrwZTlK8PGMx7v152M6fwBx6Z8uPBIKEcWTX9iYnbHoZ6khHkxhle3kYVEZhSUfGIS76v9nkEEdesqAppDovJyx6MgJHSme5u1zUf0ovTdxRUjZwHrbHEkGvUhylcr5LBVRTVeKsGEPxjVP7tWoIULkNVoQmPrmt7sxLvlI+r3B5Cydoy7JpSltQy+q4Ai0YR2IAvBOIhkB3Lf2wvj/opz8DDCTyZH5Nj9SaC5SDvCUwP8RkoyKChmy1HF4spGk2qVqEPtLpyYN8+LGuKKbBkTQlUhJ1wYBZgfUIBEUnAJ9wgNMHxnjcuIvf+JLNtmGVD0KWkMRMHRswOv1kCk0GVAsiATdH98Dsx/snjSvAG8JEEbHfBiNGzsULuahRIUiLIdNGUgMNoMMtSDe75PB8Y4ycJS5eeoSHF3pxyhHtmj2Pt+KVSXYhs
 6q+tq1kG
 W3d3Mq3mtQq1PBKxzhG3TvtWzMxCsECK42pNR3IfrtN8A4woqfiMb6zx5TGNpV+379LSiaiO1LU4ELePWR4mOtijpDJa6NKrbO5exOk20GqQ0RUNUGyjxo9KQhas/IiyBBb3IzTYh3DAF49kkujlH6QL9GnAx/gqcnUr1EmdxqT3RE6kJLIoeB0hH6dypxtAzVynZNJmHuC82LwkaNsUu1TqKHLk2FMGB4keRSVViieORNOp60u5LG79pWqksFbDg3p4TaW95WY3g2ixs4DE+6WJc03N3e2ozYdp07a5vz3kbBCobc65ul8jXxwYHLQYZeUy76vRHkCA+pGb8ghvCMf9j56fQ2oXNX13UsEljEOb3D8GLZQr+BHShq/vmKZ+HI9LHtUKxQQsnbQl6W0+JACGZ1Xc8KXswjOBp5okGt/7fRexUinbi/HN6oHG6N+rovw4gk+F5IVN3dP6OrzKQO1g6FPZvEFjiolzWjQm/5tSeIdZc+5a3NotWnri6Hn7K2KSvt8o/8e2MD4tLsTvxrtu2yqD+0MtHjxHiDs94se/D1LutFi8Dwctqtzax/GIfTYq/biVb9+RJ11vQuvJR5VXLHTq9DT1ju8/ceAFxAG0sep0rC9tXjKZsn/Ks9h9atfimjaIVWrIUYnZuTb7Wn6gRvZD7N1gKfOC9zq29m+YIqnmqVR6NVXHpLoWW4jbrEiNQ4mQBwTR8+ETvY6/FR3oTZRKWBYtTitbm113MHzuaZH9wkUuQoxq+CpezMyU4WkY/lPKTk/ztZP8HiqDglUtOXjOPwhn4VB/AwxeKjVnCvRU4ZXz51nPfdySn+jQ2xXRj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
- [Low] crypto: acomp - acomp_fbreq_on_stack_init() drops old->unit_size
  on fallback
--

commit 3fee7c0c43696b2bc58b4241a733277686c92b5d
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field to struct acomp_req along with an
acomp_request_set_unit_size() helper, zeroes unit_size in
acomp_request_set_callback(), and sets the unit size to PAGE_SIZE in
zswap_acomp_req_init().

> diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
> index 5d5358dfab734..6462fc46f4ec9 100644
> --- a/include/crypto/acompress.h
> +++ b/include/crypto/acompress.h

[ ... ]

> @@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct=
 acomp_req *req,
>  {
>  	flgs &=3D ~CRYPTO_ACOMP_REQ_PRIVATE;
>  	flgs |=3D req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
> +	req->unit_size =3D 0;
>  	crypto_request_set_callback(&req->base, flgs, cmpl, data);
>  }

[Severity: Low]
Does zeroing req->unit_size here cause acomp_fbreq_on_stack_init() to
drop old->unit_size on fallback requests?

acomp_fbreq_on_stack_init() in include/crypto/internal/acompress.h calls
acomp_request_set_callback() and copies private flags, src, dst, slen,
and dlen from old, but not old->unit_size.  Async decompression
fallbacks such as deflate_generic_decompress() already lose unit_size.

Once a CRYPTO_ALG_REQ_SEG driver uses ACOMP_FBREQ_ON_STACK() for
compression fallback, dropping unit_size will bypass the
req->slen > req->unit_size -ENOSYS check in crypto_acomp_compress() and
compress concatenated batch pages as a single stream.

Copying req->unit_size =3D old->unit_size in acomp_fbreq_on_stack_init()
would preserve it, matching acomp_request_clone().

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index c2320d72bacf4..b456ff12cecf4 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_r=
eq *areq,
>  	crypto_init_wait(&areq->wait);
>  	zswap_set_acomp_req_callback(areq->req, &areq->wait);
> =20
> +	/*
> +	 * This should be called after acomp_request_set_callback(),
> +	 * which initializes req->unit_size to 0.
> +	 */
> +	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
> +
>  	mutex_init(&areq->mutex);
>  	return 0;
>  }

[Severity: Medium]
Should zswap opt into acomp compression batching here without an in-tree
batching driver, a clear benchmark win, or zswap maintainer sign-off?

Across the series, mm/zswap.c is the only caller of
acomp_request_set_unit_size(), and no in-tree crypto driver sets
CRYPTO_ALG_REQ_SEG or batch_size > 1, so crypto_acomp_batch_size()
always returns 1.

Commit "mm: zswap: Batched zswap_compress() for storing large folios in
batches" still allocates four PAGE_SIZE per-CPU buffers for all
compressors.  Its Silesia numbers show sys time (-0.33%) and throughput
(+0.17%) within the 0.67-0.86% CoV, with +0.49% 4K folio latency.

Splitting out the standalone zswap store patches and deferring
compression batching until an in-tree batching driver demonstrates a
real-world win and zswap maintainers ack it would avoid adding unused
batching infrastructure to mm/zswap.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D6

