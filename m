Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81618606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 10:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QXGhQyCZ
Received: by kanga.kvack.org (Postfix)
	id 78E666B00EF; Mon, 28 Dec 2026 05:29:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73F536B05B0; Mon, 28 Dec 2026 05:29:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62D286B05B2; Mon, 28 Dec 2026 05:29:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3BBC86B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:29:22 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AD84F1A0604
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:29:21 +0000 (UTC)
X-FDA: 85593019722.21.3D504B7
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7FBE0140006
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:29:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=QXGhQyCZ;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf26.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798453760;
	b=LkEthIqgPO8flVjitc15o7XWQJTSuO1PWDXHXBj4OK1aGdXN0kQQxPTLksKYVTm8Yugc/C
	1ej4F/oEuqYz54V6VKifuq93qmHsvRgDTn8PQ2KIh+1K4lysJtr63mKepiSPo7nI44aQYV
	Pb1mMqHfogMLFG9fAnj5F8inSnsAS5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798453760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bty555MJ2TwXC1d5f03T23X+Zd08u9TdljdjCZwNMAs=;
	b=eh06Q/K+UcBniJN+CivAzEtri4MI3EOP48qUSBMcF0bNZO2R3rG5Mr2LK0664AsCPU7har
	vOetK3BAeMQnxZm+qG1tOpqsQotdxREtJg53NQjAIZXXkYSLisIbE+7itfaipywL4l4RFB
	vcOXVJ4iUsIFxqc/tKNn1DKieVtryjg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=QXGhQyCZ;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf26.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2901394f8f.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798453758; x=1799058558; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bty555MJ2TwXC1d5f03T23X+Zd08u9TdljdjCZwNMAs=;
        b=QXGhQyCZs37F+dNJnJsvUb+/Isvi9Wx2Is/GPnIwQMrkTnReOFspjxW85T9fKD6idI
         duQFw1LmMD3ydPv/om9xgUWwQPIXx7rGCVbmikOl29dJGxRl4NsUJ/vevPwePc8G4FgP
         AYueJBDQ+78XLJhjOXWB2FrVBfuPNt0nRW0bxwx2AFOrb8+JQpIyG04KLPT50Dq42ZA4
         QAoblRc5g8uGmbe6ft4D5YUgyUsC/FlxCh/HECvK9uaLQUc8EMjDG8Dd9kYLhUp+vdfc
         q0eTqwOzZ6zQjgpFdX6cGTRc7gEGPil2DrfNXKNJecrnLalERBEP70zbOITkwR0LHYO2
         M6lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453758; x=1799058558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bty555MJ2TwXC1d5f03T23X+Zd08u9TdljdjCZwNMAs=;
        b=xFs5gGol7FoleL5gO5jzvB6zImyzORqQb3wTQAouKauqSRfDeiSlbD/8Eu9oKY2/sM
         dFJwf4WduoHz0CHS4XaL0HxbWykhR4e2NcPjLDNy197yNIMxVcLb4MvWnCjtCPL02jTH
         qFAjRzNwUF8j8kDcyNuQsBHw8gUPVFpYEav4emE/oAftKSkNTk9i7h+c/l7vPkSHWiBl
         wKTjf5uBiIu/CyWqdfmNtA/MCdQB9aemWyRJrv3FE3xGiAsyZuy4F3iOCJ7dZRSLKF8P
         05qn702Mw5CWCeZaPV5E6MqP1APSTmzHO2Yub3DNUSkds/orLfl48XcJ8LhEBTTCHEWX
         gbeA==
X-Forwarded-Encrypted: i=1; AL+hErFb5EeCFFrDLLvwyoXa03uhzMRBwOuXl8qFvIk2CajndXYBgorL2wIjJ1wnSUx8lGLTbdbkWh8xzg==@kvack.org
X-Gm-Message-State: AB4q+uGLxm0FuvAuqOXwkDc044MLLhjWdECwjY+V7W+iTmh7qthW+/8S
	RUVt1w5LxQcPerr8hMkpWgzdChQEyYNaip/+IFnLFrGbcbllouWkm86/QN8Gh7zV4Gs=
