Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E864606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RB36mizx
Received: by kanga.kvack.org (Postfix)
	id E69256B05B0; Wed,  9 Dec 2026 09:14:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E41076B05B1; Wed,  9 Dec 2026 09:14:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE24E6B05B3; Wed,  9 Dec 2026 09:14:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8CC36B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:14:37 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A5C41403DE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:14:37 +0000 (UTC)
X-FDA: 85524640194.29.0850989
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4B966140002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RB36mizx;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796825675;
	b=s4inJvf9Q2QJdYrvt5T7uEJuU34WM2yk+GRUVhyPEPgYIejP4G8Vl0qQZseeIkCTBhAIIn
	Uwiqje61MGab8ouAeVNxKIWLnJVmkDdeg72EBeMaR8FcmF+LmL/ajZ8+9uey+cXMeXm1c8
	UjIKkTp7RR1oxC8jyqf5s1bgjQEjSZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796825675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
	b=BgB0QGy26NUEe2aT/sptda5RB/0a7YyX8f0+iYbMSk1wDnVvlXqYnmuBiDduehlmnIFuhx
	G47xBUYJ6iSCv56JysaTwpK/uSYWM/Ng6jk4P8tNrZKovsyVNZrQQjS258khwf4/Xyg2bp
	AtypZdJQFAs55TKi3c6uihxPz257Yzk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RB36mizx;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1378386c88.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796825674; x=1797430474; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=RB36mizxzOOyT17b7LIuExltoUslTMxDJ7/xl2578W1L8riR8Eu1G9gEdmpIMj9fCn
         lzRWU1AoKvMD6XAG9wrYGbhSF1JQLXLojtm3T+eh170wpupKLrXZ9hL/r2i7gWcJZyfu
         +PITFlBHewFlburHpa4YWi4A8bcSFBvtULiJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825674; x=1797430474;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=e9BgrepkQcNh2GFm2uwXQ8odPBtWuEsCuuc5ZJt1ntCE1HPKqbT8i39XDT7PltHI4y
         I1az8od/KBvGGsdhWJfiMlTZBERd84h7f1dXHdzlpMxIF3g1sS89aNTlxGhbr1Of1nhw
         83QNrH0FpOMKKk/y8Ils8DY58AlPvLfGSKqAqP1Rgy1cvsAssRhYnKH7o1MikLOLaSVw
         01DqbFuYuhgD9mUjhCJ+xd0ATSJ3dBmDGaJG1oSN/Jj56776PkDUAAh5/loSpeiIUn9S
         eLmXG8tz4FrFaef4BdnYUD5yH7eaG6akA6CNMtkdW6QzNYL/YYZ4OZIPNfe8dd7dMn0S
         EcZw==
X-Forwarded-Encrypted: i=1; AL+hErEjNVcuunGZmYY2Xll2X1JlRdTdTDWpymzExqYtAeB/8Yf9HeG94hVRqOArELKOrDmwKFsF6KnUIw==@kvack.org
X-Gm-Message-State: APuU4Z9F9Wy5q6/+sKCQ0/AhjoVZ/hkfMd3W6u4tQgQ7AbOAX/fYT3fF
	bVWP0dLZuVXZPstSJoopjOZwEURkQr/2CvqnYsXTw7yxMgSvu7wlzEnAboGfYpX3Yg==
X-Gm-Gg: AZFdTZdLmS1tCsaYT5e7TeZQwV0Z59t6z0eBZi0Vrpj4cQ/FnVxMtKGv6pyJcq2SDnU
	2oi70FsutszdcQ5uimCMGCNikrNbPxXmgx7lDEYHVuta6xglfnTXvG3oi0rQ0irwz9NJpQ52aiD
	ITnnJDij3y9vetOdwWhB+svgbSxM0bVvPBTt1gwhrYVbS3vSS0q//ydt4br7yvkrZdbMU8UjcHt
	cWEwLYPVBW0Uh7wlvtktl3pL+R/1Fh/NpUUgh/MStthpIHYCLpXNWPct5PLIPnJbJGd6xaMqKRW
	LY7bYkQGWPksGFFOmMO5+IDncIXgBuGh15OhzZcuv2Qmnn51mnYBGyKeySH3NnUkoiGO4MtSllv
	wgBr8fzwXHruVaTbjgO3keog5EYgD1Efr3szrNHuYhpM1MuFDvQEAPmQ/AoGRSKaEfxUtkzXmwg
	vxwoi1H7fNucXnuBz0To7l4i5Bpa4wqDgt8eaTRcFtxm7BMzCSWbOn1Qky2eTweipivnfyfAac2
	0YWTDdK619SUC1fBlsqqQHlGXVRtcq+7abYuDcJyhi4lCxjveAfB2HZ4aqfKYOgw9CNgL3ihJ07
	CEA+nW4qJVwtuGKw/gTGdDtf19QsBOKLUbRd7cF3xTwBnHq6eJHiroUbDU7ogOvzM10=
