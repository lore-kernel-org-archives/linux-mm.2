Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF4F9606A330
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=aVR12gpk
Received: by kanga.kvack.org (Postfix)
	id F13426B00EF; Sun,  6 Dec 2026 03:06:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC39F6B05B1; Sun,  6 Dec 2026 03:06:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD8E56B05B2; Sun,  6 Dec 2026 03:06:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B78836B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:06:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AF7BDA830C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:06:12 +0000 (UTC)
X-FDA: 85512825384.25.6818426
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	by imf20.hostedemail.com (Postfix) with ESMTP id 217781C0003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:06:08 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=aVR12gpk;
	spf=pass (imf20.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.243 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796544371;
	b=ghE8GPvA+2gLK17JuEE0423CfMGBjpYX1FDOwG4AzuayvfDqKGnig7Yk16JvifMTVERNoa
	rwaLkBIzwa0B13gO3ej5yDlQjeAB+yZwuELv6x2yLYs58Y91QpQ3BgtQ/81k4Ex9RBa9Sv
	vj93eR0RrvicT2IkE3Xsyr+H8Uxr//Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796544371;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2UZabus5rDALPQMDaoZo32pbv2/R9NLDzOLmmNwz3GA=;
	b=pBB0xK+joCC5r4ii2ZHuzd1ZCvCyJgdXa9RObe3bfYsLZHMPkodHz9NKIj4tMmDVe9uaws
	4OZB9QbV7LJGRzYiW3JlmrR87nJLWuQf7qcomD1pvoBMRIOVQuzDmd08pHG1q2jzcyOf7D
	an7FGrr28iHF8P1lfsZniZvgAutLeko=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=aVR12gpk;
	spf=pass (imf20.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.243 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9B6Pq20KFJmo2IdRwCPxus0fU+rWq35ZVXw0dmjQGrw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796544367; v=1; x=1797149167;
 b=aVR12gpkobkdyigJwc2hawjROgtLaVn0RiOwMrneAyaLjzznjY8Y6X3yfTYLaoiOI+N/W1iG
 zM/WHs806EbWrydRMmXXnZ7z6wHvj/ed1cYUIJBV5fGIVwYz72MqrRBiyf8/OXXGHvUCQYjmcew
 G4rXEck+QU98KX6wIh4dUnbJTkWDkZ/f39/j39nxvcMSmdfnE36yRdmtYvepGi+j9n3vVbu3zqx
 7w29GunbjPv87QX4QIq4C/hk1tZgW6X+/z8emotP324Mt3gWkQY1dZePO3+pxOKExIOr4w5aSNc
 V2kXSHYaRUuKKeUh2lPB4cZgqeAp2xlV4jDgGGncNrAgg==
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6ac6de811f4d1e94;
	Sun, 06 Dec 2026 08:06:07 +0000
X-Mizu-Trace-ID: 6ac6de811f4d1e94
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 16:05:58 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Barry Song <baohua@kernel.org>, Minchan Kim <minchan@kernel.org>,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axUXZhHSrWy9BF2i@wyuan.org>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Stat-Signature: 3kqndmscsg4ei39icyuu8swtyix49ubo
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 217781C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796544368-636336
X-HE-Meta: U2FsdGVkX1+EMB/Oxwutk1nQi+m/CpKG3+DywcYWSDh8OIvRJzqVHV77aYi3q4+J25XAgj1A9tdiqyITjxapAJHPorlIALqDqy7A7IkYUp8WLkGp5U0gRlcmh8dVJrDPusif9+JS8Uop9Qaaqycy3GJQgKsGuQtopbxc+aw4pbi4EDA+lPVXtctBjye7jkNmL4YNWJSfFQ7BaUL4mD0vZtFB4nXk2OXTswpUf5b8EIBYfCFYAGsC7TmCaezxDZXVGK9D/93MxFd9W8FirWYuD9Dzrq7ZxEJOTKGvgn4VEYwzmQQsiuSHCeGWXTXSmnAVQN8u0e64CIgEgZ7gjP0wounW0akQ6vawHQgiMd1g5O+7CU4KF0bJlXbbwzu6zI753ybzIXeSZcMOPUwhSr19mdSd4O7oZkEcf0vb7YNp0sfdSAhPF8/L1RueHOOsXzT6WGdVY1EpS1nG8FATpIRf4eMyuywykHr+ThvxKQUI/KeUfuqbTl7rgH6yVurZwIpXmZ02G/4+TTrX69uQOO0DmZeTtK7TM1GvytHdGvYfdcZmnZSv9rZJPyAXXFkAMmGnuOn5bmu0JkXMRgmAIb5JVdo6Y9ZaQdWdirYD3ur54Z+RaGc5GO31rd5Hsat8gGnszzT0hckzjH/kiLV/tTYyvXVD5oGiQF6Fh1uAVyzcYz9Ju7nVySOuYoiQ2KAPJI4kUIWJNIJefe6d0shzaaIcjG+UPrV7rDOM9lx8iuU66lSBX3ayTPAhBFeWW4QlbN4/ryl38yAuStKeWKVEbhG1eHjd2mQ9FSEXM4oq/M7OkmzqW6SLjNTsOIJ7B1kcIH3iDUjGsgfUtFVw+6Jbi9+mxHbG4vLXIGEZxGlkiMhZ67k2lJ0IB+q8/SEKCVjj2oLAUwEZiAkVGI9Q16xni+bqwRe6tsLIjSM9IOLZ/N7uFcSZqqgbNATPyhcWqtfmBAyntu2WwBxBasCMRBn0x8C
 XGWMxfpw
 mmVc7sOYEkxVzA7vxK3i56/oHXYIOR8Ucv5t0YmW0bbpGuopUj6BIbZFnd+aslzs58c8mMS9MVGnCHjpv+H/m8lv6pUREpGDAvPo1Hci9gLgHm+7OPm+dI2l8jElbDnH3/pA4v/hd4YyICfmENo/fqzH45i5E9JSEQ6gafokqINbdLSmkyETGKpqOQbHIHBmlFrRPqBYUrt5m6soO7dJVmLZ844L+xgau8+vLadIg5OB6a3Ec5WCGGC6ZoWLL3qanmYGt1WY03Rj96l/QfKOr6LpysoBS6429rrce1u0TISOliO+tEuVTIEN5t+bifBGuuyHapxpV95/OPYTNyxKaXrG6mi3EJTSWs6AIdqtXezLnf4jJBi9/o+xCw3l/rB30r3BIGS1F7NEOTH7WhhS+TrkkVQkv2eHRqt94//UY/3j/HZfSvgtMW2ojaAac48jXw3ywJHK+q1aABfszm2P4WZursnJtx7Xw+YDAHcS+tGZLboj9f/rOTRI/XVgkJx1P8T8jLC2N5/HiclBzdN7HkG8R5XSOTtTcOD9WptZhjq1B4hKrqZag8gRTgUMqFeoyxuSg997Ia6GMrO7gQ3re3Js0sRUIxRLKVhW7QVYgXcCrexITcBguDdds45JmqX82cBFYyL3THAfsjjEQJJgIwC2zus3dIlO5mRaK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 02:29:06PM +0900, Sergey Senozhatsky wrote:
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
> 
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
> 
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---

Just a drive-by nit: SubmittingPatches asks to move Hongfeng's
Co-developed-by line right above his Signed-off-by.

https://docs.kernel.org/process/submitting-patches.html#when-to-use-acked-by-cc-and-co-developed-by

Thanks.

>  drivers/block/zram/zram_drv.c | 116 ++++++++++++++++++++++++++--------
>  drivers/block/zram/zram_drv.h |  27 ++++++--
>  2 files changed, 110 insertions(+), 33 deletions(-)

