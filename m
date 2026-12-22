Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22AFF606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krzu1/Eg
Received: by kanga.kvack.org (Postfix)
	id 1DD7C6B05B4; Tue, 22 Dec 2026 16:37:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18DF76B05B5; Tue, 22 Dec 2026 16:37:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07CA96B05B6; Tue, 22 Dec 2026 16:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E008D6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:37:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 57057160423
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:37:30 +0000 (UTC)
X-FDA: 85572930660.06.82178DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8338D2000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:37:28 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="krzu1/Eg";
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797975448;
	b=WMlTBOXZiGCOa7RqjEpXKmrivZ+9qjH5pNTa6q+M3b2BqeYCLtNA57w6zKImIIwPcNx/Go
	jH5lSZAsRxz+ZK8lQw8nsHSwD51wNXSaEceQWgHDr4gqdvDVavx8EqMtjSl1g2WQBDy+ZB
	GZNC5jb/iIpXN5iRVT8hZFNH5nVGRQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797975448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	b=8OSOSLeMvdZXweo236SubBlClClrVs/nT4n8B3/lhn75iS/U98AnZxF95tu5s9cWfIQx/l
	XfhR6+4/1XJ2e//MU4T8fM4FOrbSnffih11z32kPJ+D9wFRFriHajtfdH9FOJNvmRz3Iot
	Threj9yGW1wkxwobTgcym4KqWddXvLg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="krzu1/Eg";
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEBDF6117D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A596C1F008B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975447;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=krzu1/Eguez27MjbCrTroa4VLPDTPJZ8G9YwWeMyzXUWw+nghaTioTaHWXgI3inkP
	 EabnLofzMHwZKOCMcAbkG5GRkP5AaE2W7jD+mgEyrynAu1XEmKvkcOGD9b4o1/yVAN
	 O0K40CW3j0avwRGBYMlp85f5CrY/+6HNmq1wlOjzCAG3aUZd4cyaKORedcfFUD908P
	 7HX9B/1KX56VKv7IOcQn0CIRUvmm7U1hlAWFqjFXc8c4M688B7Y4ZUOLrwYtnal7Gx
	 GxtpClr0gFXA7Mgfwzq3hCASmVJ7V6IHXkCudvY0Vn12og7aunwVXHjJDp8wVxu2nI
	 WNOJq9X8EojwA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559930c761so158009066b.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:37:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGevUDd7hgsXwPvCdKeBoiC7Yg2e1r3mj9sdF3rI6r8+uAwnebzkjuw1aL3hvcDIebngOXI215b6A==@kvack.org
X-Gm-Message-State: AB4q+uGpJjRRvXoUDsP+TBz3FHVyIUPRqmSQzoGtPvgtZLTih+uheANO
	VTJRRGDg+h1EC0+JrvRA2vYHYF8EFL3XL34ZePeR4RM7hT/YsjTcMGO6NiYG5f5k9xLlijuebc+
	n0814yGrIXRD6v78Nfkz8gRgNrt4yYy4=
X-Received: by 2002:a17:907:9611:b0:c59:bf78:7048 with SMTP id
 a640c23a62f3a-c59ea960f85mr222072066b.48.1797975446587; Tue, 22 Dec 2026
 13:37:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com> <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
