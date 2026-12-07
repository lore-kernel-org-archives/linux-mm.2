Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F38BC606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JmcdBP2g
Received: by kanga.kvack.org (Postfix)
	id 1E4D56B05B0; Mon,  7 Dec 2026 09:46:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BB636B05B7; Mon,  7 Dec 2026 09:46:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FA266B05D6; Mon,  7 Dec 2026 09:46:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E1E466B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:46:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C19941A0942
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:46:24 +0000 (UTC)
X-FDA: 85517462688.07.E2D3A29
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf18.hostedemail.com (Postfix) with ESMTP id D60111C0015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:46:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=JmcdBP2g;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654783;
	b=4YqlsU5MLFA7dyMLePDe/dHQaF3EU51Zl9uC6kZw4l39b3LntPY86vevOyLHEWB7imoAFB
	uQf0SRBI4A9E1tzQU95drW0cqgyvSEcThTqoRwPm47MayLZhsrY2/rJU2EBqkOOV7337Ai
	SOkYpP3eanX4+qp3hRN0CtFgG/V1Ky0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
	b=2ewa60Zs9Hj8mrxUVp6nXBW7f+Nsyv8lQc8LkrczxK9EtakbSJ7UmQtLl+991gv2gHpGzS
	Ou6Yr+ajuGHnJXkwHT3x7gxwhv57bzxEPfe2ZgacITJBD/GIDqPD9o4K72RHYIYDx6eyNd
	qHZVoFt5/wzOLRvVJX595jSeQpM6wZQ=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=JmcdBP2g;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so30194535e9.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654781; x=1797259581; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
        b=JmcdBP2grEXqxd/hjEd7dpNsHJxFSeNg3k9vlle+dO0cwNjmkOr3c37OL7mqcA6hH7
         e8chra6NYS5KTkPRan4P8wQdEZiHFK3yCPpeZ+B4JWFncLkwZxShFakF6MsGkiD2SVtC
         uVW/joi1//rl9qXFIJYQKkJaTAFrIpcwp1qwaaUTHcHd3Li2UilswZbiWdgiE3jSiKxx
         ++KW5Ort8vmyJM6VSoOZ0Ao3MWTc8RWE8sqexhqyqnMTdbUOoK27/Vf+OMfMtUk9M9Bj
         ngeNT8mzZS7nOb/MfvVdj0J2jKNrtwbFXohbkLqU+rKoEFGaoEtGfXcyBHpsW5wv+pJV
         R6WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654781; x=1797259581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
        b=L3ljmfPl4r+g0dD9xCXXHsKCkJgZ8FmXmTAk6lGIezpMDpsv0+57FYcpcckMlckMwj
         oGhcBRFLv6sf882XVft+ZnleI8bFaOr8RKG03rSSVFVsJ23Zd0vO6n/KoDrpPJ78/Fia
         tZ6+/C6kDV9kTxC203P9ziMuYXfTQJ/FlZySxgsipiq2SKkD8HpNACUxgZEmGQp8Mian
         /0Q5M5yuFuTIjYs4ZI4tfNLCgDiQblhkLV8EdfKvzDQdI7dK96dCkPDIV42MAj/L120/
         wZ+IqAlPNdRUDr2QnBjNLxmkHM3YR/1iMx3F3qT8EXNLfV3cxQf3UJUOQjayXE+Vw1cN
         Us5A==
X-Forwarded-Encrypted: i=1; AL+hErEQQgIX4DST76be20+EcoL5+i1QyIWBHwO8imkrfiPjcuNuAuo7rEaDRuV4A2f+SwE08A1OgdF2wA==@kvack.org
X-Gm-Message-State: APuU4Z8RS9iO/PJQUPbZycfEjeLLgJ9WpGUOBY6ZthdLpiBvfon3eQMj
	BOOpnRUvI85QOFY91VNvnH+u2Yd+BkptQlx6Hywza0ORCBmZHCa4Ziopmk9LCC8M1wg=
