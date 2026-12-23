Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C254606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 19:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PhXfQJ+T
Received: by kanga.kvack.org (Postfix)
	id 0EBB96B05B0; Wed, 23 Dec 2026 14:14:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C39F6B05B2; Wed, 23 Dec 2026 14:14:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECD586B05B3; Wed, 23 Dec 2026 14:14:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C0D2A6B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:14:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 21885C08E5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:08 +0000 (UTC)
X-FDA: 85576198176.10.76ADDD4
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6AF51C0007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PhXfQJ+T;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3fB0sawkKCMc2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3fB0sawkKCMc2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798053246;
	b=gTILgC9lIQ50/oFXUK0C0WzgpVtR2ntDAf12yRSeDfMcddILqW2k+f3oiVNk3zPHPx0WYi
	eNDJbUQ7ZC3TirWGXoeNxkQ3ZSdSHKLZG1uJ8xDMZMTB/OC/v0PrquUEIrAZE9rGInUbLJ
	VDHfUGU8TQLYryz/gb9bM/qSWWIRLs4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798053246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
	b=0L9UON8Ys8IYpFXunMOOjdIeORHuC8QPMz8Bji2eAy65pFYZxac3yKRECLqivZsHUsoVt/
	K+uHUTLoxgVKigPn5/0/Kmfdu+9CY939rJuylnd8WI206b9N/iLleg+DXccoJYTPxyFy2f
	CMCGwoafUHEdL0oUTTJsMmAoL6qP9tQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PhXfQJ+T;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3fB0sawkKCMc2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3fB0sawkKCMc2r0tu7n0tt11tyr.p1zyv07A-zzx8npx.14t@flex--penghuang.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so3471922eec.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053245; x=1798658045; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=PhXfQJ+T+Uqx3uNQM6Usk2xrymhD0j72xlAtHFZzmDaWs+vWDF1pc7VsNopMNHDIuk
         JwMX7RO7f62Rn9vXVNT7/q8WbiNlYSU6wcgV2n/3fHB3xNa+HeZTUqeD+x7d45yu6IjF
         +kewqmIO3DaGDfrVmDTWPU1WXBjhzq5YjLZrgeYFjDkgWyj5My28SK83QoS2lqxhle5R
         A2kfpbWlV3y7rbRypBjp6QMFYEa4yTD1zMnXu5TjDMTVX27NxZtBu6hbKFWtmavYyeUx
         /u5Y1w1fLrkNvuFg1wsJod1kX8BdVGyF+WtrDv8E4yt6X1f/iT1lLH3tpLvyRXkw8p4O
         ld/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053245; x=1798658045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=C/pIOrJxm9L7hxjXexG8r7j1OU0X+d7qtWkix6jtHGeH+eQfyJzW50gJApTt/y+PY1
         5qu4PgEOVvTIj4lZjpzWH83JOx+shfzfj4nM+yTWWSeThMRl6x1IyC3E6DLoC9sQeGs1
         BWv5Y9HYqQCFHYJV6heq7FY9yyxDpVutYeYqcbdL4Q5C1msF7RefjKAvRCsWzodBbgop
         tEps5k1fh6gJYtYdMOea0S55c00TQh8fVAbs4ddxsesyyMxiUieCinZwKnv3nn17/uIC
         7gdOxrWsTy/V/cVZG1Q6ljrO+Gp/ctd6vV2sRoILYd0le3ebpBf63YC897P2wdSeKrFJ
         Ktgg==
X-Forwarded-Encrypted: i=1; AL+hErFK62AHVsiA3T/bFk1e5ajyStCCxi0OkpTcVXlzCfLwdoyBkps+RBdJkcrVBi7WshudkqBET/PbHg==@kvack.org
X-Gm-Message-State: AB4q+uEdOxStD6fWAXnuRXQyeevHwXIg/CoBFq5ah889XI4HInFa8sY+
	xc1rh3Wte17ojDvvd8akUWa3AmWKICH7sb1aciK5nMB8Qy9PDaVzRKLBbYEpgdbzR8QBU7uutu5
	WohYsiSf3NnJKJUDEuw==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2211:10b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38b27915680mr5746441eec.23.1798053244745;
 Wed, 23 Dec 2026 11:14:04 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:04 -0800