In-Reply-To: <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 13:37:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
X-Gm-Features: Aa3M54psJbrnhnmNYQ_AJqOt6KvauK_TzzBQEw9mACfPPb30xBkbexrJCtOZP94
Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: c91816bt1y8f9ucohg5o91qxb1ps4snj
X-Rspam-User:
X-Rspamd-Queue-Id: 8338D2000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797975448-729781
X-HE-Meta: U2FsdGVkX1+Htt8VcQP2DuyqCXhS1yKAY60S58z9b09hWEzo5pWs9fmIUPj/lgtMazaXLroYGdWWzK+DRmz6soj7xv4Z3xU8RV28gXZ0jel9vu0h5klwTrf6hZVbC4EYyzYTkJdfsnrkzvfNikrrqmA40VzzApf/UqaxirDTdVYW8e7aoP83NYn83bmwmeYITDj/SW7W0/d3KokY6Hwn0iXi4IeiujHRabRhq6dm3kuOUr6HSKYwg296dWzptDNoz3nNbXgqntzYb7sOugppbP35BFqDmX/JzJdEhRIOpXxZrxGFnsgHTioLxdGEUQH8vKvrJkbePjQ/yaWJ8IT/VQLnQK2r4xOyc5Tlt0FVCLyt3OEI9PWI7+3YFu25HhzdAQV6hTWNWxpM0/gm1xVvogbXfCNJEAe2iHmb8lTY7ayqWyZdiwy9CHN7yDdT+6pAd7Qo9sIiAyHMxawXxEnLei3U4LmZ+El16sxn1PccVf8jcG2B2b9DRegKPdWvy3Qi7ArhGaHmH4grPXW1A4XtBQuIYdcynR7+GYnsTNtd3SB8+unYa2zY+KiWl4CLZrceqEUizj3m7lIy/RJSFoLF/kxIScGkq4jAUXcZlbRk/6B5TJg8CiCjp40nbFR49UTrI2wP0ZB4iGKbarhHRdkMmEa0Z7N+tpJMAZXaXt9t4v5AHlfWtiO2cAwsdHJMD8bKkEjwmJnps/Y1RNC+G77gsDyyjSGKQUoD4MmyGSNznu9XZjzkvhJ4chI7v50Z6ngVbX0h0UN+MFjds+7wWNs91LKzKqwns1dy6EHxFk4asw8v//WCpkj7C4C0nIMZ6250hWSaiR4CU4XpXPb41aUAzfozYdiqJlYNLdf7FNlaHPykumE1qaXqVoihI9lm+73epG5hpLwD0X/JnQQXwI+NB6mFp/zEWXS3rasfegZHKRNXc8e33R/rKTEcNxHWBAhUzgqfD5JdpPahp2HdK0L
 NYeovM1G
 FHByyhc3vSfyBjxpVh0++k704ubvsEfvr11NiJTib3Zs8PwVO3ZngWvgo8pC87L2RoTzua09vxymqqarEmbGq5z+5L4TWUpmVo+gM6s47EZgA08J2+7K+qBi/j/51mJru2eNhTuDrqpcM0UTxVg/M/1bFAmQFvNXBJkjMTb1ZNfu+VXSABLfwafSYPw32awq66/DcCeesc7vcEI2e37PjtDXAMpXi2JmkHHd8bqT4BmYtts0uTToEIyzbizi4b0wabx2bN8bdHrfoyfJ4tgd+XFLNM4HGSdqiUEORqoF3OPjJvlQuVC/XBHdgjqGifn48zZDUiRgqfWt9sw5iIt6vX5y3EKT9K5RibkP8zs1TBZKdXhPhmUF1iYFF63xea+EKCCV+tjAzTVPyVouFDUNoKBzDoyYx1khM25IcWqY63MF7x8Lf1k4DhBJOcB9FWyrbm8M9o1cLbcZ+DOdRk3yikFftYbIC6QWHvUxK7nA7IbMOfNuUO/Ib/s50Y9r+SkmKLEvBrVy8QtObatkxymAc/FCA/fM9Aaw4PRUX0b+UwY8yhj3S64ex2lrcJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > > > Hi Yosry,
> > > >
> > > > Thanks for sharing this. A quick observation: there is a significant
> > > > slowdown in base metrics, as compared to what I see. Are you fixing
> > > > the CPU frequency, if so, can you share the frequency at which the
> > > > cores are running?
> >
> > CPU frequency was not fixed. I am not sure I have access to change CPU
> > frequency on the host, it appears to be firmware-managed. I am not
> > sure if fixing CPU frequency would be representative of real setups.
>
> That explains it. For performance benchmarking, the gold standard** is
> to do all the following to generate reliable apples-to-apples data
> comparisons

I don't think people usually do this for performance tests, at least
not people sending patches to MM, but I might be wrong. I also don't
have more time to spend on this. I did reproduce (minor) improvements
in sys time with your series, but they came from patch 2. I don't
expect this to be different with CPU frequency fixing.

I won't discuss this any further. Drop patches 5-8 if you want to make
progress here.

