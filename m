Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12047606A696
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XNjWbyW1
Received: by kanga.kvack.org (Postfix)
	id 09A146B00EF; Wed,  2 Dec 2026 23:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 023226B05B1; Wed,  2 Dec 2026 23:58:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2D416B05B2; Wed,  2 Dec 2026 23:58:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A408C6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:58:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0A78712059C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:58:28 +0000 (UTC)
X-FDA: 85501465896.24.852051D
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2DB218000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:58:26 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=XNjWbyW1;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.42 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796273906;
	b=y6A+QrqVC84hkPugYwJJzxgrauwM3MJK9wXYPyOAGhi48p9KT02eqadL1HRdqFODt3GHyr
	BOysxBpMQGaYN2ov33lZk5G0FnTHJP0r7euLOtrWTOuE9ojMKVcf/h2g1LqRW4wk1SXagx
	iX2YjdtzzzDiLnBEI6KehNdF4/AashI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796273906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OmO768uN7VwXWfAGoRBJXJMDFixeKYiCoTB0ZXulavQ=;
	b=5q0OekA9EmF5Il5iMFY4pn87l9jgczqHRWQ2xhZ/eo6MtbAlDDp6UmOgj8RstOhLpbBoBF
	6U9l/hId6AcEzyYESsePv3MQp+5CNbEzrSatYtnUW8M0HQJsAUg6fd/CzUsE4M57H1+2fP
	76MxRXpuuw8qCU9Gp4wFLqZLPa7lY+s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=XNjWbyW1;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.42 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4700533c88.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 20:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796273905; x=1796878705; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OmO768uN7VwXWfAGoRBJXJMDFixeKYiCoTB0ZXulavQ=;
        b=XNjWbyW1JBk/8s9Q8Qn/QCLMDS9toamhkLplnl/2yNAtZdznC/YR9vX5UvmjkL+f8p
         AsE1P1+WJ+IWTytNx9P4YBbANnNT9I3knDCkKN6HpryoFGZ4pNIFjRAkzlMLOuuWCdsq
         o4wbTlg4SJBJuNg0BGlI2gmCALmco+Vre/7xk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273905; x=1796878705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmO768uN7VwXWfAGoRBJXJMDFixeKYiCoTB0ZXulavQ=;
        b=nhmmUFoYdocJ3F6yqq8orsLyBecfSopeXWJ43ED3xLCJ+JdUxmoVtz/8y/wH8XcZgY
         Zm/2JigCWtYalt5ckhtwDgQrHKXI65xiafti22bb1mr1iZXiOYnMU5kZydVo99w3vH74
         etvy/mSf4Yx9OLQSIM+OB9h8EWNtLfr3WkUovmmv5rtOCANShi3YlhdS0klDUD6w0Zu6
         i+mqLLtdQOPxWojSbEsXoBwCJhccmTVkG9uL+GRxvc7JS7yhgbYInzoXix3iLvRBkE93
         o76oZuZb4+UfEKLi2ETvCHAn2JjjMctB3/35uHpwlfJuZ9658NNtnSFqf34Tg97w8Fts
         k+qw==
X-Forwarded-Encrypted: i=1; AL+hErGzms0v2OeQHIWv2yB8a5lINKWvLihn+Xb/TRjr81QhypHwJxG2W++/6pTaz/Hxu8uKdMhiMXyxoA==@kvack.org
X-Gm-Message-State: APuU4Z/WiT4mYakU51+B5paU8yhhxKhiUL1VD4SsWa6nTiggDVE7idq8
	UTtuoYPeEgHxdNCzcLz67crSCu/19EIs9AP6e61r+vuQZUB+61XadQGyme+nz7WDLA==
