Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BB7F606A68C
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDXOGAWl
Received: by kanga.kvack.org (Postfix)
	id 2960B6B00EF; Tue, 22 Dec 2026 16:49:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26CFA6B05B0; Tue, 22 Dec 2026 16:49:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15D556B05B3; Tue, 22 Dec 2026 16:49:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CFC296B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:49:05 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3CD6F14047F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:49:05 +0000 (UTC)
X-FDA: 85572959850.14.7B50220
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf20.hostedemail.com (Postfix) with ESMTP id 565A91C0017
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:49:03 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WDXOGAWl;
	spf=pass (imf20.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797976143;
	b=o0UdR9MTBP2clWDIcqRzfIcG5SV2c9HdbA2eIGI7D9b2KsRS4K+fYGrSlafBxQddEA3wMN
	s2XxYeWFJt+nx2PLF1qV0pjctMks6xCyVuYti9vWjmlCPgqO7h2nUqTvqZkNEG1IrCEvoz
	UX0AUwRHZO7c2d6xM92uxof3kezVx3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797976143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=90Qagja+/3/4ierTr1Q31oi6OZXjhKAZ+ztgfC5ywns=;
	b=tjSP1UO7gWyK0vnmYdVhO8lya8dXIWQ7ZD7Dxy0qeq0o6KHUbWLo5D860UZstAMmDziJ0x
	yqb6d6ODjdHoE9PKF7Vby+J7ncGaFY4iataSrfxk3vqtLw4Tqrrgd5GyKq47X79zcv1NME
	SJmWApDCBgx+lYLSdiCzY8NCXejL3XE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WDXOGAWl;
	spf=pass (imf20.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so12830025e9.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976142; x=1798580942; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90Qagja+/3/4ierTr1Q31oi6OZXjhKAZ+ztgfC5ywns=;
        b=WDXOGAWlgT2et2T8LhTuxpJxtnLe/RX3o+x3m1CJcOEr2eQl2Z+RPoyGIYisWrbLnt
         NBgla20K134p4jNzJaUqs0IhjLcnatK87yMUUI3bzx19ykLRqm7xQP2SrU50lDcEjp/g
         DUZcYooBlkVRM+Ct9WGN89fsxooWpbU1JH8OW9D/Fb8bKs3vfxDzk9TWsrx7/4+eQjLW
         GN1kvpbRWVwXKMXx3q2hyO0BRo0pi5Q+v8U0lnBxiZHmur9I0uvZSidZ+BefPCcijPY0
         /GbZzmZ2HeJRacdDADyc0NJ59evIAtVM7EozJObB5VUvqw0kJ+f8ropsrbWBQIwBu3ea
         WtWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976142; x=1798580942;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90Qagja+/3/4ierTr1Q31oi6OZXjhKAZ+ztgfC5ywns=;
        b=gQ7lCcxrBatxI8KJS94VyB61qgBHYgBu451RPuKMObUcFivOtuqhVgmfRMHSf4fGCV
         a4H8cxYNSK8dw/H9Rf9PdRPIi52NARDt1Dch34jYEIYZFm88soW7Lnj1HS3vkBhkJhMF
         wzviff5Hn/JhS6iEkgVIZ696SlQ7BufoLP9b9sMANWYvx9oCII5giStRwfssLSTfkcOp
         lWa/AopIYNwFpA5+Cm2z7yV5RBEeww7Wnk5OisXgwy3humIUIZXboaGYnCrETSBb0/fw
         rko4jOj3dQ52w/pYC2w0PeKCMV3+AXhQrrb7WeOgFjwdmOo3EmA6INCYhrK2ApsNSPCU
         r7mQ==
X-Forwarded-Encrypted: i=1; AL+hErFm3YHdlKKpN8r4eQwSOQ6mphb26fP56YglGw0LICGdnxLFsllph2d2O0RI++WPpLkXbONQPLB3tQ==@kvack.org
X-Gm-Message-State: AB4q+uGanFgEGISrelWd6OmaWg11V2jec0Iu/WoR0C+5SnANEDYH1nzt
	LvXM6mMeUxynOchdeWXjcXOvlFvy90W8Esdh6iy4dRT98aevkASGV0G2
X-Gm-Gg: AZFdTZfpX5O3fdK2vM6zX5S9Q1+DI0oB57tk5AvySzVkIdolDIJ1AVO/J5T3F5dT9NY
	fFAnnfhlX7A7JlexUATFFP13NTGaZ0bVqvvgxmsV14xC+2neIVoxBwDs3z7TD/MNNXEVxqdgh0i
	7e4zIQcm8rnSQxefnNy9I+5V5dhwVOSPhcnbUMZ+tBYejBW8rFXoANBljtw75iAJoSjMQsKYfzm
	VtusG4qEbdjUtZ4I9Qft27jRwQkE76LjDrrUgzUD4PdrXOr54yZNAznMEHpJi43OPUofTi09miw
	ve7OZbsJO0vgy5Ckd8V5Xn2JqwjJ0+tGoCYrhXMZsggOwPRIdSx/zvxB27V5gN8do1urAzwQJDN
	LOeAJPyx8Lrq4C3ALLLYdFAsf+PqmgFPuekJMCdVXSHPJmecbiZnzKEL2QYr2yyK/doutepUHHU
	DeohxZc0lzWWNCALkuehhXOdi1cnoW8ALhIT8+EKyfKhWmA6u6Ce5htk/Eiv/+ra5/FiXpf1Hii
	23fevb16kL+tqofLHBkcmAKzf16ccjkAKfaQKhoseBBtRaCoXhno5F4lh4iRAr1dFE4GiYEgBLk
	IQXlAnJVGy0xwfitOZffYnh+hurKFVi3XhR1eZfHGBPLCV2R4xjeqgeTmoE8OTRJ/uNPAsze7C0
	k0jSY
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr62182415e9.11.1797976141697;
        Tue, 22 Dec 2026 13:49:01 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm7065635f8f.15.2026.12.22.13.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:49:01 -0800 (PST)
Date: Tue, 22 Dec 2026 21:48:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Waiman Long <longman@redhat.com>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben
 Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
 John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, linux-btrfs@vger.kernel.org, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
Message-ID: <20261222214859.7d05a476@pumpkin>
In-Reply-To: <20261217170850.3003141-2-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
	<20261217170850.3003141-2-penghuang@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: k8zf54rfdhg9s9scome4uoui8ndkgamf
X-Rspam-User:
X-Rspamd-Queue-Id: 565A91C0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797976143-562858
X-HE-Meta: U2FsdGVkX1+EWwoPJ/4sIacZxyKnKhnwEhGivRfVpGoTVuUEnAAKYJUiTI5LAfh4mQ4BuOckdVQarETyuixsbGoehyADi/QIMajfEgQg8xn3Qzs3eukWLMEA6iFbH4MSpvCsdQFFjescRPYJRa3xVm/GeP3u/FMRfTDo5GUoVnfG7xg3pbfKEMGBTfr8Qn89X+WR3h7hhACQ8ZDgExl+kmACscfM1IBlR+sTvDdS4ayNCg337AcwvNhGq7MAe/f9PrnGGAPCeXHk2FuFXhjFg6SEcyN0bb1cQ4f1quj7M05yII8r1fUm47SK7K5zGYCe1RtTx5kCf+DCCv634CBQU1LsGMi7sOiSU+tibJHfEAOQagVjVCcxRZdIAkfD+i2dgXZ7BCE3QViCgYtAqwdYN1b+0MT3ObXT4qD9Ej8l1LgwqoCmxJ3HCa1rNdFqmRszTUW989r18P4FWvwLOZf59tmz3qJfX+e820hhmi+qNVKX0uwRq0fKu+j68V3ZdHLyr35c63RIlTqJ1oW1cIrBXVf6a+F6gO8ftfZgmx/jY3mcPkbkdADai4c4TOy01F0ybhhjLJuZf63Ty3AtQpMGvxI0VWL72OfQl6RQbGNtIXnBds9hMhldXoYf0YBwnFncgkR94UawQbmygIBrOmza1felvHYdNHuqnjt8F89/BHRx/PKbnxFsMhdz44X5ov1FGugsGei8iDn+wRsity2wT4TRjz4B9kAqcUNnoK6SaL/XKAbUSDaIM5mBj/PGe1gXExATm+nNpQc4IKou+lPGtw6mOnpjcqjTTTrxt2+J02qi7ystR4ZAQBZULKiPlHKrgZdVoz6Qj38Dbe2jglnPh9PySHYOuyGeU3qegn2LC3LHKhnS7nmRnMh628tesA7khufMX5kl5NkhnJd63Iy/QDE29EhgnOcwNwihvgEnhaAAVqNS1Ts/PrG3isCZUuIcotDUY+gWWAdhmEGj1fl
 MWhjP4Fb
 /Ahf+8DrLXsdbKSOR/jKJAyIJpz0TfkhrzKbUcnuI5PcUFWgZR/s6BGwKFXUwHksDFrIZd/sV2qIQghq6mGhjXl2WcHJ2lXeLkgZszz6kd6YMYRunxd/s1TobanT2UUaxOQ+XK5P1U3uQXorrsDUvNNIzf6dxUxRhGDlnjO+Wv+9lJ+tOslDe8auEygFxr6fVs7zBbNjnTZP4kUQ6nX4sG/SaCPxQCmQXoqKTJzgvQgTdgnWlFxSyZ6uX9I743BwV9/WRjV4wU1oPV9DwdTJWLHrYQVOj1n+S3yOhsCupRAsRCZ4cnWzhQuRkjWplp8sdqP9pWBJX74zJIp1AhIYnHhqmDYORSsJE881TiaTw0CiRhoyDVKM0fel3wzY4Ypz0183bwZuZFWMp7bEVd1KeXrl3JowJ4OcF00NJioNGrh96UUTtCvKWxazKUqocmfI1Ut0HmREqZDVyPgSBsCwzCi/hv+xrtFpZOU+Z2Z4WyAr9xXI+t4sm4ewPokNJTSRAsNuckPQpE90pHZ6WN+Av8AUs4NyHOtKUtkVRHBP1KKAXaHOfEKjYP9M2s+gwnSEzDAqZsJS6XaIVor8FD4juzwDqeXT4g8IIdUaSw5hhFGY6VKyEiDOef2IBfhFYj+IWXpPLk4OiJtXCXc4/lPLBf5ckKzm0ez1S28z6wtIfETqAXZLEybYO/gMxIcXDUjADEUJ5XYeJpjULV6ppUskqMYTr2DdeRMzyCNWy4f9D2PwXIXo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 09:08:40 -0800
Peng Huang <penghuang@google.com> wrote:

> An rw_semaphore does not track its readers: sem->owner keeps at most
> the last reader as a hint, because tracking all readers in the lock
> was considered too expensive.  Nothing can find the tasks holding an
> rwsem for read.
> 
> Track the other way round: record up to RWSEM_SCHED_BOOST_SLOTS (4)
> held rwsems per task in a cacheline-aligned struct rwsem_sched_boost
> so later patches can boost preempted holders.

That can't be cache-line aligned - it costs 64k on some systems.
Even on others the u8 length will (effectively) double the size.

I also think it may be valid to release rwsem in a different order
to they are acquired.
(It is certainly done for other kinds of locks.)

David

> 
> Only current writes held[] and nr_held, adding no atomics to the
> fastpath.  Trylocks check the static branch first and skip IRQ or
> irqs_disabled() callers (e.g. BPF helpers that defer unlock to
> irq_work).  A blocking reader takes a slot before queueing, because
> rwsem_mark_wake() grants the lock before the reader runs; an
> interrupted wait drops it under wait_lock.  Slots are cleared before
> sem->count is released, so they never outlive their lock.
> 
> down_read_non_owner() drops its slot immediately.  Add
> rwsem_disown_read() and rwsem_own_read() for callers that hand off a
> held read lock across tasks (wrapping both lockdep and per-task
> tracking).  A v7.4-rc5 audit found one plain rwsem released
> cross-task (btrfs io_uring encoded reads, converted next); all
> *_non_owner() releases already pair with untracked acquisitions.
> 
> Add CONFIG_RWSEM_SCHED_BOOST (default n) and rwsem_sched_boost=.
> 
> Signed-off-by: Peng Huang <penghuang@google.com>
> ---
>  .../admin-guide/kernel-parameters.txt         |   5 +
>  include/linux/rwsem.h                         |  52 ++++
>  include/linux/sched.h                         |  25 ++
>  kernel/Kconfig.locks                          |  15 ++
>  kernel/locking/rwsem.c                        | 232 ++++++++++++++++--
>  5 files changed, 313 insertions(+), 16 deletions(-)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 176648941aec..2c5207dd9c53 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -6778,6 +6778,11 @@ Kernel parameters
>  
>  	rw		[KNL] Mount root device read-write on boot
>  
> +	rwsem_sched_boost=
> +			[KNL] Enable or disable rwsem scheduler priority
> +			boosting when CONFIG_RWSEM_SCHED_BOOST=y.
> +			Defaults to 1 (enabled). Format: <bool>
> +
>  	S		[KNL] Run init in single mode
>  
>  	s390_iommu=	[HW,S390]
> diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
> index 6a1a7bae5f81..4bd533bc74f4 100644
> --- a/include/linux/rwsem.h
> +++ b/include/linux/rwsem.h
> @@ -327,8 +327,60 @@ extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
>  # define down_write_nest_lock(sem, nest_lock)	down_write(sem)
>  # define down_write_nested(sem, subclass)	down_write(sem)
>  # define down_write_killable_nested(sem, subclass)	down_write_killable(sem)
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
> +void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
> +#else
>  # define down_read_non_owner(sem)		down_read(sem)
>  # define up_read_non_owner(sem)			up_read(sem)
>  #endif
> +#endif
> +
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +#include <linux/jump_label.h>
> +
> +DECLARE_STATIC_KEY_TRUE(rwsem_boost_used_key);
> +
> +void rwsem_boost_track_owned(struct rw_semaphore *sem);
> +void rwsem_boost_untrack(struct rw_semaphore *sem);
> +bool rwsem_boost_set(bool enable);
> +#else
> +static inline void rwsem_boost_track_owned(struct rw_semaphore *sem)
> +{
> +}
> +
> +static inline void rwsem_boost_untrack(struct rw_semaphore *sem)
> +{
> +}
> +#endif
> +
> +/**
> + * rwsem_disown_read - Hand off read ownership of @sem to another task
> + * @sem: rw_semaphore currently held for read by current
> + *
> + * Call before queuing asynchronous work whose completion may release
> + * @sem from another task.  Clears lockdep and per-task boost tracking
> + * in the submitting task.
> + */
> +static inline void rwsem_disown_read(struct rw_semaphore *sem)
> +	__no_context_analysis __releases_shared(sem)
> +{
> +	rwsem_boost_untrack(sem);
> +	rwsem_release(&sem->dep_map, _THIS_IP_);
> +}
> +
> +/**
> + * rwsem_own_read - Claim read ownership of a disowned @sem
> + * @sem: rw_semaphore previously disowned with rwsem_disown_read()
> + *
> + * Call at the start of the task context that will release @sem, or on
> + * synchronous submission failure to reclaim ownership in the caller.
> + */
> +static inline void rwsem_own_read(struct rw_semaphore *sem)
> +	__no_context_analysis __acquires_shared(sem)
> +{
> +	rwsem_acquire_read(&sem->dep_map, 0, 1, _THIS_IP_);
> +	rwsem_boost_track_owned(sem);
> +}
>  
>  #endif /* _LINUX_RWSEM_H */
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 7cd8df8f463c..5e48ff58e7d0 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -78,6 +78,7 @@ struct rcu_node;
>  struct reclaim_state;
>  struct root_domain;
>  struct rq;
> +struct rw_semaphore;
>  struct sched_attr;
>  struct sched_dl_entity;
>  struct seq_file;
> @@ -833,6 +834,26 @@ struct task_ipi_mask {
>  struct task_ipi_mask { };
>  #endif
>  
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +#define RWSEM_SCHED_BOOST_SLOTS		4
> +
> +/**
> + * struct rwsem_sched_boost - per-task rw_semaphore boost state
> + * @nr_held:	number of non-NULL entries in @held
> + * @held:	rw_semaphores held, one slot per tracked acquisition
> + *
> + * Only the task itself writes @nr_held and @held, so the lock
> + * fastpaths need no atomics.  A slot is filled before the rwsem can
> + * be granted (a blocking reader fills it before it queues) and cleared
> + * before the rwsem is released or the wait is abandoned, so a
> + * non-NULL slot always names an rwsem the task holds or waits for.
> + */
> +struct rwsem_sched_boost {
> +	u8				nr_held;
> +	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
> +} ____cacheline_aligned;
> +#endif
> +
>  struct task_struct {
>  #ifdef CONFIG_THREAD_INFO_IN_TASK
>  	/*
> @@ -927,6 +948,10 @@ struct task_struct {
>  	struct uclamp_se		uclamp[UCLAMP_CNT];
>  #endif
>  
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +	struct rwsem_sched_boost	rwsem_boost;
> +#endif
> +
>  	struct sched_statistics         stats;
>  
>  #ifdef CONFIG_PREEMPT_NOTIFIERS
> diff --git a/kernel/Kconfig.locks b/kernel/Kconfig.locks
> index 1c6423aafcd4..43202190dd97 100644
> --- a/kernel/Kconfig.locks
> +++ b/kernel/Kconfig.locks
> @@ -279,3 +279,18 @@ config ARCH_HAS_MMIOWB
>  config MMIOWB
>  	def_bool y if ARCH_HAS_MMIOWB
>  	depends on SMP
> +
> +config RWSEM_SCHED_BOOST
> +	bool "Scheduler priority boost for contended rw_semaphores"
> +	depends on !PREEMPT_RT
> +	help
> +	  Track held rw_semaphores per task and temporarily raise the load
> +	  weight of fair holders that block higher-priority waiters, to
> +	  mitigate reader and writer priority inversion.
> +
> +	  Every rwsem lock and unlock records or clears a per-task slot
> +	  (no atomic operations), and task_struct grows by one cache line
> +	  (64 bytes on x86_64/arm64).  Boot with rwsem_sched_boost=0 to
> +	  turn the tracking off.
> +
> +	  If unsure, say N.
> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index b9c180ac1eee..dbad91bb6f47 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c
> @@ -28,8 +28,184 @@
>  #include <linux/rwsem.h>
>  #include <linux/atomic.h>
>  #include <linux/hung_task.h>
> +#include <linux/jump_label.h>
> +#include <linux/mutex.h>
>  #include <trace/events/lock.h>
>  
> +#ifdef CONFIG_RWSEM_SCHED_BOOST
> +static DEFINE_STATIC_KEY_TRUE(rwsem_boost_key);
> +/*
> + * Sticky key: stays disabled if booted with rwsem_sched_boost=0 until
> + * rwsem_boost_set(true) enables it, so unlock and scheduler fastpaths
> + * avoid loading task_struct.rwsem_boost when disabled at boot, while a
> + * runtime rwsem_boost_set(false) still drains existing slots.
> + */
> +DEFINE_STATIC_KEY_TRUE(rwsem_boost_used_key);
> +static DEFINE_MUTEX(rwsem_boost_lock);
> +
> +static bool __rwsem_boost_set(bool enable)
> +{
> +	bool was_enabled = static_key_enabled(&rwsem_boost_key);
> +
> +	if (enable) {
> +		static_branch_enable(&rwsem_boost_used_key);
> +		static_branch_enable(&rwsem_boost_key);
> +	} else {
> +		static_branch_disable(&rwsem_boost_key);
> +	}
> +	return was_enabled;
> +}
> +
> +/**
> + * rwsem_boost_set - Enable or disable rwsem holder boosting
> + * @enable: track held rwsems and publish waiter priorities if true
> + *
> + * Sleepable context only; serialized internally.
> + *
> + * Return: the previous state.
> + */
> +bool rwsem_boost_set(bool enable)
> +{
> +	guard(mutex)(&rwsem_boost_lock);
> +	return __rwsem_boost_set(enable);
> +}
> +
> +static int __init rwsem_boost_cmdline(char *str)
> +{
> +	bool enable;
> +
> +	if (kstrtobool(str, &enable) != 0)
> +		return 0;
> +	__rwsem_boost_set(enable);
> +	if (!enable && current->rwsem_boost.nr_held == 0)
> +		static_branch_disable(&rwsem_boost_used_key);
> +	return 1;
> +}
> +__setup("rwsem_sched_boost=", rwsem_boost_cmdline);
> +
> +static inline void __rwsem_boost_track(struct rw_semaphore *sem)
> +{
> +	struct rwsem_sched_boost *b = &current->rwsem_boost;
> +	int i;
> +
> +	/* rwsems do not recurse; a recursive trylock takes a slot. */
> +	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
> +		if (!b->held[i]) {
> +			WRITE_ONCE(b->held[i], sem);
> +			WRITE_ONCE(b->nr_held, b->nr_held + 1);
> +			return;
> +		}
> +	}
> +}
> +
> +/*
> + * Record @sem in a free held[] slot so the scheduler can find the
> + * holders of a contended rwsem.  Blocking acquisitions call this
> + * directly: might_sleep() guarantees task context.
> + */
> +static inline void rwsem_boost_track(struct rw_semaphore *sem)
> +{
> +	if (!static_branch_likely(&rwsem_boost_key))
> +		return;
> +	__rwsem_boost_track(sem);
> +}
> +
> +/*
> + * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
> + * helpers that defer the unlock to irq_work and release the lock
> + * with up_read_non_owner().  Leave those untracked.  Check the static
> + * branch first so rwsem_sched_boost=0 avoids reading IRQ flags.
> + */
> +static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
> +{
> +	if (!static_branch_likely(&rwsem_boost_key))
> +		return;
> +	if (unlikely(!in_task()))
> +		return;
> +	if (unlikely(irqs_disabled()))
> +		return;
> +	__rwsem_boost_track(sem);
> +}
> +
> +/*
> + * Clear @sem from held[] before sem->count is released, so that once
> + * another task can acquire or free @sem, scheduler inspection no
> + * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
> + * irqs_disabled() so no slot outlives its lock; an acquire that was
> + * not tracked can only end tracking early (losing boost).
> + *
> + * Return true if a tracked slot was cleared.
> + */
> +static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
> +{
> +	struct rwsem_sched_boost *b;
> +	u8 nr;
> +	int i;
> +
> +	if (!static_branch_likely(&rwsem_boost_used_key))
> +		return false;
> +
> +	b = &current->rwsem_boost;
> +	nr = b->nr_held;
> +	if (nr == 0)
> +		return false;
> +	/* IRQ/softirq unlocks pair with untracked trylocks. */
> +	if (unlikely(!in_task()))
> +		return false;
> +
> +	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
> +		if (b->held[i] == sem) {
> +			WRITE_ONCE(b->held[i], NULL);
> +			WRITE_ONCE(b->nr_held, nr - 1);
> +			return true;
> +		}
> +	}
> +	return false;
> +}
> +
> +/**
> + * rwsem_boost_track_owned - Track an already-held @sem in current
> + * @sem: rwsem whose ownership current is claiming
> + *
> + * Internal helper for rwsem_own_read().  Task context only.
> + */
> +void rwsem_boost_track_owned(struct rw_semaphore *sem)
> +{
> +	preempt_disable();
> +	rwsem_boost_track(sem);
> +	preempt_enable();
> +}
> +EXPORT_SYMBOL_GPL(rwsem_boost_track_owned);
> +
> +/**
> + * rwsem_boost_untrack - Stop tracking @sem as held by current
> + * @sem: rwsem that current holds
> + *
> + * Internal helper for rwsem_disown_read() and down_read_non_owner().
> + * Task context only.
> + */
> +void rwsem_boost_untrack(struct rw_semaphore *sem)
> +{
> +	preempt_disable();
> +	__rwsem_boost_untrack(sem);
> +	preempt_enable();
> +}
> +EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
> +#else
> +static inline void rwsem_boost_track(struct rw_semaphore *sem)
> +{
> +}
> +
> +static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
> +{
> +}
> +
> +static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
> +{
> +	return false;
> +}
> +#endif
> +
>  #ifndef CONFIG_PREEMPT_RT
>  #include "lock_events.h"
>  
> @@ -255,6 +431,7 @@ static inline bool rwsem_read_trylock(struct rw_semaphore *sem, long *cntp)
>  
>  	if (!(*cntp & RWSEM_READ_FAILED_MASK)) {
>  		rwsem_set_reader_owned(sem);
> +		rwsem_boost_track(sem);
>  		return true;
>  	}
>  
> @@ -1021,6 +1198,12 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
>  	struct rwsem_waiter waiter, *first;
>  	DEFINE_WAKE_Q(wake_q);
>  
> +	/*
> +	 * Track @sem before queueing, as rwsem_mark_wake() grants the
> +	 * lock to queued readers before they run; out_nolock untracks.
> +	 */
> +	rwsem_boost_track(sem);
> +
>  	/*
>  	 * To prevent a constant stream of readers from starving a sleeping
>  	 * writer, don't attempt optimistic lock stealing if the lock is
> @@ -1125,6 +1308,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
>  	return sem;
>  
>  out_nolock:
> +	/* Under wait_lock: drop the slot before @sem may be freed. */
> +	__rwsem_boost_untrack(sem);
>  	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
>  	__set_current_state(TASK_RUNNING);
>  	lockevent_inc(rwsem_rlock_fail);
> @@ -1327,6 +1512,7 @@ static inline int __down_read_trylock(struct rw_semaphore *sem)
>  		if (atomic_long_try_cmpxchg_acquire(&sem->count, &tmp,
>  						    tmp + RWSEM_READER_BIAS)) {
>  			rwsem_set_reader_owned(sem);
> +			rwsem_boost_track_trylock(sem);
>  			ret = 1;
>  			break;
>  		}
> @@ -1344,9 +1530,14 @@ static __always_inline int __down_write_common(struct rw_semaphore *sem, int sta
>  
>  	preempt_disable();
>  	if (unlikely(!rwsem_write_trylock(sem))) {
> -		if (IS_ERR(rwsem_down_write_slowpath(sem, state)))
> +		sem = rwsem_down_write_slowpath(sem, state);
> +		if (IS_ERR(sem)) {
>  			ret = -EINTR;
> +			goto out;
> +		}
>  	}
> +	rwsem_boost_track(sem);
> +out:
>  	preempt_enable();
>  	return ret;
>  }
> @@ -1368,6 +1559,8 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
>  	preempt_disable();
>  	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
>  	ret = rwsem_write_trylock(sem);
> +	if (ret == 1)
> +		rwsem_boost_track_trylock(sem);
>  	preempt_enable();
>  
>  	return ret;
> @@ -1384,6 +1577,7 @@ static inline void __up_read(struct rw_semaphore *sem)
>  	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
>  
>  	preempt_disable();
> +	__rwsem_boost_untrack(sem);
>  	rwsem_clear_reader_owned(sem);
>  	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
>  	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
> @@ -1413,6 +1607,7 @@ static inline void __up_write(struct rw_semaphore *sem)
>  			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
>  
>  	preempt_disable();
> +	__rwsem_boost_untrack(sem);
>  	rwsem_clear_owner(sem);
>  	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
>  	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
> @@ -1735,21 +1930,6 @@ void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
>  }
>  EXPORT_SYMBOL(_down_write_nest_lock);
>  
> -void down_read_non_owner(struct rw_semaphore *sem)
> -	__no_context_analysis
> -{
> -	might_sleep();
> -	__down_read(sem);
> -	/*
> -	 * The owner value for a reader-owned lock is mostly for debugging
> -	 * purpose only and is not critical to the correct functioning of
> -	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
> -	 * context here.
> -	 */
> -	__rwsem_set_reader_owned(sem, NULL);
> -}
> -EXPORT_SYMBOL(down_read_non_owner);
> -
>  void down_write_nested(struct rw_semaphore *sem, int subclass)
>  	__no_context_analysis
>  {
> @@ -1775,6 +1955,26 @@ int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
>  }
>  EXPORT_SYMBOL(down_write_killable_nested);
>  
> +#endif
> +
> +#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_RWSEM_SCHED_BOOST)
> +void down_read_non_owner(struct rw_semaphore *sem)
> +	__no_context_analysis
> +{
> +	might_sleep();
> +	__down_read(sem);
> +	/* Another context releases it: leave no slot behind. */
> +	rwsem_boost_untrack(sem);
> +	/*
> +	 * The owner value for a reader-owned lock is mostly for debugging
> +	 * purpose only and is not critical to the correct functioning of
> +	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
> +	 * context here.
> +	 */
> +	__rwsem_set_reader_owned(sem, NULL);
> +}
> +EXPORT_SYMBOL(down_read_non_owner);
> +
>  void up_read_non_owner(struct rw_semaphore *sem)
>  	__no_context_analysis
>  {


