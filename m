Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8E56606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VEKH1+eU
Received: by kanga.kvack.org (Postfix)
	id BD8AE6B05B2; Wed,  9 Dec 2026 17:59:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B88666B05B3; Wed,  9 Dec 2026 17:59:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A781D6B05B6; Wed,  9 Dec 2026 17:59:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6D9D56B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:59:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E205EA05F5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:59:27 +0000 (UTC)
X-FDA: 85525962774.24.1226B6A
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id E875E180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:59:25 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VEKH1+eU;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796857166;
	b=cfN74pM3LJ9vdfIyAk8JX9AeWABIg0dpULrfX8wnhaMKPpJHR7hxBIC10kBHNSY12V4CUx
	aheKSQNc6xVSz45I46xUfUKuyNdh33GcmyCp77TamRa0p9LfxKb5M+40GOr16t4ZKLHIui
	7aMQWlMI9JZ+60VNUQf8i+neNGAnd44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796857166;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
	b=Vvg5/2jH2Y/LAIJGQrb6p9nGu7eVYXw8XDPaliR7NdQ57UDKMBTPgl64sDrKiriXp42N6O
	zP66PHAP4c1XQ2cViXwiVvFaJMHce13MSzHwdROZ5vmr5i6ruqfwv+vyOmG3kEeqkHgenC
	nFsbbNKF4AEcjCW0Po1l9YzsUEaW/i8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VEKH1+eU;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495c633eb5so772085a.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796857165; x=1797461965; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
        b=VEKH1+eUaMwfYS8bYI+4zfBICVBXn1Q3Mdmb6NwH4iw+A4Lr7uzfap3EqREC6dNBtE
         o3x7zpioP6EvuPbFxdpQMTYzdXWgBdLdlwyRa2GjGI4RFS5BdP5UTU7VqJOiXTcYiFga
         31sivJ06oRXMREUl+6vqI4d40nUDz91O3GvAKxMQoVpm/fHzIqgkG8DnLKfw1GYQ4i4j
         JUy9/ShTtDf71Ta9Z3F3uR9xXk45Q0xl1HLMt+yvcXdEXgay6TqnrPnSv4Pz5edp5eQT
         le1Ek6WHH6akWglZ9qYSPFvCpYF7zMVZrq6Zdd4Erot4Pl6eCk5lN/lWHCkPX9tMTfvI
         O6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857165; x=1797461965;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b7fnkZcgA8H3MpzkLK/Pn7aEPd82mRfrCGa4JFHWtCM=;
        b=y7We6SxliJ+bMkVYAbHFH+QNW1UWbgq/dnKYxIGPwJhkVTMtuzBUtCYwpaYVzo7SYx
         UYCeJe39CCcy4xdgAQJ+g4sFoMv/5KflQ2Sel4ipH4wLn/Yj2Gx9JYtsbjcQ3unDyxUW
         XgW3XTp0eO0p/FOk45vD/q9jBaV78u3G1ATyOSWBoxfSeKLbObH+N850dtckXcofR0E/
         wz8pkpb+6MT3SNc0Sar9rP7u89LwZVX0Vu0KhxlT35bS6m83CEmZS8+8W4ScMoqFYUeZ
         Jmb0Su16VRiP1g8ipLRSyRtM+GwxhLgrOFV2hJAjCbEg58N8+KALuRYtj9W3SStgYOI1
         xntA==
X-Forwarded-Encrypted: i=1; AL+hErEEvSP0rFJYPmp5xLMZq04B92DDIFGhHCQr+u996DSK6uyqT71IX3Jxlq0yLy6nfOpfoDNIKKhkgA==@kvack.org
X-Gm-Message-State: APuU4Z9rEh+nmbV2gc8M3Wrj/HrryHGuXCyfc0caBkdey4Ekgai+LU3x
	Y942yUOfJZRS6DGnY5hE7RnDOYdY93KfIRh88Gb3D7r/YsY2Lifo46rx922eoGTN6dKEOaq/MPw
	WgJvW
X-Gm-Gg: AZFdTZfcrHYTHjt3bLmAuCArRA/PoVhcysBcNnFqzcjvR/ZPNUbdQTTVzHueMBxsrLU
	Cq05L3aDwuk//04OuTWXMPDYdmaJRKHWLAeKruCH9kLbS4zPKCwkN8hMiX/qB5tzk2O68224HTK
	yt1JbM+OzIGfoeMKxNKHpwv3Uy25OcVxriPEwV/3rt4oapxy8wLmul24sJale8ofYf//Jbs5QNp
	5xFzOi0iBhH2ZJykAtfQTcuX5XFRvokgvP/b4roDdvI0kpzHI/LFWmnn8iHCfTlvuhm7paDAG40
	IXhhPQxTClARi+WM9sXUIgnmnzF35rMcMtFi5tVPCxkPFIqX5QJiO6XDlOwX1QCLbpaHvBmPr1z
	bgwJvq/jEFJjoyh32z2Jlpe1moPhPaoUf8EAZkWFRfaut+4Ct5DKj+jzONu4jg2d6wwCXmbpzzM
	Hl+jPpoVuS72lIbmB4RD+axQkZVRqXrrgp5eRvhu5QmUaaJPS4omJGR6sjWbRaImmaKOvUA3j8k
	0wR6NgC5KTcMqMtr0mi4mXtriY1chszulg7Ugj6uQNCT5xPFyItrHZKA0rXTn4DNPM0GN6UeVeY
	jAfLwtehSkvQZYQnYbtAZCrFiU9zUMqMlYh/fPqnqC9n9TfsBq8FlIRk81HZIBy2zPA3MAKpbe/
	BLQHevQsYzHQkMnFif4JfBw/aq0e5
