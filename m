Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E26B606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7cbks5l
Received: by kanga.kvack.org (Postfix)
	id 6E1456B05B3; Tue,  8 Dec 2026 01:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B8F96B05B4; Tue,  8 Dec 2026 01:35:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CEE66B05B5; Tue,  8 Dec 2026 01:35:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 017D36B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:35:06 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7E05C160B53
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:06 +0000 (UTC)
X-FDA: 85519853412.06.22B3C3E
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6D38040003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N7cbks5l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796711704;
	b=pO7qLnnFr+U9T0ofz9SjYCL+7W3jkciY4xoo2xtJvXUGzBvRB3qdYWk1TdnDKxohhbwE3+
	+EoiwReUfpGPxw7UwSfx/MVP4NSuX4y6/gEDjQ+J9xVl17MSlxqoQMlpaVKh1d7r+lvuIM
	bksnOqQjzzpsawmK5+k+0jfxYyao9ww=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
	b=50TeeEKXvLhdsmUJHREcfP1ib1MWnanrSdJINTaA3b3pM4wZyOKg8ZvQ/p1ay0d/Djab+6
	ocQZTUVuUTJqDYzTsSv52G+hBoT6Y+TSsgfw64k43NQyoT74YwI2lXqiajRLSmgezcUNT0
	DT/I7liETxuGX0pvVI1UGo07gvlPLNE=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N7cbks5l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso3294141e87.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711703; cv=none;
        d=google.com; s=arc-20260327;
        b=E1wWnI/+AqrC2q2g5ZUeqnFoRrGiyA1+4buxKf9QOjQU5Mqx6JYb8Wn5tK5lzIIA8M
         tpyP6jCzyKsia47uAyCQKRBlLfEA5G6deld+h87T3rCU9U88CwEMjmYANw7HMpNL6hjI
         Va+suK074WZFfDagQEkyLMCHOBxNjHP078N5cFDseoOyD2KseKUERVsGnOSE2xJ7UdaH
         GzWUCYiwBQSeIGV/2w7waAuWuKQBF8XukxTh5Bv7fxKU1ZVWTZkfXGTKwu6fX3gRZIOn
         cA5CNWy/PVu9ftVYM1QAkTz/tXxQfSm1vHaJr8qE/Bx3pAhVHLqLxtZE4aqySTWUg4KB
         HJ1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        fh=67+Ryex5H48Y+ib40NIZtwMry11vLJiUuAiu0X4yjVY=;
        b=aygtd9r+DJCxBI3OL+0KqUzOm9qx93nip76iSVNf+Cr0ej6AB71NZ1y1UBIsVhNEka
         QTCSrifdr0+z8TRBCpmC0TxJIBbcBMJW88V+lhAglHigqK3kwICay8G2DbDXjTEDUDb4
         koXv4B9gt62qWHIdxW/IvASwKfxZxTupK2KCRIDipiGXwlyn4mNPHTofo3j1QOQFqq8P
         oVauIIFV4Ip5elR+n9oBVOI61GByNMzDw483R0hRtbpj/hXxTA09exZurqG7jDYrWv+p
         pMZiFYO5H4dPpW16DoDCufN6ZcByHNHUX+k0s86r1BU60VCahMzzoy/cc6XzqTYa27aY
         KI9A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711703; x=1797316503; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=N7cbks5l4hEp26CiPE5/cGxusMH0kuAWr8KG2l5K2Pw2l7sHVCSLYy9SjYCmRkp1co
         6yR4SubkU4wCtXzijVbN6HcHgHUoJ9ndY22QAstvbR9b6357vZvV9ghmq4iYhQWs/mJC
         IaPUS2lnHh3vEqAM1lbhr7GR56dNrVyhJBGF+0XMOliKOPIac4rU+hmx0lJmnLuRVZwu
         2UamcDfO2xs+d0W3rsznQk8/XwQlHvEvsczYnwGj0PLWGHWweW6l4TrhUuISBNRbP+fn
         dAo7ZW+00EQT8matgRYzeaR+YRIGIDCaiF6t2ijiAX9EeAq86E5PEk8BTXl3AtxiMvPU
         XcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711703; x=1797316503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=CxoLQoXD2kExMXYUrf8bDnHRdyYqsYSS/+Vd39187udNNZk1DhnWzN8HBUN5JZhDgG
         1ZWwp0FR/Asi4Swf7FrGzj9a/URjpB1X4n/H25M6s2UjcUCEDkwQ//j46kz8VtgL3NoH
         dH2fxRb3e/wcpzyp4DnZN2TgHTm5TD+JlfOOg9DS2YC+LrLwycSeUaHOAr439W2SxbnA
         WuAuLH5yTwhB9LLTd3BhqNGZTQQlyj1qo868nfIaUIMxSknK+/LFt23B96tGQHy44Rqk
         9u1N28mb+mV/0pS7TIA8quGRkSiwErAO3UfbYUxr9ZV3N37uYLg8OT/dcW5YjaDKjEOB
         vlDw==
