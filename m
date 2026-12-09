Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1FA5606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IBMhm7xV
Received: by kanga.kvack.org (Postfix)
	id 2ED116B05BD; Tue,  8 Dec 2026 20:10:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C54F6B05BE; Tue,  8 Dec 2026 20:10:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DB4F6B05BF; Tue,  8 Dec 2026 20:10:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AE4E86B05BD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:20 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 02AC940298
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:16 +0000 (UTC)
X-FDA: 85522663674.04.0914C0D
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2C0211C0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:15 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IBMhm7xV;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778615;
	b=Ga5+/f4ZNGA5rlZ05s5O18Z0KCtshMlaXPwlIrI7/do4MOmMCVmQbB08sALJDOwUdTsOjC
	uaZdLRqx5/N19axSrBCEA/x4LGZxBZMx9XSxZGiHk97U9Z2HbkwvYVKsxniOO+X5P/ygjV
	Q1x8noZFpWLGkdYlH1GavBTq0oMobp0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
	b=KInxIc76fCl3Ak6R9ru0XUObOhtxWduaci1vAUxYc5rUAQEczk6vSRSdRnTuitVDrbFQUd
	xWiA2LWNFi4uEBeniPOaOi3N6Yw0N5G/6UnnDqWhY0Lr2p/I8mCjGd5FssuqQ6d+x62DB8
	RsrTmLl/xhKR36Om2PpdjT72G3HKLEY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IBMhm7xV;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da69e7c31so488690d50.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778614; x=1797383414; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
        b=IBMhm7xVVru+M4UsNSNtYRa603sgSi3X4+xCyF5QSRdjnl1n4gF5x0c6+CdaqhFlt9
         jZeFBNCZFCqlT9WgTEJY5hi3AYdlxON+oATJ0/M0CVulthteNNWCdR9FGGP3bp5q2zD+
         2cRITk1AYSTJdS1mYJtvM1kDEV7zOTyNgICFY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778614; x=1797383414;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0djM9YNzSFNvOwYeooxBdgEuGkCDHNSs4ytyF7k2Kuw=;
        b=BRnGpzMdEnD2keDvosy7omsxH1XFCJzVCZVhrxg0cnFrqaN4jpIuoVDgtqlLq+lb41
         GnM/24/TG3qnZqPegnwB1nUHF0lNDRrZMyVvgQTIiMX7ir7ACxO082RgrgJ3RO65emkS
         fZFXTimFyykT5URt6dhx0wKLFSeX+WO7JOaHnxKdX1ICo1Knm5uGnueRgB1CvoMCU3z0
         NWStUixshImCN6JIX3t6O8UmAwXXQjCqzWXaYauySSYw3MPyVFPm1yW3o0fAsAW3iG3i
         gUPOwlU/34EPPNFPgUhruqH0d0j0rucJTdd4GFz2HZnVXxS6jRnQN5KQbpnB6vxLu0Ht
         YNCg==
X-Forwarded-Encrypted: i=1; AL+hErFhZZGSTNWn0L2xGfH9lwz0P4jdbOX3sxXeh0DoO89EwXXRkZ7Z1NY8h406Dtz0MCeA364/MrLkbw==@kvack.org
X-Gm-Message-State: AB4q+uGT0LnS+1CIhA2f8V5gqDFfFpIFKVWUDiYLV4artE4q6NNVOJtN
	rodqvV6qktO8qkyN2BZFvm6Ccp5zLI7enr9ynvs3RblWwQyfmrq3lNGkHQj/Lgk3E+s=
