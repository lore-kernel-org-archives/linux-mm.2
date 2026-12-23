Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55D64606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 21:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H8/kPnOd
Received: by kanga.kvack.org (Postfix)
	id 2901B6B00EF; Wed, 23 Dec 2026 16:45:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240CA6B05B0; Wed, 23 Dec 2026 16:45:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12F946B05B2; Wed, 23 Dec 2026 16:45:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CF3DD6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:45:33 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1E8C21A087F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:45:33 +0000 (UTC)
X-FDA: 85576579746.26.E663D30
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8B994100018
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:45:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="H8/kPnOd";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf14.hostedemail.com: domain of peterx@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=peterx@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798062329;
	b=W9KgZy0F7BSvXNO4pnaqysvXAyoKD+NwuH559HM35NeX1uuevGGPiCR8Vwl5Z6MiHGSmSP
	90PAk7ogx+Zx5i7KZz/T2JVnJz/CB1ZNdv9UGYZ/i2GCgLpaGuKjSUwAmZ2+qi3mjk1Uw9
	caNRZswMFjzzuVGDqWC17Ttknq7lE3s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798062329;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
	b=Z7xU7DEgfuGBazExzQcNyW7O6jBmf657k8W2vafJZMAzCoF/ewcSbZ+chNe1RK1YXOqKw0
	JUAwOBLCLimLQuC6ZAz6KRHxcHOv/jLT8VVs9xjvCu0JF1/bCdDqvamxWyKyqZeHBwu9Tp
	3JfeVq7JuSRzg2zGEdQZeBb7kC3FJtM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="H8/kPnOd";
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf14.hostedemail.com: domain of peterx@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=peterx@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798062328;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
	b=H8/kPnOdNc9kT1sweWX98Vwqtv0uJlKXYAb3IS6ygT9GoVobrkly00wWeg4RJaPfIXVa+U
	6qupJPXxqbiI9/oIgx7fOmI453HxOuMqwK4UfDa2HQ4vgHxlOXGR7OhbMXQcYVGQK0+yY7
	b0Qgil1THPwXMTlWU2+Obom16Wrblio=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-137-MrFqaoAtMXeWDv7oT46_Gg-1; Wed, 23 Dec 2026 21:45:26 +0000
X-MC-Unique: MrFqaoAtMXeWDv7oT46_Gg-1
X-Mimecast-MFC-AGG-ID: MrFqaoAtMXeWDv7oT46_Gg_1798062325
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so335092085a.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:45:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062325; x=1798667125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pi9dNV2h55IRzk1HTAxAad4/hftbp+oF0MWWUGE+Sg8=;
        b=CCCMDKpy9w/z4816xWULWf+pRaDnPkjPOPtdsAziDbAFTq5OlS/TOQV4yoNt4HVz+G
         kJ6ahL2+NdbvXiYFpSSnhdrW4JtQCZapHi4TQZztAuEv2beouU9jeIb/ZOFPMJyJjifs
         JixYlmFsPIzRq1IXh+kJwOPmYkvdKEqYREA1nyfQiaSNLjaD7xAw65PIAQBbdhXKRiHa
         Dl9aKXt68+ZHd3Zzi09b58rhyb6ku5gO9Qd9TpulddAQy82tMiUVUn6k4rod0pZFQUAA
         AmUhYZ9t4UDwNzaUvtw387vsZZPtoy4Ld2Va8jeFxHiHw+TLbbi+zxBfHqID/FITbliZ
         xsLQ==
X-Forwarded-Encrypted: i=1; AL+hErHI1GFUo7abBddcUdQPaAXxgJD6y5XXqBY9tssb7P+8YgV0VaszvH08YlbD86AegDT3UpMlzYhEPA==@kvack.org
X-Gm-Message-State: AB4q+uFb/ysghD8pRW1JBIJa9v6mkXDLTshHbWOO6/jdVAdZd5LWEczt
	2PcBiNDeiuEU5GlMxJFGgmSeaJ/5Taor3FM6O8qAggIiJ3XHL04s/VuKY1dPokeFoHbPLQSL5q3
	oHgB5pKKEW4ubgKnMCa2ymK8su3u8/a1HCkgz0q54myq11+gNVsJF
