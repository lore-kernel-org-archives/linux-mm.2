Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6031B606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQQzriZM
Received: by kanga.kvack.org (Postfix)
	id 293FA6B05B7; Fri,  4 Dec 2026 11:37:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 244966B05BA; Fri,  4 Dec 2026 11:37:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 130C06B05B7; Fri,  4 Dec 2026 11:37:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E50646B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:37:21 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3F202A8004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:37:21 +0000 (UTC)
X-FDA: 85506855882.21.DF87B20
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 84FA320009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:37:19 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KQQzriZM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of "SRS0=qXMA=JX=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=qXMA=JX=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402239;
	b=tdCArQhQFHYIgfJrJiwTKrgEpPzK8m5/4a83/eek8ATv1tdJCLTM0jFSJ2514cmb7jo/x9
	xKlZpmqHpsEU6v2QF2ub+o8mIYuGAyrEl4HRj2tKrOSsgUTF4fAUNBzaUUmhdEwBKRMre6
	IIjLQObwERzEY/8VpNhO8iIKNS3QjWE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402239;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Myh00wQ3dJ4Dp0vz9U27xsA4rWtHHUsYX/70h55F8To=;
	b=0sr8rNfgIVC7dksUaJIXHlkpD8XDxSL5qW8t8TXNWnrf90FlC8a1uheMEthKyRCxSY+mQ1
	4APYXG/i8juTxKe0B51ay5xaXt1VNJKUDgyiAfNRveR91J241LNxzoNAEhT6su+mLO+YeM
	+iL+tpV5I2Cj1x0vPFvlPkXJMvzBFdo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KQQzriZM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of "SRS0=qXMA=JX=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=qXMA=JX=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A20145F8B;
	Fri,  4 Dec 2026 16:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6EE1F000C2;
	Fri,  4 Dec 2026 16:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402238;
	bh=Myh00wQ3dJ4Dp0vz9U27xsA4rWtHHUsYX/70h55F8To=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KQQzriZMAaExXivKVAilQfYPDHDoE1+IvfU/1HEvWWHhrt4nsv1jB1pBFgjEJtqHO
	 PTcdSlGDSfRgexwYoPsqAf/Tw6NU7nF+AmpZz/ZY3YXNnMMRNt/Z39S0jYr/k0i51M
	 3+yCkLNRr1PY2i83DZjuJBTiYItWLuQ+Tt9LlOcexvkB2eZu3puwVLc9Xv0KBcfZ2Y
	 7gxMO0mK/j8+2YksuGBoOveKshazeefV70iY/NUpnRKxLsRAFMSj9jt/LO57qK1EqU
	 7ZyvzKUif7YZ/ORjzxppfiON4sHa7f+sgOl/vU0usCAKt0hIRVcZPGu/2VVDL1icHe
	 rH7S7J8zxbJfA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0C065CE0A35; Fri,  4 Dec 2026 08:37:13 -0800 (PST)