X-Received: by 2002:a05:701b:4594:20b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5fe715c2emr1867097c88.4.1796825673806;
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8007730c88.4.2026.12.09.06.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Date: Wed, 9 Dec 2026 23:14:23 +0900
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
Message-ID: <axlgXxHq494C22-B@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ipzhjdbn9m5umkk65nqm8msajpod3uom
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4B966140002
X-HE-Tag: 1796825675-751667
X-HE-Meta: U2FsdGVkX1+PQ0/0qonI838tjWrW8gRJLDmJ0BvjfloUE9RIKY0pKjQbSl1faV5ho3xq1+rSwAJhs8Kr82YeZS3j34pyZJUlyFdrtcVA7iEY04kjiLjg8BAXhHBu1PpwnfGWb6HNfWv+LP5FO2PzD3wI1Qnbbf95xDNRbaNqjFqWyQT0/CYHcr9RhXo/R5Z00Wj/8g4SMICDUH95ibabGwmeqfIO4VgZFJSbOEXln6CtiTbuqlpxFcUdTtUbqek5l3gdGxRNgsVWlP/wnhfCAMFdPawpZm6FaSKKQtWL+rpHQBbUVYihgh4H8cvoZG9KlNTU3R3xtYFwk/21fqzBsphO7NSSiC/Ytrs9saQoXOMoUB2ApeRQWNAggEstkJYUJMo0wuM6Rf/NFrkYjMN+kUpuscpfRay+DZK2nqlnF12ZmnIxqs+23nk5x0rISOvN3DVPX1T3UncdE/0J+sb6UEPAL2gB7kFAyricsXX9DNk/Fyfbnw3nICjO9168ddYtseFjq4TpS92wVzW7QgmJsth40mB2IaMdcc07WAl/QRunz813kqwUwg1qcFel4q8ycaYWlw/WDxPf9VKAlilViFUYWZI47kt3R3QWpY54qn5c82Ml2A3Kmd5uCfodsEgvzjBgw5sZdccLUivvFf1HxTsn79DYGNroFCHp/aRhZ3NI6D1NZ7C865UE6UIfvCvpo6zNSDhnvoVXmGYh+VMznYZEXZ1nqKlejrXGhrK1pk98JCwu1+YYzRQquf4vynBFgMQ3368Ke6Bgq6WaMTwm20Dg0pklo9GRJwjrExFVKLsPOmfEiEV7K66ITmnVfHiTGn71qgg86V2dq4MWPKfUsd+FBlGGKQDwB/QOBn6ureCSvFo1EK0W6Sdr6rD4rAun+zRskoI7VheRIlXI8cCnlNax3naHdtyegQUDpSXkut+k5pmtQKmZl0IaUxpSuLysijV9J3Mhupik0KCga7S
 TJsUGiBe
 4yTrdzI8qFG1dlF5NVdOPajo5j1BBFlMK8oO4vrIKWcGFqlVXWWta5VXn08B1iOG3W+/oWD1tbRKnDHhN93od8tFHVJpRbNBFzCTF230BTy9i73de4GpXqUeRS76qBvSCUDrpRYVAAzsEJZPNXXtyUwCOiW2BCHMGsuvuGSoc6dHWChZbSazBpXPr9UI/Yq3xq6XIWddysKHt252NmaNPQvN/pKjGaoD7fqPl6c0ZSqTayduzCVD+AElze6V8AQx0smk77m4xlo8FqDdy/C+pYlvKaLGXsoygruqcJVqJtySrqYQ3oTFmUGka4Oeq9nCgzdMKcVc5sKlLXzRP8FQph4ilcN4NSxdG+ny6Mbih6OICLblDe2Elf7Poxo2UKBXGpW/sHausg29PYWb0BCHickdOKxV643tRVpTWz2LEbR8Acpnhj2pGhn3BmQhHAJtsZJI5aHBU692lXDi6vEhB8/7g7qqNFxA1oA7zON1oBhbk0JTnHQ/3xbvZDF18nO+VS7NaxN5KfDHi6h+NtMKjnC64iaWNbQm+NU3MPc9oNwTa90NxWvvBWjp9RTFyaeZd81n2YpieQRgzkXrbR4HQlA5OXFmYaT1endQf9tNpC1b7JMZk7xLryVulsI2uQvoudi3SUosvypWNxJFyQEUelTY77Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nanzhe,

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

Hmm.  I see.
So fixed timeout is not that bad.  We probably still can do something
with the backoff, just need to think what.

> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

Since this is the first time I actually received email from you ;)
(also other 20+ emails from you that I recovered from SPAM folder),
I need to think about it for a bit before I can say anything useful.

