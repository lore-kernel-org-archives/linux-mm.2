Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17444606A6B2
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nS0264op
Received: by kanga.kvack.org (Postfix)
	id 2FD266B05B3; Wed,  2 Dec 2026 22:08:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D47A6B05B4; Wed,  2 Dec 2026 22:08:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C6216B05B5; Wed,  2 Dec 2026 22:08:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E47D06B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:08:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7315E1A0195
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:08:35 +0000 (UTC)
X-FDA: 85501188990.19.EC43787
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9E70080007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:08:33 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=nS0264op;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf02.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796267313;
	b=58HeOYrizw2UIqnI+PPZvltURJszZuetXYd2/IagvA/6O6DVtqjznxBWF/+CIPoa9LTc91
	Vjsfl1Cp9IHZb0Tggwc8p02vyH5OiSGxIhK9TAHXMEu8wz/lv8rhvRR6C/7++0uJfxGH9U
	N2OPx+fNvFzutsIDAdWy83kqzSfHZmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796267313;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DZaXJZACQSNRLIAu35IOBUCiuDWwoVOGrMzUkUxZW9E=;
	b=sCaQeUH+4Pm1st3S7CRYk5sGMnmO92FUcyILD/88Q/NQ05EjGxTVKsutf7ATTK0LRiYG/l
	rbam7d4yj9EoZgDd5ms+EDSwUKvlYgMNOAMZqyz4ng3EVQTuvFk88LKklfYW4behp7QhWX
	t2Ruzzlb1/Cba7qH2+rHPlrv5q/gW3Q=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=nS0264op;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf02.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c71feeeaso11847326eec.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 19:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796267312; x=1796872112; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DZaXJZACQSNRLIAu35IOBUCiuDWwoVOGrMzUkUxZW9E=;
        b=nS0264opODkyJLvJkqDv6/MZTXhlszer30BqBgtXT5s04OqBE01kBjwzVTargxkB6x
         z1Bn07E98+C8TFwc0+Ep1272NtYVdUwbGvWPZbxBFTxvJ3CFNLqmcuAPyJ4/OUZfG6Rk
         S57kxs7MAGgLxDr7zOTD2mAtlF9fZClMAz8K4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267312; x=1796872112;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZaXJZACQSNRLIAu35IOBUCiuDWwoVOGrMzUkUxZW9E=;
        b=l/m50zt/9XsyKLkIrwr9xJe/1pH5Dpwm4deCVIgctPSTg/CaoNId5V3gDye1jjBDiI
         1W8H8ZrMtQOrflR9hGEC7rdIC3+KFax7+p2pue5au2Z2ser9k7BxLtkmUxPhG7tEnyf/
         9xy4yy0t49wWjHfu5e6SjL35IZCsUF+72o3Zmwo44q+OtVZazknvqSf4RZxwu81JiGOS
         Ai1L7WvOvp/JaHB+RbhzoHXAJYonK95zWUWAyPe95UakMgubdkQyJ2PPRQ4f27BnN0x8
         kK9R2S8yMJ64dsDj/CJwVYXcYp1kEtkz2I0+UKTyMrpkuSBudb57WX0Oeur/aadlDdtL
         +qpw==
X-Forwarded-Encrypted: i=1; AL+hErHgfagFe/hz6WosKQx2tZLSmVLU/wAHGkCTdJMxpJV9V8DjhKDqn2SNSBGZwppUY/JAgXFFo25UOg==@kvack.org
X-Gm-Message-State: APuU4Z+WTm8PCTcGTb2+YcQtSNDga6gXimHs5mI2g5+U37SlAaPNB0dZ
	4vXuJmtjhNKd7cAOHyhS8aWrNUWdBOh9sEN9nGKT818/cXCx3oKFwttmUUnrmZe9RA==
X-Gm-Gg: AZFdTZfV07o/fkEjzVissFlPTWIhOtKmvSS6kbLvAmAzaydW4vkDtYWndbUFOtuwt6U
	nZf//muP0EOBzLfo41PYsnYIBzRv1JDUD5gumj6rkS0YFBVTZw8itqCyOJrsvwRUKSdnahHurUs
	q7FhyrjCsUIc3Ayr7tgGaxZ5BRlo/rFSQC9np5q+8gqnXIy6xeSug7zK5goRd8YCopTrH6BXwTL
	J9ruASmermrfLb6Kuvaq8JoPLEWM5m1RvcS5J5M6E3fQb88s2n8GmRcBscy/oSLiYlqRguEhqW8
	VMRnoQrnw4SMaeqcS/7YPJvsHRWjrENBTsvXQ27g3U6MvY8354uLPqBGpl3o8uuqwb8nL8iGEwA
	65MYDFYuxSnMewhzEr6pM/IguxxEEz4zArZ29q4R1uv/oY05EVEMeS1RgCfOqn/c6Aw69Ju34hK
	+1D3AHrd6GOltQTW2f+zatB8xSwhVNR9YxDqanrkaV+PH6ye8/hjMMhSuZrM85pytmEheznr6OB
	Dnz8k+rJ/k73W36s6vRVbytoal9Cm7DrQ1hq3LWbB+LA8lP2dmT+ymbBVw2utNgJL/QYa/Td3H+
	ANXaqV42DsnOX/XATb8uHPoA+WE188lbwOwbMMs4wCeb1xvvZ8Qu9/JiKENaEXn0iZ5z
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr26902478eec.40.1796267312280;
        Wed, 02 Dec 2026 19:08:32 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm121090501eec.15.2026.12.02.19.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:08:31 -0800 (PST)
