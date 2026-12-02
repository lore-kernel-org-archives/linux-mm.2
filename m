Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E3F3606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YYIt5RCC
Received: by kanga.kvack.org (Postfix)
	id 9A95C6B05D4; Tue,  1 Dec 2026 21:31:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 933726B0604; Tue,  1 Dec 2026 21:31:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D4036B0605; Tue,  1 Dec 2026 21:31:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 152C26B05D4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:31:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5F32F1A0181
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:31:56 +0000 (UTC)
X-FDA: 85497467832.21.9DD88BD
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	by imf20.hostedemail.com (Postfix) with ESMTP id 290861C0007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:31:53 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YYIt5RCC;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178714;
	b=exbD5aTIik0CB4z3IHi58MQc9p5GZgzbYLbIYjPZy2EbHiQzwb7Eg+7SsyIEFp/ADivv54
	73QRyvYOLTcLv2ljs31DMlfiuDjRMBdJxRsBbSWPK6e12QvleEKnh3t7zs/2eSgbEmSgNs
	0nrOkLahuN8Loj/MuBwdTB2XUFMvTAw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178714;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aaIkrYrnFcFMoGz2ZYEqrmC7k+z+LdswUZZ6B9MFU+Q=;
	b=8XFoU2iLvOKO5kgjdH6ELUD6J1vHlN/Is9mgXvXv7XDRfPSEqDWw34PPyqDhxAYRs+HDjD
	m72+MMjpvWFZsg8k3smXwqieIQboXPL0JR6ZeuNRqr/IVKg9PujURGLvFLmWfClkYess+u
	LVEWZCI/rjE5DxdAUBQt+axcbcWnKpY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YYIt5RCC;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ex+lPX5ZFqIAxqIcvZ4sbHjouDICvwpdsqq+NrIWjEM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796178711; v=1; x=1796783511;
 b=YYIt5RCCZeEs4kOX5bIN98Xzj4b85LKb9KBFk6b+fLDc4Y2C6AXHLi2Ws6Vfm+UhphTZMYmg
 Bpuxbcu972jfuko/x6m0oqZOGMXsRQwZ0TNPJaXby0SDn6EQtup3M70wFNKt/TfhHxrVqQXjFUl
 anz2RR9CkJ95kZti50jsbYEY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 62069be9d2853451;
	Wed, 02 Dec 2026 02:31:51 +0000
