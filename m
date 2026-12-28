Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CF31606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 11:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPDLJaMB
Received: by kanga.kvack.org (Postfix)
	id 4AB6E6B05B0; Mon, 28 Dec 2026 06:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4837A6B05B3; Mon, 28 Dec 2026 06:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BFF16B05B4; Mon, 28 Dec 2026 06:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E13F66B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:23:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 592831A0620
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:42 +0000 (UTC)
X-FDA: 85593156684.09.4C9DF31
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9353940015
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:40 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPDLJaMB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798457020;
	b=ZGD8wtAjJjqieUmN26eMeVrub3PiLTx+FGDqz8GUgVA57bSikzW7RuRrnM4hI0aUiG8IWw
	unTGDNbxlOnP9CbLC1vgYt5mkeSR4x26OhRnnZl7J5y9io+BMdjPFvG72wlfj0E8zAnMvb
	JrUhWm2+Qw2KyrMX7BzKmSN8FzKRbUk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798457020;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DCfagjMANbWWcEC7Qibf7SFYYcFinLpV+YsuWBJ4mzc=;
	b=yJ7dRl3fU2DbDXBAkff++S4+WEiYaM4rlZtJgtN6Ajw5A8ywCcrU1wLYMG60bhafGyb1VC
	nNOM4YFg+aLxo88jF2t37mqcAzdPt0SN/ctWPW94VoJxjFZsgfCqgjz1QWAYc17oWFyWv3
	EV0iM3Oh6J4EayRyh1DAquRvSgNItF4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPDLJaMB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2714E60DBB;
	Mon, 28 Dec 2026 11:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463311F000DB;
	Mon, 28 Dec 2026 11:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457019;
	bh=DCfagjMANbWWcEC7Qibf7SFYYcFinLpV+YsuWBJ4mzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OPDLJaMB0UzhXzHa9EC7mDIelD2HXmBKZ1/RDMfmffEmtdRPoh0KofK8tWMZGDf+d
	 6C1VcQxR1znLD1Nk1IV6F0Vocnl5zMOpNvqCRKJfqZWudw4DnB71bK04NmjjklxQtS
	 LJ/u8uAovou1vL8isFfcEQVSVXObSXYhEpKBE7AFjpDack3qJqW3P73pqV42XB6gvH
	 sePPV0xs2EhLkgyZQWmKHjW2l+U61E6SqOnFguE7KWklTpRAT9H+sz/YNy4hq06pGI
	 Vlmz+GCFXjtiTj9i29E1SNylAK2bXVdM0+PPa1lDi/nPUfRGdR1PY/xyZETb3BpGsB
	 biN4AN0FjlC+A==
Message-ID: <sashiko-outbox-290302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/10] crypto: acomp - Add trivial segmentation
 wrapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:23:38 +0000
