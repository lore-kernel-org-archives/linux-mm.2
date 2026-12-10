Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E55B606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S9Fia0vi
Received: by kanga.kvack.org (Postfix)
	id 1F78A6B061B; Wed,  9 Dec 2026 21:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A81A6B061D; Wed,  9 Dec 2026 21:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E51A6B061E; Wed,  9 Dec 2026 21:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DAD9E6B061B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:15:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 609991405CD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:15:54 +0000 (UTC)
X-FDA: 85526457828.23.37E8683
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf21.hostedemail.com (Postfix) with ESMTP id 794BB1C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:15:52 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=S9Fia0vi;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868952;
	b=3IfzdC/Q1cXKrFN0j457oUGOSw+VNT1cjr5lhZ31XiDsKjQfR1kqDZad2b19lmlcsMRO1t
	eNcIBOXIS/NQ74UytpDg8USHCNLy/sCJfcNeXfMD+mHQwBzAjaDnzYJs1M0tfH6lQytMY8
	tzWvbxS/ZwZMjtIUyhu76f5tEhnoR3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
	b=jD+CB6jD/KpfJQR0ffA0GKh7rjw3QKHCqMcQcyu9lqMj2PKsb/cIIIZmyA80B3yZOa7C5t
	lLJznHR6683Tms91lYZ7e2M3LlLipV39goGw3rQLyvxN/jRupLViLApnm+VJs8UCa1Ktnp
	0L/FzTaWXTBMt3mRzGSDaXJcW/6K3gs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=S9Fia0vi;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0481b35c9so11815275ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796868951; x=1797473751; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=S9Fia0vij7R5xPEUW7hlmOvGppQce1Aaf2HXjfY1+8ZBCHN0ihrqX4SqhyQ0rQxotE
         WJUQ+isrVhw6K+50fcLjElzr1fO5NjONLkYrtB2hvDKt9XbGuxqrKE3CXzG6fL5tvb6h
         r4+Pqp994nZJALoZFa2cnt6YlEbezNZ/0HYw8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868951; x=1797473751;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=jKkj0BiiqD+1RTm3In3PKFat/F74qWFXlt6XhsIbt5+87/00L/lFPQ4EwYfNgwTryd
         0sJq75e/RS1F/8VCWfSKtA7WGq7k9en8qQJZNW1Gt6E3nbCXuSzeTIRaiEaaAzS+OHBp
         OpwwZOJv6ES6m8HxvVKDeWWGIr05iIjoJ1tBsl0qcrVbDTye2a+yuLIrQKnXeuuWnmws
         izCvPGpccvs/8Zq3rYkbkwMRH+AL59y2devlNOWYrIyrWZl4l2wUjViWx1y0XBomyNyr
         xfo3MTGlddtZlqDQhtpBRMC/nR3gE3xs3UgnkSCCNhc93zw67EvS8w2f822suc4tM9/x
         5E9A==
X-Forwarded-Encrypted: i=1; AL+hErEW47GA6D1rGkGdX+08d6VX8VXxYr4D9B/6FTjG+g1a27spTbN/Cj0Tw3wPi7UvdPAMwVSQh7uyFw==@kvack.org
X-Gm-Message-State: AB4q+uG+R7bhThOlL8dKa9epymoevaAn/MEvgKeZLvyznEyJt2xxnd2A
	j3Imu+uQn4Omk+hE726kxwJKWVPnbyX+8nrAdgv1yeZUv4YVQJZ6xlZTIKCU9768AA==
X-Gm-Gg: AZFdTZeasjj+Id0d1y3X2z9+/iJ/zQ5yRnCM6mI7pja7XTFmcLihsjl1Fhos9fw9ANa
	kYXAO+Hbu86zQcKNWlhuKoEuSdlV15wY/coJLGcd5+4T0RsXSjJrd6ldvHApUHm6OXifqnYNQpe
	F04opQ6t4XeO1sCyG+n9OE1LlJMMou9du5s2dg58tRZX383QXWs9/Zt92WV3C+SO7QJw1oLE4Ua
	hv/+3Mvl0AoC3T5UZnwto66+F8iAbMW58pnn3MzL83r2LRmrP7cMv5I7zUQdLJVRmYhLUV56o9l
	FlHg2f5HDmr/nJbAQTFhztLyHIcntnkWWLms5VIn8ID5FhKQzKJk8pUTiEAVq4rzvS/doecjh49
	iovFyYyi8mTMKoYiBmpYDMzjHmU/Oe/bF6yzu89bCKnv0M5h8gdZrx8ex2Xc5uizWpKRiiiWVD1
	CklYZqfYcTWArKNuajJNPsOWjw90l0lW8GPuZAQtCV4TR0jG5HaznZkbFyT/Di4jwvxaeejfTH6
	QuH1lmg8hY3V9hiX68kJYrelUNGfAWFUoZG6VJMLY0Moq6rxZnxc2P6vGGpLZh5OtwFt2dWxxwq
	sP2kH5te8XrUNv81q6hYdUmlRHlA8aPoe7q7jIDdP/3Sfqdu8Dqi7S9Ptg7CCoHuKeNepQ==
X-Received: by 2002:a17:903:388d:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f42c549fa1mr41775025ad.39.1796868951327;
        Wed, 09 Dec 2026 18:15:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm27614435ad.55.2026.12.09.18.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:15:50 -0800 (PST)
