Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CAF1606A33B
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+06MJfZ
Received: by kanga.kvack.org (Postfix)
	id F05EC6B05B0; Mon, 21 Dec 2026 23:15:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB6CE6B05B2; Mon, 21 Dec 2026 23:15:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA7B36B05B3; Mon, 21 Dec 2026 23:15:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A0AB66B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:15:44 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 14CE1160136
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:15:44 +0000 (UTC)
X-FDA: 85570305408.19.F40859A
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf31.hostedemail.com (Postfix) with ESMTP id 257922000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:15:42 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i+06MJfZ;
	spf=pass (imf31.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797912942;
	b=KH230Sr4CldQDjazX1NM3ywu/680XWhUZx1ss/aaN7NmWy0C6AmnaYpqL1oZfJz3ZjrUUJ
	ld5LJSfT6Ywbwr/yaeQyHjmn1h1skLW5QUjDt8FXMlVKNTi4PwndiS3W53VnGJM9gyh14r
	GrsxwS0dBDT7vnvcLtrDf57sRhgIVvU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797912942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
	b=yIhO7UTVr9qu2kPjM1vXqxpijY3YvvYqeB0WJ4Fzd5qEoQ0xA/QBUlF9l3FWccBG0mrL6M
	cfb1mFz5wWURK77d0NBLIsHPv1VYtcfKsVU9cxUP7pM5OeGAqJlA5cTJ/YDqTAdeTewWkC
	EANMLrJ6Om1SP72f3V+gEBXH6agjLOY=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i+06MJfZ;
	spf=pass (imf31.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b9c205ddb2so80450a91.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797912941; cv=none;
        d=google.com; s=arc-20260327;
        b=dFaw4dAYdTrwZQ/N4eeEmIHN91ndBelrS9rmTXimni2XuDWOTFa6kg6dzCj5QMtb3L
         +IkWunngyDeIKV0F8dAvQzwixKhWRXRe97MVm4RY9gZSqX/Z7zv7KopSz67Up4y5Q1g3
         yiscFO6NQwi49Xn8tr6JbIGwYoSGvtaHMvHRyNNp+9RZYHZnceJCJXTfvo/rGW7v/O7K
         e+l43T6BRvoHQ6Fy5oHrCxzrhwelzVSsx4ope60m44RNIqf3D53i21uo1uE0FPlVdCRo
         p96mhhQZhvpCbKRjCjaYcvPDnQzuuwImmySu+3tX+7Rr/u4SGovXY2x8F1gSi7R/qQTf
         A55w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        fh=RN8Bz4hJWrUDfSTdGqxm/qBBv5l5+yLT5U8WZsR6yWs=;
        b=IV/sjjqN7vjri8+D+dxOrc5/pJEeKjY9vmHyq8exQHdGynto9OgshbFtbM+wQnWCAF
         4BWpmped+T5bLXTEHcBqFkUqMTWRJHMnEZD8HPaAz1IPje0tJbNfs1MP/RRmbOmo69lP
         za30HREAxTFByxqNovpU1KdVFDf96aA/vhmJktLJtIygyTx4/JJTisyb2ZLEvvtcWMuU
         VSPxR/ACLg+12wiQpdk9VPHYZs3iI3tnvFtTxJsZHqBlBHQTGf0vwi4Be0Cq0R3E+IAP
         giQFOyl0doMRtDWgS4XJ+taH0SazK7aALXFJXC2UogHePuJYjhOjh3j9MbVRTnHzNgFX
         wTbw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912941; x=1798517741; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=i+06MJfZ/LoWnrXC1duubsmoXwU/5udNAOxTHUHgArzkS+eUhq9KtLg2BFQen1JC0+
         Udcdtbb2BVpthnhFyovQE+Y5Xyqhc+cwtcfS2RNwDoruUfj82PXVuminCzkC7qukLJaz
         zN+lDZeyfNPqZoIG24MiNgBzPwpHiN4XPecwPdVt+IIIjjX4/Tyx6AzzLN86WZkfK5/V
         2XEo+u64lX4vXNPfRaeYa0ijhddrux76WGkBBBSe27qQbqoTiNmwRTCu6QfwfNEYtgsK
         1PAgctWCkVtnrzbmHC5Ozg/1yFsTdt8tn6Lke2/Il5AJcOMEGS4teaz+cdt6hSKm6eBE
         FcEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912941; x=1798517741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLeO7FnoDyCW+k8UiSFg/rOEMQdaeKjOXQTLcUovXRU=;
        b=bqlUneUMKBxbOaAslADih6yHycev6tImOG2ESvInczpYDQxQJgDvVQ0/KpWOuflrk6
         sk5EgWjeFL3PkSh2bjnGNxm7jcYhVhpCqXbLijQFX4tAfHf2Rl2KxXyATQVLJpZzE59V
         N06joyzdhy6N5ClF4NY1frh35+h/s7emdBzoI0fxrpRQuz/q1Sb1gVtENvBGq/UNyfZp
         Ulsyv7L22+YqdKkUCvfdm2Xw8wYk1AK1PTep8hWWrQ4IBJpAiKqE7qqWR/kez4OXTjNE
         4BQs9aNgRrGMQTY0A4tkg91Lb+BcQjF3baFWkR2DoyVOaCoaKg/fkv+IR7pJY550a3ap
         n9zg==
X-Forwarded-Encrypted: i=1; AL+hErGThB0GX72EbgqwH/lOTpb1hZ3+Y7MvW9Q6/fDnVqKuJQNlGmfvyGqfDLKmMjoPzQH14bSgvStmDw==@kvack.org
X-Gm-Message-State: AB4q+uFqDGNg+ss7bDPxXt1w8o+G75JHgc/VmR4/kUfbJEq/qMBu01bi
	a501yUBPZyAmj0J5TWtNVsqHMIRIz7AW1yKr3CIT9JP6BitthfNEJo5t0kMavntdezyy5i6Du/D
	/1mURCNSCt5KOJMmxMULXVivU3nHIouc=
X-Gm-Gg: AZFdTZemifbbagIjp0RHp2ExtIM77T+XeK+AmV8jqty3MQIK4PyX+ek4KmEMVch1y7Z
	2R1yCk17Rm/Ct1SyF67icTa1zDXhGZaLzS3iAQ5gaNAcSSWg8hyBKtxp2oReIzt5L9xZC2J15yx
	5KxHwKvXngqSLx2t0arQ+psGpzX8jKG8L254aYKQLaLhnO3rehbWMM7GFe2djXc3D/o4Y/xgQ1F
	XlR40wUcyjOdMNXJaaCqgzP/UYqB3YXu+nR0AdY0Cj9ib9nW2KC8kX2KTNNsEKu1dJp9EeVOI9+
	GdpUEFhtrmQCBuWqbkkQ7f/yLlEiqs1O1ebSUZp5d5aQuWXo+b11sSjV4rL+V/0w2VRIXmCcimY
	r41bUJrpg9MKe3yzbt3BWpNppJC6q4K/Z6uTwWAtYDxr6x+vp7IgAviBaHMV8qt+mxKlY
X-Received: by 2002:a17:90b:1f84:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3bbbb7ddd34mr711701a91.64.1797912940681; Mon, 21 Dec 2026
 20:15:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
 <dbe26a7de00fa862c09386a507959ddf@kernel.org>
In-Reply-To: <dbe26a7de00fa862c09386a507959ddf@kernel.org>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 22 Dec 2026 12:15:29 +0800
X-Gm-Features: Aa3M54rDKzMTEtsk_FZU3PUnjDbYz44eigt5V9vQxvC4OxzxBfpjx879tPPKeIQ
Message-ID: <CA+razEPW-VLb=_YFXBMi1dxLQOaT-ygF4t_eJVssTEddR3KBww@mail.gmail.com>
Subject: Re: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug deadlocks
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Cheng-Yang Chou <yphbchou0911@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mm@kvack.org, 
	Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 257922000B
X-Rspam-User:
X-Stat-Signature: 9kyng698qk1oapr5q5mt3sr9niniyiyb
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797912942-683252
X-HE-Meta: U2FsdGVkX1+YoDeLbfJA6wvqcOSyYgXmxKfqpj6o6WteLg5lGUau8JMF+GLtua+TZNGHVyGDZiTq6jb/C8I3TGuI8KKn4fxxmFrv7iuxRNmRKbmFDb3V3uwPaM9Ql/VAR5Blzj7VHtLCBXWggfH3SgZLLKGSPZNeQWlDWlug8AIay+x8x8aHs3pXqdT3TMTVgYthsgzvzjIFTy7ph6B9Z1G5+WFDvC15Cq/jxBqx5sy22/fa3Aft65Iw0UzwXgqCLCN7iAq9YtZFot9Y9P+i4mtxu0rhH2ELHyTl6+PHbld797tCt2OnyWgAfxgm2mK/f9R6LtO92ne0dhzYNf5osKGPFryfqYpbs/Qpp2YCvbp54f0wwAPJYHKae6JoenSXf3ChEjIJu8QbhwALb4MBMwvMr01l7TG3FRlSQk/ry43LmXkkkghfkR/bIUIvMvSbGLowDE7/StHucTfzAXA2QgM+2J58i6UbTYdoa2BPQ9/CtGa78BG/2FUrwnsF6J3nMHO3oIndYRKqM2wqpECG5S5KtJQnWJaSACglizd0WTZA3OKfsUUEmq/WxwYaL3ms1RavWVmZL6tbEx0l65TruJTfco1F4yHlVnN+f1/9NJxL53oDTHAOaU97C4DYrfPtjH0vy5CvuUVkiEIh1jEcq8Pwwfpo3cdX1rytMrsUtTY/D73jIu5VQnEudVPByzmzXSPvUWeenL4OMFk+q7gRlnDSUD/otklSe1uoNdgT+MdIrXtHf5XPDkLUOGeyoZWM1hSnfBCTLkKsD9Bg2Ha8OvxYjifGBE9W8E5M0btpV3S8o/wio3eqKMG5WiKZEeM/WKDZwX6UBQl3KladC+9A/rRvB9fLJPylimVigsWnwnbExJahyvufSowcG9fXZtM/SulG6+Itf6kCSvhbyJZH9OIm6riRAvTyn3+G4tlhfM+n32JNgFt3Q6OXoNYOgj4fyJasmpwVV/PTcq6+l21
 5UQgToWc
 +PBYhSpdFnkZuZd8dbLIC1zQabsw2rdbDyYE1YHgO3FUo5LdGJNTB3skiqfSpk6XnZMJgurg0Bt4GSCvcn1JUDmYL2Zgo4cdstX/KVZZm2gpnTHYJU+jTmsvSIUcVUuvqdoeB/pBgyRz2J4NLVnuKmh9axDGsPhNEeVn3OOknE1M2nI2nZApYsEF/4qLQaPKJDq0y+1yPZRbkDAtFDZD6Mkcy6iVLJB9hfH9YZZcpTnPGk39DVYPq7DPYrG0ysIiJJpxxsYOHUdEN86U6gycOmAiadp1hY2h+q+1PBUcPumpRBF9bzkt2q7B+a67e+Tl7EvhTgnOqQjU+vxGB88tDN7iezTnYUZIfRzhwQNX4yE1VidJr8czNnn7FGOMVZkbTHit55CrMX/k7A4Ty34LYZzSma3tkwDf4hOFNnOeARwgALtNvvCauUeFO1H9scpEbOtqZCKMDHbTaCn4wy+68U/AeCgWdhpsFcMyESezM4U7I95MgsDpP0bjmK9GDnsV1U0vu7XI/99MeCs6qu8qW3uvzClULCbX5uL9LoAROmV/BDcaTCq3+xsGClhBf/p4g1CrauFXHn5F1rOIZMSwYiMw5ERKSF+zT5tV2y+TaBmtDslYsGPFw7vihku9Y4q5wEHsWGe/At1kVg8mUhH4WJEMWH31VU48gdU1KpnHg9a/BBpoq+6k0p3VaSmxX+zHzlLMwt7W1ItFyJW93paZ0Q8AkQi8V8xzxT5RpdWfuS9jeXJaP791/VT9z+t/SKUNSwuwt8lhSJA1b4hfxkclpIB1KOJ+Y6jKXgVMgZMK6Ge5AQyEjs7HP1ke8Kmy7PSYMQ7o0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Tejun.

On Mon, Dec 21, 2026 at 08:48:37AM -1000, Tejun Heo wrote:
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.

Makes sense, that's much cleaner than what I did. Thanks.

One thing I ran into: scx_cgroup_lock() also write-locks
scx_cgroup_ops_rwsem, and tg_set_bandwidth() takes cpus_read_lock()
before read-locking it. So I think cpus_read_lock() needs to go between
cgroup_lock() and scx_cgroup_ops_rwsem:

  cgroup_mutex -> cpus_read_lock() -> scx_cgroup_ops_rwsem -> scx_fork_rwse=
m

Please let me know if I'm missing something.

> The direction looks right but picking the class twice is rather nasty
> and sched_cgroup_fork() becomes a misnomer. How about something like the
> following?

Sounds good, I'll rework v2 along those lines, including the single
cancel site in copy_process().

Thanks,
Pavee

On Tue, Dec 22, 2026 at 2:48=E2=80=AFAM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Pavee.
>
> On Mon, Dec 21, 2026 at 06:29:32PM +0800, Pavee Zheng wrote:
> > This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
> > between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
> > and cgroup_mutex:
>
> Thanks for tracking this down. It's a subtle problem. Given that CPU
> onlining depends on fork making progress, moving scx_fork_rwsem inwards i=
n
> the locking order makes sense to me.
>
> > 1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out o=
f
> >    the scx_fork_rwsem write section in scx_root_enable_workfn() so
> >    static_branch_enable() -> cpus_read_lock() cannot deadlock against
> >    _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().
>
> I don't think this one is right. Can we instead set the locking order to
>
>   cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem
>
> and follow that everywhere? Then, the key can keep being flipped under
> scx_fork_rwsem.
>
> > 2. Patch 2 defers scx_pre_fork() from sched_fork() to
> >    sched_cgroup_fork() (re-evaluating p->sched_class under
> >    CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
> >    all four sched_ext writer paths (root/sub enable and disable) to tak=
e
> >    scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem).
>
> The direction looks right but picking the class twice is rather nasty and
> sched_cgroup_fork() becomes a misnomer. How about something like the
> following?
>
> 1. Rename sched_fork() to sched_pre_fork() and sched_cgroup_fork() to
>    sched_fork() so that they line up with sched_post_fork() and the
>    scx_*_fork() hooks. No functional change.
>
> 2. Move the class selection from sched_pre_fork() to sched_fork() so that
>    it's picked once there with __setscheduler_class(), along with whateve=
r
>    else can be moved. AFAICS, nothing in between looks at p->sched_class.
>    What has to stay in sched_pre_fork() is the resetting of the sched
>    fields copied from the parent, TASK_NEW, the prio and reset-on-fork
>    handling and the -EAGAIN for deadline.
>
> 3. Establish the locking order.
>
>    - Fork: Move scx_pre_fork() to sched_fork() so that scx_fork_rwsem is
>      read-locked after cgroup_can_fork() and thus nests inside cgroup_mut=
ex
>      for CLONE_INTO_CGROUP. As the class selection is already there after
>      the previous patch, it stays under the rwsem.
>
>    - copy_process(): Add bad_fork_cancel_sched right above
>      bad_fork_cancel_cgroup and drop bad_fork_sched_cancel_fork. When
>      sched_fork() fails, can copy_process() jump to the new label instead
>      of the function calling scx_cancel_fork() itself? The current code
>      already cancels through the error label in that case and it'd keep a
>      single cancel site.
>
>    - Root and sub enable and disable: Take scx_cgroup_lock() before
>      scx_fork_rwsem as in this patch.
>
> 4. In scx_root_enable_workfn(), take cpus_read_lock() between
>    scx_cgroup_lock() and scx_fork_rwsem, leave the
>    __scx_tid_to_task_enabled flip where it is and switch it to
>    static_branch_enable_cpuslocked().
>
> Thanks.
>
> --
> tejun

