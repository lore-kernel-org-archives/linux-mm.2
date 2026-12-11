Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3F00606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+tC8mrG
Received: by kanga.kvack.org (Postfix)
	id D27176B05D2; Fri, 11 Dec 2026 10:56:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFF186B05D3; Fri, 11 Dec 2026 10:56:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCDBD6B05D4; Fri, 11 Dec 2026 10:56:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C95D6B05D2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:56:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AA6F41C4474
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:56:03 +0000 (UTC)
X-FDA: 85532153406.22.CFB4697
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 114E14000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:56:01 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K+tC8mrG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004562;
	b=l+At8D3v6Pjvn/Fox+E76f/TpVPxW+YcHrWxiPovgEUzOdiLQfHFN42NA95wRjHwqIM5Hx
	u+frYblLR3+jXz+OrhxItGK42x7vf/g2ShKjO0jQhdo5tojcUiI4kbu24g37l5u/hSZDK7
	fMbAufTq/3ScKIwVAXFHBskEwMSSmfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004562;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CCK7iNSoQDXEfJu0uU8NZkP7VphEsrZIQhhvhPCPZ4Y=;
	b=0fpzf0Ljjrw5hDjSskZ1j9xJQ8JjYhz489AEUMnP/zm8mXlWGXCelBoOry0jvvuOskPCWr
	oXjoCVeGdJwsL/bQ05LRyufAYWot2QVYbl6dRa5fdH9xyGpDH2M+Ni0t30t4Zi81yWEbY5
	O0VF9CvF7Uzpk64HEv/EP6g8E03o9iY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K+tC8mrG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6616F40335;
	Fri, 11 Dec 2026 15:56:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4691F01563;
	Fri, 11 Dec 2026 15:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004561;
	bh=CCK7iNSoQDXEfJu0uU8NZkP7VphEsrZIQhhvhPCPZ4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+tC8mrGiZXWs+Ff8gWzWGlaOlkDUxsvYI904GyDm8mNPcTIQPgIuKoXDummnw3PG
	 OsVEbT1FJFgRoS3f/fsRTTO0uFBpTh/9P2ZrVkxrXOqO4Vij7fMwtihRAO9jBwFAE4
	 eD3ZLDDsfeTwJEmabeJ7MJWOooBwQ5LCbJP80FvVeassj3o4CKtRlTIhogAuOAaOJk
	 ahqSvpuMSug8H1pHNXjDyjBXSL1jE7ZAr/RVHkiZ15768wiI7q7tdygtjSH4hu/GZ0
	 7+vuOhNv9X6xA3cUyHAE9jq66aOevys5b3OXargxPR6+7aYlKnkKTRujfDdsVjD1yv
	 J82SFFTOLbq9g==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Fri, 11 Dec 2026 07:55:43 -0800