X-Gm-Gg: AZFdTZdfks3JfMBVEwRT28kT8kYT804f7wCqlMEFBt2xnSsUc5c0gZDzuzQcd0zAwzW
	i/Pm6EBFFE9/cP/XTlyhUJTMhXa90J+Baz2fiLvM9Ykq9TpaiMeIad5lVdGnAPWS3Wj7vJ+5/go
	TsnSe1xuCZQLBB8FCCxPfZ3K4MonKonvbftzkppAVJH/Bg1fAO92u2/gEQKr6+sJ3dt4tin1BGD
	cl4Mp47K3Sl0hkuAyfp7SdCVOeGFeu92xcsxmnpIbwjFlBuxzSvvZm1Ry6QpDklGVAPNDHrUVkV
	qTvvEkZJeWV8DphmaRz76M1VoNswQbPbfE9yTHjbIvnIjKEGpBrQwPQJ6UhLvE+SBHH0HKGrsF2
	HfQAPVRUiYkjLwA5pL22+6QliuqZRoG7wdRkwox3W/lEy4zbONglz1tszlxF0CF8YsCPhqd5hk7
	1N0ONuWp5a+4z+FLUIt/GipaUiGBnL7WUVuQZyDJyn5e6Hh/9lg4Dtlp6HfGqNxYGQB8nUwTIyK
	zobWPn8craws4QEYoown9sG8qtAeTdLLUpgzFBiNoDhiAXwId1XI6+r5kwPeAhzeS9k4CFq5Hk2
	NTck+Kj5oFtowIJE5lLnEFEtsuiYcgTXGNL8OkjNlezVxUlTh9Ip3QtSPuTGzkta
X-Received: by 2002:a05:6000:1841:b0:4f1:5073:fc3 with SMTP id ffacd0b85a97d-4f15073133cmr17840090f8f.21.1798453757895;
        Mon, 28 Dec 2026 02:29:17 -0800 (PST)
