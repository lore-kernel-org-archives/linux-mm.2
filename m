Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06781606A699
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS+ieDjI
Received: by kanga.kvack.org (Postfix)
	id 7BDFC6B05C0; Mon,  7 Dec 2026 00:18:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76E946B05C1; Mon,  7 Dec 2026 00:18:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65E586B05C2; Mon,  7 Dec 2026 00:18:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D74D6B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:18:30 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 97BC61A080D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:29 +0000 (UTC)
X-FDA: 85516031538.09.51903AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 163BB40009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gS+ieDjI;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620708;
	b=HRCMGG7YFKBWKeHGkWyTgKEBK+jQGBLRp/lGXuTYQZH9nrdsEPr3u0QhHksiG8GacmXawv
	sum3C0qsRHrtBm7sJiQVQb4Zg36sr44lOBOu20RbXEwtSUQS47yZcJAx2Gcx4SHNqsiSL0
	hu+atRtGEVeToNBFyIjkO3dngK0zhh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+mL0fc9++hsZDTW1NsIlPMUKshpI8Ae3Vdy80SXP8sY=;
	b=UOWyCZaLe3ZT3B4T1BHlviCWAhWvM+47Rt1XhoJAJty/MyodK7oHr6wc2z3lOgvyWtxp81
	e3edsvelY1mfoTam//LtP5Im2LwGqi85pBAVzy3olT0LIrplFhQ0EvcxxIMyzRW3eY4vkh
	2OKCLZVyxP6wtbD30Ftfvy6YVLzA3sM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gS+ieDjI;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9662B61CD5;
	Mon,  7 Dec 2026 05:18:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AE41F0093B;
	Mon,  7 Dec 2026 05:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620707;
	bh=+mL0fc9++hsZDTW1NsIlPMUKshpI8Ae3Vdy80SXP8sY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gS+ieDjIzUJfjMfFKp29YGTF1qY1lZPDqDPvqqtZhtCbX1xtFekves9Lajs3zKLtE
	 F6/AXrzTmk13wFM8cmaN32u0LQMRmeZbEzU+6IXQ98Sl5F57QHxLn0AabH1dKd0Ml+
	 jJQCIQOo9cwWU6o1diOwDPee7Nh2vcvw0CrRFU9sU57aKbkmHqRVT0kCJq1/IhUy+d
	 kMw/eCrdBFdTZ/Yb2jgu95tt8dQIzkirWTh3jx27ao61FMmQ9CeQeuYI4LW+v19c09
	 QY5Av4iFSWDhmMc3lIsUiVft2xEBkFw5Rzs4W/DkT6LSiwOHz8ZnhP3GUSGqhDrXNe
	 LW3k2SHjnEIjA==