Date: Thu, 10 Dec 2026 11:15:45 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axoJq9JDtTD0GraY@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Stat-Signature: kuq94yo6z3edpcn1n5z4axpdso6qewon
X-Rspam-User:
X-Rspamd-Queue-Id: 794BB1C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796868952-502585
X-HE-Meta: U2FsdGVkX1+HQIP5zoRajJ0DgV5XpWODVkLWHG3cp1iJlzw1uhQGhlxNxeL00zf8NeAXJijF9fcpUo6AX6bPBYENwce/gXPvSv335fnN+/NEF55zkZfOWkDzBhc9kyti/brtZ/L/FfYA5/9BgpJz+hcPbBRbsKcB51XJoYiLdjnk5ub+qrZZaobC7tRPLyX/C6wjABPV/W8QNiad4bRSezEfpiI5ftpt4vmqDM5XeupVQzFg8dTwLErHEi6uhFao/nLe0gZdrV1TLbHc9nkPndgWuvsLQcVXtQE4DhhUgFJhq9S5/8YUMh6dpH3RBGVNe9nLaQUa/EI1xYwIRsv7fo+WjQbhOEuwHzB8HStcBdgSufeUYoXeNuP1yco1imeE+quJwd1G4zQ5FElcMM2/jhYVNMV7uvf/E3d3OyNdHie71VXWRyScDk+4GY4bgBDftaZ5UlHZypZbJyIFAvl8TpgvgLbhDBcW6nzoFUNQaOgfLmdQYQzwE4wMCAD2Pn/47ugx38odfU1IkqtI6+wFT/3iiY0cCyTcO7tSXdIqfis6KBTjK0Q3LjCeV0ZWwm/Vx4E6TZ07Eq5p85c/LqojZRKK5WYncbpBUCR8pYYI0REHzAjnXGdqhtmx8ujIYmX6scwIeTYnz6rxf9Ckqe4E/1jGniTmmVF8z6YqKRGrz+DUi1AOYoaDQzEKY9pTdd6DtfrxIHOclEh5u/uJv3Frz72pEm9Zybzh+35Q3rzHt/WfGaCdfPO37xRM34NYCmAMs/Pg1tfXxeL7HeVHHUuisBRgsjyC4m65Y+dYvDA8juwiRzMQZ2fI2G5JTE16ma+LevOxN+1eCLTHmpYUlEDpEZiKsKgC7fQqfkjiCoBa8eANwwsEjtsBKnSdrxo98w1AC7QiFsBkySOKz9cZUPKsXw+rTobhuiNQPvtmBQk8UYxIY9WLN2me/xfCeJy12S4UYfMkjCp6GS6GZpnFc0Q
 LvNPeRVH
 E3uS+qPwq7TPSlAGNDiE965ZSjPV8D8S8eh4QLCiMa/KzKzfBlQlnJA+M10izpGkA6p410wHJzWPLzT66tvtYcPjMzTMvvgbZY+B13IdnuFkjOHWKdft2AZ2h8he4fQ06YICQdvKSZ/j1dsP5gbs+DhbBOGCrJ133hBNbbb7eDgzyvsGf4AREhZmx2cF2arAs2l2L8bxNg/HbhsVk5v31gKvUfT5L7XWnP67+4Mx/OMB6xpH33OTHrJwZIanNO0SgV9kGGt20XODUsD2AMv0vbHDz3N/35Is9hBJF3TWG61P5dzcyu75CDn6j2JxWDRPZ05P2mQTuuNDSq0zk3Vd6h28XniS4Z5R0lfmfW9kn7js8O+vyOaHXNgM0S9mCtxaboop6WNb4VYWVTo/37ei8HnHZ+9r5HcY18un1c4F4uoKPZ1UFoBoSh0rePkiIToTBlyE2dXdOJh2AU7A915oAhCHBZW4WcSAC5d8EnLTwBCjxEd2K3bvYHHR2kAQP7sjCETk6ci+gFNxs9zU+ALb3xbOoKlN3U+5Rv8PKU5F/TTArNA9iLIjlorgaXURqrtapi4XlR2PJPjuIeaUZn3FMgHqwnlQWC2DPQEw7YvwXqPtYoyV28bFisGlpKoU+rBC/9QrxlaTyVPpB4uQq5/WZ4vK6YpghpaEyhA7yGJQffX9cYAU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/09 21:24), Nanzhe Zhao wrote:
> Hi Sergey,
> 
> > 	pages_to_free = zs_pool_can_compact(pool);
> > 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> > 		goto out;
> 
> I retested this on Pixel 6 with a shorter workload than our initial test
> on Chris's standalone shrinker removal patch [2] (using the same workload
> as in my previous v1 email [1]).
> 
> The delay here still quickly climbs to the 80s ceiling. I compared three
> setups across 5 runs each (zram 8G, threshold 5%):
> 1. Baseline without this series applied (shrinker intact)
> 2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
> 3. v4 default (dynamic delay, 5s-80s)
> 
> Wasted memory (mem_used_total - compr_data_size) across 5 runs
> (values are mean with min - max in parentheses):
> 
> Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
> ---------------------------------------------------------------------------------------------------------
> Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
> Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
> Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
> Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
> Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)
> 
> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?

Will tweak this in the next code drop.  I probably will just dump a big diff,
as a reply, don't want it to become a v5 before we get some confirmation that
we are on the right track.

There are a few other things to consider.  The queuing happens based on
current's class compaction status, while the compaction work attempts
to compact all classes.  There are trade-offs, we cannot check the
entire pool's compaction status on every free.  Need to find the right
balance between the two.

> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

I'd very much prefer to avoid a global atomic counter.  We just landed a
ptach to zram that did exactly opposite - moved global atomics to pCPU
[1].  As soon as we land pool global atomic Barry and Hongfeng will
start knocking on our doors ;)

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org