X-Gm-Gg: AZFdTZemyiROiK8fgWGqvYLY6cgsSzlmoGKyyVzpwyQNVpKTSa2Q8FC5Z+/7wET1exJ
	s525HULEfj76XhS6I8YR4R+BnPYIed1wz5aIF1Y27wBpECAWtL5e/S2dyDMMDyqaADijKv0yl2F
	x592FKKiyLKlYxK+SaZtZSrXqYocfK8k0k4Z7+7hpW/kZ2NbW9TUk1UZnZQcQzJOcFLMUUVzxuH
	Xm3W9EnEHr4Wfbo0w+4vQ5AEePmAQsruEI3FynX2k/Db0pU6f9pGdlvY7hj7cLA9LzXm4t0f1vd
	WvusMiLjHxUSWMUUqVCPZwOzaBiUXk3Nn9f6Jt6C1QTAk+yzquwSAe2Vrdtem49nBlcFOx5Kiiq
	cZPh5b6OdzvxIUqouNnwqx44qBZigOxNWUONYLWgyIKvqM6Nr/wwrhUQtsHiLvBB290AgXz5Hhj
	amR5OP/+YCAlMPx8bIDP/7IAanDjwy775cAmMzIA7k2Bxy7q8xrQ8gePvEXlZGVXQQDAk2gSXy7
	oiouK1A3fFxz9Jil1PX7pdQvSKBCgUXJsFlvi3jG43eCGwi5l5dO9KEaY+WvtyrBAu52KppzyDX
	TqnQDrbWPUBTNjasU3hFGWA8jB2iciTXy6lpDM6SRCK2jQYqQcIX+NsZqpLbEPLa1e1KKXXxZGq
	EWaBFkQ1Ben47hvNPsiB6yATncphq6u7BHqKCgdteKtsuPmz2saYF4w8CdGdwghQyWN/FZAmzgS
	5bko6/sShx4texqx+j2NEP0RAUY83QQJvGP9S1/gGfd9yO6M58k/eG2zNMQbIIFaLnuM43cQx4Q
	HOJxC3dV0HJ//byVaQ=
X-Received: by 2002:a05:690e:4087:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-6802d929a35mr587646d50.2.1796778614221;
        Tue, 08 Dec 2026 17:10:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369437sm634116d50.2.2026.12.08.17.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:13 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:11 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-mm@kvack.org, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 3/4] memcg: cache whole pages in the per-CPU objcg stock
In-Reply-To: <sashiko-outbox-255282@kernel.org>
References: <cover.1796670031.git.chris@chrisdown.name>
 <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255282@kernel.org>
