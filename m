Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E48E5606A339
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8Y/mEo3
Received: by kanga.kvack.org (Postfix)
	id D463D6B05B7; Fri, 18 Dec 2026 12:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCF8A6B05BA; Fri, 18 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B95BB6B05BC; Fri, 18 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8586C6B05B7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:09:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 08F35A80B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:06 +0000 (UTC)
X-FDA: 85557739092.21.AA06C65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4C5EF160013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:04 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="n8Y/mEo3";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797613744;
	b=336pZHfbDdqU2XCwfCOdUFTl/UOtXfXiUIPaFPrehP19yNAtv230u65gEhuPe+Ygn+Aedk
	uPVgFoTXtCccYa9WOt/fjiNLOhQ2gupzebjKKX5soSAUg8k4RO8nM4ZhlEat9qVgvP6hw1
	Yv6T0yxOQWcQBeHxFzsQjlZrqQ48zKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797613744;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HphBvd8j7v/3l8w4ThIxcsC5MGi3ve9iWgX8ch0TYR4=;
	b=Av+szCcuEhp+bBzE2zEGc2Hl+BpFNnYDhpUkEqouzt0a29rvQy0OB8Ey86hDYkL5MlPjOj
	IQHaWf8IXhUx0gENEi6WPVygxRd0RZlR/+hqhavRPPBYmPS4dsMQFtic3XntCF0Z4OUIAW
	/lYxleLI52is7xxbW/pymh792kjcfW0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="n8Y/mEo3";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 378294446B;
	Fri, 18 Dec 2026 17:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC481F000DB;
	Fri, 18 Dec 2026 17:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613743;
	bh=HphBvd8j7v/3l8w4ThIxcsC5MGi3ve9iWgX8ch0TYR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8Y/mEo3kvSI99So7VG5Kb+yTjts1AGQpa5BLN4I1ih6QK1Bq/u1C9qkzdMuJWna3
	 SJubhRno6c4CHtvPqMlAOpHQ54ij/U1XEcchDLcVu4BJP1CecvpHD96FNjSrnYok9u
	 NMA82o7UjJDCYI05GWqwvoh+OIiI/21p+BOm5VTvHdwPEB0OSvxA8HdWQGoagQfRMK
	 dw2FYzE+G6VbUpPyMHZErkj1uivSrxaiHkgiFRzPgl/1dBRMwuUaBb5tH2WXGqznNX
	 g0MdYjW9DsNS3Gs479ZG8sK9WWf74KxG3LHkAArrmzx4JQopmyuAGb8EHY7JykM4Wr
	 uv0Vp5KFKLu0A==
Message-ID: <sashiko-outbox-278265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Clark
 Williams" <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, dsterba@suse.cz, linux-kernel@vger.kernel.org
In-Reply-To: <20261217170850.3003141-2-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:09:01 +0000
X-Stat-Signature: jcejkcqbz4neemcs45bgsk1x6bs4mqsw
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4C5EF160013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797613744-18932
X-HE-Meta: U2FsdGVkX1+TQL8MZ9So4LxT0P9sQKJ5TgY8FLz62LkI6uMnVR1mSBStsdOuKByaRJldYtzY32l3CYvMsZscKehGW3UbaT9O8IkHZ7xLZ22x0S07osFiZCP3SrT8zio6a5+UHonQP6a9KRspAdV+QT91QBJbYXMOUTnULhlA1Va/Imin0njLK0wPZyydMPoaRsv7k/H0Chw1wz1XSTpann0JdgdUyFkEc5EsNTB6MgZ+vUVlWZUfDkqqevV3hisYNI2yLHXfoQ/StZ/DUrTc3hDJsH3Y0/324gdM3ZxCLBZtfmsgxewT4m9f+jTMrGgAi/BkVPitKlSnWVweRc4TfNY4OYFDFBE83xRZows1tNtY1krg7v8jDewXEyYw16iE5LTlMk/AEJDoEVszGwDr85Vkr4vIwCeQ+C99m5dsGxUW5XKM1IjlFV2CBU61urjLuGV5LYU1jcCvn+FDAyWR/jUppBeT1A1VeFjKHX7HyKlfWJ5NcdehKaNhcC/Dnx1UiRtCZBruIRFKfFZXYnG6MMpN4NkO/tHsJR9dWKPkxuIbKhcYhk653+sGZy3P1UtDTl6406XYd26jmmLmG8F26ZlsCsUxOWh0LidSk8CDXJRoGf71jDxqDSdYFqBrhzCrFK9mIjsO8P68vjcxjLwtyN9NOqbKHFcvT87jO7/PsGRYzHldzbk5nXYiCYwYpi49nVCmGC1kiCBhmQY8Z/IwECUkhMSK4sn/r2fWtCexBNPxpVe9cDaZLuJ3zsIAgX+AT69sTsmaR03jHu7syHU2mKfvMg/uuWse4E9Yd9moMrTYekTn6z3i8UVUOi7+vaTzKGrgAJqUTjh+/xTSBtq0Uo7DaJ53ahIVhYn9Rj6xLch9/ztnWcZgVQTWHTKrnIoAl0NCBSgAjibMt8W2h4DSMLf4q/qwe23AJZZ8/nk0cNULrdNj4IVDrsD86v9wrfAtXzXb+Rqfk70ItHi6lbG
 sYRmcJcd
 2Uvc9ayBMUieBEa38bROO71rYjpTDvaRduHP9ZC7LwMABNUq3XfDpDPXPJfZMNTphvHXWt1UpSfgwApWesIvuJsftVh8tvNQbjVdocn3ynL8pKmQKw1mu4YW0QyiLkSiYbPwqo7M1BvmPgSPKQFdZqZYXwC01s+oWj2xw7NdlKKc3yHp2hDgm+o92GUcLvG9MVTrfSUnwd7QknSPYKY4B3HAtyGEBcWs9tRuLejS6NT53SNm3LkWy4kh4McDkuya/LU7/t8gn5xjxU6OeiIPqYqyKMIljMaOJSYUThP5Wrsp6YZ+JtJKZrfcgiiWKbXhYnLmT27mpGHVv4rejGi0EQz4kJAIW4SlMAeCXGSbCl15LmFTaBcH+IHeXKU5jXB0i+isJIeIYijOYG0Han60SbkyqukXxTPB1dyVNHHvA9BpIRrk5xsX/HbO2kK4f9i7h6jtIgBSsf8OSN9skx8+g2BEf++AccmtJ9H6eUExtxw5HKxx0IYCZiI+1VuMLWdkLlKI7FbnJgTmtLnMTKss04tphwERc8Q97ozIJSpdNtgUFkGHdBKAvMCu6e7l1xxt0DfyrUIbO3fWZ30vzCGPKfj90M0DPMdmEKrvYXJsGFaiTS3BmB8Qqz08//RzIu83sPzsLxpR3Gt/IOpcvV9i7FsWfTV8xsPdDXTHCstrz1nl4a5yNugT2iXiN4DuR1AwEoTPIe/aJ/kYbbOmGfDcaX5c3W0YUG1vmrE3+mmqEzYkX3BqguEWSdOTvgVySJAEhWjQI577WL6/7Lxig0JoQfS0phA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] locking/rwsem: irqs_disabled() overhead in
  rwsem_boost_track_trylock()