Message-ID: <20261211155544.94411-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-3-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1ah3k8zwnkf5qmyqkbjcibknya1pms16
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 114E14000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797004561-487529
X-HE-Meta: U2FsdGVkX19pPRyXMHU+Vl9Lug+o21gXjTvd9LEurrlQfUCH71HybKnHYfzXLDOXZ0IH+mNK+N9KnX/ahQ4DkwHaVBLbglpnMxZutVTWz+QZngWPpscpZGVY2tgFxku2d6/bxGHSwbE3V7cVPPyQz9EoVLRR6FbJ8Io/xST+AZbzHMwfeX9c2HTTgz97+s/MbL2d3ZPaUHDi3aZc8CCOdHOlSwIcgu3nEHrbhqLI6nv30LGHRhqDo/D4O3UaWFOn1YPj1gfGejpllk1SYo1Gzgr/17OkCjljuZrBtFpTX1ba7oAZbv+dVVC2TLmY1vtgOzv0HFahpEPtflOZcOAV4POs5gyJrTw4QolnVSkEeDvWy1mnQm7sWdAoJ+vrN0GY/u8udcL0Cp++LdgL++dqs6CaHOe9W9Nx37DI5hwdHAjWuSL7EVK/heW3/c8BC/iYmT4XC8Ui6MTTcuJjElF0IRpwUumZhTUaQYVyzizqdTjfXK87SCHoz3CdOq8QB0BG7HTJJ9K8b+cQ1vMhk3Xz8ZlgQJ1MAoEwAtiss45i2whrxvQS6ZLoockKhL6B7nabbZPDXP+Ryr5T0+5Fq6AI+zU+9/FHEM+WzU+k8Rhi6hRv3qKrN0cOmbfNnd1apw7a+/E9JeRqjfu+uEcP6jnuGZKCzaP1wq+707SXprXw/7VdVi4BSk97xmrvrbAGjjv8uQfVdBifRla8KI+mOoSKJQ/bnR/KUwshVLmhudtmuVI0wRXaVLwvXhmJCjIqqVqQn/Y/sFFHCIqO2staswDLTyFA3rDLdQPhNnwu/NolwwpX1hMiLespRCyGxzGws9DTY014lzunrXPbQdOdMZInN4ZBrDUeaTt4lAsfmoc3TAxsmr4rcasu2hmrSgWeSZ7XYbiFz0MYRLsyiuxaeXrkyalETdaL/h7p5ofz1cXz3Qld4qQ8NzvD4LoMNWXsBta/n7BMiSADiydA2+5LPev
 UHqT6WvF
 KKJa96tWaE0YmgMyfW5p1D0nQP2g7KthNalAwhPWluWMVhpVAHSejjSQGz7S1DqWlRLwPmMP3NCGMKe5IV8nB2CDownfChhdadfLPOEL+j4SN66ppQylkJmVbzxGln9++jHycz4dqDC8KH8miCWcHh+uC1jAzyLnxiY8vCXvE+86cmYSl1STE3YbAD1DvrH/Rc6fEmMWEjAN+qmGSTfF85H5jm+dJ4hLik6o8v8vrhfZfFfcZcspOQZg1d7erDKcHdCRPAaX2Gu5/WbuhAPcqrRO/dogsuRllXJThpYaqPaIt1LgfvbaxVcJB+vGps7VRx+FuYlsYQr6A8psmIiDknkaSXMsXFZYiuuD+xK05Yr4C0a8rfyNUPbk+k/i4gnrrJ2pMB0RB6Vah/otjvwj3Yhq9RyIXGpunQYs5Ps8in3sOh302+q7sHz+r3XqvzpyVsL+kZRW0lKhEaik=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:09:11 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_get_intervals_score() accumulates the access events of the regions
> by multiplying each region size by the number of aggregation samples, in
> unsigned long.  The product exceeds 2^32 once a region is larger than
> about 200 MB, with the default 20 samples per aggregation interval.
> 
> The wrapped counts make the score wrong, so the auto-tuning selects the
> next monitoring interval from values that do not match the access
> pattern.
> 
> Accumulate in u64, and use div_u64() and div64_u64() for the divisions.
> mul_u64_u64_div_u64() is not used because it can raise a #DE on x86_64.
> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
>  mm/damon/core.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index dad66a02d9cd..101d2ccef462 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2479,20 +2479,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events = 0, access_events = 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events = 0, access_events = 0;
> +	u64 target_access_events;
>  	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
>  
>  	damon_for_each_target(t, c) {
>  		damon_for_each_region(r, t) {
>  			sz_region = damon_sz_region(r);
> -			max_access_events += sz_region * c->attrs.aggr_samples;
> -			access_events += sz_region * r->nr_accesses;
> +			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
> +			access_events += (u64)sz_region * r->nr_accesses;
>  		}
>  	}
> -	target_access_events = max_access_events * goal_bp / 10000;
> +	target_access_events = div_u64(max_access_events * goal_bp, 10000);
>  	target_access_events = target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	return div64_u64(access_events * 10000, target_access_events);

Sashiko and Aveline suggested to restore mult_frac() and further make above
target_access_events be safer.  Could you revision following their comments?


Thanks,
SJ

[...]

