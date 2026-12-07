Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E4BD606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CEshFVfp
Received: by kanga.kvack.org (Postfix)
	id 44E206B05BB; Mon,  7 Dec 2026 05:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D70F6B05BD; Mon,  7 Dec 2026 05:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29F1D6B05BC; Mon,  7 Dec 2026 05:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 025DA6B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:24:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 844C9160935
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:12 +0000 (UTC)
X-FDA: 85516801944.16.7C4DEAC
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf29.hostedemail.com (Postfix) with ESMTP id A612112000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=CEshFVfp;
	spf=pass (imf29.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639050;
	b=S6n7VT2WgVGACkNcbeYg8YrnEwFUGrAXj70mxYfK3nVROW1qv85K5jYFi1pA5i00E5wBuy
	KtJdkl0zgN0aiusMUoXZCxvnzn2J7ntu4EH7YHSKZAX0biZEOUPWZ3qusjrjxfsiJbzTF2
	He3K7ApEgYcvKXUkJi58YilZK52ENWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
	b=fKCZ0sEvkCuxkFzXUcJHLmatPiVOVTQSPpE0z6PZmBPj09UUC+jPVbgIpDHaDPNXWkgeTW
	JMfTrgp2nS9wS4AK8GGZaDxG5gEmS6Npjwg5q6/PSAh3+P+GGLqiyoWXDUomGuWLrZY86q
	rxOaHJvw4TicftX/nhDYWLt4mcJ1das=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=CEshFVfp;
	spf=pass (imf29.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso3876503eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796639049; x=1797243849; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
        b=CEshFVfpbscUbkrLMLSNHPnRWHi1ovBl09X9HKkRc70hlfS8adsWwhoB9KWXYkShO7
         tbuAD5ATF+KhAWwqUvAKLv2HdVXZqvTQ7ZG8tfI6dBPPX3Z5KbjnmPt7fk9ONU8EPd0X
         EdjThYshxMABL+qHuAMbNiOzCi7XGT8Xy/CTQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639049; x=1797243849;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBojrBtG9osmHTv/5HZEu/dHtS4bZK6jC00S5dpjvdE=;
        b=o8qqRknYZZI1pGvct96/cjTVMTkRNqDAND8KEndh7osgYIlz0OTTNzwpanmCe7W9NL
         17BVWMBskZeuOXVS5CbtLrcXAt3mbTE11LeKGjabHfakR57Xum1Cl5qffwKJAUXL4dhQ
         fPYWaHzaG1tiCBADArL+u/oPw+D2WOqyYDGV+YW9jAqRd/NLKbOtoNcqP1p6HOt3CIpF
         Y5hEOPdmZLj3WXnEVVsSg9fLiWWApTLohw6ibBy1LbCjV/17SfdGzQ/tpJKV9rrF2r53
         +b0nmal7ei8q1/DippGoRHgt9J/kTtPP4MeYcjxBkMd5MJrFssykflfILLEO6tVW985D
         pXEg==
X-Forwarded-Encrypted: i=1; AL+hErGM0KdbKNe4io43TggVRZf/tFaK70qFTzfHzFp7c99hgBl1dQTeVhMFtTnZHE9g4HW8VnbM329zJg==@kvack.org
X-Gm-Message-State: AB4q+uEzkhmGBYLBwDLwQ3Am42ICIl1UtX5qrd44OabFoQGO4Sx58IW6
	y8IRJHzaA9LW/QTYG4DSNniXsFPOjIt7AMJB6GSvTG9TegsHxfA3/Gf82oi6bExASA==
X-Gm-Gg: AZFdTZeHilEvDyovVIrrTwl/Ca6mKPkNBkSB41rs2oNDaXpBC4EbXVhncKFBx/oYJuY
	ff15ce+TN6TYggrTYcHLEpwB0CyZd+H1tsdCSwOjVCQd5RbnP9djDEzQucOtopr1Tbmxa5FTWFo
	ZxpFSOv3emGRmDZvMZOtFVjse04Rxdt+xW3WXImw4EGzosKy6U0BTUjDUwKlW2oMpBMPAul84Iq
	CXfVctGs06M9pubkWjOWBN42LHoLQsCbpNBVRgLwSg18Bx975bwkIrsrQYZqiBdSJ7PpsmMTPyj
	6OyjV+9xZc7f4N+cweMQ3oTXa5BUrFicjMTsLwjV9wCytX/ir7alpdgTZ7mQyLwRCuhMhxveD6j
	O4x3iI5z27vgyBi3hFkU4f+t5mEhSvCXknuYnm8bOlLswtNRfWh2mq9Q1sKlKLIgsExNZhAbLt7
	6ZtCZaQmSWEBtMO5OyNZAH3yD4y7KzKxyEKJ3zuQRP+ZH/SOQ2cSmeeBJzQIA4M3EidmKsFNLMu
	O5bg6LOYVnUH4lh++vnAYlhh2+Bzr0r44W08kui5XW+1pEKJLHxSJLRCsNqdP7PRFnls9TQ7tdJ
	PJRV+S7eSXYaIQexyQrl248qd/bl3qYiaXmivcP+ZeJwM+8Rqc8Dgp4sEi1K1lC9HqPl
X-Received: by 2002:a05:7301:78c:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38752091afemr9467447eec.3.1796639049276;
        Mon, 07 Dec 2026 02:24:09 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm67752573eec.18.2026.12.07.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:24:08 -0800 (PST)
Date: Mon, 7 Dec 2026 19:24:03 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axaInsqZ0t2MQzYC@google.com>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-6-senozhatsky@chromium.org>
 <sashiko-outbox-253627@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253627@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: A612112000C
X-Rspamd-Server: rspam03
X-Stat-Signature: w5pu5d3iia136iqdor8i1k8y15thx4jj
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796639050-729366
X-HE-Meta: U2FsdGVkX1/MBWY916b5xJAJ9k8qMxEX/hQqkUcAKMGNBj6lCNWLXGgpeKimDUj5Szf0WFQZKIfnpkdCLigryQU6lSb5rXe361DBhSZE10pKeJxYNU3iqgT8CSrMdxpKsUyWcyEjlOK4sEvg4BR3MPdXZoZByk4ZfjFTHnUMKnpPqS5nDz7ilyjh+7q5fcUzjD8au/rnpJBnX0IFfeUcMlpqJC48VAW+/jlZOGSUHn7SovfGmPVPUbYEg095uhe1kyU2sF3JrIhO/j7mfWU1vWT/Uun0lX5qwS/XsrDGitBECE4qO3XEbZzJsyMl8QAKuxb3x5YBn5lmA1P9ktcXNDO6qd8Ef7qDbqZswWRPnQyKYYP4UkgPEJ41/BGYtz02OgPZdtILUtxeqwUfkADQMNGJy74Dat6j3iyFXtwQ231ztOe69jwePyXSoQpVE6SfyNJDZYHrvq8GAGFe5Ymv2FGCwREv80Q1vskBU6AE9CCQ6EfitBg7EEtd6mLoHpb0HA8GLSb+Jh+x0tzmmZghyNgFg0Isspf7yU2Ctpob0wJH91HE3Cao4VvMqV78J9mnXfOSn0IWR4InLxKgk6fU4gsK9adWx11Oc/0r9nOKweKJ9Qq//p3ffDaqat+F1FFzxoX9AJTMhBFMNZo4C6d8+xrDhppup9WdeUlba21jqEsvgvGxHyIyauFZaY+rPHi4XcXNHlFPoZ8VvtszXKi84MkU+WrS/YQ866xiV7wiNNyLBDVSZuIYjzZVC3uqXG6C3MhZgzKWMhgRgKLwXhLEv+FV7CfKaeFzLS7Ckiz4QlXe51pFmBkBhYfhTu2O0xmMXpq7msnAy9snehTDVckwFdcWHBG6L0L7Cp0am4BIUjKoItVXNg0yU+kRU7Yioyge1OWnw+d1fKPb//FHsWoNB0TO7n+la4N4N+GwksY4hBaslfpx7IXtJaxQdpH3NELS/gmy0TsgmmCDTOXHgyw
 XjmDtr4Z
 DWNALc8arxDoz8sF5goZiB+3CFRj24nY1jxHT7EEYBN9s/zTlz1XsPXYlEgUug464g6arvm/NRBvCm1zIQwjq3NIZvJPYAwdTcdfO/FDezw5O+8fo5jL6+wi0i6cCng31iT3VlkPlvVX7ZCVckMaCfLwEp/fBp4wXJo0fPQGHG4pp6c96plToUdyKGPejIru0w/flvzuAZw7yl2l6PHg4px+LEXpUgsJQZMrV7Pf9mkmN+tvlrrQ0dQGzqk2zKHwo2iRyMskvlVSXYo7AvEh2ntm/S0Q6mK2xs3pxvzpgzqBXx1sE0gRWxF/TVcYSXsCPgT1OUyYCNOhj4aGBFDUXeuiZnUzQnm8ySi4DYVj/O5qyTjicMJqFttlTU1sDq7ndWyRKRyFSTSbODjbIXFzhJwluH0agoId5vZLmKdeO3G88ecTHHvIQQlhfFACtydWaRW80+dXJqdqXHBhLlncLK8oOHw/KHCq/m6TiJUpncUK2dIyHNJwg7bxu4kM3EAf/e+BJ1kb8oWBAS6qYuqBj/JoGPJ/S5dfrXA34gGbxeV8wpNHHKwZ/CFjOnSyPZtZUMBAaYA/ghsv7qSB8kNxkwdgwQ2TDgkLcRtJCuW+D5Jbc3fYcBFuJH0ox3fODmaXXjI/dBPvyFpRQsIrTftZp7deox6cRZFsjR/21IYTPffW6mcY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/07 08:49), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can concurrent zs_free() calls arm compact_work with a stale backed-off
> delay while async_compact_pool() is running?

Ack.

> [Severity: Medium]
> Can this backoff write clobber a concurrent compact_defer_shift reset
> from zs_set_compact_threshold()?

Ack.

> [Severity: Low]
> Can a race between the threshold check and queue_delayed_work() leave
> pool->compact_work armed after zs_set_compact_threshold(pool, 0)
> returns?

Ack.

> Should zs_set_compact_threshold() also shorten an already-pending
> pool->compact_work timer on non-zero threshold changes?

Not exactly, but I'll address this in the next version.

