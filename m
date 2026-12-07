Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C670606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjQhhaIL
Received: by kanga.kvack.org (Postfix)
	id 36B856B05B1; Mon,  7 Dec 2026 12:39:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3433C6B05BE; Mon,  7 Dec 2026 12:39:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 259326B05BF; Mon,  7 Dec 2026 12:39:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CEE696B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:39:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5C2391C43B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:39:25 +0000 (UTC)
X-FDA: 85517898690.28.1D6071E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 787EF180003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:39:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjQhhaIL;
	spf=pass (imf24.hostedemail.com: domain of "SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665163;
	b=VBAQ6xR5UnI1DB8SwaBvZZcWUSuwpiUkWQy8HErgG8RqQKZaNzke04pMgV7V+oO5mQ+NoZ
	mT51z3UnRtVpMog9UcUQ6c0m+Rj6zYhPUu94Zw0Xv+PRym5HQvRlIo9ItPcBaMlEWHDTF3
	zVRpPkjL4vI6tUtAVZ2G25IiNuwn9P8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665163;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JCyAmhq6Bd293ImAdilsBemm0hAGIhhu4xbEESAbUKw=;
	b=wuOzJrCd3UIGc1iK63N/L74M9EN+KR3aNcS6hJ1u3raWV8+gk45vyBZNNmOUPo5H5Vcn1s
	LYy2TtSkSzcYyldfIpIgyHLIVacCDVQboFex8ox6q1pFNEWXCtttKq5KchWySGOpznkQNQ
	jVOHnALbq4TQfmaQ0qnSeO7Y9mn5/fY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BjQhhaIL;
	spf=pass (imf24.hostedemail.com: domain of "SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=G3gu=J2=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9230540597;
	Mon,  7 Dec 2026 17:39:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C8E1F00936;
	Mon,  7 Dec 2026 17:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665162;
	bh=JCyAmhq6Bd293ImAdilsBemm0hAGIhhu4xbEESAbUKw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=BjQhhaILRrfqwXY+oqv9lt5QP/7UBGZ+MS90ci3eMzT3jw2/M1pDUZR6L+AdX4iaC
	 D8W8XQU55iTAKUIibZ1sDoY7c6PAgp952jxx+Mp4i5TknClnoAV/CoCyO/UHKDYkfa
	 MkvGXhoUnRDmn+JG4KRr8lIpcTHXYn9REOpl6j2Pj9z2Kr4Kv6VsKInceRiUE94zXZ
	 EF5ZniBZ4/qdaFujV3/3P8r9Kq+161gIPjfO9c8I1lVZ/t7pMuFK/0A4lQ0saBOSOJ
	 1SgVCalJSE9oBzyzFiisN2v0C/VjmgiXDfym3cIH9Pe/xIXn4lvVIRi6vGph2E/vZz
	 OoF6uvSqklEHA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3C2AFCE08D3; Mon,  7 Dec 2026 09:39:22 -0800 (PST)
Date: Mon, 7 Dec 2026 09:39:22 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <10523299-bfe9-4bee-aad2-d693a6045a83@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
 <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
 <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
 <axbGvNLbNQb8Wr5-@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbGvNLbNQb8Wr5-@tiehlicka>
X-Rspam-User:
X-Rspamd-Queue-Id: 787EF180003
X-Rspamd-Server: rspam03
X-Stat-Signature: r6rq6rhskogk51h454bd866tydf5isyg
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796665163-401290
X-HE-Meta: U2FsdGVkX1+I00ipR6qPvXwALHwlIqfe4xFuOUTSMUUhHxsV4mcTjFUPzpH/eUDpstBqqwmjEQiLDQejOUlSw73yV1O19I4jKwpugvbJRUGpc7OLHWYKSzfxg0dWczJwdnFq/M+732JfXa7B/pXj5icRuoBEUmtk5kfVRTZIP3PZdvWALVV16LZz/VqYw/mTZm9MnHQbOlJUynKiS38JsGZkzs1ZORuIlKjBZjTFxKtUMd30SOAJzzks6/pMvZT+OuBoyHV4rlljy1fGjLGICiGL0FVQrqekfGh7JzBF7GSK37tXNrxeF4+TvLtGupFzUhDK1iz2y26FLQig705Z7jtWoF0FJ+90VTy7TbDD1Db2XPEbVFHE+P+VLCmhVgSwBflw9uH3GApWXLG6JYeGH+gMk5VN9nVeEMfrv5IfLd6q1rkuU1wFvMZfd6IAO0pYlSnsWf1/W3+DN6pWPL2I9i5Jfk6P7cKa7Mbw8SnwsDHXXt/+rG/TZ1EDGFSLTJAlovttCSeU/oS9+QyZ4X/tnR7lxihHDRa7d12+Rkme9zrn3zTY8+/irvyq4/qahjAfD/rXuDz/BJvuYcG+WQZ5iFfgAIRLk0JPiZ46BWxk8wC3eyJ4emAuF/XpdlaAjAluFnHe4+bsGOgnp9a+ltH9tUkZZVKyvmnw19vKCv7v4HS/s3KyA4LFVH+BOPa7G7IOuyYubDfWlnhOb8PnTqZUy6kaSBit1fW6DKe3dNQeXNuT/2WZCJVvXiYZQ1qwqz0MjuX+gXyQI5qg7ZGtqkCZVq/BETwb5mYQsS79PjvztQlTKmmXOKohO6J4lgsRcVPD111MCcoPQde7xEs594y9YTbpf8UTvVH09X7y5DBxgBinwvaol/Bao5MZ1dRatAIuGstUoP8g1DJyJloYsan5FlQBqLCofkwRDiKmjxNFdCCJYiOrniZ6l1kvmtEHwCx8gpjhNUni80Nje4zam+K
 7WkAmM3h
 RqywKpjUMhaq5eIHbTkteYF+gNZEwzrCd4LxAUhR9qq9636Vz24AqLBqLO5aN124Rzdk5q4IbOmp0bzyGWc4STa4n01EsPca00TPlXieRjN265nNcGekCxsTZKPt56xIeZDEzbtykLqtXq4goTaG+kfQ6+NnEoffOQqJl0+c8Yy66mfxr0VRG4sv0BDBB3iIG39nobsE+Z/qPMacY+qKPrjIKlrlOApWKe+i/5QcdDd4wh/9na7qvTu67TZED3AZWFdUgnXHvQJIJWvJC+rak825EHPvqSRbF16sOXp9YC+d+bFjKYhrNZ60MZCsCw66EFxXBSu6K5ZcVNSpLX/iRAhHH9E8l80TRjOGKJGT1aH1XhLQM/S5sWsCGoocq2WP0GtRfB3flvRgS1Fb13/8b4r3apWzQ9Bp81qtN4eaUIG4S+zJA0NvfOGmGUpU/MKERFioz/AL6VjltXSZG6rDwz8JrMT1KbpdyMeZKrhN4+zUltZqTuYA+OxM1E+8nPAbSroZA6IsFnA86vZeBY0dWgC2aU6KGNxheR5YTaS0f5LZcOsgVCmXealjylgfYJ7gGjva07EvTaMjstLOIhNHZcoiZtg6k+F0KvjZJcqfTzZUAhZjLKbMk0978yLSnXbJcjwPjO0fIXN4Ku5uqBId/+rOttNMETlm8y51yEfP9ZRpPCRAItLHcRnwZe/l0fVKNwFhcc09KpesKMrPnB2kDiOAt8p2zFOQduw0eFTxGRwgqHOn60uvR4BPwAlB0VisoixdZID6ekUDXTSuBWvF4s7sY6U4TScic6IQqzEEXSNMjrZ0BFZ80iNTqIiLpIQIdRxeDjiomYeHzU5tF2S2cSQ9tHth0SGoCyu9LRcV0v6WsOh75CENv9Hgy8YOiRak1PInNiLmLWeLXOWce1mq3sco+5jwbz1p4Z1zhD7mcL6XBCR//8MHHBruiysjVHie9TpcD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:46:20PM +0100, Michal Hocko wrote:
> On Sat 05-12-26 12:50:32, Paul E. McKenney wrote:
> > On Fri, Dec 04, 2026 at 08:37:13AM -0800, Paul E. McKenney wrote:
> > > On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> > 
> > [ . . . ]
> > 
> > > > Or pre-allocate so that it doesn't block from inside of the grace
> > > > period.
> > > 
> > > I used to do just that, until we encountered systems whose firmware
> > > claimed many more CPUs than actually existed, which caused people to
> > > complain about the resulting useless RCU kthreads.  :-(
> > > 
> > > As a result, now many allocations happen when given CPU first comes
> > > online.
> > > 
> > > > Anyway, thanks for the insight. I will drop the barrier from the
> > > > oom_reaper and also the global memory reclaim 
> > > > https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u
> > > 
> > > Would another approach be to prevent CPU hotplug during reclaim?
> > > Or at least across the rcu_barrier() call?  No, that just gets us more
> > > opportunities for deadlock between reclaim and CPU hotplug.  :-(
> > 
> > One thing that can be done with RCU as it exists today is to invoke
> > start_poll_synchronize_rcu_expedited(), which starts an expedited RCU
> > grace period.  Given Puranjay Mohan's recent contribution, this will
> > make RCU callbacks ready to invoke, or at least those that have already
> > been assigned a grace period.  This function uses queue_work(), but on
> > a WQ_MEM_RECLAIM workqueue.
> > 
> > If this is useful, it would not be hard to create a function that
> > assigned all currently queued RCU callbacks to a grace period, and
> > then invoked start_poll_synchronize_rcu_expedited().  This would
> > have the effect of an asynchronous counterpart to rcu_barrier().
> > 
> > Would that help?
> 
> I am not sure TBH. For the OOM synhronization part we will need
> something to wait for but have a forward guarantee (i.e. no potential
> dependency on the allocation path). Let's just keep things simple(r) for
> now. These rcu_barrier are mostly there to help out to prevent more oom
> killing if possible. I am not convinced/aware those are real problems hitting
> production systems. So if it is obviously (tm) safe to wait for rcu then
> we can do that but otherwise I wouldn't bend backwards to make it work.
> 
> Thanks for your help anyway.

OK, I will hold off until you guys tell me otherwise.  ;-)

							Thanx, Paul