X-Gm-Gg: AZFdTZczPZcwM7yRNGyhk8ydHLthwEsrJ2YN22ASqaqP5CU5mGyBNuSWbGTTWQAruz6
	dsZTZdH59EyMtxLYdOOLoP+i+piL96vLnY5MTs8Z2yxBC0JABFwt4biBtCIcrElIya+U81ZDxpe
	uCGFATWpJv/kR7tP1s+7A87tV2Hi4GxfWn/9+J2rghfMrIEVZh2J1YdHT12Bvc9HabYwtC/asiq
	meXYW1EHBnvBm7qnIFa4exyOTV4mSNHAO20fmYR7X6kpCovzvTWnckM0KszQEc4oBbBfNk+MyEx
	dfNvRht4+lTDBE1wpSUP7Q6tatgg5p+JDyGS3J8lTCkI2KPnqgf1kWJfr+neUEec9itYX2Q4xN8
	C8NQss5zKTB0Q8MtP1F1bmcBQDjF6jHmnMeCJBUsNTc3EXk3oilGppvAVAvbctW+K2AR9C/Ri9l
	h4pwaW7c9UN5M6H9fV9OH/hFqRF5TPLYJ6Xs1yLkv5nVetj8OkiV/pe7QlV9W8ewLKDx5XW1n6o
	EwMAr8l2aL9noH0GD6bVMf/Pfxtcnn6gO6gBbiBZOpfr8EbFF4pqhoXvdO9WZzdNltd55qsQPmh
	AYpxW7YfHEgM834w8swe2+U/3i8m5TIrbrMLcaW+YVEQKWypN7Aoznfy
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr202485705e9.2.1796654781622;
        Mon, 07 Dec 2026 06:46:21 -0800 (PST)
