Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A31F2606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3tKzzQe
Received: by kanga.kvack.org (Postfix)
	id 653B56B062E; Tue,  1 Dec 2026 15:43:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 604A26B0685; Tue,  1 Dec 2026 15:43:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 542016B0686; Tue,  1 Dec 2026 15:43:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E091F6B062E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:43:19 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 70F6A121089
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:43:19 +0000 (UTC)
X-FDA: 85496589318.01.3EBA4AD
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8964F160012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=e3tKzzQe;
	spf=pass (imf08.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796157797;
	b=paG0n1FoyroDOzGNBb9juQZOzlIVU+pqbPxPZ8145fK6s3jn+3BCNUzEfLOXgG5S3YOHsm
	EcucKirnH6sSunohW5Mb3/1Ugud1mgvGBVjLm15keCRpXo0uaR/VAHeHr2R/6UNtHQNvBR
	tBVEVeWTzYgrTG/SgPRcOFqtWhGVDTM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
	b=Ze/syLcvHdobIq0/Aw/0UP0Ms+iZNf9+m7N1AByenO4dzNnsvjqtifGxg1q8sy94UeS93C
	bO7+k1x+twTI9O4L6IdgbP0W8gHLe7oHRpoYvZ9rR9/YRYisGeWRmaXCy/M/TG4/kmnNJ4
	Fwsv8tKMXT9FMPdqpljcdhUwUKlykeA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=e3tKzzQe;
	spf=pass (imf08.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so11496505e9.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 12:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157796; x=1796762596; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
        b=e3tKzzQerJx0SusrdSxEHwwKYJvx0f0hja9ggL7U4thPhZPgnfXzT2m2oAQfnDgT1b
         E+3vmABzav5FCsKrbI72i9GVMKZ/m3YWwwogZC8jy55vzGcLgqxIjJC1wYkplfw08ZdA
         2SizGYLKNipSjfpt/9WGYLqIDoOuEe/sXqwjMzrOfF5Z0pf3DhXtCutr4YLO4DkkGrrW
         YtBqSikEbUeKCG8l8M7DtA9NcARNKI6pPl76PhWKEz1RnDIGGbqZ5pPvhl6itsLg9nIX
         4Rxv/3DFXKicaX0oOO+vd479fNe4Q1h1tJtkdis/MIG4ps4zz+4JSg6M7bawKBsU9Uv6
         +zdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157796; x=1796762596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XY5Uv5HXXkIq50BhOeg2vevdufEVFbIBTiVc+r6FlI=;
        b=SzUw014BXMWX/CHDyCShHG7C3JskIVuvoy8luqF+OPO90PNtQu0OTIzyP9ltLl/J6n
         gS2eozY2R77JkUMr1nT5Us+zF7rrxVNxthIEjqaCXYobgxJWurjWOuJdWZBMjoBqNvcN
         9Khs1cT7mAqWWAptFf5w/xmIVOld2J2UEshgirohVm2HWd3viNlie0iSGNtoOQDeKsG1
         FhRuh5h4SSY+bP/+uTOZ2Kyt+RZDKSFeTc0oGSKwzC9grRYtf+YIpp7ShX/ma6EqOilr
         0q1IZ8DLFSXpCP5kOi0Ua8JkGL87p6ns6IbnCOvyjvctZ4YtG7g7FtS3dYWe4csfeWn+
         SZrA==
X-Forwarded-Encrypted: i=1; AL+hErFonWOr/O6GttLOGt6Nlx833TP+atLcy6PNpOs0Bh9F2huT+y4u1EYkHRNytmNz2aBE35HjEJVQ3w==@kvack.org
X-Gm-Message-State: APuU4Z8xM19wdch2iGarwbhyHyj5lMjFuSO9VqKwhTzTQkezeacn896q
	DUe94u4LFECferYVDzAUPHKjGiuKprGCXe9TVik+8lb6NVBNtcBEpJLh
X-Gm-Gg: AZFdTZcpLF5zG99DGGm/LJR4roackpq0HVwckkrzJal6bvyfAP8DG94Zq11qF5XfUDX
	hXXtOkh5E0qbSdu4h1qUc63vFBx6U3OcZO3U0DzoUVoIAF8EU3cwCxIHjQR1uOr+jod2THH7VTT
	BwKncWf1sgidkHfjnu/L7m3mffZag/3ah1wO0gmX6tjCXko99X0Sivk1QrPrZoDozU6s4Hhxh08
	aLSS5mm1LKMb1EkWa8o+mVW66UbuMNvCivDokWozvBkwNO/MO5cKZhH6GWGVGjjCy5wp4LHujtd
	CdcPrMe5KZdAjUqJTxOm9JH/b/Sa3tnr1AHLhnc7QYnLLE56sUWsGgWYUdxE/Yjq0mhZnn8VR3H
	UJyGgHkHp4gVc+dWdWowCSabZl9Mb7nqKZV6eQRSlO7UPQqRwCndpEG6yF8Kg27Gcw4KHsjFv7s
	02gknX6//5RDStYrOg3UoT5I/TkR+N3MwG68XRDMmOLFMU+FdKiNoQmzgtGdQnc/HLDU0rgNd8h
	ENfaZIkb7/SHC9PK5oA9BwIRcQgFWm+GO8KUqJ9aQ2tz3jRELi35C+s/Z8JwyGRjAXSlDYiIDtz
	siMBcrUhQCDM3/jAhs748xgGjT87ifHmi7gqbzGrRTdgmohWGoBjrzw=
X-Received: by 2002:a7b:c011:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbb6319ba0mr209450885e9.2.1796157795784;
        Tue, 01 Dec 2026 12:43:15 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm69275393f8f.17.2026.12.01.12.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:43:14 -0800 (PST)
Date: Tue, 1 Dec 2026 23:43:10 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <aw8ixo21YMqkLQe9@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8964F160012
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 79dg59jubjkpmcu3ij45cxggozx9bur8
X-HE-Tag: 1796157797-601978
X-HE-Meta: U2FsdGVkX1+1CmxwWmSuf4H6vdGPliQpnNdBUZ4oBIcMIDODdnz/74/XG/XCcJ9TNWpcavixzi3ZJUQUfMuV8EcfksK5oSyoWkiomVrwWcJe+wCpjWH3wCAQP1HAiKhLcJ3Yckc+FFEhazAGQYz46c5Y76tKWfsF29eRcKd9Lm1snTrLfpDGW2Pk45HW5u/I7xmcnkWKa/J19sfaXXpWpYKSAOIKMgv4en9kwL39HhQxJ7bwl2LeygbhkXB2MPvcqdv3fcwF+6cnTxHa4UjkPELXC6TKMK50juWR4miXrvR+uy0RTlIiXm6EjUiVBD4u1P7Ur7x63V3Ncm1pv/bf/D83yNNdkiuaDaQymlGDSZC1s44R7kuwqtj+nKjVbdQaGoHYvX2cRrqrGxVspC0K0YrUK4Mur+rnex72b0hDH5uvb6LfHPROr14DHHaqvjZOPGDTqviT0BZJM9h99MOCaGtzDjSYJN3dSiNLY/J88/IOF5uQUn9Wc7UaYPTgbDmacHuzLW/hi3VQl1nU5UVv2zzw2euzdHmW0hffC6M8qJz4Bu2tIpmnTpDjla31IrG1tVJS4NYL66vCfwl8b+7nAP68BAOxyuXFjtkXwk6nXotMFDO+fqDbDxJuA9Y/fTSzYmLT8c7WMqocTJ3vzoyMDaiWmQZDTrd+K9DUFZUbrq+QGwIxyMhVCDnBYdjSVPq3LJ/phSGFyIVaHuBwUATFUTEZr00K2zo/IHuAdGZoWg0hAtKkqtHnM08HDgtfgvnFAdfUVzDS86ujKEYodeTOAyemPIHD6PgwnIZ2HTaPG3jNO6rZ0QSTfLpRpZy/kjZvKWvBbCO3nRygknaioYRl2AMuD/X8XwDSZv3ihg//m7OFtmcslEylxou87kEzzM994ecwy5+AyuJY/AM08sJsbOoxORLRMSmTf/dOH7NhoRez5eOKWFxxT/rMyLT0xDbRcc1+8vGEvSlly2taLeL
 9IoaVf0R
 GmCIdgatAzWLcmTOUTucu0+AhXXR9jDIKBmgzsmvEYgv5LhXDREOsOFmQD6p4lQTurwupQqk5q4vj/gSe3EY6KkE3vDAzRbXoncwvDDEhN1r+a6W9Q2EtAU0waFikiLHzgP5iUIwOsrbpXCsUVfrVKIe/h72hN43IxKgitHUR5G/MrJczL+zikOII/une9+4u3ZVqmZ8xyDDeke8640d19fX00MNF7Af0vjg0nzAUCLo3GOKz8DnK1HA0rtSp+RDQzMZK1bZsAcCDSBgo7zFXFiF72C0+fYErKXbDKhiuWUuNpYXpIo4ic61XYp/o/D7eq7F1hm880rCQ2T4GSZZqdBAcAy2TdrFniJgWSoYCvqclxzYy4isEKNoPfKrh71LDyAP51mudgxKpgSWp4uuWgIr7fegTPnJi9LfqUyzzx3+uDfTQ1cBgH5+FwJFKbM+5HMB76uxy4qYfM13mZ1W3ITZUDSSC7ELsvgLfhq2NPVkrz3Hs0VN/u2wDn+bLHuUdz7hfJJC6KugL4d2Y06Vi6dRlrG51iAAst6Qnb0TOLUof16mtU5BHHDm2b/T5AN2vQv8/ah0V8FQj9QUd0TOYO937H4m5K+M6yBnrvKaVsDP1SWlStiPMOeZFIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

On Mon, Nov 30, 2026 at 10:27:27PM -0800, Peng Huang wrote:
> Hi,
> 
> High-priority threads (e.g. UI/render) can stall for tens to hundreds
> of milliseconds on shared rw_semaphores like mmap_lock or i_rwsem when
> preempted low-priority or SCHED_IDLE readers block a writer.  Outside
> PREEMPT_RT, rwsems have no PI, Proxy Execution covers only mutexes,
> and read-owners are anonymous.  This hits both servers (/proc/pid/
> cmdline, background MADV_COLD) and phones (nice -10 UI vs. background
> MADV_PAGEOUT on small cores, where we found it).
> 
> This RFC raises the fair load weight of contended rwsem holders:
> - Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics);
>   btrfs untracks i_rwsem before cross-task io_uring completion.
> - Patch 3: pack top waiter priority into sem->count bits 3..8 (no
>   struct rw_semaphore growth).
> - Patches 4-5: apply boost in set_load_weight() (p->prio and PI
>   untouched); re-check queued holders on enqueue, preemption, and
>   tick; drop on unlock.
> - Patch 6: KUnit suite (16 cases, 20 tests).
> 
> Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
> rwsem_sched_boost=0.
> 
> Questions for this RFC
> ----------------------
> - Is per-task tracking + weight boost acceptable for readers, or
>   should this wait for Proxy Execution to cover rwsems?
> - Track readers and writers, or readers only (leaving writers to PE)?
> - Raw pointer slots (+56 B/task, explicit untrack) or a hash table?
> - Reweight via set_load_weight() (stays in cgroup share, moves PELT)
>   or a floor on flattened EEVDF weight (crosses cgroups, skips PELT)?
> 
> Known limits
> ------------
> - Weight is not PI; only runnable holders benefit (not I/O-blocked).
>   Queued holders wait up to one tick; at most 4 rwsems/task tracked.
> - Waiter priority is sampled on queue (so rwsem-to-rwsem propagates
>   when a boosted holder queues, but not across mutexes or futexes);
>   concurrent readers share the boost.
> - Under FAIR_GROUP_SCHED, boost stays within the holder's cgroup
>   share; a boosted SCHED_IDLE holder still yields to non-idle wakeups.
> - Under Proxy Execution, a fair task running for a non-fair donor is
>   linked only on its next enqueue or preemption.
>
> Results (mean high-priority waiter latency)
> -------------------------------------------
> - KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
>   1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
> - QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
>   445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
>   BASE 394.4 ms, TCG shifts up to 20% across images).
> - ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
>   46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.
> 
> Costs and non-results
> ---------------------
> - UML uncontended fastpath (boost=0 -> 1, median of 3): read 16.9 ->
>   20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op; boosted
>   holder cycling an unrelated rwsem: 28.5 ns/op.
> - Tick scan: walks up to 16 queued holders per tick under rq->lock
>   (round-robin, up to 4 sem->count reads each); not measured alone.
> - Waiter prio rescan: O(1) when waiters share priority; losing a sole
>   top waiter rescans remaining waiters under wait_lock (O(waiters)).
> - QEMU (boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4% (+0.4%
>   median); equal-priority contention -4.3% mean, -5.6% median
>   (196-240 ms on vs. 195-268 ms off).
> - ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
>   hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
>   equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
>   median unpinned.

...

> - Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
>   +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
> - Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
>   Memory: +56 B/task_struct, +16 B/rq.

Well if that is the case I can't see increasing the weight would help
atleast on this browser thing.

Even Proxy Exec. wouldn't help that much. You can't make a sleeping
task run earlier while it is sleeping.


But aside from that if we really want this, I think it would be better
to try to make this compatible with Proxy Exec. rather than
trying to implement a new mechanism, no :-)?


Thanks!

Kayra