Message-ID: <axiqc3qMqlEbf5m5@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2C0211C0010
X-Stat-Signature: i9i3wmoy5k9op1935ujrp7ga5eqspdzx
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796778615-148599
X-HE-Meta: U2FsdGVkX1+VJu/qpbrczqNKDpKNJTkCAVVqfCdLAZSWV9GnW02DaDf3kzeGi0mT0numWtSwiSf5Yv9/7B98+vPuW9mlOQptdrEd1ut3qL7ImGBm1ABhPIIgcMy17r49QBcKht1Gg7v3uq36YkuNQatmNz54axLx9Mr6fwjbFeSbqNYeCWLP09/Q5j6SEz41hctPi8NXONTn8jUjNk/HMW5j7LRiDvu7PTPuldMpGhFrNu9kPNFRKOenrfoClSQQQqZp8AwjEmbQpNxPKGgzhWMkmEzq9ls0iU+jj99ZrGZAnLucjcosodKEqwPF6OBfYWeUA4Eo2E2JLap+7Z9Jifl2ekhxoRmuwhr+uOnueclrx5pb2xZKKWuLx2ueb+8YJOESqJHimrIC06F/MRVOS60YNR4KK26q7/Eqq3vPhzIFuv0X5v8nMdWiSupYIR8Ko2zfW7hvk4otj98eHnKDeXQp6NvXCyoJq9WloiST820fwFIu7f4OYhI6IK/lC8b32/FXl4uuBN5OZDF8v5rvzuZrpI21MEIazNiPOfLE7QVp5q64AeLxZgESkqc72gedqugLrW2ejiheTvGQJdx8kKgZUb+V9Aawigb+zOkX3solZyw+WhNYEuXqoWKu+oBscjhA2LP+lJCpBVqO8/mjqdMB22wlrfDqhrziM0MyhaFF1s08Zg1TSBmKM8azNnqF2i9xbAp1t4DajTPXC5GHR1fo6SwQ2ApkcC5LGj4zRInQpK5WEqTSpFqNA3EplmU2j6T7YK4MZgZEfSuc5qVYV3zAm08cqbF3U8hziUU7R+1pAJp27EhRMstUvt2bgJ7j66TB2Cm/PiH4w+WKJDiqKHOf8f2Anc0iYUnsjsBVthpz8UsbzJfl9s5VICGfZr0KWdqbtBHCoPGNEeiZnfUqsPBNVhpQvlsNJ7zpV/rsRRrxuOhNn2E6MwyicsUPGuj7zFqvmR2nm0gWA3sLHKQ
 Lr0p7N4g
 hrqifGLPU1aIGi+0zE5/fXDBCNq01Q9kdnKhKo/ruZJjpE9jzKKWtMbvvTLGNsWJdghnvChRix38yDOMnFOheJ8cuy7xtddYY3iE3sF2xuGlnWix6fekErMVJvQKOV2T8j/JXZH3gB1cizn8eePYklbefREVNaik5pbmzOrZcLVEANjkIMi2Ua23QehaCJvsA22BnYTepeFM2j1QOW4yQj14D5rrSpBqUtDjQ/VFE4Z/rcPZ5fMOwN6ZgZ9qTToes/CNbTI2bNEpQZL82mvwQ6fG3RWeOmsvFNL3EwjidRnR0maRmpfWOSCM+V+XmcSJw53hnUeIrrOH2nUL43dK3u7OFBMj87jU8u02f1AmNBIuhOXuLPu/Jg+n+UtedzKRJS0wsVGhlyM2Z2CK2yCfvlVFOFd0SUBVV/Q+hVluXL2REL0Xu8OVvQlG0AuBblc3oKB0xUk1itlgRQbxrEk6NiT2ZUPcE/9UvehLjKg1TLY3nvJn84wfn4y/7EqmtdDGyQHSBLC/Fs4OuMFR0u070UYsFgHaiVpk0nCdH4skAh69Ml1ZKUfuEv67TmNaYCJH679uXK54iRa//udBRbHYshIbJzjLSjuTiYM2MgyXRI2hrm+y4FRI/yHaFzObLoCFJe0FR+dCsf4n8eRQQNAz9PHgsDfbFIst8nAG3zMDIXhFW7ur8VjnDfxDmCw98xAaz4wrRL5aToYbPWn8tWnT5+JvZdlJ+FpZCWUg/2aE3z3C2Wevfv6YT4erg7fTN9B7BZQb+7wWTRQgFStTJnZIhLpbFDInzVJh9GnTx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Should hot-path slot eviction in __refill_obj_stock() demote cached whole
>pages to memcg_stock instead of calling memcg_uncharge_kmem() directly?

drain_obj_stock_slot() already uncharges the whole pages it finds in a slot
this way, and the patch only changes how many of them there can be. So
there's nothing really to do here for this patch series, I don't think.

I also did a small check where I freed 256 byte objects that belong to 6
and to 8 cgroups in turn in order that every free evicts a slot. That takes
the same time with and without the series (92 ns per object for 6 cgroups
and 95 ns for 8), so I'd rather not add a second way to empty a slot :-)

>Is calling percpu_ref_is_dying(&objcg->refcnt) safe here without
>synchronization or an objcg reference?

The scan is under rcu_read_lock() and the objcg is freed with kfree_rcu(),
so the load is fine, and percpu_ref_exit() leaves __PERCPU_REF_DEAD set. If
the slot was evicted under us, the worst that happens is one drain of that
CPU that wasn't needed. So yes, this is safe as far as I can tell.