X-Received: by 2002:a05:620a:4690:b0:94a:c232:5bf3 with SMTP id af79cd13be357-94ac2f2533bmr879518685a.48.1796857165063;
        Wed, 09 Dec 2026 14:59:25 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebe5dsm287818885a.7.2026.12.09.14.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:59:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Huang, Ying" <ying.huang@linux.alibaba.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261203200426.3155944-2-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
 <20261201155714.294531-1-joshua.hahnjy@gmail.com>
 <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
 <20261202150538.294531-6-joshua.hahnjy@gmail.com>
 <871p7zxaxb.fsf@DESKTOP-5N7EMDA>
 <20261203200426.3155944-2-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 17:59:12 -0500
Message-Id: <179685715286.3270528.5148457030069405213.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E875E180005
X-Rspam-User:
X-Stat-Signature: 9pwez414zuetqeezxwsf7cgmuyxqwoom
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796857165-492830
X-HE-Meta: U2FsdGVkX18uQvGxQGy80PLpL6HdYOKJW8wmelV/9It1ACRBkzBAtFfdxOAQlCKrGJaqldba2u7qnasoI0yVL6LY7F8aTrx/kND0kGVE7cMJDLSgsF5DWkjjLMxN0LLUdyjyQmDqV+qA4+o40qp2dl4pFnK8+CparlGG7NNWaypK6qeRkEHU9crXIM61F/HxrFdrW9VDPEqnli9t7lDmz716nIe7LvulxBHm8Lk728DqRAjzG7KrwQlaW/P9YC6Na6Jyfr8OufEhLRtHIsXsGtM9+S2SXScV2gdKyhevgiX4XzVeoGIID6yWWnVJfWgDwQ8Ii66s/3rRY8QNiYQweso/KOEKgS4fixIOY6oUav4cqYJ15TjzAfoXpyHW88u7bKVdKG0WogRHOySPd0sJl0u6PtR4fJHO/uRiUWOwmZIRNR+noIn6DuFmjXMrBCP1oy+7Ku9rN1FeZ+tkdiDl2FFgo4H6tsUh93jIEC8SUNu+KNQ4jZ1ySnvoxsJIbfnzUPVPyo92hzSm/Upo03ZgRSmEYG3gHXSXwiWCR/eLsdAgsphXxOInESMOy8XSyQrTPxLww+rCqhs84R3GVWUTFwyt+ZgeCsBWRktAtPe6G4mSLeh0mgxvhAOjX5G7OxP11mkxUMTSEBw0IX/NYPGzIcLEHK3fSCr4VpXhBagpxMm58lj/he/HN3Y+H/SLUtwRKhTeejirnzuiKX3k+gnDA1ikzCjeH1pfFqgCMsCiQSLLqAqSc9hYWEP7ooVOPqI2zoK2IO3M/mS5S2jAFGn09drZ1vx0lJg1hW5zgdVOmlhICxmNDkrlpMD15aMm/lFJC3lOZFRsaMuoRADNAfjvWrZrN2+fQlo5pMv6C+fnTvFr23ruyLIktyKGzTs4+NWDQ9j1UR+/xBNVeyIjoBwQqLCEjR/paXzPI+6OoVe3JsiQo5tvjq02M4d1ixuRPn8JcIwNkuzSHBYzOBkLiH9
 j5GQQIeD
 xLCxJCWTi3jyVmkRCOOF2/o08QToCTQgXxYDyBN5DaHcHdCncQPUJdDs21OfejNvjjY5hSp5MdxGVGp4J6oyCUnfDl1ik6tOqqkj18f759w7VyZu1RX0rBCRohsYBct0k9hVL8artigQzDRljxQibT9ZR8YjATppfbhMbhz74HGEg/0Qya5+ydJlnRFQIC3yx4HMwtFAVVQm71CjlwDhWV75E2+WGTC5Uc+YGlWS/Tb4SPR7D0CklWiWuj8qc3qhn+mgWgyWXoTPtyVfUk+tut2DKhXKMNkZbSAbUq4gv61TcgFqJSUXvu1FtWfZ+wl2H8QqpimOwnsoYd17RkgtbaBxhcxlJMHmzZxHiZuos72II14b9lmm8NHajXt/mHjE58CzY9muSg7hkT48LL9vIPOqKWCoqrw10XlxXCY2XEqZqSg9393lohmn27sWrO7Ql5ZRXkO1nFtEQdAlQyUDLWsNR4u7JGgIyzGeMQc3ZQhyaCZkWxlK/ETywDrpjCHbeUDrn1/DkOo0M3jXv590ISI5ZuIVxuiiPDxc27eoAYOzXqzw3D1dfJ4xI9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 12:05 -0800, Joshua Hahn wrote:
> On Thu, Dec 03, 2026 at 12:09:20PM +0800, Huang, Ying wrote:
> > Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> > 
> > [snip]
> > 
> > IIUC, if memory usage < DRAM size, we want reclaiming; if memory usage >
> > DRAM + CXL size, we want demotion to create DRAM -> CXL -> swap memory
> > hotness tiers.  And we demote in between as well.
> > 
> > If so, I think it's better to use WMARK_PROMO + drift margin, to avoid
> > missing the second situation.
> 
> Ah yeah, that makes sesne. In that case I'll go ahead and send a new
> version out that uses a step size as the drift margin? So it would check
> for promo + (promo - high) for the zones.
> 
> Thanks for explaining this to me, Ying. Have a great day!!
> Joshua
> 

I was also a bit confused by the existing code, because the limits seem
completely arbitrary (magical 1GB number, arbitrary >> 4).  Would be
nice to know whether we could do something smarter here.

-- 
~Gregory