Content-Type: multipart/mixed; boundary="===============1525949941336557372=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <f4746fbc8e41bb192989feb3894e8037edba92d6c91697c4b3a0cbebfd42f581@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-22-jarkko@kernel.org>
References: <20261207044042.3902629-22-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:18:20 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Queue-Id: 163BB40009
X-Rspamd-Server: rspam03
X-Stat-Signature: 6pdw3sc6oe6yaffj5zkzzgnudu87m7e3
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796620707-848757
X-HE-Meta: U2FsdGVkX18DqV6BmsKTit0Adilay107vog3DVO+wmFpCWhUpyMxtL4A5Mw9BJZ4G9hoQhPryiiLOaMeZlLRUcWFJOxPTbrg/MpTp/dFaHbPwBQmsAMI3Myn3Rs1wKnnuclVJOyHozB30bWZyD7Z2QsWdsx7CMmwccRC0WmLi3/Myg20An2DvbqB7dxdiQUQTXsvjfhl70bxUih1je/EIwNNpFLt3KdgaFT+lqzBZunSHKm8WsDxhCyomYGas80nPp2dDgMALcY2mSr187orhjgE9x+2S9JL0XzkYtHLLRKfxhZtnOEvJjvQpgTj8QeMPmBz0tRB0+XOKbjDlR1M3pDcJb5NGweY9E97ds+dg7/gL61xQDJTwS+yBSv904JswoZKUmaRaYqSuMDk3bxU1cjmO2fuQbfarJMaTzSXuQj0NtNikVvx82dpHvBAFhvi2Hr3ygs4RKwbxKcwysWxiLhNWmTphmpCA9+0s6EkXLIWulEFDN3ozO/e3loGb1SMLl1Cxel72FUAiXOCwQUL4hY3JDYMrleqJARrfkLDeViIXuqk1eClpivvy+NmwoZto65nC6OryxNUPfd7ypiniRJFwdplN+VllnVPStIqVn0pYXXJJ1nU+0pXY9YHiMMS7c5czQqqaO/tqKdGImGjRv+BdonzVqyScOl2bUtfBUzFOJ43JQ96Vi5qTKZt09/NZPxAVDKXM/1FYGpSfQDXCpu/ykcEdz1m24mtW5FSf37MtAVenvP9fPMWKm16ghZPq5BPcFX80rKm2AIWEwx4fFZXWhpmZ8125DKPMUnl9WwiKnN2F2tDPDUHgshnOG5KFC4gqBML5gIoPuXUK0pOPHJQclnwHi3rUDHxm4SlRH21zoYkDu5vXcxYoHpfB0x9hVBZ+Op5ZOhBiMm6sFfgOfn8iXlGkxYrPYtJJCvOsJGWXS/vW+ha3M9MTXyErVnvPFmvACGQdpiaOYdDzIf
 s8ZEjF9a
 73hQMtSYfAUF8wNjHI3lR1oDok6HiH8AXvvtXym8KH4jzvjDavfCr7D0PKAll4DzXNiWCiA8WZqS/Eefo8zVOr8FJmy6laJ2FvHaU0Q9oUsLuue7DGEZl46hTZsIShzpJCxl2l/LVnbwL0RRWOwaEgiiRBOqZgRp7yc4NurGBn5Em7crFNHgfvJQW6GnHqSsZuBPPQeZQVcZ1o94GhLfZPpRJ487i5Bzc9gKxnuBW9EAyv+k3vGRLkDGOMvzxsvhryQ8dfqsSEg1C3PPcnXR3Mgia7IDm2DXnRkbnhUsIqFAuAt7yBbE6jRT3WBaHfOH06HcAIfXL3JgMFtpT/1H17NRRpPGBGufiCvjciIU8Nt5Ra4k3rKEimXvuWRYZ+hMgi7PVNHnLkqm8dM5XL92GzJNEWZ3XcBP+8b+Kz9m7ne+426fsU0uL6pYpzCoZO3rSjFpEkot5de+peHD7sf1Pb/BgfaP9CYc86DYL585KmP89qGGjOklEQUO0VqJ8CTMNZcCp1bce4T6TVYD7zsr2sEa3PyusICSaayOoyKwWwNlVgF7TBN2TH5DHGxuLG2asCEomtrbxHyCfNCrVA4G0id9ZOB7qGoBZYPU3TY1P5Ed5TBGtZavyZdDjx3fdgQHL9Z27AOGLiHs1cFbM/g3xjvqG5UoeSKx1CXRFoPgfHhdBxSc5o45zKMZpHyJiqwKv+FEkeBcf7jd6F4tb2OBDOJOju577qqkUn5hoj9He0PhhLvc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1525949941336557372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: Support CLONE_INTO_RUNFD in clone3()

TL;DR: In runfd_finish_fork(), the -EINVAL to -EBUSY reclassification runs
after runfd_abort(), so it may race with a woken waiter and wrongly return
-EBUSY on a failed clone3(CLONE_INTO_RUNFD).

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +int runfd_finish_fork(struct kernel_clone_args *args,
> +		      struct task_struct *p)
> +{

[ ... ]

> +	ret = PTR_ERR(p);
> +	if (args->run_bootstrapping) {
> +		runfd_abort(run);
> +		if (ret == -EINVAL && !args->set_tid_size &&
> +		    (READ_ONCE(pid_ns->child_reaper) ||
> +		     (READ_ONCE(pid_ns->pid_allocated) & ~PIDNS_ADDING)))
> +			ret = -EBUSY;
> +	}

Can the -EBUSY reclassification here race with another caller?

runfd_abort() puts the run back to RUNFD_NEW and calls wake_up_all() on
run->waitq before pid_ns->child_reaper and pid_ns->pid_allocated are read.
Until then the failing caller holds RUNFD_STARTING exclusively, so the
check can only see a PID namespace that was entered outside runfd.

Once runfd_abort() has run, a woken waiter in runfd_prepare_fork() can move
the run to RUNFD_STARTING again and get through alloc_pid() in
copy_process().  That raises pid_allocated, and the failing caller then
turns its -EINVAL into -EBUSY.

For example, clone3(CLONE_INTO_RUNFD | CLONE_PIDFD | CLONE_PIDFD_AUTOKILL)
without CLONE_AUTOREAP fails in copy_process() with -EINVAL.  If a second
thread was blocked in wait_event_killable() at that point, the first
caller can return -EBUSY, which otherwise means the run already has PID 1.

Would it be better to do the reclassification before runfd_abort(), while
the run is still in RUNFD_STARTING?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============1525949941336557372==--

