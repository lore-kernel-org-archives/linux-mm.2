Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A30E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L5ec0nIq
Received: by kanga.kvack.org (Postfix)
	id EF5656B05BA; Sun, 29 Nov 2026 20:28:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA4F46B05BB; Sun, 29 Nov 2026 20:28:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBB626B05BC; Sun, 29 Nov 2026 20:28:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6E1006B05BA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:28:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C2686C08F2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:28:25 +0000 (UTC)
X-FDA: 85490050170.22.0F7DA52
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id EC9151C000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:28:23 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=L5ec0nIq;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796002104;
	b=A1Qe2nOgvZG++TxD6nXpKeA2pNTOQTczAPYK6yBDw9duOmrfb1LTutQ023nDQwsS933aUH
	v6rh08Kcvg/m15RCAOSqGYYa7HyRaydKs5ycYNYBGp+ybKIZ9l92iUjleqqdzCPseRgYua
	r81YfAeiOOjs418WV9Jitk860+iOMAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796002104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I7eWPJzXWAJ1OiptHyT5SHee3R9WaxnUHtTaJRbMphE=;
	b=2RVbnlPLFODKArPxip9UUqNFKOJe5bNdo3kTtUdEqU21C3DaSr0gO0aLFZ6obXoAVmJ+9E
	ZQFP4Po02rJdvuTeFiXDP/w42RjeRPnlkHhdL0WdvPUIyOHQW409Od+E2UbYf/6U8406pz
	Bwc3n1PIpBGBUh+lxLwM93y8Bqzsuio=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=L5ec0nIq;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEBC460139;
	Mon, 30 Nov 2026 01:28:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69C51F000C1;
	Mon, 30 Nov 2026 01:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796002101;
	bh=I7eWPJzXWAJ1OiptHyT5SHee3R9WaxnUHtTaJRbMphE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L5ec0nIqqbHfgY6sZxOH2B/omtzqLLBWFqElESvivMjvNtsF8K5K7MObU0q5tE9Bs
	 zo0PYmjJ+vvVH2TyUSSMV4I5Zjy8l0Y2DZKjbgoefqLnCVqE1NT3Bl8FfCWz4Ixn3+
	 FnH+rIjIZfHRqRwpBvBOwGlwN10TN0WPqLWctLG4=
Date: Sun, 29 Nov 2026 17:28:21 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] percpu_ref: replace the global switch lock with
 hashed locks
