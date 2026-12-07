Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F82606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYwmpow1
Received: by kanga.kvack.org (Postfix)
	id 8DBA56B05BC; Mon,  7 Dec 2026 17:30:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B2386B05BD; Mon,  7 Dec 2026 17:30:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C7406B05BE; Mon,  7 Dec 2026 17:30:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4A9DA6B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:30:04 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C00D6C0AC3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:30:03 +0000 (UTC)
X-FDA: 85518631086.09.9F8337F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 18D20100013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YYwmpow1;
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682602;
	b=T1e2jB4niVNtyds3z5FoCEczgXVXtndpau57XLo+wdTl1kuUKM+opIJ0D2yuwlTKz8i3mp
	iIRW5Jrj2NgWVBhye032QpSPqsPpGpNLqmQJ3R9O4bIKwmxVGVcEaojw1dK+iMEaUnJ1Tf
	jpys62dq3yZbCpdB1Ajv7K8p3fOEPLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bE4BGtccQ4u5k7z8L8IqhQJFyGSB7a1PhHTf3w/wHUc=;
	b=uONL4uduuPk7WDz0cWYSsCMdggFc/IVRq81xEBndKf/NG/XA8jRL2U4Z90gmnPdF9xvB/6
	sjk5dW/hMzey5iELOVbhD5B6cFaka+XRMtSQFd3te4R06Z643kh4fCAksXxvu77sSyJgg6
	drCOGpk0lD4cv1ADmkR+so2mLXVQ5WM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YYwmpow1;
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47E6B4373F;
	Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB87B1F00A14;
	Mon,  7 Dec 2026 22:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682601;
	bh=bE4BGtccQ4u5k7z8L8IqhQJFyGSB7a1PhHTf3w/wHUc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YYwmpow1ufB5ejlnt9eXBUQY4rQIeNd7p3754QMxdyfwFVO50zEH3SqyKKiefPmQH
	 6YWVAKGCBcr82jPo+tPcqCbmWW0G4zVtPocfaEmg7/7gKT7xAQ7YGuJFbik9weAMd4
	 jODvKsRSldo9l1HXq3OFP9b0S2WFuh7rSfs6kda1QhAiujMTRB9bBvuEv+SgEsGLd+
	 GtDngHOH6KjqA/l93KiMlu1VrX5UUZMJNSlbOYYtAwZmoSMVyTWqKplFHK7zrAsq6t
	 /0JVV06z0uwnkLGIlV5mjqpvMpVVE51sEHaC9mBTmzWh932Y3PFIoOLWeo7G5xdKBJ
	 M9PGCHZvDwk1A==