X-Forwarded-Encrypted: i=1; AL+hErF/IHMPS7rWYP2hUpPJ9OdMHAZteTRLvhmA9gReFvAGMqaRFRUmDAYQs3TRlhc7B84BE5GAnbMkqw==@kvack.org
X-Gm-Message-State: AB4q+uEG8CCkO8gZenXS/O1I4/KtMdVGaDTnK6LF1buffyNjA4nk5w8a
	6vUgP5WOxai3q1h2CsFAWjtU7JozheonNbl3RwWuxyospqTXJk8DJCtDx9uU3xnbZg7I36aP1zG
	mR6gsbgTBjISOCQq4La1lEWhLUBI2sS8=
X-Gm-Gg: AZFdTZe/7aj4OGVwo+49tizYQOY+2dVXnmDSp9cXRsvwd6tJmWHSGD7GqZo5VmXblw8
	TuUMfQ0yLon9Ozutj1a7tEqGZRmEOVXuYHsY3ajfPasNLyD0zhqp3LVIk74010Ub518ZDQwxhB0
	P+0dSE8A1+lNpVWFIPPapcrTMVtB2uO6qEJOWUNqZGjXjeJ1E8CGDNSF+aDofTgPiLOaQo8yGTk
	0tM2LiV3TTgWUIdDFtTIe584qG1TO5mhVPL6vbQ2Qw4SDldWfbE8N/a6TySFxowmpMqJoqNNwGQ
	5GEq1xoChMuQTF4SMeUA6Ia8lV01ySy2euQI8kUA7b25zZ12IeNZHlMpyt8bC1XOmHFYyNBYZDb
	MWM2dd8LceqimkYJqPY5oG/Ke0u2gdrYv/IrXIg==
X-Received: by 2002:a05:6512:32d4:b0:5c3:a0ef:e2a7 with SMTP id
 2adb3069b0e04-5c3a0efe4e3mr1248331e87.21.1796711702801; Mon, 07 Dec 2026
 22:35:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-9-kanchanapsridhar2026@gmail.com> <axcHGVsHU-iawF6f@google.com>