Message-Id: <20261129172821.ff27377465a4a3c939155ece@linux-foundation.org>
In-Reply-To: <0100d9e7-140c-41f7-be26-f1148b101fe6@gmail.com>
References: <0100d9e7-140c-41f7-be26-f1148b101fe6@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: EC9151C000A
X-Stat-Signature: gfqd3reg7b5cutrqseb9jfwf4wusu86i
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796002103-839693
X-HE-Meta: U2FsdGVkX1+eiIHLYFk/9v03XkSQ8Iqnm3JtoSdoYh/B2DeY/af0z5gMUKofqhet7+J8T3td/qRBQB8H7KfTp94saXDRuPA1zb5dbsaFwy4IIjQAdl/nobZivPMzNMblcswh7BhGCKwB+eYMkbwTaGQ60b9P2+U7j16pBjqHU0RACFa4PNw04Oxhsrmk4jJh4udzd0PtO+/8O4sYx27iPA8OVG/F6vTnccuqUR1TmEvb4/dUt4MY2sAyqBFxukmRqU+rGd0UuPyZgJVNVnyJdLwerHQCjaqc8zA289A4eVm1bgEue7iqDrk/S7bU6R9ljmiliibqy5tcReS4aJKq2o0oV75RUF2xqgz4lijTZOjde0h3GG9t6qBD7QwbbGI8Ap9zcVCB8Txvm63T8LPeg6inxdw6JOUAO4A7lXLyoGOUXLBeO8dsv7XjED70VsMy8kDySYIQq/ARsoxyqD+m4F+S7dPZ2OLBntCyojxbh8+GsTDT2WrrlnQq5gC3qWwqI2aFtTMud5WdoSXVCQtrVmg+XgugxpcuZhxRSpuMfLAv61Y1+/C8ss2pYwJjwfpj6n0XDo0sqE5q+MDJ5kQ7x0D3MDlJjAqrWS9hQPs/InELtFfxWaY1T1EC0KR1LWmRmqKcAZe/ERXNLK9cTidIyorz9GgnILBAbZ7aH+L5gbwBG7GvdQJKXTz2bSxaYfK3wOVOBSNDKNsKmMQulM1K7dVeY7M+mmvdQQBBXPYVHuHhE/kXItu2KfZ2kTGrE3g/6mdL19PZyDrr0+OUS1yg9m+ptoa5IupF8wh7g2Sy+Thbmg0eAs8QlvVpi09ZHVLikkP9E6+E+t2rDcKCM1esTK0Dmy056T/enoLZAHtews3Zq0/N2qbSbog4HzldJiEzy+anNup/Um9BoJFoIVSkSdZdtDaf6SXiBYQ1rusSWPoxoNwnZmVDoYlAnbCToona7gF6UZEnfn7M0Jq1h8S
 JJp8VT0y
 ujCSDEGWq91/QHESU++BkZpZFWoSNObaWzEkwsl5j5hBCsEDj+cJKFmg0F1xT4DDYddewj3SUJ3pJjYSu3v2hpjbsyT7BKYhRNDH8msgVhMrN5yc6P8zJpl6kLFGHogK6c1uCYcG2l/PHdKkZ1RHdkfjHPITZa4jCwR5hONLT/qHRmRIIim6bolJkIOlHxfB1as+2txFji9PoN1okavpemovw1jDXxJBKluGXOEs0zShKxMF1yVh5VQPMgDkkPdp9UC9IXD8SkdPoWeGsWj9Ap79DxO6mRyMIecT+1s5zrTqIQNgi8JKik/XT/DKgK9wR4u/MsL/m6WxJEttODzLt1f2YXF51nh0hLxLG3NPsmJ8XRnED1aNO0/zCXt/0KEB+AsrsBr4P7AOoupQE2Y48Rp/U/+iwJBMFdTLwsNNkFGyiMJKFFqwbyle/1SFgor4GCo/6iryUpy6KYTRMxZNOjJuurPtGRjVyzfORZInVCtmKs2LyCRlwCtnnTwshPSuo3BWGEH6LMoOkBDqUgmxXGgRwpQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 02:43:26 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> Currently, percpu_ref uses the global percpu_ref_switch_lock to
> protect the mode switching operation. When multiple percpu_ref
> perform mode switching at the same time, the lock may become a
> performance bottleneck.
> 
> This patch introduces a hashed array of 64 cacheline-separated
> spinlocks to fix this issue without introducing a separate
> spinlock for each percpu_ref.
> 
> The contention was observed during full-volume discard in a
> thin-provisioning implementation in an out-of-tree module.
> Logical regions are processed concurrently, each requiring its
> reference to be killed, drained, and reinitialized after processing
> discard. Reinitialization also clears the per-CPU counters while
> holding the switch lock.
> 
> In module-local fio discard benchmarks with 128 jobs, one pinned
> to each logical CPU, the 64-lock implementation gave the following
> completion times in seconds:
> 
> Volume (TB)    Global    Hash64    Speedup
>           1     3.393     0.722      4.70x
>           2     5.039     1.399      3.60x
>           4     8.705     1.471      5.92x
>           8    16.955     2.834      5.98x
>          16    34.056     4.997      6.82x
>          32    67.177     9.467      7.10x
>          64   134.081    20.311      6.60x
>         128   263.881    40.135      6.57x
>         256   543.297    83.590      6.50x

Thanks, lgtm.

> --- a/lib/percpu-refcount.c
> +++ b/lib/percpu-refcount.c
> @@ -1,12 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  #define pr_fmt(fmt) "%s: " fmt, __func__
>  
> +#include <linux/cache.h>
> +#include <linux/hash.h>
>  #include <linux/kernel.h>
>  #include <linux/sched.h>
>  #include <linux/wait.h>
>  #include <linux/slab.h>
>  #include <linux/mm.h>
>  #include <linux/percpu-refcount.h>
> +#include <linux/spinlock.h>

I'll slip a #include <linux/log2.h> in here and I'll queue this for
test and more review.


