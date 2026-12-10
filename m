Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12F27606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mjpQM6pg
Received: by kanga.kvack.org (Postfix)
	id 0D5546B05F5; Wed,  9 Dec 2026 20:33:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AE526B05F7; Wed,  9 Dec 2026 20:33:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDE696B05F8; Wed,  9 Dec 2026 20:33:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C0BD16B05F5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:33:37 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3D12A1C3ECB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:33:37 +0000 (UTC)
X-FDA: 85526351274.04.B1E5224
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	by imf24.hostedemail.com (Postfix) with ESMTP id 60F5F180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:33:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=mjpQM6pg;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866415;
	b=Rahgoop//a+GYQjZ0LIaOOAG0krG12pHiEXa73UWxWH1+ncBoST5hxr5iMFX70L52BC4NT
	FMqSOtWFOTfyqlG7pDlJDvCl9qxiGPS+ABBpbmaN+jVmmW7c80AioW8KJ9B0ghZVu3b1ZA
	9ox6wh3yS8yje4Vx4OhfPtfGfY/hf5s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866415;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
	b=qC0bXpoEW7nC4kVyjPqR2NIGkgXryPZiw1mkFpulqtBUJrXTL/cp7PtRi6NUCyL3Xw3cGj
	/gx/XCA1eFWuoDbsG+khjUi/CqnUrUPZbRvSX+agzLQAA1Q/q38tsAbEmps/7qHOoEHzgA
	+LPImNy6cI8SAN3Wj1bx0mNWqjQ8B/Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=mjpQM6pg;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf24.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14f644f55so53906a12.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796866414; x=1797471214; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=mjpQM6pgWggwmaiUvFyaswRuMteL4xwFNA9bk1GSkG0TI6LuxY3BZb2LBhL6hmNPmM
         4qbv2x381kEYZzUMAHwb9PqFUHjpnVk8m/0R+9yW7msdlboKoCPOmevwbtbAZAhF97Fa
         gGTNbSZWkOKUwwxh+8in3rw5oVbYw6Y2m55AE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866414; x=1797471214;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=Ue7L1UHQI3yrr5/j90DsqZT8hqe312gWfVd+r3YT0q3o0JH0xuzJHjZJPM1VrN8dD8
         ToDoH2krI+9J/va9A1C3PqcPiRJX/sdQvYajfvtR3efboJOWcem3i/1c3X6GJb41jo9I
         FkmLRKylrqPu8pK5QDdkFduUQfvYDNSft+3Hjk5mNIRWHlUdazHhEY0HPipb0G8mYE1e
         DqqMPvZu8dv7P2zN4IgE1jMY/f2ArTlvgN+5HGHLZ2+KpBFj7eByLv/b6tarnt+XpxPZ
         ah+0YBJF1/PIpz6xPRELCSEjUa4EIH+6DX3Stf1jSLGCEuI83ssyHqG7cs4NBTdg9dMJ
         QjNA==
X-Forwarded-Encrypted: i=1; AL+hErFmXq8NWCcWznWv1eyJEefo8AWSls9jsU2nh4AZubRLaFLpSOZzmVSaWaEBi3QR1r66/oHuvRzkxw==@kvack.org
X-Gm-Message-State: APuU4Z+SpxDGmRelOfzucxqz/P67cA+tSGMqLmUBA+2IlDoD6jbnOjiN
	L5DsMSi1I25tp7ECZgqyuCnp42Cv8e+EzZ8JfSUDlSwUgyjJFgP+hM7HHzoDMNBuww==
X-Gm-Gg: AZFdTZcM0tlmzBge/O8viTpWS6vwU2RfHbhtNPG2HE9lo3Ydn8KV1MWxtW93lWgwZK/
	DS9RJpIfCZmv8ltWuExQKfLb+ZRb36UTg43azqJuaoctv4BN4U26h9lkxgn/nrM05IO2kDQ+dpq
	WEvE6Ah2XsgQN/o0x44vTP3Yfs8Y6aHp2Sc2bXdwejYwk9yZYairN61xPGr8/fb/cZIEHmBpLAI
	qsDVBOQscj6H+BXZJKwgzYyf/0N6xytpIO0UtTQnaRF2kBbod/cjf2rQZ/USwUNJ2IRqc6UfLNr
	VNGR9kAuFMlykNbgGOCw22b+/cx9LUsv3Kn9gjpwEO5ViKd67arbCAS+evbMEa7ly6dhGsi8Cai
	xu47JM+9vyxYqLFDHV6V8IN7StDJ2c1xKunKCPg5hek/KVry/sJ/S6pF0KON5PpQ1nLqSc0Kj/r
	Be++gTrIpjp4FwURhGdcyIk3m9vfIyI+y8Nn7b74aaZ4BesypbOzjgrpSIf65759BXrs6dFPYXR
	NVAtfvB817vf9xP9aaTfCO9r8Dw8biLq7wEgPQ1UJ2rTMNHjW43oZhnHX8MK7uZIBMbe5FFSA3s
	NSaOPpPJVmMKzGcp9XxyYu2spSpveIrXyQPACXB2JuWVvPXK3yNwdmTHe7/cwPXgcvTK2g==