In-Reply-To: <ayi7wEk7gUHQGZx7@infradead.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <ayi7wEk7gUHQGZx7@infradead.org>
Message-ID: <20261223191404.518457-2-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6AF51C0007
X-Stat-Signature: tmib3ygayj3g546uqpa6fg5s9h9bfxog
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798053246-605182
X-HE-Meta: U2FsdGVkX1+NSIvAcNcs1Q9xMtd5aytmKQlWUbGUkr54Y4d2rvTzWh3LZZ/oro2YtfVhHU1CsHYS7ZBT+/NaX5I7yAqtQfRwgbQbr4vaFjFRzxKtfiokdtGw3uuTh+PuWDV54SSNCEJEBWB2Wfq2SIJa88Z1LH+yjPR2ldtV25wqHqn4dpCt+/FxhAyY8TgxolxuvmF15m0ztgZBHsgR2ksUnAz1jRnP5pgen/c0Y14yd7a58tbIkgoX95S6nuMdvgnPVCSFgBip8F2fP2/ADYlrcLNzdkqqsC5jDTdB0aFsyuV12yalt/4EgGA6EDcvoEZazGmAfarsjE8CdMc3dC21unvHlfnfEJjBhxZ4LPsrQlPnTn0HklBKNqOztc8vZ+Ykh9ANDpIM0YvgjhIKu1nH3+QHgRHx1DcHUrFIM13LM1ZXw/Fk5hyOic38Z3VRHHwONUqFnWbP3kFy4aWhO0SfiMBCMbazQTW7ME88K2Ey+5W7GRic4NE9lZgdLUkd+2F/7kziWViPvX/zzVqduSnVo0pBEp8YM0fxytWcQI3S+ZowasS/RsMz1PsvF923dfzcOPM86QPA88+g5Tw4PB0vUoI7FtlvW2FoZrjvMF46OlzYzYCm24jP9ZQkU0p15w1GUESKKD9a1nvj7zcnw39NA5N2AgZBJgBVVsagMaQi5EcUVSY8OZ29p82Ia6WcsutKRS+R7JKp2kBYhTWPbo62g8bTUtZeOF8MM41jgFdvDZPegv1X2NEayy7Cp3Wz1OZ5aXp5n3/aKeN4jo8jnLsehBa6fJbhNC76dIiBz59gPhCmU0pLXqM5ifKkWYXtLA7zlrga9nolSkzHJt/Wz3cA4sbsNtTvhSTOyAv40UarrfYM4uZ661xcp59FdLRl2bGpTVTMhCH/bSNlxudZvNl9o539NaOQqP9ea2+LkIdKVbEhSSjyqLizxBVWvG1qkv7oqwQhX89o29zs7+Y
 px7TM6iy
 lIQWRDP2+vHu3LTCLgzaPO9vD/46AG0wEYq3KbNn21GIABfcMT9MJlhsd+OuVLAnmGjBDUNKA7Enl5sBjz7ykoNZDQ2zEJaeMqajGslruQaoVQ13foQCLcd0/32OTGVsq7JwlGJHXreb3FQKvjPxavdat7Mx7rWEqyWEMnQOGehm2kUJj6tEGsdvZ2UfRO7R/WhsBNLIEhEUNckOnvsqE1UYRrYnHsyenYgOVqC4fGVikMfc3Ia4YE1EPAiwI6L6DNa9sLYdoMHfi35VZMSRjXETw43HrbOGTOXcfbEvXGSMw3FLQDnIdsjpgkkYCgRODzPmhlhkMp21HV/HbgMEurCJJwc1eBCR38fwRXHwXJg0RhIzgDfeYwnxf+8J2jR9Lw3+7wRbmvdca0V7KJxtHk5DvQtIRY8Kk3YQ7H7ocLjt1633cZugiDgOFmGfgZqFqPIbZlWvdviqfow5OQb1wV2GqW9bVbhOrQ9RuocIobaskko9pVFAZ7zmPiDNytAKlUCWXrICpAgdKsnXPKoqaIMIsGWj3vMuTVedLRRC/e+W8Agy93F5Fwl3s82QJqQ/p9lOUsYpcHOYw+XFM7rTpF6uTuRUFaV88UfUOQl2FpDpVXYfUnEYb+Ksq6UAT/7TJ6twFScWRbGiCHO8s3zfhwrg3kwB86nw4eaiehl5RBnCVhDzfGsGJnakzPDDApg86yRixQbbs1aDX4FJXq5R7z0uiMLmbOY7vF4J03J9o+S/XGaOSWV36zVHTzcP2VczFTrRlXtPrtEavhE3qD084Atmp4ivvYvMDWc3mGwIAEvfMg8sUBAsOP8Da3bra7pstxrtaGRs+5pehdZ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 09:40:16PM -0800, Christoph Hellwig wrote:
> The disown/own API looks good, but it probably should be split into
> a separate prep patch, with conversions to it right after.
>
> And from grepping for rwsem_acquire_read there seems to be a few
> other candidates.

Hi Christoph,

Sounds good, I'll split rwsem_disown_read()/rwsem_own_read() into a
standalone prep patch with the conversions right after it in v4.

I checked the other rwsem_acquire_read() and rwsem_release() callers in
the tree: the rwsem_acquire_read() sites are all on synthetic lockdep
maps or non-rw_semaphore locks (blk-core, tty_ldsem, jbd2, kernfs,
ocfs2, percpu-rwsem, zsmalloc), while rwsem_release() turns up one more
real rw_semaphore user in kernel/bpf/mmap_unlock_work.h (which defers
mmap_read_unlock_non_owner() to irq_work). Converting that one to
rwsem_disown_read() as well will also let me drop the irqs_disabled()
check on the trylock path.

Thanks,
Peng

