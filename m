Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9682C606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN3Kd2ma
Received: by kanga.kvack.org (Postfix)
	id B4F506B00EF; Thu,  3 Dec 2026 11:17:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFF266B05B5; Thu,  3 Dec 2026 11:17:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3D126B05B6; Thu,  3 Dec 2026 11:17:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 813BF6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:17:00 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2AA9940732
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:17:00 +0000 (UTC)
X-FDA: 85503175800.17.96DFBB7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 470FF120008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:16:58 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nN3Kd2ma;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796314618;
	b=5R6CneyBNx/dO6PmvPvzyubb5I8+kT1O/63E3I0OMtloqdUb+1UQbUGIbI6h5nXJNaHCA4
	8cA6LEgazmCjrPSHUBt/eeeUUiM3MPPBtcwc5rDB86CRTiCOCkERKMmN6tZCAjn7IHuOUM
	HFQU/Y9/ZacmzvlPGF/FuQLcjskCsYY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796314618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8kRs3vOBww7LlV+r4DMamu/hsAohFm/EAmEgWaQSQkM=;
	b=43mCe+31QQVDfDRt7QMDJmhMq6EZRU69KAM0Uksso3ouWLvZcL5fIhRZtWuUN8rgLJ79cw
	F3r6anZ4pu7p2IbPR4wo7TiPvXcfrG8AaaFd81v4t8FfqWKBO+o54ahDtvLrIVKaqSfSqq
	thtyQ17u+xDV+rYbXwSuL4YXE5f92d4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nN3Kd2ma;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6ACB84029F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:16:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326421F00925
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314617;
	bh=8kRs3vOBww7LlV+r4DMamu/hsAohFm/EAmEgWaQSQkM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nN3Kd2maxVBRqAhEcik1IvFmmkRbYVPyMojg7XA0wBCBycaxwFmiflKmZvD7GMKnD
	 E+tlPLgkUARbU72yNuIZNfvUmwWxaCIKVXbw6qSiyeW/tLk9KoURR4pkgWLDe8puBK
	 OgpYs9hJSOAB19NUzjCqftPIc6MSzA7tz43JFn+6zrKZXafP9PTqYdx/6/EipZVSkj
	 UChXNKLD+rGRMhjt978XnxIgBIIBNwBT/4VhIjCoxj8kJrQ62eut3X01fn9gK4lIQZ
	 aB3UL62aLLDMZt4x1UJISVCHHobAkb9wK2MrF2tHg0T+vyTFieeLvXTnTz0aoblHVG
	 HEI8NujYctVJA==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525857cddcso3222166b.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:16:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEraht+Hn/usngQqHayKFyRLzTVuPMEITE8mSfbHrYLp6LzaKRbts1s/0USNcyWhdxCy3JsWMs5dA==@kvack.org
X-Gm-Message-State: APuU4Z931dn4gFxvBqWtZgaT2uUTVsmFrskSyt4AUv9ZlJhSvSWoEXCq
	oiBPhtLMLukifhXKABUc6EGY1rbdfpej7Ux27Jgs1o3luo7RyIR4+9/gypClaiu3ku4cMrAV+af
	H2MWXpyGWzslgA+KUMg9mnQZTYH+Q+vY=
X-Received: by 2002:a17:907:2d13:b0:c50:ca93:19a0 with SMTP id
 a640c23a62f3a-c513aab9bcemr3720607766b.40.1796314616097; Thu, 03 Dec 2026
 08:16:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com> <axD1mD2liCtT5rfN@google.com>
In-Reply-To: <axD1mD2liCtT5rfN@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:16:44 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
X-Gm-Features: Aa3M54rZ3RYyPDguKZjyoziKykOXOSuZ5P5yoAySiSvTDNCWWQ4J5X44cp5KzXs
Message-ID: <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Barry Song <baohua@kernel.org>, 
	Nanzhe Zhao <nzzhao@126.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 470FF120008