In-Reply-To: <axcHGVsHU-iawF6f@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:34:50 -0800
X-Gm-Features: Aa3M54oS-yIXLyOdfeaxiuT5ObddpTBJunrdZVMrfi6OqrOlJWEeQ4Osm_Al-ac
Message-ID: <CACpmpod+5phh_L9Xjvh-8Hg4wCvvwDLh=DKMpJb2iEUqOi1W6g@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jpy3cm1phbnruson5rj35gss4nheipno
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6D38040003
X-HE-Tag: 1796711704-411492
X-HE-Meta: U2FsdGVkX1/8KCMXmT77+ZuWL1ta5SDAYbW/53fKnhTFjxcawnfdXXjX7NKpOEVJAK51GPZMLX1H1ZoVdPqdq3TB4qQyJIonrBIQPu6QbVEKXpncL7UqkG0dSgeQAyZfRqiUX6XzXsDaxHHABVXxZUVvyvK9FFvSDt4tARSqAa0NNWlxyESPBDX3PsRPkpR07Aroq6TaJtP7cj6+bGUo+bm7EQkeeVJvLDUgwrQ/C1+TM9Lvvaw9iITpRP6id59XU1Y6gDKkB7ef13YXuPeQI925VyJJDpG438bUNVZFLWm6ujZHc5owpdjXH7BTIf5/gngKRPa4970WQPKFE5dzjIl3Yz8Yn8ZovI8OUBit2jgC3zQ8uwsYLipZtkyGEkGYgES/IuUxFUbdjnYVHOboE9WXWJeFtuqT6P+Nqk1I2MI2BExeU1jVQKQwFNout8//2J7PszDOCPdASggqZTEwK3pTYQ5Ayd0b7/+/VOmoJwaCLWPmLHBz4EQYOKAv/5DeqmkEpmqQTOil9EqQAd8F56ggmCRZAuZ8N5eIPBzYA8ISa2oeGFUe5j8hOIic5TnhUmq7XOH4qJW/wMdm6qOW6zAy3RdqgW5tP2ZtAPRVhCJCCrK7gK6hFei2NgA7zhV6Ii3lmXoDvlGUlwImVLz3/g19OTTZAFb04DwucZLkPDvGg4fmZsxO7r6tAVXhk8CYzxKbAdMKZEwoh35vShLseqcjUZpEbOIUufPui6D851wkkkfT82Yzb+btGteHwTfyiMtOJBUtTxfZ3TazTzIp8sBmmVufyD+Ox+vurQkLKDVgZORzMqTbsmaSpJrWXiumenkCx1ScE/a/rzEjM2/0oyubJdERMNLM4MS/bAQIWvaRTX6WSfUgUF9/Q151UHP0kg7OI2akFd5dAcAMH+yxiY4YuhaKpXZBeL5ILLeXQ/4BAj2UpkXnD4grr6wvxRIPFMWmGO1Mz9W9+TQL7Sj
 SpDJYVBT
 hpuyy+LpVp39MGZQVX3NFEULroHmVkbjgq3rtnmzvGq/OA6yfTQ2G7xWp6d20Dq+z/LfJHGNg56are/AMoKRVkFsxVbeHSHO9KtNa5qZlR/SmtL8OQ6Z2QDNy5PFCyMxmEt7Wrufw2IpaFvzkMZXtoGoXfJbybTd10MEqUcwAXan0priycTluLM9p9LHV58Yq9iXNHzGW3fygRS81+tcFqXJrjs6bz9sCE4pNMpoKYxpsk6m9MjCZeYxdaSB8HuqYWVCgKZVWLzpF+aZ2YSC1Mqa9jKA/G9WSIlXTBOp3acu/eoSzCyCzLjdzAJ4RZwrCELaz1G2/CE9MUrGc9GZDJAy/0mSviQf5zvT7/5SoNuIzj0U3HywgWR0AcySzkC5ScX164V05strC16NckLiApCkn4cH0L+pBy/a3VLYYNvRYD44k5bb6rozDI8If7uyQCMFaNQhksoDHfUKvlfEL/X3cG/CzAWSSrfcIYWLuB5yN7oQMClw+o+NsnkbNJwsLsRwWKwdMp39fUp0ZLhrbo7F9VhoEi3Xo2BHfQyW2JECMIm1304NzIyBDTZ/cm7B4axCS2HvkDIHFJpNUARi6XH04bmk9YWZtU7GEo2NHC6+qEXrMdwMfoSoYNutyVj0D9v4e0J2m9lK6VyR4oeBsCkjo4MxfvPkj9i5peye/qYVqe/lQyhqxWi7B1biRPnAFttZL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:22=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:10PM -0800, Kanchana P. Sridhar wrote:
> > The various stages of zswap_store_pages() are broken down into routines
> > that work on a batch of data when a large folio is being processed:
> >
> >  zswap_init_entries()
> >  zswap_tree_stores()
> >
> > The struct zswap_store_context is used to pass constraints and data
> > among these batching components. The resulting code is highly simplifie=
d
> > and maintainable, where each of the batching sub-routines of
> > zswap_store() can be optimized modularly.
> >
> > For instance, the zswap_tree_stores() now does the zswap atomics
> > counter increments, getting pool references, getting objcg references
> > and objcg zswap charging at the batch level. A new
> > obj_cgroup_charge_zswap_many() is added to enable batch charging of
> > compressed bytes for multiple pages/incompressible pages in the batch,
> > in order to accurately update the MEMCG_ZSWAP* counters.
>
> Too much is going on here. I think it makes sense to batch objcg
> charging/referencing, and pool references. Please do those in separate
> patches, ideally with incremental numbers.
>
> For the other refactoring stuff, I don't see the point of having them,
> at least not in this series. I thought zswap_tree_stores() would hold
> the xarray lock once and inserts all entries but it doesn't seem to do
> so.

I had explained in response to Nhat's v4 code review comments why I
decided to do any xarray lock optimizations later.

>
> Can we drop the rest?

I don't think so. The data posted in v4 and v5 clearly demonstrates
the latency gains from a) store batching and b) compress batching. It
would be great if you can take a look at the v6 data I will be posting
shortly and let me know.

