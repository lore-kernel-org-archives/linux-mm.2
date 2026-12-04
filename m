Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F216606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JWEH5lqR
Received: by kanga.kvack.org (Postfix)
	id A465B6B00EF; Thu,  3 Dec 2026 22:07:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1DE76B05B1; Thu,  3 Dec 2026 22:07:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 933646B05B2; Thu,  3 Dec 2026 22:07:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DED66B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:07:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CC5AF14023A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:07:35 +0000 (UTC)
X-FDA: 85504815270.21.7D77120
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf22.hostedemail.com (Postfix) with ESMTP id E3A8BC0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:07:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=JWEH5lqR;
	spf=pass (imf22.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796353654;
	b=qhN/wyJuGLp+sEBxdfMAwWrB2B1putezbKQCjYZa/MI8kpx4EDFJjkNmViZ4e4E8SmuxrX
	cPF13aIyWBsrhGBNWgWk7G9Gw8UoY9Wb7C/TGJVnJoF+U9ya4LOTGMcXmieFUZpSbyfTzF
	fArMDm5T+jXD8NGhTlkDAkqfsXWqUtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796353654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NqwyNX3n6I4CrrUkHGhE4+AJA2CTaoHex1bIbdlZVxo=;
	b=gFROKAPZTWAu4Qrl5uzQcIBaeBVV86poxGn5C+sWKeXRzEfn+L4mmqicROxTyxbIlLPVbO
	UtGJ2AMnnaY+wBfWaEKY7mF8/RCxwtR6tdWSCxSCiwxMPJL9kpXjrjM/LSEichpxS1dbbq
	p9pcT5N4L2eSmlUOB5aDK0oFq/nvAGw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=JWEH5lqR;
	spf=pass (imf22.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.171 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so949246eec.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796353652; x=1796958452; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NqwyNX3n6I4CrrUkHGhE4+AJA2CTaoHex1bIbdlZVxo=;
        b=JWEH5lqRSgROgTXxRIjIkmB5Mad0jlVdOSi/p+k7Lx61rzpgApm+QtlAGgPKmKS4X0
         U4kY20x/7DKOin7j9p+h9QOLca2DRKiyEwEeEAVWOmdflpaLizrRqIf8F2YbBazz8QHb
         nhwRQiryDSvhl/xK4H4UaOjQ92+Z7QFJQf+/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353652; x=1796958452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NqwyNX3n6I4CrrUkHGhE4+AJA2CTaoHex1bIbdlZVxo=;
        b=O9amsiXyFmAdHOGFa2KHdlUrFbvPk5wVNi95hBwgitoF0sTsXnaZeAW+ByJnfICsXp
         /z/Upok0gUyDOFyF43vq0JHzAvfSbE+kJQX3UtJs+36GUXHYiDmvaXuJTAq+CxAF8jB3
         v8K0NkBpk14373K40JF9xytmcZKc5G9tOT7Lc2YOBhBJxVs37rHU2JUCAGl7HOXn41QD
         +aue3V68VDJHKWrgLmbVm3kZqNEzu+/k10EopX4tdMhK/TzD7Wx6YhitO7QpFnRCycLD
         mquCZhXxaGyFXud9U/eNVJiaapG7ES3LRirfK+OhcHJaIWbdyNuVXYyT6h6izcIgjj18
         D9kQ==
X-Forwarded-Encrypted: i=1; AL+hErGKSAqmLyltgGZT2YhO7Z4cUsdZDh+MOy7umvEhUS7KjjfT7+Oz8me130OZEIx7V+wtHfTSKeLL1Q==@kvack.org
X-Gm-Message-State: APuU4Z8wHzNOTkwA79vhjJN6GVG6pGCBjl/ZR7hXAuFWMcllfH1JXdod
	MxsIXaPNt8MVDqqZWQEVbnEMzTtcWgonCDwDVvwciUI/KENtcHTugVOiAhLZgwgwDA==
X-Gm-Gg: AZFdTZd56JSZ8NhkOptE6H2MlRJ0HZ2uypEoSzaxBFpKnI0qmldVUJ2PuuWGrhv1Zyv
	hfJnZ4fDITTfbObiRunyyf6k/5/KnG7YCwYD9rsfcuc3l/hyZNXKhJZFR1qiRfnRv4yOJegwn3a
	pM8WR0nKSm9583t9A62PYNDHL1O/Ozhior06MYQRtrneYUz3TG23VB8oU9lIG7Wy5D5x1VORH84
	LUV3yr3uKIcVidQgugMBj6KSo7SHQ5T5TCwzsGQR6pEwTKrpw88UWZdxg4REd71M944M1m84WaS
	pYMMZKxX4HA+bKebFZSerw03QElEIPW0Z4azqLlccLCPTMHJ/oFL82a/xaTWkE5Tkgv5wsGvZ/w
	EC749qADn8tk7VoZNGez2cF2y/A8DIevso15v30b+ZOpMu4rWnyAZcRsx4hYAuf7Ud/Y1KujYkj
	2Ikkvn15XDKD4CWr6PvCwa9rerWkdYJfReM3yCugB0Bciklp2fhyQW2dZXartd/QsQIdg1KdjaQ
	33VjNKhbhZQ4hEJOEccWaILPecEHU1iesmO8FIMRbr/RJ6jPWQ05Ytr5rEq/oUQCJbbAA3klj48
	UTY38u8im1xs8rjBRt8MQFNrk5G8D7jVQBvOd3dwO6pTakhI30xjAEP4uVUr9UsEHqWTXOvVclh
	1bCnKXJ98ibOLOqk=
X-Received: by 2002:a05:7300:cf90:b0:387:44b0:fa6a with SMTP id 5a478bee46e88-3875224319cmr735464eec.42.1796353652475;
        Thu, 03 Dec 2026 19:07:32 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b1d8:8dc2:95bf:66b9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm2444758eec.21.2026.12.03.19.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:07:31 -0800 (PST)
Date: Fri, 4 Dec 2026 12:07:27 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Chris Wiseman <chriswiseman@google.com>, Barry Song <baohua@kernel.org>, Nanzhe Zhao <nzzhao@126.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axIiYQvy__mo40sB@google.com>
References: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
 <axD1mD2liCtT5rfN@google.com>
 <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
X-Stat-Signature: q38tzg571dnb1m5aw5ae7qxd9jn5tjbo
X-Rspam-User:
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E3A8BC0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796353653-64400
X-HE-Meta: U2FsdGVkX1/QYlMLw8hAOZyaf396ZJI4swXqCWuA12VP3ylJXDM9aK9snOwK3nCV6+suYY1pvvmeWMF44id+ZTsQtOJmCGV/zVX2bcWt9FD+gdKmOGDhwa/5N1tazodHUalCLqZLS3N0JycVpMub9iRnxfou1h4E0MC1tirideCoPXguzldf0xLS2Z4RCr1M2QHCXdMmI2OpkFV15K3u2a3aPurUk2e+fSJkA1LWO7cjN28o/ApFJW6iiBoklw3qrAnDXvD0TudnpmQurI7msUxsi8gKng3WUl1l4UrSxXnAshfjxqBNQaYsFMu6XwGhOm2ZQB7qMRDviabvoJ/x5eoj68f8bi+9CMJ9GleZ41x2W8JTwzeuUOLjixH+xIUQrVREslXaLCdpRwkq6/Yc3Y17Vl1k94jMhnahZyj9nCVHRMbdPfxgF/CW1cE7tr/jEpM/UEkT2o4eWAgvk+vJGQWNw9GAN7kXdONfj/THafdiRUxjlDIahdWfZCt+rUk6ekiAqNVCNKb/na0SCSsdkvGxcc+ZPb0oBrytVBR2KqFNoqm7EHK7nQnBT9mim29aU0qTH2HhQ57bymWY+CScQG8Huhy88gyhZqZtLxIlosXVzRj1yGulspFerM0AveR+taIChZjgviYij7i/wMilI3w1waVniYL6sS3vLWaZ88yI5FiUHa3QXN939eVpKNM9yAu36//a63RTyW4BGXwuLp6Ga8CFYEJSG7QDZt8d1L4iyWdBVlveVRDMREkBCT7mhV7LpOWY0q4610wVCxhVM2gy2C8I3fNstcjpNVCcX5IlcoUMJcm7xSb0FQ6KnwsUrm4kZRgld6DILCTsD7xVTAshjUncrmNJwOUDDcc83G4EOcOPw2EeZjJRX3G/srWqJe95BCPtLPMjxxAwljWkHU4JfavpJmtuZDZxmMgIct6GBnAz+6CR0/lwz4p0IkyV0bG5VWkGGouoK+IlNqB
 eE1fNHh2
 76e8Bv9Nb3rL2hTeHemRmiPHfbZHl30uaQZiYLAiQp11YVei5PS7hUpq3h3F7TXQX7zkeq42N4ptvOElLNt0kPyC37gkO8v+TOYAAnzKGHn3oH8gL+kqW6gyyZqH1/VpK/YX8U5Mi++rKMuVHQKAOZ/T50Zjh6GyF4tc8nljXKW39XMfTPu73mclockstYRfAF+ho4b0nC14QS+a8y1am/bCBdkyOtuX/+atdnDeSq/PvgQ5DD9y0c9NIJqaivXetXfphy3bVHrY3Qrtg2de6CshL5PSC3EdtaSU+/yv3fB7zZ1zVvL00FUyyL2zYTiaAYBoDRzeMLgEoqFzoN7PcDb0XlUAhFassMjZg093UDOx9jmQiww8ojAWIgwioBS0psLEJNW1EMpf1PeUScg34A+9BcclY1CLtxqfe1HR3uMQ+r7xaQf/6KG0Zz/VPCQqZqSuf6GLliguvw4C1JcDePiUmypItlpNd03yEMvcZMv1kAz25p0/TqY5aRgIq79nzuInaQNcS8QE0IdeIOyrkur7qors6DCPhKtJOAL0lAGP6jpYHj4Di35fN8TY5onzbb04jFtevWtAGlGBvgJdzJabsXoctFIgVOdc76IXMiwDGqocgyRtm+NMcv1Szaz+w5i/WkaIjIIS6TQ/WeGFr2hmItw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 08:16), Yosry Ahmed wrote:
> > > 3. The 10-second timer doesn't know about memory pressure, whereas the
> > > shrinker ran when reclaim wanted pages.  Not a blocker, just the first
> > > thing I'd watch if the Pixel numbers don't come back down.
> >
> > So that 10 seconds cooldown is there because those slot-free calls don't
> > come alone, usually.  It's more likely to be a burst of slot-free's and
> > 10 seconds wait kind of tries to space them (burst and compaction) out.
> 
> 10 seconds could be too long or too short, and it can hit another
> slot-free burst. What if we kick the deferred work by a smaller amount
> every time instead of a fixed "10 seconds after first slot-free"?
> Basically, if (let's say) 1 second passes with no slot freeing, then
> the async compaction runs and checks the threshold?

10 seconds static timeout was for simplicity, in current iteration
I'm mirroring (well, at least I think that's what I'm doing)
mm/compaction.c exponential backoff logic.

> Also, does compact_threshold belong in zsmalloc not zram, so that it
> can also be used for zswap? I also wonder if the proactive compaction
> zram interface should be deprecated in favor of just tuning the
> threshold to have a single mechanism for zsmalloc compaction.

Sure, zram compaction was an initial solution, it has moved to zsmalloc
since then.

> > > Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
> > > now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
> > > with Sergey's patch first and the shrinker removal second so git bisect
> > > doesn't hit a regressing commit.  Sergey, happy to carry your patch or
> > > rebase mine on top of yours, whichever you prefer.
> >
> > I think your patch will go in as is, no need to rebase, the remaining
> > work will stack on top of it.  I guess we want shrinker replacement,
> > just need to figure out what do we replace it with.
> 
> Might be better to put it at the end so that there's no intermittent
> regressions. Not a big deal tho.

Yeah, probably not a big deal.