X-Gm-Gg: AZFdTZeDyC/hdb30kC3jMDdlAWUwLNc3/2Hbtxx7f0KiG1T35gOmXQ6+OtjILZRRSlp
	RfoNOXeioQY5prrm8aorcGfhL0f5qzUOZlMyzFExH0Ht5mGNudszPe8kDEnBELoWTw3IvS8vPig
	NVwtvGMjG2dcuHYzMCnyBGcDfG3VsIgHOneE97hUrexoDAcJT2fsDv7aLONpp5IN/P1FGE1GlSD
	JMuKjqwOWdBI4z0KUnxz6bRJ96ma267jUJfS7AnmKihJakq/rNjZscNXtA/OXKAw/3AL1PkVgC7
	itAMaPhcw8hcHvclidMciSy4Cvph0zx9yC2mKKEvSUQPL/juk/Hp/PGW0ObLnGME68BuPKnW7Wu
	8DglaOXd8dBRbZWFBxtR1sdkjYsJboGitaYwsqeHBn5qxuEANokOCh+Q=
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr1330011185a.61.1798062325191;
        Wed, 23 Dec 2026 13:45:25 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr1330006285a.61.1798062324551;
        Wed, 23 Dec 2026 13:45:24 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34be93sm1136766385a.2.2026.12.23.13.45.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:45:24 -0800 (PST)
Date: Wed, 23 Dec 2026 16:45:23 -0500
From: Peter Xu <peterx@redhat.com>
To: Lai Jiangshan <jiangshanlai@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, Andrea Arcangeli <aarcange@redhat.com>
Subject: Re: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
Message-ID: <ayxA88_sfQibLBTy@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
 <20261207151400.91251-3-jiangshanlai@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207151400.91251-3-jiangshanlai@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: aGaOOsp7hrvVbs4sYr1lfrroQqIPpR5flFLvao6wd-E_1798062325
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xt54iqs8fcadggeb5a9fhrhwquax1non
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8B994100018
X-HE-Tag: 1798062328-52684
X-HE-Meta: U2FsdGVkX1+n2YU8FmEP5elO4FQVKaTxGpkOL8HF0wjg6cYsW1CRjOqgtW/pWmGAxyFTv0P7znA6d+ivKZ5DwzYien7pWsfMJT5gkMKU9t9TU0JewjtQOKHMOmJWNTMna4UuYOCg3xyiV+kS8i8exfzGrJBzSH+buDEdYSMcH/I5/pdpeRfKcKLiLOBW3oTGQpRbYzYWzlei54qa2xReFNQWX11QwMABxGjnMzgOSEmnhIFbITsIlSBP/TDXYSDhSgFSbitXhJ+Ac+UBA8wlOfWCwQxiXVBt4A7Pks1W15OWAM0oOR/MhN6MvjOw6yKDfTwUbRbQcH48H6YSWN+fbs6SyB8nqjXsHaENx43c7+vCQgXThyUzP331cIrV6xma3EbYVoEAAh6I5wIHhL271tniA86fgq2i/DC+7Q+6I8zlwdDpjbCgWUSvYGf/8Qp/oMHSaDQCxMiTFEXK2l8KWnlDk11ygHkPBoSMmM9L0m+/cEjs3Fd66XVdFrqdCa9Gdh/3GlmfeLrv9pVgfW3HNfQcGpAKqUyJjdpl83bI99GODoT+r1uYyiPDlbzC/ClhCx3WImdFgBdNbI9AjK+wwb4gYkF2yBJuLO3i3kqhzjmsIH3Au9xQWAVJHnljhtoG/xpOa891D6Zxi9d32KRWOygp6/CSX3zAUv4zC7YyBugFgrrDn7BOeCK95Jb0G1S55D167VhRTnF8B+s25pu6Kg0nJM6NBlgcepEE6C+YvLkfo3cwhyHIx/Hqk9qESB9QS/FPpZU36aAFCsovdY77f2ibSaRgRjruDMv+d4fF3xvmNMFCFNVeh9EoKfa5jV/PjmVQSU9ZzVWS8aKxSkRQ2OeGZMEarzaAs7seYk0T+6m1yHZEaEtJP5jnsOhNUOxscd7NG0Nf58Rc+iRO40lKdU+vSGQIscu/LKsb6PLVPwXxcJDMwXqO6WObLZrcEqdWZfgzCFsIyuIrI+E1ILj
 JF0psWw6
 tuJmdIjgXZQN21zRB1n0XImKuCNFGuT3ZITgnS0QOtYzM8ZAr4JoWGNaqlD+kCvIQl52JyAYNn6hpf9AV6HdzNWNvhjnmOHrjmHd7qxUQgwc9fuh5eYgvyUrMpN+KjE3rgTUYcWxDTz9qoOaB8jiSDMeEgn30tEhmh1FeP3sPCiVT1G2eQyyY/yAL6gxvAvkYLZRZ7LTdpWmacTzYxMtqy2ybadb3aKXPC8nlnuKUWjlrJns0h6V9xrCEgcIc4+UFMeIM7CFH9DdtgGSCBb810zg4YtHgu8sRR2PZOwqwIGc4xFotk85sAUpNquY8U2UvRT/65ZaKAwYLGL48Ethr4+BCSwDI7vXwILjY/LJXMRs03tdvO0bRipp8fqrm03gsx/r+EIyk5g+WNzr4IwRFo6WQPp21GjZQLTVy0ZdJWHQNbdDvWHDj+tEFKLK4ZMO8vytQMlztHh+br0gduq4iVxx6YGqURVdIqKVcn3ZYIlz8mR64QlZo432ddPf03/26lV0Hq2n1BkeFAHm0UDkrFqyTo32dhgJVu2SYhQE7a0nE3Hc5dJGVXWkNB+OrYI7o66Uv7aL5FWw3FQsmjviZNBZZrUZnvJYLDnnUfHpx0QxRxdfrG86iIKtKnqPyhDt5dRkfdOibCQZMMDNStV7s871zecdiVOVg+XO7P/ImgXSy/Yzl5197I7D99cvZL96h39ck7ilH/LAYItERqqUEYg5nkcTkvGw8m3ut
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:14:00PM +0800, Lai Jiangshan wrote:
> From: Lai Jiangshan <jiangshan.ljs@antgroup.com>
> 
> Reading a fault moves its wait entry between two queues. A concurrent
> waker can see both queues empty during that move, so it needs a
> sequence counter to retry the lockless check.
> 
> Keep each fault on one wait queue until it is woken or withdrawn. Give
> the stack waiter a second list entry for unread faults, protected by
> the same lock. Insert faults at the head of the unread list and read
> from its tail to preserve FIFO delivery. A read now removes only the
> unread entry, so range wakeups can check a single queue and refile_seq
> can go away.
> 
> Unlink the unread entry before publishing removal of the wait entry
> with list_del_init_careful(). The faulting task can then use
> list_empty_careful() to tell when it can release its stack waiter.
> 
> Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>