X-Stat-Signature: geturdbd6wuc9p6thiener7tbbjkw966
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9353940015
X-Rspamd-Server: rspam07
X-HE-Tag: 1798457020-939894
X-HE-Meta: U2FsdGVkX19jCNcxj5ynVjrPHcYgZK36TB7BbE67KXoWlCqFQBaAlXih9fWkT2VlY9NXmyPoCeUNwlxfSMjuXY2lwSbyTaEqnlC60kfzBeziqlOSOgoeff8vLSt0jBTRlYQKiW/1wAp8aoilDEBye+P8dxOimYPnnjh3WwnScv34Maco+YqgP+TgvXzKDDLGfFouLpHHp+7jQpPv7BeeO/ugkybSKSRHnHxfSwJmsGYhJcS0Xn/RkPwZkOb6bbQJyBfzHrHh+2iF99o75qompzOdtKGVTGAwgU5PfmY+GmipAZIRxCus6e4kl2bMo+pKRP6fGfhD6Ajyufp2IB03nDIRPB+i3nvjJgogUnCFaodq1yIPtKl/E9eeRzPi1ziEQXgBN7Z49X3SBkANBAXpvPS/RRaMEehcw2wmjUutYUEPo+Wk7f998mJ3P1SIA3IAwKw/dEWKdiSH4vRJUQ5FkWkq8fcWDDCgOUSWJmr1TXe7BBMiABAPGw8A4mHTab4bRyE2JhPG64DDa/H+GuzOJ+2s9oybUYBpgT4LrhE2rW+rQME4Wv8QIVeS6yZ5RSBnZuHp4jPR5bmEZ6hKC+aDJjlzNUM8LXQF71z23tCBcMM/8VMVnYuP/+Uof5PFx32SoY2UPmVJFrndzBIZGIwEEXpU04Y5jwYu2Av425sXWD+UM3I3KdL6qI0dG1/WfglKpJF8FTziSzwVTHCfgu3Ejz8sezd6f6WFQNyk46iMiUtnVAwSFBk4PD0Qg+t2ev4N9iE1J0aANoPuBHcQO3sI8oNQ1LUPx+CkM61GAXZnBaygee4LiUMeohQEZgR6uhVIg7MGRqHOumYfi0fB5OBvw17teFn6NJ16gPQzlYiwLLjUqi5+XhvQh6WhkkV2GYTMj+X9zXwlR65JnKxRqLqFKTCMJr2Fmm0dCRGkeKpTvMIjoF/f189WJeg/UkxE2/j4X/62xtPTyCOEp4NyToS
 svLMF6NS
 pHJze5ycu3UXc7DOCjmXkG8g8RwJ9n94lCYOm8rmtHh2m7erB7ZPVlDkbu/nFim/UH6BrbgeF3EysF/6ShTqAGHOMszS2lyyquEmkdj203vDc+WIZ6gDAWUiRYWjNREK4Qo1KjyxI4GK5Gu+P+b/I6nS1lMlKLoS733JjSbNFSITqyjo1m4OrpwTkQ9vuunFG2IRox+G5kik0WxpQ5TJzKHNSqG4NHPrTtUnRfgdAWjuSMsYxVuQap9rzCo+UMloB7szCJctCb0LwSV2V6S8Nu9cpXgiLrwPQPCcv/SCBnYdYqsDYCOhT5OEc4+yYMVbNod50vNh8BteghnCat/HkPljkQQcXQovUHhrU5yMSN7VYeLxBH8doPdUCJuwfQNTAuDzxP5dl5HOxKwH6VvAw2YTx9OxROK9/oLZzk+BE1qSbvMT5f/qaZovmfbJ70jFonRU5WCzmk0v1/HiFBs1jE/ixppFsUK7l3G0LeNLSH183pCjl8iwtlFvTPLGdn6PPjRQNhY4oOYMFoF7p2FIl5xGG5JQItn5MguAg58xqQWVMQQfDkKWjtjfZvK7jeUheR02Bq1pVi3iaQHFgNz+leowJTPdbf6f1YE5JsNf28K5sSUHCQD3NvdVYeqqqbQLRr4bcxQbc7gdJ7nI+dgyf6APM50FrlmVxyiwR2O70LAcVYk+2I2Yrv2+w+L/LPmbF+xH9nLCsAMTBD/d+o74NDsPpkgvlo4eSELbFuTCROG1q5Erry7X+IsnNNwL4PB7HPSoFswSWLvmmO8E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
  -ENOSYS check
- [Low] crypto: acomp: unreachable unit_size check in
  crypto_acomp_compress()
--

commit 56369f2349d09d59ae45b41f1aba8469a04832c6
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Add trivial segmentation wrapper

This commit adds a single-segment wrapper in crypto_acomp_compress() so
callers can use the req->unit_size calling convention with existing
algorithms regardless of native segmentation support.  It also marks
hot-path helpers __always_inline and adds a req->unit_size guard in
crypto_acomp_decompress().

> diff --git a/crypto/acompress.c b/crypto/acompress.c
> index c8b4b8589769e..738e7fcdc955e 100644
> --- a/crypto/acompress.c
> +++ b/crypto/acompress.c

[ ... ]

>  int crypto_acomp_compress(struct acomp_req *req)
>  {
>  	struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);

[ ... ]

> +	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)=
))
> +		return -EINVAL;
> +
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
> +	if (req->unit_size && acomp_request_issg(req)) {
> +		int err =3D crypto_acomp_init_dst_lengths(req);
> +
> +		if (unlikely(err))
> +			return err;
> +
> +		if (crypto_acomp_req_seg(tfm))
> +			return tfm->compress(req);
> +
> +		if (unlikely(req->slen > req->unit_size))
> +			return -ENOSYS;
> +
> +		return acomp_do_req_chain(req, true);
> +	}
> +
> +	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> +		return -ENOSYS;

[Severity: Low]
Can this final req->unit_size check ever be reached?

Because acomp_request_issg(req) is the exact negation of
acomp_request_isvirt(req), any request with a non-zero req->unit_size
that passes the -EINVAL check above is guaranteed to satisfy
acomp_request_issg(req) and enter the preceding if block, where every
branch returns.  That makes the acomp_request_issg(req) test in that
block redundant and leaves this second -ENOSYS check as dead code.

[ ... ]

> @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> =20
>  	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
>  		return -EAGAIN;
> +
>  	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> -		return crypto_acomp_reqtfm(req)->decompress(req);
> +		return tfm->decompress(req);
> +
> +	if (unlikely(req->unit_size))
> +		return -ENOSYS;
> +
>  	return acomp_do_req_chain(req, false);
>  }

[Severity: Medium]
Does the early return here bypass the req->unit_size check for
scatterlist and CRYPTO_ALG_REQ_VIRT decompress requests?

Segmented batch decompression uses scatterlists, where
acomp_request_issg(req) is true, and software decompressors set
CRYPTO_ALG_REQ_VIRT.  Both take the early return and invoke
tfm->decompress(req) directly as a single unsegmented stream instead of
returning -ENOSYS.

Moving the req->unit_size check ahead of the tfm->decompress(req)
dispatch would enforce the intended contract consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D8