Content-Type: multipart/mixed; boundary="===============0234066104011617382=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <655043a6853fd574bf7e18e565b09a110b5a1e18559023be48305ce7052c9f87@mail.kernel.org>
In-Reply-To: <20261207195925.14861-3-mason@kernel.org>
References: <20261207195925.14861-3-mason@kernel.org>
Subject: Re: [PATCH v3 2/7] fork: make init_task the parent of idle tasks
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: Felix.Kuehling@amd.com,amd-gfx@lists.freedesktop.org,akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,tj@kernel.org,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,jason.wessel@windriver.com,danielt@kernel.org,dianders@chromium.org,kgdb-bugreport@lists.sourceforge.net,sched-ext@lists.linux.dev,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 22:29:57 +0000 (UTC)
X-Stat-Signature: 3c3qurterx963o7rnpnz8wb5ksre6dh3
X-Rspam-User:
X-Rspamd-Queue-Id: 18D20100013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796682601-635920
X-HE-Meta: U2FsdGVkX19Ruw5kg7Rl2dyehxWUw2D9d7QT1EWGunZ3ZOsXTP8VMY8ohH/jyLDEXOFxUJMQAIhsH5VN6iTORzvaF6S5blWhQDZanGlIohjkPljc0DKTHH4BnYKjxCIn7TQxO1bkNdtuolmXfl4MxbtaTdLrURhfJx2o8KPL3W5BP32FVcxiRcfm2WRp/HWs1ytOWkXHZ3Y4JS74HDP/ONq9N5uFsKA/HQAj4Um3CE2wzBZ6E81uPCKWhZtRPEskpK5am1wrNwvH3/hiBojw53iSLRBuuhfu7H4udXizjjtJ/LFNkUUIRvriACbF2WffBTTYG6uXsswFZjxVe1LaAdEpt7r6ofqeq2o4OYRdMDAj1aBSSamRqh62NHg7Fv/CTJUPxbklEHGfEukI3B+9OwF0oTiBalGE1IH1vqcIaKM51SZNlvhN4+MCwcAuUOuQCalzmeX1pqrUqeNske8ZwruMGysfHxZgNKcc/wsUJeLheqvsBZmVeyaj7uN2Db5i/5rgJPq5lP5XtRgfS+oTF7L8w82Wcz965eWv1EWCl1f+ZIf1tBr0h4GYOFN+ZiKC+DHV4h2cBcFMTRrEmKFOXQnUmaMne4GUPIJUo4p4JcTefnL6CVs3prpb5GxbWlCCV2GerCKpOPA0K2dUIblFwxBb90zbqY7K58VeV6Yqs1ZF2Pqd/CLTi+cmoJXXW+ATqXISlqrXyucKQKS05h5mOPMr9JnIPpXnJr8UC5KgblbKOOdG+SBwHPWd1Wq9KB9OhCWrfuezb8ICQ0+2nv1lSEwDKdcS99kpyqpL++UE2KLWZRZOjwz5+AUKYQbcp5yiWlClOK1oiWPk3gonI24vvm1v2XwKR060YjbJrPL7nB2J2vJQsIlg9xf9GUx41Ro9hWMKOYY4d0LuWcXpehe5k/3foh1iPh4/VDcpl6q4n5N+ZxERCbPJ57IuCOVh4W5wpttYcJTmpQRhBtyF3fq
 wTJ7RtpH
 N23/raYrYQKhw1VxosNVdA+OKtqa0cwXWqlb5kp2g3kGEHWFWS8nsLzrZYJFF6JsZA2Rtuxpv3x203QrLoGiniRaxs61KeO2jifktWEB33ji6v7LRbwu556I72kD4OY3VBExpTUWs2/jCl63gMIEkW25Wv86yEopLO4VO9CxKxzwvkl3bS83KjI5wlBehHEUDfgr5RHw2khtDAxKfsbapp12+WRN2/VPefdUo1XHLZkMcWVIB5LAoNJlvAmkYpg2T6wiffzACiWeJjq4cLeseIBld5+zc0XS56ioiCoEC1vmArsgyRKUFOVby4qjRSm6gCdSCattLURDBTV5Bgjlb0yeQWg5Se/1Q4oBQSNWpQIV6+VIm5zji6U3iHvoq0/sHb0Zh6iAq6NKKCkgZQ+lPWkKUlZTM2V0BKXM5jC2IiHL5872XniV7eLdYJyGMXANVriR0N0KduASbJqKs0ldxa2rghjLOS5qj0AoJNSoR7kCbm8c+60At/Rk3OD8cSrhnh957IXBcJ2kpjHmkGKMtN7joP2eimlq6MeDLSSzEwkJ7IHnmlnRa29hwraRv5X27ttzLlilNX/YgyfK3BcOrkz5r5hdMAMFj9y7a4pkaU/ibBGEvLf3EBMRkCV1nX0sKpBYzGAE1I3ABwXZ2jLS1D1qINm3aw/gN5hUwEceOYz8OrGTNZfgWbQlMSpcft11qjMAupgny6xK1jlegDK2yPihEmamiIbZQJYW5jvwMykFrEg6Jl06rmRW+/zSCoaFUD4NK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0234066104011617382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> fork: make init_task the parent of idle tasks

TL;DR: Commit message only: the Fixes: tag (b637a328bd4f, RCU stall stack
dumps) seems to point at the wrong commit, since the idle-task parentage
problem predates it. Should it be dropped or changed?

> The parent of an idle task can be a stale pointer.
>
> PID 1's first thread forks the idle tasks and becomes their real_parent.
> If another thread of PID 1 calls exec, the first one exits and is freed.
> The idle tasks don't get a new parent then, because they aren't on its
> list of children. So sched_show_task() or a BPF program can read a freed
> task_struct.
>
> The fix used here is to make init_task the real_parent of idle tasks.
>
> Fixes: b637a328bd4f ("rcu: Print remote CPU's stacks in stall warnings")
> Signed-off-by: Chris Mason <mason@kernel.org>

Is this Fixes: tag pointing at the right commit?

b637a328bd4f only added dump_cpu_task() and rcu_dump_cpu_stacks() for RCU
stall reports.  It did not touch fork_idle(), idle task parentage or
real_parent handling.

The problem described is that fork_idle() lets idle tasks inherit the
forking thread of PID 1 as real_parent, and that thread is not
reparented when it exits.  That predates the RCU commit, and readers such
as sched_show_task() or BPF programs are only the victims.

Should the tag be dropped, or changed to the commit that made idle tasks
children of the forking thread?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47930854332
--===============0234066104011617382==--