Date: Thu, 3 Dec 2026 12:08:27 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axDcRh5HUDWJQXfe@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
X-Stat-Signature: rscw6ufaxjwt9k1gtnwpnow5zbkpd79m
X-Rspamd-Queue-Id: 9E70080007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796267313-173615
X-HE-Meta: U2FsdGVkX194yUpV0fcwbGiIHW4q1J/hL7chd0yuATOXTrmawCIsR/uwvUB0b9Mp2Xktu8joU0RH+Dwnbqd6VSEB1DmkfKw2BrbzdDThbYQ29rL58mxiExbtqGPQRJ0Ry1LC6HDKPCnyCpVIas4Rp6f3O6/FZsBj7bQrx2LsKg1sWmLpvbwsS48Co31573xcWgP0WbmcjdqwoUoAfo/X9+YR8NBm1LJGWdbYOixwTfxQ7MB+1ldwxbvB19i5eK4G2asgtpQTvP1PH/VrzjB5nBZtrTuaY8jXdM86sKB7mc5GIoM2l2N+atV+x957NqXs+QtuDZ8mc7Fa+yXlKpy/hbcokkAPgym3oxAUxr9HvDUQkTxgCGCXrktpZH4s2D9ZZxkfh5OBCHr4Noqf8PGakHFbJ3oTm/Ws0IdFxl5Kf5C0dWKdDP+ABnA27+VZ5w1EGIMOZT0/wOe9T9vvdA9fSw4uY+L5lJmZ8/6P04j9HgX2PW1bf1XlvfejUosmKnJwNlNyI80k+uabIIN+Ga4XAalajwCUvc7RQGH0rgJ6W2tItPGr0u3jxB1TDHb/8rOSCSCDCuNUPhw0ABnMmb4EtttrFwuyS3rb5ClOVa8+sTPLGNcvKunS7Qs76wEjxJlz9UljYR6TCRq/KZTIMKMx/w9DDKmXuDjqzJ/npLWUsOsNcOJThgQu4hwwpHc3FQK10KHiUUar9wI5p2lWggLtqX77P8maNyXGr8xeEnH07PG25y1brAQQy7aV93NPXaD3njbstzYdRTr1FW40yWI4yXaYQrsHB0iAT7V57r/HFOjabmue3hRF/fz7AHG0AGSeck+D4DJYNlQEUnPWSPKYEGn6DCqc1/wDQfybMvRINes+ekpV7VyN7AwvLxTrC2DniE+leat9nJDXKmyXf/fSXgdlNP8g1thzORP/rVKupfBjElD7LYm2cq9btp5ieaoy4pnSa8o1+g4Mg7HVd/V
 tgP4zXcD
 CtIzcpwg/gbr/Y/YwRcOEZs2fdX8KiyZdYqPOtLSERcXezv6IjSMMlZwuEf0r98u2/UhhclbX/g7RYsYLYS1tZ+CkWWushhpyDgdysY2tx/vEuQvH6PUhhhrZLTHoXs17msCCI0rKp1RfVtd8UXZN1DwF5BRsJhlDokt8BZFje1J/JExyuSv6BV0K3KVd/lQlDo+50P+BcAvHSR/GOFjp+UVDyKGxqY6fWxUBq63nWzAvVamoEN/CCfiC/H/O7O0fbnNjkz/ZTfYpqKTbIEvfqconlKLRMCXBuQY3F9B1It/LyOMtaDxVoqIEBTf6csJeBVf+EGJ+r5Eor9PGQvYzAtnlAe6aFb8rUlFGcqgmHiTD4kaa7Kv1hnMVWWxFOUeguZ3NgQ0V241hJ8yc7cEn3mouqXwHw6LYopKIIRBEqjUj7HGaFFsxaVfygCZdQRk2omVShUm5DUeZAqbJ4GOHN6Uud+nq0x679l7632C7yqri5eJBcSw8Z6WOtrSP2100j3ooH7nIBvbOp8Cdlp1hEnJbIiBWfXx/9X1rj0Xioj9Jn1TbM7Rh9BJqJgVyq5pHILs//UBddBFtk+kzFHJh7xTc4jojJ5v5IRenfTslmQKVzocCb9LNy552iX1N/9cZeQFdN1xpzL5o33REnXMFXDbmKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On (26/12/02 18:21), Barry Song wrote:
> > > Hi Chris, Xueyuan and all,
> > >
> > > Thanks for the patch and the report. Just curious, do we need
> > > userspace-triggered proactive compaction
> >
> > Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
> > in the future (removing zram device attributes is a bit difficult,
> > we usually give around 3-5 years of deprecation cooldown period
> > before removal.)
> 
> Hi Sergey,
> 
> Thanks for your reply. Sorry, I might not have expressed my question
> clearly. Here is what I meant:

Oh, my bad!

> We used to have automatic compaction through the shrinker. Now that
> we have removed it, do we still expect compaction to be triggered,
> either automatically or manually by writing to the zram sysfs
> attribute?
> 
> I know the changelog already says:
> 
> " Testing on ARM64 QEMU shows that removing the shrinker eliminates
>  mid-swap compaction churn without increasing active pool memory
>  usage for either zram or zswap."
> 
> But what about periods when swap-out is not active? Would compaction
> still be beneficial in those cases?

I suppose compaction will be beneficial after a huge app swap-in, e.g.
bringing back a web browser with (usual) million tabs.  Or after a huge
app kill/termination, if the app had swap presence.  Both of these
release memory from zsmalloc and create fragmentation, so we might
benefit from doing a de-fragmentation.

