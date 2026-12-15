Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B2D9606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SkS/6mNh
Received: by kanga.kvack.org (Postfix)
	id 4D2146B00EF; Tue, 15 Dec 2026 06:17:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A8F46B05B1; Tue, 15 Dec 2026 06:17:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BE216B05B2; Tue, 15 Dec 2026 06:17:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 07C8E6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:17:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 15636A86BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:17:17 +0000 (UTC)
X-FDA: 85545966114.16.58AAF1F
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf15.hostedemail.com (Postfix) with ESMTP id 21AFEA0003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:17:14 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="SkS/6mNh";
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333435;
	b=TfCs1zb7S5wmgmaYvjLw349MqXKsH6POriqWjI1pF/EXkoNtAtKC+LzLeRTGUdI+vrXkHZ
	ZU3w4jWukzwNkp2+bQc7e61tg8bwg5DFzvXNYccTdsVZ9yeDw4JftJD5oE/dL3+CDZnKEJ
	e2/8edI+zKa26Z4A3H37b9wAqubyAOU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
	b=uqJTxn1INOwyjcI88hakno/cOgRJ+ar3UgiDPSy89Vp9+rM5c5kFGD0ghEPtSA3JLzlK1d
	7QPKPRqVYP9xuT1SBFoOWuMfuv638R1SP6OMUrjNHdaLPk1Z8oCY1qYw7SMCVJLmc0EtrO
	mawZQdlbzAP1ZJKFsMPbDk0kkVfUyRg=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="SkS/6mNh";
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9497a167a6aso113120985a.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797333434; x=1797938234; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
        b=SkS/6mNh4vPOmX6X8h4IIwdExKSMK1ivwSoSpPAFoaz7xnqPeq/znJB2/vca+H/nGd
         +iGLd27Z7W9FngK4PQTa9KwoM0UKgexIc2usl3JKbhyMhrOnMJTBxmohmkVSBagU6MNH
         DGNlfZX4KXY+9BknoTcw+CK6px+eng6OW9GkjKr3EvhAFcsp+YCpJbfUMOtN6YKKdoyn
         pnJJDsnFW6vV7sOW3zdSY1bfC50VHoqBcCGYqgHb4DitfOGiWSfQ9vbxfkoa7RGvphd5
         gFJusuNEuy3Pgw2X4ZlWADwh9k6+gJ2Mf+rkY0oCuLUpqOIu8HVBPiv8SPHavhpUbOLj
         iYzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333434; x=1797938234;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1/riwXDIuw6l8IPQt1C4MSO4wlQ5+5CqOBWMvjGHkA=;
        b=hoRcTadJ2dak8x33YdSEJCzqWTr5QX1Fa5GevtRg65JkJU2tIZE85hUrGuR3FCDoO4
         eArlL2f2rCq96WFMV+ZIsgWI1Mkq9mSK2Wc2laVtC3tlqajJz7rcypwS6pwFzgnY36bJ
         CyeMKwHfCr305+HzL55qDnUUCRLVTZ43HzoGt12FIs+nC1w9cRXd8Bs2mOg4sGEC3Gmp
         PvvtIQ45kPQycSYjSg5f9v5NkHlD7ExtkLZ4qFbCdYJZOYdeBnF1//eoWYgrhrHwjlei
         pMKq0vZVRKJYZCOOddXFiwk7H24PZFueMrW3JeZpoCaYYkExqAPVWnwmd5LViqH7aDMF
         gy+Q==
X-Forwarded-Encrypted: i=1; AL+hErGuwp01AhiVp7c2T0pJMhBch0l3gAzUszFFI3y0v5uO2ZMF2praaqoL6DGD06TglNKFJFt+SQ3T8Q==@kvack.org
X-Gm-Message-State: AB4q+uG2QWE8R1tVU8LHTmMjJmDdSVrmIqOOhaX8CW0OCdG1/tYixEt7
	9PS9I57YO7ZZ8o9p3srJclQx+8fn0CoiTDlLXIyX4ByHijIzCD6DUvKiwCeg6s60tUk=