X-Stat-Signature: ny56wrd7nnwuhdygw979po6p9ju3oqjp
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796314618-271623
X-HE-Meta: U2FsdGVkX19d7mvSF+UFDk802jRIBVrdM4pcVsP4rT1AIO92sYf2Jf6Ww4WVSsYA4nf3co+CDJzStI1py9HSf17DZPGjl9Jm1aEd9K9ZOJ2Q7yGgh729s7GQi6IQrWCX2Haxz35FQzWQ63yottkGn7RwJzt8SvSoliqobZ4iwi/cUH1UQlwjwxqcXJ9NckKnAGhqPwqcdnV9QslyvcB3jwX+NfL1zAfKC2w2cCdQbajTnqR4jkfYaALtvCVXcRjyvIef8DQ3R9q0SNWgNpVNmhHW1EGcfPFL0WPFsIQFX8jYCfOfTV66Bze/pYI2/qZVgkNFr29Iec3zMw0kQs+DYnld9iF+VXxhDEVbYg3+DvHfjajl42M+kBIbT0YEBAPKiU6cujcrHp6xb8tFmSFXKvySPvRW7/VF30QPPyv4GeYE4RrF8RQXc8VU1x+4QiLcdm9rMpryXBVPJQX4FfUMc4830lz9YihOMUa/XDv1qoG+oFDEGtClsUdTSs2c0YOBI5O2l3rM3H6iQRoYDfKx/pMrgq0tgVQeSLDCuDod4CDH9yrkmsXhVxz0ge/dVHsn6K0kvgjWs/mSEosrFeuyX2ZzdCVB6szkWvnJANFtsn9hJIMd/pPjVjnLCO72P+Wl4IXTrPATEVJhGWKGcQ2NIZ1AOsuDUpg04hmgvuwD50I5nfsRwiXS2Aq54iclUjFDfhwdFeSuJIXhWRA9fLf+rT9e99QY2fakqdl4dIlSh08Fne5wddbEv9fj5Rs2lVjqGfOgoJToDE6UHr1CmDSd+v+UbmmWKLi45f9TIOeJXI13B2vvn6BIuwvvfCkFbLf52P1t+GYtOEO/dwdqPkuvlotF3YAtrSChbQiymhWv0V/AW44ihnLzMlCJTXVP8dOs79qlBoUDOXASUGXSScpGSggpfO2F9ZuTsRtrdXv6vyAFAN6FdeDIcGTmBw+um6zENww6haDUee3sunoA0+B
 OkepOwrK
 C6ZraOY1qO1QDWGmtjsohmrTizCWyUb21VRdN2Kut8iq6gYXfGRCvm9SCjOb6zFJSRqrcXtqFFkDPeNFeqcnOgb1ZK6B/xL2qUMEFibG+1cbbQnfJpe33hcQJW5GI+mp2czH/SOPO0g7USr927epaHy8brnmrhxhffJjVFpcbjED+Dkle5SzuVwncZmc6aKL2KmNqC7Dw4yELtD+R1aVrSujnCPaC2WWE8lcxPLnm+wM2VTmyh2edva1oehcMkNPWUK/XzVqCiTzB/o4PM7eF2MNxTMCxDZ7PSazV8R8SdT1rYIFa0H0cwAt0t+W6xqpA/DreqDnd7bKKGN1FB/Fro03JKrW8pGUaehFHGT0ybePwO4KE8adgjOd0sMATe8dRX9e9XsHDgkjoNB6tzomNx/emSRozUKxVy/RAdB4rRa2+/uUsNkILlky1E9L4L5d7I4/hwPuQkJzKETXmKyC/G/u2NW4svlOoGw0m+ZI8QLkQozFOZ1xFmeiPdxaDUMea2oHUHuEU+nP9kFhsQ9azRzgLJT3zFWgO99uWYBKG6XMYNsZYHtt1prg5c86X5WNInP8/usCTJJnW6ADNW7iR1vcRYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > 3. The 10-second timer doesn't know about memory pressure, whereas the
> > shrinker ran when reclaim wanted pages.  Not a blocker, just the first
> > thing I'd watch if the Pixel numbers don't come back down.
>
> So that 10 seconds cooldown is there because those slot-free calls don't
> come alone, usually.  It's more likely to be a burst of slot-free's and
> 10 seconds wait kind of tries to space them (burst and compaction) out.

10 seconds could be too long or too short, and it can hit another
slot-free burst. What if we kick the deferred work by a smaller amount
every time instead of a fixed "10 seconds after first slot-free"?
Basically, if (let's say) 1 second passes with no slot freeing, then
the async compaction runs and checks the threshold?

Also, does compact_threshold belong in zsmalloc not zram, so that it
can also be used for zswap? I also wonder if the proactive compaction
zram interface should be deprecated in favor of just tuning the
threshold to have a single mechanism for zsmalloc compaction.

> > Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
> > now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
> > with Sergey's patch first and the shrinker removal second so git bisect
> > doesn't hit a regressing commit.  Sergey, happy to carry your patch or
> > rebase mine on top of yours, whichever you prefer.
>
> I think your patch will go in as is, no need to rebase, the remaining
> work will stack on top of it.  I guess we want shrinker replacement,
> just need to figure out what do we replace it with.

Might be better to put it at the end so that there's no intermittent
regressions. Not a big deal tho.