Received: from localhost (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm202939745e9.5.2026.12.07.06.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:46:21 -0800 (PST)
Date: Mon, 7 Dec 2026 15:46:20 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axbGvNLbNQb8Wr5-@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
 <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
 <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hb3k4r8bfcytucouxc6jmd569rf1emp7
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D60111C0015
X-HE-Tag: 1796654782-355813
X-HE-Meta: U2FsdGVkX1+AgyvwnR4hUmd5d/2t4SUuSE3yP10GaQmsf+VK9U4nFF4b2VCTSsbGN7ABWTP/ka00WOmCFVgu3bm2giMZLKv1P3AJBeV0WLY6mvHpSRDnSCkFwOoSHFIGa4AVBZWsuupYebz19hGA2kBxpOU3TLb6i1w7SCkIj2jFsfkg9Ta9rqpIK3xgNyRhECn3iYRDF797ebG9sa+VtVFNeqkJzYUcuS6dKxnMZCnVv3LxvgDTAu3q3l0ubl3krVUfk5Xyea0w6mHpi7+141WxMmngpacIo/SHs5tlkHqNGHzEQ1gJgdThfL759Kv9RVuwDldavGhYHSFjQ87RyZChu1pRwVwAt1bD4gU/ypgS2x6dxO9+t9TsD3OeybklBfb42CkQKrJOXWktEHS/0CJidKPN2Y/vjnp8fRnkwWIXAjH+vH2mUNJwaMc5zgE/Fid/DdaF4/jsTIaECtC9lRBCihM6IvMlmVCsLasHLOMzToUQWGexM1K1hYwAZDflWA1xWhdT2iYV2JVjrIeFY43A64obhGHiZbm+QUVY/p8B+6gSDwMWPKCtlpmaqdA3Sxz8Mb2kE4VhxIqriTwJh1hYZziQUgzu4Q/eW8MxVsG1N/BWswLQMwLtr490Ho3yti3RfrbMF5wF+a/PCuXld4x09gTgiRrHsm7urHGnFzj2nYbkjQiNG0xDuXd3QbD8KLHwkR/YyBMfZPO5MYTd2iC7+alzh4gCZhWSM9zXrEjO8xcGctmHzIrXNSJDOnpC/YnfGWVtLdGa6GhfQKWk+DQe89nXWyBg6TP5frnFkSo3LlG+B6rp1v/eF8LNsOS7kUdRwX7Et3h0hgc5m7AA33W8PUlnmSks8CJZoDEEkigcuOgJi5x84SaAjWmbHfPsP45f+JkgezUPamfIPGoxOs8cbsGRKOlAG573a9I6FTPYWt/mrz7MpLe8Vr/RsFjs2dE7n93mfirbBNEPgcE
 M1s3G15H
 4rpMvjKeLQFSTG89ilVtfKtLXrdlQ+iY1p2fLj/FjYIfHD+3wViySEyaND/WtkiFRg2Hjk6nB8i2IjIbGpQ+GFW6cyLEIc7bvVFtY2CJSnqtKYnExUkCJxkoau4GRAH3vnDus1lUrOgGFycky8lFcNPrMgT5uJxPHGCc/dfyJA2jsPOI4qr/ZUZ8KbM6xGqYNTX7wfi8ceXwh3e84JHE4rHEaFFXcGWDKdon67lFQT7md9BUkr6j2C+O3Lz0z8ys/G4zKacEw4ZVzUg6Z6r9vsjYuRlalIn0C0kv1jQ1rt1mJAosx5+ESPEbtR/5njZ0rKRpAU+zirsPQsM4HI0+74ijMlFDq1rvGc7laLzkm8yAZubjx1a32KuUD+tDp8+WkNPluwj8p3e3Yl9e/jbyXL5kyJsouRrX89kC4kg7MeprmsBJzNUJX4tl/z2CpXhTndAE5qsHNmhHtV26ypjrD0Y/chCloppFZgyhnDalJbT6rhgM0AhQ39b8lNy9YAauNwAWXkJuBH8MiFfKcusZEuCDHXIhInIdzS6zYe2+wFCJ6xDrMI0XyRZk5njfeNN9AJx/eOEDjVJur8kaip1SXu7yEBS0YIczX92KQy1o8L0Ixlkk9ni7kMsOaJegj3ez5qhXFCkzu0EC1iZP51HmOEVbBpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat 05-12-26 12:50:32, Paul E. McKenney wrote:
> On Fri, Dec 04, 2026 at 08:37:13AM -0800, Paul E. McKenney wrote:
> > On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> 
> [ . . . ]
> 
> > > Or pre-allocate so that it doesn't block from inside of the grace
> > > period.
> > 
> > I used to do just that, until we encountered systems whose firmware
> > claimed many more CPUs than actually existed, which caused people to
> > complain about the resulting useless RCU kthreads.  :-(
> > 
> > As a result, now many allocations happen when given CPU first comes
> > online.
> > 
> > > Anyway, thanks for the insight. I will drop the barrier from the
> > > oom_reaper and also the global memory reclaim 
> > > https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u
> > 
> > Would another approach be to prevent CPU hotplug during reclaim?
> > Or at least across the rcu_barrier() call?  No, that just gets us more
> > opportunities for deadlock between reclaim and CPU hotplug.  :-(
> 
> One thing that can be done with RCU as it exists today is to invoke
> start_poll_synchronize_rcu_expedited(), which starts an expedited RCU
> grace period.  Given Puranjay Mohan's recent contribution, this will
> make RCU callbacks ready to invoke, or at least those that have already
> been assigned a grace period.  This function uses queue_work(), but on
> a WQ_MEM_RECLAIM workqueue.
> 
> If this is useful, it would not be hard to create a function that
> assigned all currently queued RCU callbacks to a grace period, and
> then invoked start_poll_synchronize_rcu_expedited().  This would
> have the effect of an asynchronous counterpart to rcu_barrier().
> 
> Would that help?

I am not sure TBH. For the OOM synhronization part we will need
something to wait for but have a forward guarantee (i.e. no potential
dependency on the allocation path). Let's just keep things simple(r) for
now. These rcu_barrier are mostly there to help out to prevent more oom
killing if possible. I am not convinced/aware those are real problems hitting
production systems. So if it is obviously (tm) safe to wait for rcu then
we can do that but otherwise I wouldn't bend backwards to make it work.

Thanks for your help anyway.
-- 
Michal Hocko
SUSE Labs

