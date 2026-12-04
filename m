Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D04E1606A688
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gyB0nTWT
Received: by kanga.kvack.org (Postfix)
	id 78FED6B05B9; Fri,  4 Dec 2026 03:24:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 740AE6B05BA; Fri,  4 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 656E46B05BB; Fri,  4 Dec 2026 03:24:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EC94A6B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:24:07 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5D4AAA02C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:24:07 +0000 (UTC)
X-FDA: 85505612934.26.967EE0E
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6C264100007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:24:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=gyB0nTWT;
	spf=pass (imf05.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796372645;
	b=GQzEFqOha54U7WBHHaPfE8hMpRWZlzj+ds24Hx5u0ltwQZvEaLWMZNG9q6Monvoa0ekH1M
	zxfjOnzdb6kMGap6WYE/1XO9BRFKZ2UmH8i6CNZNbGhUunKcxK+r6CaFuxU/fp06+gtAZr
	DFP444VNFr2weF4n0Zqae6bcboWRztk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796372645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
	b=jXI+F452NeFs4WPSIrfqt5P5xifS/W/DLg1+B6Zu0d1u4xGeKVS6yHpvBFlD2SBN3T+9+r
	reDxK3J4KFeGGWtHjXoEqqfe14S4n8lifjTMJ/fldesb8L8a+8e3wjgrXy9A/z/XJZ+3WK
	HVKTdFTnc5MAZ+HnaeNcmayopZCZM0o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=gyB0nTWT;
	spf=pass (imf05.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1016455f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 00:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796372644; x=1796977444; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
        b=gyB0nTWT+N8/6LpM93AaTbIEZpRr0e+06y5fZzn3h7MEmxSnGaNT9I6ibg1Pu8dylz
         VCzGuzaekK9QqphTsn2pLqhO4dra6ff5tETp5YKNmD5mXEaSfxvx19BnoFBoAnTcpNa/
         NgcO9wpzH8XdHnKZovuxofyAS7oyUA2KWfIvYVWTEgLNkMrh7xhHssYVNe8G4indxl57
         /NDL/LbVmDoqyHeJMa/Hx2BblhCDq4BWjbywBxXxe2Y0XAypD7z/z/WEnkWGe4moF0R9
         FqZ8BXc0Wju4EUaeEYcp1RlaPc88eVTColyWpwwKLuVoIdFKHlSpLfNs2Qw9CWlvrW6n
         0/2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372644; x=1796977444;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
        b=2QRcDUgFNRzBVO4GnWYYuNbClXYsab5FHZNyhBbup5FR4jywonzZ4zENo47yjJgWIX
         fcYQ3RYajiE1eogr3www70u4QIX7Jii4AdTqZfvTi4wfm6R5b8F05ADmSMHzpsON1vA1
         ht9Wts3zHq0eJr+Jdq40jqVTaHCxJkXFXusqHVB3cH84Pd25WuZjEhgjK1sRjDZMp4fd
         ZsTKfDpHZtR9uIBHJRR5prGOLgAVBUqUn0ki2e/arWmwizhz6P7bI03dCNpAZk5YCZT0
         bYRaWcVLmld69ti5wGVW1GJBJQwZ0IswHIcRsqpZxKHGEdxU72vHSA6NUf9zzXjWTY+T
         wshg==
X-Forwarded-Encrypted: i=1; AL+hErHGPF54Da0cTv2fnqFSk4ayu0OfmLl6DNOn40764cT9EkBtAg6iGYPhKKmfLk3CfBrY4wkKnF2jgg==@kvack.org
X-Gm-Message-State: APuU4Z9Hk+pWqyvID7hHBX5wMendCyWfB+C81K5kLoh0mWVs5sfIvhNz
	kxumtiSCEl6k5cejnld7Vvcu+yPtIJTQUt7T2t1n/zJpSfSK2c2/HMBt6u4uOVYKqwk=
X-Gm-Gg: AZFdTZcuJaa73FLUE9skDf8oP7eV5Qo/Vtj0uKEC4K05yNc9fhjkwCIdhOUYcGaY9JL
	6Hw5i00udoyUCWDdn0dPRPWzGBzdiLbKQ1A2C1gEjwnzmDvvNj8XCXjFkMSzkPA/gfwCsu/WNFo
	XhBY8Vl8QFY8mo5p0AUIbVOuMpFsEDCB3TFc/dFDq3oxw+5eQmbAOynO2xgMP0X50RhJuovzVOC
	QTbvEZ8LcckgYZWIU4fqKV6ogsdKgYjAAbXpFbakGKUmMTmTFq0V5edDnsW01zc40QuiVJ0gpN3
	tJs0511Ckq64FvMSJmzfBbg5ZkxOyIiLfNgz48BHwWn04bbQU8RUl8l6xo9ZOs153fRXEGusnUO
	mALbdw7woat34iSSdmps2XBz+WQeoRO7cyYIGZ4WEw+ro1djg6Nrjac+SHG5JJlSrlUZssY2oIg
	W6VDJG7B6e1EbbKxTuOwCrbSRJ/w2+MPzhvz+8e8Ipsk4plTyyFRVW5Fdd+bCgdpHZsJ9YwNhVp
	dZUT0s5MI93lQKPv90hh5tvC+py/HlfD4xWfJFheps1261YBX1J5XlR872HRwQIfnax1FkxWB99
	qD+F79TcN8q54mViFISbo33D11NxQkcXP3NWyOzWPg==
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr23729385e9.13.1796372643832;
        Fri, 04 Dec 2026 00:24:03 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm22004185e9.4.2026.12.04.00.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:03 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:02 +0100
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
Message-ID: <axJ4opmpMaWVsIdc@tiehlicka>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
X-Stat-Signature: 5yd68asw1pekyc4wbzh8wmgip7awce6g
X-Rspam-User:
X-Rspamd-Queue-Id: 6C264100007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796372645-124669
X-HE-Meta: U2FsdGVkX181sv37HnXWhLV9fu95910EazD0ZnaQlSzDGFtjfQNsVIlt83D/aapu/pc4HZ7Odld89LmxHTc+Pdvn0q2q71jhWbkWk/q0m0/PZnRSOK/3hBOG/JVf6Li0uHLOHdxe+06mNFbbudpWydPbfascj9pbSlELEA6sxJkxDyElpLQ2UokQF5PDDPRdKvHhuFJBsy7tLRiubWbac6f6rcOkeeZ70M8kkMeMdD5GX5bbt6jT6SaOVYabLFMEp8HzEqAh2Oi7i8nQBJ5u3N/N4XG+z6Y+ytOov+DQEe9S5WYcnaDEKGMPkIU7MJnnDf6wtFRkzX6frb8uR7tTkLH6HEJ1YS8ceEv8e03xv8RJEbzlWGmw8ewZh2vZGTtoJ2rClxV/BBgDquiZ4Z1jM1Sv9ByOlkQE+QIYswcHXdtN9+ape+XQCcEINqwB8PmY4ZKuWVTiDAwFpwfJJJJ1DxevImkVgtL856jKTDKi2Xg2rtFjdbAZjlXtmp5rEvJZFnXj9osA8xjsHu+FjMokmq1FbAh+MaIqblFcW2/jl/N3rn08+2cGYX73pJ9limuYFdBeiN+dwcWilgqPkUTCfs1V6iO5Jdpqsy6sPMHsJO/wuOjyEEbO0KGzje6KaYEgZrtJa+xvyJ+hxptN5ICAtuWqTicu3ftfU/tjO7gvAtCZnhH0D8HT0lTvx5RCojooYIOGeCiHLiSc6Ah4yrUIOLGp6GFPw+eTYlitrGBhg+vEEJB+D40+OyrSf/VCwV1yTlPulLKLeLNImtj/W2muMNqYJNXeQ4PfC8rAB6mCnvwo8DE1y8lRs5bmCuOe1xxAtTHePRo3nV752lKgLaRaXU2mMUahnt7DWbWs0KOORAwpXs2QQetr+r2Fa12REHhmahB7dh2VPuqpL1C0r00oCKG3vDfT9j0y4Jjvwo/6bxHfkfkl7wwpnGZ7cOVOyyG8DZtdcgvV307UzKLGVxP
 n+AC9G9y
 zhMV5BT51gIIMQ6xNzpPXhCL4LGm+0auBOhwNgqRxaSfTXc2YP2WiK/ljTLerIwpnlZzUDPKz6IWYpgQtzhnP2LqQYZbYUXLsGUxFvWKAOyTs/ra6/lSg3u1g/CgJWZ6aEYftaNON0M88eDwngTMQ6XYXVM8E3eyLY1+T2/Yyr3dkpG2GYzwtmguWl8tytjQzJmZ9MMT3+k65jpkY7EJfyqxz+H4xEX2kjNTDUY/dHlSlXO/5h/kbWyGQHOFgOO07PDykbYh6fGlxNQ6AW00v2CUZqj7FJQbgiAIINZ6NZUh59A3SEpGBufUkPJhZf8seEuQcfKwB0J64H35EQLd3Ydr/BJJcwdsGFVxo0LAOdJ1yn7gecuUVIKVoxZBm2KjI9d9FumrmuXqW48WtdaVAiJCAEb/9zabe7PaJpz79HSkbMXKvjGkHKnMWXOx0N7z16ebdd19mjl1yEftVjqConQ4lFgrjeiVl5nXdOJbr8QzvZ6L4Vmbk1T2MJWQ2yqqAl9YcgUI2TqIdiGSxzUdHSVSUqUUlR2IaeKKSiOPWi97+i1+5IStrJA4c/3p4EAOZP6BM2qLnLGSbLOQkuaOWBYw7ToJSRNv8ac8qTzuvWPsnn5KWoIsLc84kdg7RViD4GLAr1998AKKcdOPea6EgwTp8zg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 03-12-26 13:36:50, Paul E. McKenney wrote:
> On Thu, Dec 03, 2026 at 09:42:24PM +0100, Michal Hocko wrote:
> > On Thu 03-12-26 12:02:00, Paul E. McKenney wrote:
[...]
> > > And yes, my concern is that RCU grace periods are blocked on reclaim
> > > while reclaim blocks on an RCU grace period.  But maybe this code is
> > > guaranteed to run in its own kthreads or similar?
> > 
> > Yes, oom_reaper itself is running in a dedicated kernel thread. Is that
> > sufficient? I thought we could have an indirect dependency chain
> > 
> > RCU grace period			oom_reaper		oom_victim
> > allocates memory						[blocked]
> > 	looping in reclaim		rcu_barrier();
> > 					[blocked]
> > 					MMF_OOM_SKIP
> 
> Good point, RCU would need to do non-blocking allocations to avoid
> that dependency chain.

Or pre-allocate so that it doesn't block from inside of the grace
period.

Anyway, thanks for the insight. I will drop the barrier from the
oom_reaper and also the global memory reclaim 
https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u

Thanks!
-- 
Michal Hocko
SUSE Labs