- [Low] locking/rwsem: rwsem_disown_read()/rwsem_own_read() omit
  sem->owner update
--

commit 81b1e9cca1dc7517d4819119976f6f85dbc46dfb
Author: Peng Huang <penghuang@google.com>

locking/rwsem: Track held rwsems per task

This commit adds per-task tracking of up to four held rw_semaphores in
struct task_struct under CONFIG_RWSEM_SCHED_BOOST, along with
rwsem_disown_read() and rwsem_own_read() helpers for cross-task read
ownership handoff.

> diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
> index 6a1a7bae5f811..4bd533bc74f43 100644
> --- a/include/linux/rwsem.h
> +++ b/include/linux/rwsem.h
> @@ -327,8 +327,60 @@ extern void up_read_non_owner(struct rw_semaphore *s=
em) __releases_shared(sem);

[ ... ]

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

[Severity: Low]
Should rwsem_disown_read() and rwsem_own_read() also update sem->owner?

Under CONFIG_DEBUG_RWSEMS or CONFIG_DETECT_HUNG_TASK_BLOCKER,
rwsem_clear_reader_owned() only clears sem->owner when it matches current,
and down_read_non_owner() explicitly clears it via
__rwsem_set_reader_owned(sem, NULL).

When task A calls rwsem_disown_read() and task B calls rwsem_own_read()
and up_read(), sem->owner stays set to task A while the work is in flight
and remains stale after task B unlocks if another reader still holds sem.

If a writer hangs on sem under CONFIG_DETECT_HUNG_TASK_BLOCKER,
debug_show_blocker() then blames task A instead of task B.  Clearing
current from sem->owner in rwsem_disown_read() and setting it in
rwsem_own_read() would keep owner tracking consistent.

[ ... ]

> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index b9c180ac1eee7..dbad91bb6f477 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c
> @@ -28,8 +28,184 @@

[ ... ]

> +/*
> + * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
> + * helpers that defer the unlock to irq_work and release the lock
> + * with up_read_non_owner().  Leave those untracked.  Check the static
> + * branch first so rwsem_sched_boost=3D0 avoids reading IRQ flags.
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

[Severity: Medium]
Can the irqs_disabled() check be avoided on the rwsem trylock fastpath?

With CONFIG_RWSEM_SCHED_BOOST=3Dy and the default rwsem_sched_boost=3D1, ev=
ery
successful task-context down_read_trylock() and down_write_trylock() runs
irqs_disabled(), including hot callers like get_mmap_lock_carefully() on
page faults.

On x86_64, irqs_disabled() emits a pushf; pop sequence with a compiler
memory clobber (or an indirect paravirt call under CONFIG_PARAVIRT_XXL).

bpf_mmap_unlock_mm() in kernel/bpf/mmap_unlock_work.h already calls
rwsem_release() before queuing irq_work for mmap_read_unlock_non_owner().
Converting it to rwsem_disown_read() (or adding a non-owner trylock
helper) would avoid checking irqs_disabled() on every normal trylock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170850.3003=
141-1-penghuang@google.com?part=3D1