X-Gm-Gg: AZFdTZed2eWWHu0IYOr2v0zoIB79H0TOW5HFACP2EokrkkZPFQ5z0TXvdi9pKRIIdLe
	m3bpyEdhpwlUZRarxQpTDk4X9aAB3gHwQy/32Qh6SBPic3frnGHc14dG6pbSmgHnp0VVGCEJHBx
	eiSiVgFkCNBHx2vQPDFGwytiSnWZZQAY7bu/TCM0JC13QKNYkeIkwxk0FytREcu5CgdH9xZcDU1
	UiO9feI/6djOZAuaS/MMqgpaKRZcsbBjTuJ+EyKvYGUdZRS9B8U1LbfVVJMG2x9Oa0tRqeocJ1h
	66oCp7VFUYFFX+9r0xfVEylFHrUjH+wKkk+8yWBd/mXTDvB8Rg6yVkNK5hltrtS8XG3A3ANhqry
	JPpRDxrDbw8lLhmF28Ylns4PKS5fu+SrDcWaj56km5hTxLR3Nw6uAEkXl4VBAWuc8+XBxxlv+Ju
	m9EvePm9Welpvjr3Vf4QnbGTqwGVDXuYNwb4DnNndztoNKqEcvlGLvSzlDjP1cYnNDlqyZcsPmc
	HWUAS4DSmP695mtFS5GFDYFBA3nHAEuq3fwEhLu7MPhxrfQkCaqxciFtt9TVXtj3SVabU9JVkaE
	Y9EYRw9Sd5YfL7T5CghL33YsEVWythRUMxEDIXG029BOfP4XCeu2s223v4R1A+7UotIg4unR0hX
	W35ZNyA==
X-Received: by 2002:a05:620a:6cc1:b0:94c:4b62:e70 with SMTP id af79cd13be357-94cacbb0f56mr327603985a.0.1797333434206;
        Tue, 15 Dec 2026 03:17:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb3024a35sm90823185a.34.2026.12.15.03.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:17:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Bharata B Rao <bharata@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, jic23@kernel.org, 
 gourry@gourry.net, rientjes@google.com, weixugc@google.com, 
 ying.huang@linux.alibaba.com, dave@stgolabs.net, yiannis@zptcorp.com, 
 kinseyho@google.com, joshua.hahnjy@gmail.com, yuanchu@google.com, 
 linyongting@bytedance.com
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
Date: Tue, 15 Dec 2026 06:17:13 -0500
Message-Id: <179733343303.3044166.13805642985126622564.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 21AFEA0003
X-Stat-Signature: rai9csjs4c5w1mahys69pc69gggbdxas
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797333434-485247
X-HE-Meta: U2FsdGVkX19n8fPKxNe/C/4gGub6atV9mvyyDdUmi5h0EoVeiAH8LhyjPooQNA+PUBsfVFa1a7uUxp90mKc2BmcTOSX2YKTD0BjTvxPRxZYiEC1piWw0O6kbItG8YMBVYypoij/zPyKsxTsQCoWqLXkhS3n829sttHsFwUVvnenxK72XtMqr5JffiSJzUjHWTqG6TWmeMkWPRd6BSB2if4ctQQEGSPpYCpcMwpmB6NO9q4tkaoLD6vRXN2hlg2okczx7JQPtfNrdMnGaz/OQkh/yiQEOJbleESjXJHhuElz+PkQ/Tw7icZfflbNZwQdZaGeAbIHrwGfYNrBRDr24HSqaDjuri8Hbv7OkHtl7xTWyA0x2Flh4uYqGmNnox+O+8YyuwRFmqdYQGmGTX/gCQUG71r2FwzlKzHIQUwUbCfC/x7EGz7G9373mp2eUtsDKDLep9wb9jKvqqPS8jCgZJXeMdojxiB35LtBwWRe2UWRudICr+BVtNH7dy6xzJTxU3Zhmx73K2qObUvnzaj+bya+Ll6WfA/GmiKVB6PFyZqxs4y49F9iVt7CnzbzLCyWgBbdTW/ft90Oty1d/JxbMZ4I9C9aH4EOoOr/0eVZP+ogIoJW/sfWvjgjiOWY4YgvEW/tpyTXYiLa63EKuNsuynYFLLZVaG5kQl/UQSNH3NJ1ZiJg7JIQRCsOJ1UvL9oUv1TTsNtayWocKHV2UmC5tVojNH1PcVAddBOMg+bjRG2GkdjNO0ePIeD412GT8CQWUhADbYTXnZRV5vbLch1SSbQmJpXZK5yVp5lKPeYnsM3SO2Nj0vDmX3ANOEZXg8dM/8eF1gEk0+RsryaivR6bW50Hfk4UeGLOmHewehuCY3QYbqjJn4OcQresWg97lhYYf0O8OYEhUTmx0W80KLe51u3Ezi3cQaDepqNB9c5Iqb0tXxk9+wjWVQh5xugySfh/lmhjREY186FPFf7UwKAM
 6KHwhvo+
 sLCMlvtei5bc2/cjwCmsjFn38fsRLf/fTaUGnDgFTrLOqM43ZWRY1s2SsSwUIIL315SEm3G/Cgqwsq0rNr0T7MonDgCXJ0sKmW3z62dk+hogvwWVwo73b4BZSWkFickZsHC/DWX0rWGDuA9/F3ckizhmV9Fk59SSI7RaBFFLRc+pZ5GXKA9E3cANEVWXIYctt3joYBPLYXLUcyq+8X/p+SS85GHzHMqXf1Hbc6inqC28JmdRLL3WKoav+8Qqo+qd1o67A9MarxtSpIUGeBGYQcXWpKHbtJN11w8UVg4NsZwu4vMmW4ngi+MYduoaD8ucxz1mjyYtxLo7Spg7CgJg9vDUs99COuUkULZXVGuBY6AkeCiF9cNjaeC0TU431WdzQ5MccHDJtcdofQGrwyD9XEnP6mRboCUtGhaKUiYESMYQr34mV91jRbYlj4vjVlbnhPy5QakTY8MVlTUOVwLZzd4mPMJ8mzFCdcvi+whcy+1E4tYvxy3CovsYGoYgcIFe8M2fxgFvWS+gbIkyGG87uIqKBMLUH3xTdF6dGY2SVpsSGY/uW+j7RPioThAaR5+mpR77l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 11:13 +0530, Bharata B Rao wrote:
> Test results summary
> ====================
> All runs are on an AMD EPYC system with two DRAM nodes and one CXL
> node, comparing NUMAB2 on the base kernel (sync, migration in the
> hint fault) against async-mig (kmigrated, default batch of 64).
> Detailed results for each benchmark follow as separate replies.
> 
> - memcached (8 worker threads, 100K GET/s fixed, 69 GiB promoted):
>   While promotion is in progress, client p99.9 stays at 79-85us with
>   async compared to up to 198us with sync (4K). With THP, it stays at
>   90-104us compared to ~170us. This is at par or below the no-tiering
>   baseline. Async also reduces the total promotion work, from 59.3s spent
>   in faults to 17.3s in faults plus 22.6s in kmigrated.
> 
> - Redis (single-threaded, 100K GET/s fixed, 77 GiB promoted):
>   With async, during promotion, the client p99.9 drops from 170-359us
>   to 58-64us for 4K and from ~285us to ~61us for THP. This is close
>   to the no-tiering baseline.
> 
> - Pointer-chase microbenchmark (32 threads, 2M promotions):
>   Time spent in page faults drops from 21.8s to 1.9s (mean fault latency
>   10.4us -> 0.9us) and kernel CPU spent on promotion from 23.3s to
>   6.8s, with no change in completion time. Batch size 64 costs about
>   40% less kmigrated CPU than batch size 1.
> 

The results here seem compelling.  Overall less system time, with
on-par results to Sync with lower P99+ fault times all seem like
objective improvements.

Just from a cursory scan, i didn't see anything addressing charging,
so I will assume this all gets charged to root.

I'm wondering whether that's acceptable or if we should find a way
to charge the work.  It does seem like it's analagous to kswapd
generating demotions, but it seems like one task could steal all
the promotion time.

Then again if there's sufficient hot data on the system to cause
constant churn to the extent that this can happen - it means that
warm/hot data likely exceeds the size of the hot tier, and tiering
as a whole won't work well (e.g. turn it off is the right config

I did see that the first two tests did not have memory pressure, so
the promotion rate limit wasn't exercised.  I'm curious to see how that
pans out.

That said - these results are promising.

-- 
Gregory Price (Meta) <gourry@gourry.net>