X-Mizu-Trace-ID: 62069be9d2853451
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 10:31:47 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <aw-CGePR8R5CkNA9@fedora>
References: <20261201173727.90526-1-urezki@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201173727.90526-1-urezki@gmail.com>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 290861C0007
X-Rspam-User:
X-Stat-Signature: xquhn63r8khh76cn5rbw9ph5q8dds7wb
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178713-189137
X-HE-Meta: U2FsdGVkX18VFAt2xAHahSJ1I9ZkBrRsnsKX5V71HAE1DyQMXJkw7T2/VqfzAl94DacFNTXw9Ojw/sdcY00gr9veAzTFC4T057fs0pKFlgpzX5at+EkXjrplbCYOGnPJGSWRvpGxv1UB/tY0W2NB8cNL12fYom6r2nLiLwvWa/YNOvG5zJ/PVcUXjE9OBOd2oEMQUvxt8+bGTmeGCdxqX7/N/1n3+LoFdfm+6SIX4vS/uEbSF0Qf97JkjNMokEPh5sJ5Bk5GewSdobmdDt09NxNm57w4JKvUZG0XuMvYEHKI6/pEV7nWUcFckAXtHrDLzJy78d1EoBerg5SRTWkD37kQH/ON1sr9dBViOJ0sS9u4h2tUw3H8H//SmroJS1XgPcK5oatCuI6lEYdyo165IkLC4CoGFLAHx8jItyAwMszs1umb6rlp+5hPvFf9pJCSbUpibbOpolqkKXyECEC+zSvdbLmrD/QNaRvaIdntZDhnBS9zGJiiEeOR5i2P5lNP7450F/EzFOWKLEX9nM3Q78SfvdljBvDS9OBMU91Ibln2ioO5ZhE3FxwkXCD2XBLtoufidbP6zsMwSrFmvJH8OjTJqpIUvdc45cIRTpdiu1HwgcW1Y/0yn2L8HRO2CwZh1AVLWnkRXiRH2rwTV0TqnBgZHLHdeZrgQF4cNIN9iMv0RxumQXVJwUuDEt40vhtuWSgRvG2Qg4Cr1cdGHxfsaeU8QOe1874mXXh5t0/sCQr7bkQ5qDGCW9lN8TXhj0RvLwGPtCHBuISv+WAXsXjZvQeGsgWEpIwTeavZH4COh4R07O0zHVT/7CfoT/Qc8vBeqG6RiGgwjlsTy+j4hAF72Sa5c3BqY6ls86i81A6JLjkpsfxqBnZOHVISMhFMNE1P6VndwhbeCHIyTT9PyzR/NZt/9gICqljEvqFhJh98FsX8ePPztMTsTwjiZaCLkjil95FWMtMkfoXZA9TRzwS
 ceuSoWsK
 j7DxMHg2X4GvokCuYme1t8C+85fYPnojxcFcjXkfV9z6Mx+J96dCodIkq/40Dq/v1RCb1h1blHk6gV+C8wRli/n7FsyDN3fmZmdSI2+TM1XHVj1arpQvAT2oiuE6m8yE9IFoj6cnP+KK+ve43ImuZx/h6wYSaLq3zKsoPev+884/nv8BxPSs3d/836Q485ElJZNI3NT588ymWqNZDp8Nbpx2z0DUKUjkNUD6GY0hC+F0Ikmn91xrgv7KcWiCCfWKBgJqIPacfh9QMUkFPZ9rzdIBemIHooxhcPnWkIn74hPlnk2tMYoMZgNMY1Z/30qNAH2fhVl+X+3On5qzGe1ZkvSRfRwO2DgkIlASsTb0WFA2OrIf8Ct5sWekdrmw3vAWAzdAw5F0EVttaQD1NqlxKgWYZEhME4zr2geLNiFFTgTGr5LpIqFPG+rz8SI3smeISThYdqhK/pR4yWMtj9QrNCNiwOqBQxzI+tQ0RYZrCsRyRVatvubTwT+e8XGhLYKI/HLPo4SU1xvLXbUEXCySFnxlrHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> vmalloc() is not allowed to be invoked from the NMI,
> hard-irq and softirq contexts because doing so may
> deadlock on internal locks.
> 
> Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> on BH disabled context") replaced the deprecated in_interrupt()
> macro with explicit in_nmi() and in_hardirq() checks, but
> unintentionally dropped the softirq context check.
> 
> Example:
> 
> <snip>
> vzalloc() in a task
>  spin_lock(&vn->busy.lock)
>   <------ Hard irq
>    irq_exit()
>     process softirq on the same CPU
>      vmalloc()
>       spin_lock(&vn->busy.lock)
>        spins forever
> <snip>
> 
> Restore the original context restriction including BH-disabled
> task context.
> 
> Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> invalid callers are reported without triggering a BUG.
> 
> Cc: David Hildenbrand (Arm) <david@kernel.org>
> Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---
>  mm/vmalloc.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1d..fe5bdb4fde52 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
>  	struct vm_struct *area;
>  	unsigned long requested_size = size;
>  
> -	BUG_ON(in_nmi() || in_hardirq());
> +	/*
> +	 * Reject interrupt contexts, including BH-disabled task context.
> +	 */
> +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> +		return NULL;


Do we need bail out for irqs_disabled() case? I saw kvmalloc() made
this:
commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs disabled")

> +
>  	size = ALIGN(size, 1ul << shift);
>  	if (unlikely(!size))
>  		return NULL;
> -- 
> 2.47.3
> 