X-Gm-Gg: AZFdTZePp/8HWyeADuI/JOKLbyc2Bfy+DSQQNjyASJSvvPYlN7VBDwVy78U6K6fb/nB
	ftXei7pQmHFfb0o90QiePdlHd27PfohFucNHKr5qqDVom15Ipsx33PmWn5rdqAcigDULNije107
	eLJ9NeaKqVEdHxPdYyfd9zMTNDnUPG8R5bRVny1EimAVnw1LvmnojYDhzDpbHxSDw0McSyMgOIc
	1VlBWF8jLaj4uS0LD98aU/npXhCeIMRqdOhInS9oHHBREZrKdxO/LKiwYtisTXiNC9Q8Z9E3C0w
	UeQZtEP4I5llEtcMjJ3YoIIso/F2RDIk0jA4vkCtwA2cDPUdEEZC/1HiG5wcoRiFCkho88NWK7p
	Ck0P880D/6OW3uSkZA1o5tjCBHcjfW2+IOdp56VUFqDq/NShPuiZo8PNnU7ZrWQTU4udKjBIv8P
	tTKml1hoCBH9mWptZy1W7TR9Nx4SIC0sstmIs6mk1oXr0y0fWkYyQEzjBKPaFP6sInP4W9GJEFo
	qSNBCeGOVaUCHB2XQJSzMcQeGjAbL1r0vkUNO+4xKb0axPKiA5etqdDnvlYI2ix2E3OvMyAbQIx
	tOStt8R3XJr4yjzKKfpH3EjfFxHVOBkG13Yt60HuwT2s5X1ATzzW6Hl/Pib84BIN0lrZwREhYSw
	Skenta1PO8pM6FA==
X-Received: by 2002:a05:701a:ccce:20b0:1b5:9075:2334 with SMTP id a92af1059eb24-1b590752388mr22340705c88.12.1796273904912;
        Wed, 02 Dec 2026 20:58:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm95411224c88.2.2026.12.02.20.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:24 -0800 (PST)
Date: Thu, 3 Dec 2026 13:58:20 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Barry Song <baohua@kernel.org>, Nanzhe Zhao <nzzhao@126.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axD1mD2liCtT5rfN@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: zojqa48tmcz1ba4nfz1c4c7dx5ibcy9i
X-Rspamd-Queue-Id: 2DB218000C
X-HE-Tag: 1796273906-970214
X-HE-Meta: U2FsdGVkX18S0RDHsfgepYv2DaphxLTGLajcoSVlxhajMefApmm4By3dFS7Km5HNLmTWwXiRvgLIyWNa78+IYz/AE9VKwKL4IWB7WAOX6Do8+OTEX6svDLzLcWm/1Whr6Ryc6zvHm61aVseo/FzGo/fPMvvBZR9EOBteitiQA2Wytvf2h3gtISsk+08U4OfLCUiFWfmZghg/EAMhDJ0JoeF6f3pKE2VbYgF8+GKe36+Az9uJKIEO/ueLsSPABF9ZOVzUGTpMmmJEepd9SxHn9y39q3h326s3scv4GQuSdkFDFNSFR4EsDGQBYxizT3KlrqPD531SWzY+pS369MEJ699l+iaQsoySVMmG/Q+onsumPlh+m55XBs8SXTG2Uld4Q5UlFJAqNye6eiAuhPKLyUem197Zln+CbZ6W9zvW377FON+1msbxuyEehZWOCfSPaS5SxuOGVkLyhVm/pNsqLeqb63f44ez3JdSoCuoz9J6Pwd6O8LFSuRdW/sCoR0teU7vr9zwWFFVxPQCI3f6LLcTy1/6F+IYpSg8RyVa4YvAcnEA8DB2vvezWAlWuRQcx0Xvf4cTJLB5T4wtqtXJyPKeXtQ4ISv0+aigYZXbcXF3K5/SKvbl+FEe5wo4fiiupI1lG/qJwsmipi2HJHit5fozUG+AdtrHq5MlUptXFBzlA6ZkmOEKGrG+tIfnuvxD+Zf7vMhtkY+ytPPiimuwaAfVll79lbKJ8mef2WDsL0PraFjWq+mfLOMdBfEwSvqOhbhZkFHYAIkk9buIpJqeTAwJnPuwRfp/JVQBO2UVhqqXrhqiqJmezs6EUpL/1k1T2KdQxcv5JrxPyABDTitC9uZHM5qO0WMWZoulfSpIs81mL00I1mbwXH7FwfhMkEAN2oWU+Z776VGee1+C40lfEBVQMcTmVAa9HSq78UOV39CExzyceiifvX5tbu4FVqwQ9j/MHomGHBAfVU+7eGk6
 pYIFCIH3
 p4x2xfHypXB+AeKAovaxxeqHe3e3Qag8QI47eN7bnfR9ifngWg0noyjj6m6/qpNlI5Ncp+Ja+2H9vdvLJTazME3l4X7anil/cjBI7RRpWQ2carmaig0uevzb/Du9cWVgBlC16OO+HbdYQt8VJC/ijKoZ0ICXGj8Zwws0eB/lj7YmW/G7BuYOpx+jhVay7jA/jMgL8y4JauvaRgAeq92ecW6SelIvSeRqDH1xCD6nWS62FAoRJR1YKUco64iTpT070wNB43UCcqNOIsbSzwnvy1uYX2kxrAoXQd1WYmBhZ3v4lGXtyn5O2eJyg5VELm2357h6XsAcwvj/QKeTN+gfMIobEVxHhpmYTKM6X6GTmRrQO4Urq77WBG5tdb+euZhRkt/g9TK/C0U9KhK5vCq7hDGbwbMUpMmaDYGztP6cMRmZmkxCJeI/V5+waip4YyRrG2tpN34NNsjcUWU2qQnEwxsGK3R1thku8U9jed9y9IMhLUdWc9ov3/peyNxFEkgCf/k2SsM/vwWtMWH7nsu7yvgtSU8T6hOu6/CVSxW1nEbVzxabP01BgKhm6iFM9Kks3gkBKGYB89hDSQR8vJGvCcf54EqclVtyfpZc7MKYtD8DCLZl4VA3b7CY1TShx07nIQdzvW2PP98xJ9aOMv4xNEgiKWqk96n4y3fQJnalUlKh/CaU46FlhZWCjlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 04:42), Chris Wiseman wrote:
> Hi Sergey, Barry, Nanzhe, Andrew,
> 
> Barry, Nanzhe, thanks for the Pixel 6 numbers.  32 MB to 182 MB median
> (622 MB peak) is a real regression, so the shrinker removal shouldn't go
> in alone.
> 
> Sergey, moving compaction to a background worker gated on
> zs_pool_can_compact() looks good to me.  Three quick things on the
> sketch:
> 
> 1. Can we make compact_threshold writable after init (like mem_limit)
> instead of returning -EBUSY?  Android needs to tune it live without
> resetting zram.  That'll just need WRITE_ONCE() in the store and
> READ_ONCE() in zram_schedule_compaction(), since slot_free() doesn't
> hold dev_lock.

Sure.  I didn't want to complicate the patch.  It can be run-time
tunable.

> 2. If it defaults to 0, removing the shrinker regresses anyone who
> doesn't know the knob exists.  We should pick a non-zero default from
> data rather than guessing.  Barry, Nanzhe, could you test 5 and 10 on
> that same Pixel 6 loop?

Right.  I guess 5 is a good default.

> 3. The 10-second timer doesn't know about memory pressure, whereas the
> shrinker ran when reclaim wanted pages.  Not a blocker, just the first
> thing I'd watch if the Pixel numbers don't come back down.

So that 10 seconds cooldown is there because those slot-free calls don't
come alone, usually.  It's more likely to be a burst of slot-free's and
10 seconds wait kind of tries to space them (burst and compaction) out.

> Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
> now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
> with Sergey's patch first and the shrinker removal second so git bisect
> doesn't hit a regressing commit.  Sergey, happy to carry your patch or
> rebase mine on top of yours, whichever you prefer.

I think your patch will go in as is, no need to rebase, the remaining
work will stack on top of it.  I guess we want shrinker replacement,
just need to figure out what do we replace it with.