X-Received: by 2002:a05:6a20:b72f:b0:41d:5428:4e45 with SMTP id adf61e73a8af0-41d54285f45mr1928814637.28.1796866413947;
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ed31fsm2280957a12.10.2026.12.09.17.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:33:28 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axoA8280qlc5-gcN@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com>
 <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Stat-Signature: qqiee9sikfx7yok8yhord5k1whd16j8s
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 60F5F180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796866415-668741
X-HE-Meta: U2FsdGVkX1/Pk5j8jJtpgf+VOKCJxID4a4/ZfGekb6+MSyt5Gs3j+RmOx1j3xjJLdsAOTzUphJANUX/l1+JwHQ1ehYC7uBbMKwQyRzBLnBU/7YRdiE92bIyh8FOs597Gp22mch3XShyCfflzZwi1A4dST/RTK1iVfnL6aTVX30QwZyMl/LSH5hJtPT4OWy7VNgT+MDy8RGm+KIzT2d38Yh0q8z4vM8e6lOxDNr4LwKXh4QoY7hSBAB2B19yjOTwJhn1RTO4ewdf5pO7kVg0J7ZZMwIUxQNAdHkE8JF9ll4X2LDJOVAikSl7MVCA3wIeF11wdmvJmx3f2IwMGVsQpyVKekbwKW1Mh0V2SqFIc/gXT5xZo7JZF0jlalTZomnIjZgotQ1wdBIiNatzcetlo9TsXCURCGUxeD6oGGI7pvuEtoL5D++BVS2qpLotaNrWesG8lYFLgVlcg8ZjZLjKKFJtrER4X0fTkQ4qaY3oBUrVLB8SXyI0DgdICgKFXvdlSxQRA14Urub31xSa2OpRSZOQlNy7kn7W0tUWqYfFJ8BymN5UBs63pJkyyylNiLFl1Ir3mhZq1NQzhaa8aMQHYz/QyePB1AHACe/eFwRc0bbRS5tqATT+BiBs+F4ddT9OlVdzdWq6/VorEnr2Kw5VvgW5tk7MfLET0FDmeoMIidCrJD9D91luHmoWkrfiZl5EcsOZkMm26/3gb2QbNF/nAmkm16C9JmEVTXAYiN3RKxbD286D6MpBCwc2xvHqee4bLZVEeI8svvwE8le3Km2A2d5kQvbtvEgwGxAIIy4Qa7LOSrE4kBUWTfOcQdHzPSR2j2qdnZEiigxj9Y6zVqmrpBBXfC/CEWzCLp7zshSc2mdctaDDbK26gdDoNZnl/9/+Fgb3btOBZ5ESwasSKgAV5AWL+RXL0ZzUuVzP6twJLxLvNXy83ADnpxOjMO/zR9N0+L7Df4m2bz3w1iKozgSw
 OkDRYDt9
 XsTYmc9+HKjEcmz7gubOcRxX9vICf8LR2YAyaCgsiMgnb/pwjSmdZvzfeoBxg0lBaOjFLh0Vt7U43Idl1x21N91/I+fCpReCpy+0W2czBfA7Bwe1EZ/Vpb6k5hzITIN2EbASkQT+9HG0KbwmYhgEQdr0zlBeZnuapdWVW6GLVJmohnUYL4IWQz9ucuO+pBLIoLVzbyGD+8UGMgRjjYE0AIu/Prk9o6SbnPvGsMOO++Nd/YrnqyYOP+6hRJX5Y4U6CBvIdXJoWiMkT2tg1hrTNTMtDRqlanDgOQNWRK1NkcSaA25+yeS/bPgQdcpLPSDotJuQ3pnry3QGQZnx72XMAIDhX2Gxmnrs302Y0l3vAn97UytOzuZzpGRzHfFZphxeBeFZkeGFWhRFQmWx6Yxt31N+lkqBCPaGWZXVROvjljNlcQXr7NhliW9NY+FYe6DaD3PuncZqQWnbkgoIiLwi1NH15qOef797IC02x2xE16Mc+6tuXe1oHUfbny08RuvfD6Gd2vbp2XnBUAB9xKVsAScmleLaNIZee3956pnQi8/aq6GcvVbNmAeiuICXpmz6MH9FlxgFn25U3+IscZEDvnGh+AJc/vcWR7TJBVyE02SoYoQyCUr8jptHWZK5XA4M4jmCiuklO92pOuGPaWrG/cyoUL8n9EE7prWAp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/09 10:19), Yosry Ahmed wrote:
[..]
> > Sure, I understood what you meant.  I need to think about it.
> > Primarily the concern is that maybe a completely different
> > sysfs path will require some SElinux, etc. policies changes,
> > but I know nothing about that.
> >
> > I am not opposed to the idea.  We traditionally had everything as
> > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> 
> My main concerns are duplicating the knobs between zswap and zram, and
> if we somehow allow another backend in zswap again (very unlikely), a
> zsmalloc-specific knob could be problematic.

Sure, there are some benefits.  It's not off the table yet.

> What if we start off putting it under zsmalloc's debugfs directory?
> Then we can promote it to sysfs once we hash this out. WDYT?

I think many embedded setups don't enable debugfs as such, so it
likely is worse than new sysfs path.