I didn't see anything wrong, and it looks like a good cleanup to me, feel
free to take:

Reviewed-by: Peter Xu <peterx@redhat.com>

I also cced Andrea in case he has things to say.  Only one nitpick below,

> ---
>  Documentation/admin-guide/mm/userfaultfd.rst |   2 +-
>  include/linux/userfaultfd_k.h                |  14 +-
>  mm/userfaultfd.c                             | 243 ++++---------------
>  3 files changed, 52 insertions(+), 207 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/userfaultfd.rst b/Documentation/admin-guide/mm/userfaultfd.rst
> index 783d969f0e28..a3bf14f1b2ec 100644
> --- a/Documentation/admin-guide/mm/userfaultfd.rst
> +++ b/Documentation/admin-guide/mm/userfaultfd.rst
> @@ -532,7 +532,7 @@ never traps on its own ::
>                        off, len);
>              /*
>               * Wake any vCPU blocked on the RWP fault for this range:
> -             * fallocate() does not iterate ctx->fault_pending_wqh.
> +             * fallocate() does not wake userfaultfd waiters.
>               */
>              ioctl(uffd, UFFDIO_WAKE, &(struct uffdio_range){
>                  .start = (uintptr_t)guest_mem + off, .len = len });
> diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
> index 5768a3902c7c..5ecb3dc981d2 100644
> --- a/include/linux/userfaultfd_k.h
> +++ b/include/linux/userfaultfd_k.h
> @@ -36,13 +36,9 @@
>  #define UFFD_SHARED_FCNTL_FLAGS (O_CLOEXEC | O_NONBLOCK)
>  
>  /*
> - * Start with fault_pending_wqh and fault_wqh so they're more likely
> - * to be in the same cacheline.
> - *
>   * Locking order:
>   *	fd_wqh.lock
> - *		fault_pending_wqh.lock
> - *			fault_wqh.lock
> + *		fault_wqh.lock
>   *		event_wqh.lock
>   *
>   * To avoid deadlocks, IRQs must be disabled when taking any of the above locks,
> @@ -50,16 +46,14 @@
>   * also taken in IRQ context.
>   */
>  struct userfaultfd_ctx {
> -	/* waitqueue head for the pending (i.e. not read) userfaults */
> -	wait_queue_head_t fault_pending_wqh;
> -	/* waitqueue head for the userfaults */
> +	/* All waiting faults, including those already read by userspace. */
>  	wait_queue_head_t fault_wqh;
> +	/* Unread faults, newest first, protected by fault_wqh.lock. */
> +	struct list_head pending;
>  	/* waitqueue head for the pseudo fd to wakeup poll/read */
>  	wait_queue_head_t fd_wqh;
>  	/* waitqueue head for events */
>  	wait_queue_head_t event_wqh;
> -	/* a refile sequence protected by fault_pending_wqh lock */
> -	seqcount_spinlock_t refile_seq;
>  	/* pseudo fd refcounting */
>  	refcount_t refcount;
>  	/* userfaultfd syscall flags */
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 086eb9f75481..e0466f94c1b7 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -2434,6 +2434,7 @@ struct userfaultfd_unmap_ctx {
>  struct userfaultfd_wait_queue {
>  	struct uffd_msg msg;
>  	wait_queue_entry_t wq;
> +	struct list_head pending;
>  	struct userfaultfd_ctx *ctx;
>  };
>  
> @@ -2485,6 +2486,15 @@ bool userfaultfd_wp_unpopulated(struct vm_area_struct *vma)
>  	return userfaultfd_features(ctx) & UFFD_FEATURE_WP_UNPOPULATED;
>  }
>  
> +static void userfaultfd_remove_fault(struct userfaultfd_wait_queue *uwq)
> +{
> +	lockdep_assert_held(&uwq->ctx->fault_wqh.lock);
> +	/* read() may already have removed the pending entry. */
> +	list_del_init(&uwq->pending);
> +	/* Publish removal of both entries before the faulting task returns. */
> +	list_del_init_careful(&uwq->wq.entry);
> +}
> +
>  static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
>  				     int wake_flags, void *key)
>  {
> @@ -2502,20 +2512,8 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
>  		    start + len <= uwq->msg.arg.pagefault.address))
>  		goto out;
>  	ret = wake_up_state(wq->private, mode);
> -	if (ret) {
> -		/*
> -		 * Wake only once, autoremove behavior.
> -		 *
> -		 * After the effect of list_del_init is visible to the other
> -		 * CPUs, the waitqueue may disappear from under us, see the
> -		 * !list_empty_careful() in handle_userfault().
> -		 *
> -		 * try_to_wake_up() has an implicit smp_mb(), and the
> -		 * wq->private is read before calling the extern function
> -		 * "wake_up_state" (which in turns calls try_to_wake_up).
> -		 */
> -		list_del_init(&wq->entry);
> -	}
> +	if (ret)
> +		userfaultfd_remove_fault(uwq);
>  out:
>  	return ret;
>  }
> @@ -2541,10 +2539,9 @@ static void userfaultfd_ctx_get(struct userfaultfd_ctx *ctx)
>  static void userfaultfd_ctx_put(struct userfaultfd_ctx *ctx)
>  {
>  	if (refcount_dec_and_test(&ctx->refcount)) {
> -		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_pending_wqh.lock));
> -		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_pending_wqh));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_wqh.lock));
>  		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_wqh));
> +		VM_WARN_ON_ONCE(!list_empty(&ctx->pending));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->event_wqh.lock));
>  		VM_WARN_ON_ONCE(waitqueue_active(&ctx->event_wqh));
>  		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fd_wqh.lock));
> @@ -2668,7 +2665,7 @@ static inline bool userfaultfd_huge_must_wait(struct userfaultfd_ctx *ctx,
>  
>  /*
>   * Verify the pagetables are still not ok after having registered into
> - * the fault_pending_wqh to avoid userland having to UFFDIO_WAKE any
> + * the fault_wqh to avoid userland having to UFFDIO_WAKE any
>   * userfault that has already been resolved, if userfaultfd_read_iter and
>   * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
>   * threads.
> @@ -2910,19 +2907,16 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
>  	if (vma_is_hugetlb(vma))
>  		hugetlb_vma_lock_read(vma);
>  
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_lock_irq(&ctx->fault_wqh.lock);
> +	__add_wait_queue(&ctx->fault_wqh, &uwq.wq);
> +	list_add(&uwq.pending, &ctx->pending);
>  	/*
> -	 * After the __add_wait_queue the uwq is visible to userland
> -	 * through poll/read().
> -	 */
> -	__add_wait_queue(&ctx->fault_pending_wqh, &uwq.wq);
> -	/*
> -	 * The smp_mb() after __set_current_state prevents the reads
> -	 * following the spin_unlock to happen before the list_add in
> -	 * __add_wait_queue.
> +	 * Order queue insertion before rechecking the page tables.
> +	 * In wake_userfault(), wq_has_sleeper() orders the page table update
> +	 * before the queue check.
>  	 */
>  	set_current_state(blocking_state);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_unlock_irq(&ctx->fault_wqh.lock);
>  
>  	if (vma_is_hugetlb(vma)) {
>  		must_wait = userfaultfd_huge_must_wait(ctx, vmf, reason);
> @@ -2941,26 +2935,13 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
>  	__set_current_state(TASK_RUNNING);
>  
>  	/*
> -	 * Here we race with the list_del; list_add in
> -	 * userfaultfd_ctx_read(), however because we don't ever run
> -	 * list_del_init() to refile across the two lists, the prev
> -	 * and next pointers will never point to self. list_add also
> -	 * would never let any of the two pointers to point to
> -	 * self. So list_empty_careful won't risk to see both pointers
> -	 * pointing to self at any time during the list refile. The
> -	 * only case where list_del_init() is called is the full
> -	 * removal in the wake function and there we don't re-list_add
> -	 * and it's fine not to block on the spinlock. The uwq on this
> -	 * kernel stack can be released after the list_del_init.
> +	 * Pairs with list_del_init_careful() in userfaultfd_remove_fault().
> +	 * An empty entry means the waker is done accessing our stack waiter.
>  	 */
>  	if (!list_empty_careful(&uwq.wq.entry)) {
> -		spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -		/*
> -		 * No need of list_del_init(), the uwq on the stack
> -		 * will be freed shortly anyway.
> -		 */
> -		list_del(&uwq.wq.entry);
> -		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +		spin_lock_irq(&ctx->fault_wqh.lock);
> +		userfaultfd_remove_fault(&uwq);
> +		spin_unlock_irq(&ctx->fault_wqh.lock);
>  	}
>  
>  	/*
> @@ -3323,15 +3304,8 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
>  
>  	userfaultfd_release_all(mm, ctx);
>  
> -	/*
> -	 * After no new page faults can wait on this fault_*wqh, flush
> -	 * the last page faults that may have been already waiting on
> -	 * the fault_*wqh.
> -	 */
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL, &range);
> -	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	/* Wake any remaining faults after detaching the VMAs. */
> +	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
>  
>  	/* Flush pending events that may still wait on event_wqh */
>  	wake_up_all(&ctx->event_wqh);
> @@ -3341,37 +3315,6 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
>  	return 0;
>  }
>  
> -/* fault_pending_wqh.lock must be hold by the caller */
> -static inline struct userfaultfd_wait_queue *find_userfault_in(
> -		wait_queue_head_t *wqh)
> -{
> -	wait_queue_entry_t *wq;
> -	struct userfaultfd_wait_queue *uwq;
> -
> -	lockdep_assert_held(&wqh->lock);
> -
> -	uwq = NULL;
> -	if (!waitqueue_active(wqh))
> -		goto out;
> -	/* walk in reverse to provide FIFO behavior to read userfaults */
> -	wq = list_last_entry(&wqh->head, typeof(*wq), entry);
> -	uwq = container_of(wq, struct userfaultfd_wait_queue, wq);
> -out:
> -	return uwq;
> -}
> -
> -static inline struct userfaultfd_wait_queue *find_userfault(
> -		struct userfaultfd_ctx *ctx)
> -{
> -	return find_userfault_in(&ctx->fault_pending_wqh);
> -}
> -
> -static inline struct userfaultfd_wait_queue *find_userfault_evt(
> -		struct userfaultfd_ctx *ctx)
> -{
> -	return find_userfault_in(&ctx->event_wqh);
> -}
> -
>  static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
>  {
>  	struct userfaultfd_ctx *ctx = file->private_data;
> @@ -3388,19 +3331,9 @@ static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
>  	 */
>  	if (unlikely(!(file->f_flags & O_NONBLOCK)))
>  		return EPOLLERR;
> -	/*
> -	 * lockless access to see if there are pending faults
> -	 * __pollwait last action is the add_wait_queue but
> -	 * the spin_unlock would allow the waitqueue_active to
> -	 * pass above the actual list_add inside
> -	 * add_wait_queue critical section. So use a full
> -	 * memory barrier to serialize the list_add write of
> -	 * add_wait_queue() with the waitqueue_active read
> -	 * below.
> -	 */
>  	ret = 0;
> -	smp_mb();

Removal of mb() is implicit and not mentioned, but IMHO worth mention
commit cacd9ae4bf80 ("poll_wait: add mb() to fix theoretical race between
waitqueue_active() and .poll()") in commit log to be clear.

Thanks,

> -	if (waitqueue_active(&ctx->fault_pending_wqh))
> +	/* poll_wait() orders registration before these lockless checks. */
> +	if (!list_empty(&ctx->pending))
>  		ret = EPOLLIN;
>  	else if (waitqueue_active(&ctx->event_wqh))
>  		ret = EPOLLIN;
> @@ -3442,59 +3375,25 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
>  	LIST_HEAD(fork_event);
>  	struct userfaultfd_ctx *fork_nctx = NULL;
>  
> -	/* always take the fd_wqh lock before the fault_pending_wqh lock */
> +	/* Always take the fd_wqh lock before the fault_wqh lock. */
>  	spin_lock_irq(&ctx->fd_wqh.lock);
>  	__add_wait_queue(&ctx->fd_wqh, &wait);
>  	for (;;) {
>  		set_current_state(TASK_INTERRUPTIBLE);
> -		spin_lock(&ctx->fault_pending_wqh.lock);
> -		uwq = find_userfault(ctx);
> +		spin_lock(&ctx->fault_wqh.lock);
> +		uwq = list_last_entry_or_null(&ctx->pending, typeof(*uwq), pending);
>  		if (uwq) {
> -			/*
> -			 * Use a seqcount to repeat the lockless check
> -			 * in wake_userfault() to avoid missing
> -			 * wakeups because during the refile both
> -			 * waitqueue could become empty if this is the
> -			 * only userfault.
> -			 */
> -			write_seqcount_begin(&ctx->refile_seq);
> -
> -			/*
> -			 * The fault_pending_wqh.lock prevents the uwq
> -			 * to disappear from under us.
> -			 *
> -			 * Refile this userfault from
> -			 * fault_pending_wqh to fault_wqh, it's not
> -			 * pending anymore after we read it.
> -			 *
> -			 * Use list_del() by hand (as
> -			 * userfaultfd_wake_function also uses
> -			 * list_del_init() by hand) to be sure nobody
> -			 * changes __remove_wait_queue() to use
> -			 * list_del_init() in turn breaking the
> -			 * !list_empty_careful() check in
> -			 * handle_userfault(). The uwq->wq.head list
> -			 * must never be empty at any time during the
> -			 * refile, or the waitqueue could disappear
> -			 * from under us. The "wait_queue_head_t"
> -			 * parameter of __remove_wait_queue() is unused
> -			 * anyway.
> -			 */
> -			list_del(&uwq->wq.entry);
> -			add_wait_queue(&ctx->fault_wqh, &uwq->wq);
> -
> -			write_seqcount_end(&ctx->refile_seq);
> -
> -			/* careful to always initialize msg if ret == 0 */
> +			list_del_init(&uwq->pending);
>  			*msg = uwq->msg;
> -			spin_unlock(&ctx->fault_pending_wqh.lock);
> +			spin_unlock(&ctx->fault_wqh.lock);
>  			ret = 0;
>  			break;
>  		}
> -		spin_unlock(&ctx->fault_pending_wqh.lock);
> +		spin_unlock(&ctx->fault_wqh.lock);
>  
>  		spin_lock(&ctx->event_wqh.lock);
> -		uwq = find_userfault_evt(ctx);
> +		uwq = list_last_entry_or_null(&ctx->event_wqh.head,
> +					      typeof(*uwq), wq.entry);
>  		if (uwq) {
>  			*msg = uwq->msg;
>  
> @@ -3622,48 +3521,11 @@ static ssize_t userfaultfd_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  	}
>  }
>  
> -static void __wake_userfault(struct userfaultfd_ctx *ctx,
> -			     struct userfaultfd_wake_range *range)
> -{
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	/* wake all in the range and autoremove */
> -	if (waitqueue_active(&ctx->fault_pending_wqh))
> -		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
> -				     range);
> -	if (waitqueue_active(&ctx->fault_wqh))
> -		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, range);
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> -}
> -
>  static __always_inline void wake_userfault(struct userfaultfd_ctx *ctx,
>  					   struct userfaultfd_wake_range *range)
>  {
> -	unsigned seq;
> -	bool need_wakeup;
> -
> -	/*
> -	 * To be sure waitqueue_active() is not reordered by the CPU
> -	 * before the pagetable update, use an explicit SMP memory
> -	 * barrier here. PT lock release or mmap_read_unlock(mm) still
> -	 * have release semantics that can allow the
> -	 * waitqueue_active() to be reordered before the pte update.
> -	 */
> -	smp_mb();
> -
> -	/*
> -	 * Use waitqueue_active because it's very frequent to
> -	 * change the address space atomically even if there are no
> -	 * userfaults yet. So we take the spinlock only when we're
> -	 * sure we've userfaults to wake.
> -	 */
> -	do {
> -		seq = read_seqcount_begin(&ctx->refile_seq);
> -		need_wakeup = waitqueue_active(&ctx->fault_pending_wqh) ||
> -			waitqueue_active(&ctx->fault_wqh);
> -		cond_resched();
> -	} while (read_seqcount_retry(&ctx->refile_seq, seq));
> -	if (need_wakeup)
> -		__wake_userfault(ctx, range);
> +	if (wq_has_sleeper(&ctx->fault_wqh))
> +		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, range);
>  }
>  
>  static void wake_userfault_range(struct userfaultfd_ctx *ctx,
> @@ -4396,11 +4258,7 @@ static int userfaultfd_set_mode(struct userfaultfd_ctx *ctx,
>  	if (mode.enable & UFFD_FEATURE_RWP_ASYNC) {
>  		struct userfaultfd_wake_range range = { .len = 0 };
>  
> -		spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
> -				     &range);
> -		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
> -		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
>  	}
>  
>  	mmput(mm);
> @@ -4726,18 +4584,12 @@ static long userfaultfd_ioctl(struct file *file, unsigned cmd,
>  static void userfaultfd_show_fdinfo(struct seq_file *m, struct file *f)
>  {
>  	struct userfaultfd_ctx *ctx = f->private_data;
> -	wait_queue_entry_t *wq;
> -	unsigned long pending = 0, total = 0;
> +	unsigned long pending, total;
>  
> -	spin_lock_irq(&ctx->fault_pending_wqh.lock);
> -	list_for_each_entry(wq, &ctx->fault_pending_wqh.head, entry) {
> -		pending++;
> -		total++;
> -	}
> -	list_for_each_entry(wq, &ctx->fault_wqh.head, entry) {
> -		total++;
> -	}
> -	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
> +	spin_lock_irq(&ctx->fault_wqh.lock);
> +	pending = list_count_nodes(&ctx->pending);
> +	total = list_count_nodes(&ctx->fault_wqh.head);
> +	spin_unlock_irq(&ctx->fault_wqh.lock);
>  
>  	/*
>  	 * If more protocols will be added, there will be all shown
> @@ -4766,11 +4618,10 @@ static void init_once_userfaultfd_ctx(void *mem)
>  {
>  	struct userfaultfd_ctx *ctx = (struct userfaultfd_ctx *) mem;
>  
> -	init_waitqueue_head(&ctx->fault_pending_wqh);
>  	init_waitqueue_head(&ctx->fault_wqh);
> +	INIT_LIST_HEAD(&ctx->pending);
>  	init_waitqueue_head(&ctx->event_wqh);
>  	init_waitqueue_head(&ctx->fd_wqh);
> -	seqcount_spinlock_init(&ctx->refile_seq, &ctx->fault_pending_wqh.lock);
>  }
>  
>  static int new_userfaultfd(int flags)
> -- 
> 2.39.5 (Apple Git-154)
> 
> 

-- 
Peter Xu