Date: Fri, 4 Dec 2026 08:37:13 -0800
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
Message-ID: <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axJ4opmpMaWVsIdc@tiehlicka>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8koksx7hkqx8cwykseq4k8nqcqqqwijj
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 84FA320009
X-HE-Tag: 1796402239-574059
X-HE-Meta: U2FsdGVkX1+TXBGe/lHQDdCxzr/W4ME+w5JXB0jU6apqyxcsYSj5qRxc/ChDjru7GWH2xqESnszfhaco4g3cHc48qjnzW02WcXZVqYIH0g2ztifeu+x9rEh2XIvbPVBpNIZ/QFZ6p4BqUpcj2VcA43aHDl/FePBHgT6sOem6VVje6jSWfQVBf0BvLaY0CsYQxOYJr7x0DTzkB4MF+/o7ZtEv4lhxpjQA94VfUSeZkURV1Nyjbn+dRkgOdqW74TCJeg9VbVqNawrw6wnpeT/08mrPWwEyuq2rN/zth6l02XGdsLZfjPHMTqyDwUS+5W5Jp+fKqWWmUsVRPTF51T9xn+M0J4aRvIYU5MsD4zmkkTTA2AW/KEufONq3r8ICKCqKqlxY7zOdpF0m52Sze1PY2OS/Zd9KZ8saywzLFXst6Rok/2j4rqP/7iiEkhKJswz38ljKsldIFa0OG89yPf8xO2lv5dyP7+CQOch7nrpkstrOxmHFr82T3cbEUIZgdFVpaA2FkUX6fZ3RZy40HqRBcqrzFQtLTwcm5aKthT+RZbaLjLXMdJIEVaBrIftwhs5XIGwFOxg9lp4jbzJuzVyGj4Uduc2DvECdC2+DFgFdkMBfMxF4Z1Tv7SDrDwztfqYsd9RQrJHHHyMhOULw8JLlczTSvsqECqWma8HZ0XsBlGLYknpUQHUE2NPqt0UohMWVEDwWrouLT2XDAP8UxakiJrdkI+9Tmd1vlP09BTWXtiKOv20kYGhM3fCSaxdKyG9UowfP/zvXEaeJ0pDVWQTRY4MnJq9+nS9WhIiOhrRJPDdy1aC8PXYMRtNVAlfyBXImDSZqmmrexPcCTQHvldwuVew/KFRsAVgbKGzadVb0v1gASNZtOMCvOG4i7eumi/SZ44i9p2/6TZFlO3G5xnGiyNglZ18zIzaKZVAvZ+eQ1VE98zMio8sXYc/3KeeQei9psG9yvZXxV5eWjsQopbX
 U+JNy5fg
 unxUA/J89GUfDfA5TWpZQs9PNliJgRikyz5TFgxQDtYL16TF2hQh4owt4plLjANprWkfiRHGfoBtJwBCxG29L7NcFN5SVUEerYQUZMT0y7gb01EdSi/5BfXw5GQ6j5iu3wl29iGQMFpRLzq+euHAMD/3O1NNUouQi+w5I6be1fJskO1AH+o+5QVaodmRb48eyK//aA+NMW2m3pr3XK0TGh7yNjI9wBlZc+2uVlSeHIaHoYXJVpsfIWg4IgLUQv0q7+miqJ1l4DwoQb/YzbEwiB57aSe+3302cPWnysqkBe6FQfwpftt0+DyEV4Ztb3iCypxGg4XVZ1Vbw3Ih8G1ebg1JnuQOOSiJ299GWVcFnUe4N0L2BGnTewMkQ9MU4MXWklw0Lsyr6H6bI9Ik2HPsBVofHgKeVlDvkDQR+krrM2KCfDoZX7WIrUgY2ii4UjDfrKh6WZt0c7pPwlPBfJSIJxEZDNG0mCQI6v65BHdu3lyp7ZjImPM1DZSaUzVckaehVqWMhliUAYTErhw1a9nTU4dvXJoR6pW3gkb+NjSqgKvjLw2H6WUSmC8oNDxkhiznNrPWcZDnAI3CIE9+vvfetxf8e9M4HQpW2nEWpMoLTYiQv9RKxXsgWSip7zJNihqKktCnc1ToAh83n7oE2DH0vpUvJ7npTpzV+oU8f4BxoMYGuhP7FcmWA+hoynW/+h+Y8GC+YYCWXbSiJ/mHaZmFVeO4dhT6ygVMDypPpzQGPI0qK8Swh35oKoiVKioYKNTiyenPBekihGceYOo5WCT6taZPkPO00mT5dZ6fcqlLGVwPYBPK8xKIwM4ZjSOdqYJ0P8OhPLTgPj1Ro6AwnoBACVoGE8Tt8Xaoa/PfJZpLvV7OFVVk2gdWPB7RZPWAEf3f5BTRWwTtCs3CaWeQ0F4yk5ohj5txe+g7qsL70tu9b7LA6i3mb/OEO/FOQ1Jf/yYED1kuX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> On Thu 03-12-26 13:36:50, Paul E. McKenney wrote:
> > On Thu, Dec 03, 2026 at 09:42:24PM +0100, Michal Hocko wrote:
> > > On Thu 03-12-26 12:02:00, Paul E. McKenney wrote:
> [...]
> > > > And yes, my concern is that RCU grace periods are blocked on reclaim
> > > > while reclaim blocks on an RCU grace period.  But maybe this code is
> > > > guaranteed to run in its own kthreads or similar?
> > > 
> > > Yes, oom_reaper itself is running in a dedicated kernel thread. Is that
> > > sufficient? I thought we could have an indirect dependency chain
> > > 
> > > RCU grace period			oom_reaper		oom_victim
> > > allocates memory						[blocked]
> > > 	looping in reclaim		rcu_barrier();
> > > 					[blocked]
> > > 					MMF_OOM_SKIP
> > 
> > Good point, RCU would need to do non-blocking allocations to avoid
> > that dependency chain.
> 
> Or pre-allocate so that it doesn't block from inside of the grace
> period.

I used to do just that, until we encountered systems whose firmware
claimed many more CPUs than actually existed, which caused people to
complain about the resulting useless RCU kthreads.  :-(

As a result, now many allocations happen when given CPU first comes
online.

> Anyway, thanks for the insight. I will drop the barrier from the
> oom_reaper and also the global memory reclaim 
> https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u

Would another approach be to prevent CPU hotplug during reclaim?
Or at least across the rcu_barrier() call?  No, that just gets us more
opportunities for deadlock between reclaim and CPU hotplug.  :-(

							Thanx, Paul