Received: from localhost (109-81-17-209.rct.o2.cz. [109.81.17.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm42415441f8f.48.2026.12.28.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:29:17 -0800 (PST)
Date: Mon, 28 Dec 2026 11:29:16 +0100
From: Michal Hocko <mhocko@suse.com>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org,
	Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: vmscan: fix overflow in proportional reclaim
 protection
Message-ID: <azI5_NXmgDI7EYzj@tiehlicka>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
 <20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: quoyrtj4nbaiqniz458nuqj1qk5nrdp8
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7FBE0140006
X-HE-Tag: 1798453759-217686
X-HE-Meta: U2FsdGVkX1+eADb6z2LSkAkBf3VwkTRa5ARkTT15zzZRp8HQ3VGULhK6WpQoWv35G+jcDnKcriVQcRn6XmFoO58AMnNRlw8ylRXDbWdEn962/+7RxumjuZkuF4H5qmfACp/ZVYx8iGKJEdU9fTq8kbN78Ku24sdgS6yyrcJuMuuFELz7Gz5r9uzJeQxl7DhuVWxZv5wYjP0yJJU9UQrrmRHn2CU3R2oP14fcplxSYRN15YWIgMqw1JJ1t7+Y8kHU5S0P4W5DWwlg65E9aAM55oQTXpdI79eADQQmO2g0Sz1uow/1xI2STxeBRU64w9IhnJZOaypO4ouw92WxwXcCoR1OZex0xhk1yKJHmrBkgoNtRLmBI0YgS1Bu5h4T0HPFMeR5smsgpEynK71o3Dk68bd/blU8eovlA3/PHfo3UU4uZVD89T9jjj71QfwFD8T4tiX7FeqoOr6GDxUdQUNQi71E7CiNUsJ9BdLP46/glRUPVfH0D1VXXSQXL7fsBvMYblhfE+EcK8pypEyn6ZPsPYL+5Al5FRtU8BoBmHSqItIiaI29eFBfArOXOffWyS5BPUrqWCzrSSP+Q5eKBG0VH97uwyoSWzYWhgQA4HaFpqHlwTZ2rxsQ36O/OI0ONJLhp+jRTKutP3BQXX7EXfCj3Z4BKtY5uKDb98AGt/g0qv6XkVwVC54i5X/66NBcCmOusOlUgj4x0vATESVxGqmHzinHvAQ0r1Xx4cAc5YRzcB/3wvjZDlKlBH9UsBtJ4JWvx3+j/cZBQBMnTNREmV7vIrpblLeSns6v2LTW0yu0K/xEVIsPwTCvQmRi8OSw+zR9lsrS1h7qzEW6+GSlXqJTs3ByUHFpdSwJnJzWa0/ix372RMMBSpDDjFLa34War/tkUuF1K/6X7KmUZE8EMfXaYtglzB9Ntsi88SHGtaOoZiZockjZnprAd0j+NYxtiq63P2dtyZv6jBofiLMfoeJ
 LS1WOuDj
 3c11SgJPydmIz8Y7lHTHwoZSlOYDn/lcam+mYnxUO+qOX87JTpBCaVsY9jakWlbr9BMt9ctVYWqEQz1ZN3ZcuyHpeYFUwBOCRdB4K6ayUbjgSXk83iMc2ZWecsPZ+i0BhqE/STydqv6x3BWDrO8hGGmdXK2lzl728Ack/fi/r1vpmMGUXi+3OdJt+BZB3k7urBja4GpZ5P1SQdWLvKUQTu+yJxrmSGbIIiDB02fkk9Xfg8I9Kjxs0POjqGl8u/QBCvxMVBt617A7GSqfHDxpGXK2UkpmIZJLEtW32Nk4qn9xw7yx3DHfAAXCvJuZQC0lXloHkpXqGtweGwFmTiiMcU+vMxZpOfybwMtRsTVwl6P9WW90Ngoa3DbcMbec8GIwvxzTRknxF4GM1E4EJLRa7wDMIcJMB5/jGrssC7/eZuyoypKGrUXWaIvWkq/DuXd8+QYVuyLoSIfPSrUfeu5P2DdP/AqCOUy6bNVcQxfCY7fGP+Rl5sZypsVVGa+baTwiwLInoVj3xaujvrd38vWH78S/wJ/9QChq/AWwLln1zCg4r2tnFO66644gJj6BhtERUxpk/wXV/02PScq4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24-12-26 16:45:07, Andrew Morton wrote:
> On Thu, 24 Dec 2026 15:04:23 +0800 "Hui Zhu" <hui.zhu@linux.dev> wrote:
> 
> > From: Hui Zhu <zhuhui@kylinos.cn>
> > 
> > apply_proportional_protection() computes the scan deduction as
> > scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> > product wraps once it reaches 2^32, so raising protection can increase
> > the scan budget instead of lowering it: with scan and usage both 131072
> > pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> > budget from 98306 to 131072, while the correct value is 98305.
> > 
> > Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
> > usage, the deduction never exceeds scan and the result still fits in
> > unsigned long.
> 
> Thanks.  When fixing a bug please always include a description of the
> worst-case userspace-visible runtime effects of that bug.
> 
> $LLM tells me
> 
> : The effect is that on 32-bit kernels a cgroup which is above its
> : memory.low or memory.min can be reclaimed harder than its protection
> : calls for, up to the pressure an unprotected cgroup gets.
> 
> So I'll add that to the changelog.

Does this have any impact on 64b kernel builds? Is this even worth
fixing? Please tell us more why.

-- 
Michal Hocko
SUSE Labs

