Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E7D4606A33A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0cI/Wl+
Received: by kanga.kvack.org (Postfix)
	id 93F826B05B2; Sun, 29 Nov 2026 16:55:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F0556B05B3; Sun, 29 Nov 2026 16:55:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 805F06B05B4; Sun, 29 Nov 2026 16:55:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5EA666B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:55:00 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8E655806D6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:54:58 +0000 (UTC)
X-FDA: 85489512276.26.84BF061
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id F119040006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:54:56 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="X0cI/Wl+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tglx@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tglx@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795989297;
	b=Si4LlsT6wY0mhID1SZJj3lsFilGONs97rJZmr2aecF8CDX3SvrxO5Xpu4MTE4M2zKZSfk6
	O2qVHIGtkcSlgpk2MdRFB2A3enoixpNh9hU1Zlidjq+zXVMc1xcpcqgSQC/lsTbfkmvKjh
	jNL0vICND2UR4yr3ZtDaQr0W4HhD27U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795989297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9wwrdzHOW/M73yv/zu6upM0fqX7cP9g+FY9W6o4CDnw=;
	b=UCPnWuxPwwAJH62OHKprOPTvexGMjLhtD+HtPVPL4rRQEjoSnX5iiSmeGMkC5Z6VE5pKq3
	1C3o7TUjNvVbWNQVXsGASRfQZlvGWxHIw0wEGvaZ9dieB0fqHv/YxpR25M1CpgAAqsJYKO
	fFK5+mAjWpZ9pMw+IUpBqsWG4Mcozi4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="X0cI/Wl+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tglx@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tglx@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85CD76061F;
	Sun, 29 Nov 2026 21:54:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4EE1F000C1;
	Sun, 29 Nov 2026 21:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795989296;
	bh=9wwrdzHOW/M73yv/zu6upM0fqX7cP9g+FY9W6o4CDnw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=X0cI/Wl+FkG2dnWkNZWpuGWsKe5etMrPEJ/eCmHJ9Fq3rRdS94+mxh+WFOnQfIG+k
	 WT/0QwjQuEHOBIKlT1KwzqY6R1XfEom3NEVhOGTRKrlFvPFdKFDVVrcYCw1/bY55Sc
	 0ufWRR6tp1o48YxxvQgQrtQp3etproTqSvY86jd6e9CybFD2iZXFSAEyDBKyAOY4KF
	 v7tRPvdpMxBYy0rqUwJ64TyEHQodZkjvSozdxQt5VL0J0+6BgOvAaN+COBqXwabyKL
	 fzm1gnk4qwznvfKoFmAJ0xIQM0o9gYDwZhK5ZG4VV5IPPxfNKUb2S8yO/SZgdCSEod
	 79gawhRMdnSpg==
From: Thomas Gleixner <tglx@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, peterz@infradead.org
Cc: linux-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org,
 shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com,
 xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 02/17] sched/mmcid: Give no concurrency ID to user workers
In-Reply-To: <11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
Date: Sun, 29 Nov 2026 22:54:52 +0100
Message-ID: <87y0abqp5f.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: yg67tnnhppb3y78udx6bi6hsktk6efx3
X-Rspamd-Queue-Id: F119040006
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795989296-731042
X-HE-Meta: U2FsdGVkX1+kqgzlPJzjB27QIra7Bo5vOSpCQW5wCo4B4m081mdIJzqY7bFWlDfeAeGCPw4t0Xd56KUYzLQmfsaKOypyqvCrcQuYj8UhN4dh3L/Ej0INKXqTqdCXxeRJz36NmZ3JtKrM1TzTV+qKgzjr1YFeQuZ9uRcrVa65Gw7Jd8aNHnrS2drnlJK1u8IUi1lt6e8Kh+NPQm02+IqC0jiuJrqmrS5u8CcfOo3vL0u0QXW6xsFWZUgKL1NHVm/QcMB886a6xIJX2U2s6zdQluoaZNueW5iW90dGk4JyfjtXGFFgk2LCfJn0aOrvG/+SGD6pxD7Eubuat2AcmYl+uFqmDoUVd/x6/NgPWS5OfjSf0aAvYhe7j2ZxEcYOXHVaRbc1YnfbdIY9xCDwgxaKLK7Xz9Mfz2sJoHx1J1eMQAQTqgMkQbh9Yn39tvCDV+X3CVRZqlY7bTP04pjVyFkS2OyBAfhx59RCDf4Dm0i5NjihNRBCLeSoXsibbrTS/2/HpSztoV/3He/ZTDJznSD2HW4dxMqdSIPQ3cVD4KPRcIl4CpUG0kdBm02f13A+W9yZL+sYkxMkSFIIymtG4iJjE+lm2uoPUoMfOJkPiwTcySdxryG59NApU1J1AcRPzTCi+yqnRoIbs5A1fgpUfPFdcUuREYGvs/cdBlNHt3O93v/UpEo0OkTxoIGljS0yreGYEYZSirO5FUGQfjJouOaTKdEfBGcgrLk1w5WHbsnthWlLQPheAo2/NUubNw1WRJlSzgyTw3KLYYLd2Np70vDb/4C+jM8hK/lrcBzAsyKTVSYPiYcCQ4srUP0rF0YuRt9nxNM8+Fyy9JB+0wXSIo3Tqen60gQFz3vIUwbQP/Y/J7iEvAqcWo1Bu2URtmptZhu7PFzj8nCeKlb8760kZplvHx3O2gWfO6o4Ig4t+wiOwVCb5sV1MMiam+qilADMHorr8fhYl4Ue8zQfB2jHawe
 CMw7NFGQ
 qCdQYQlDAHack5f6HQyCUUcMRhmOCNbkNSK/oRrSEtOeR4VgSxc1ZaBeOYGke01NKlLtDrHeh3kf9tcc54qFm6VlFoLCW8SYRxvFhjq4uxL462ZDJMmKe88YXWF5lsCzo42oBYj8cSpAdiPwkwdn6TQIK9ygdwjVM8SQMIFv1nmpxd26e/7l7PmDk7sVSFrecvMkDhIT2MDmOKjRLXFyuunaTTRVsmPUKMJ+9LDrup0OxtrpYp/Tjo8AKjAR0x//7bLAQ61VRqfSAXvWmlB/pN7rXe1GNRfCuXet5ofNwtY3JHV2moTtmNDQhBwp8HRZ9nsJgBEKUKV0rtc3k7gIri+tvQ1Wxdmqs+bCrX4REy5cm+FPkAv8CBsunjYN62W4dSSXf+nJYZ14CnSuNkFIWFMpnIwSCmksbaMgFGtrJJt0MdJXfuHiY7SAwausIujc4zfiMoPxCwSr84eQTlkih4hdpFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17 2026 at 11:17, Mathieu Desnoyers wrote:

> The workers of io_uring and vhost are PF_USER_WORKER tasks. They are
> threads of the process they work for, created with CLONE_VM. They only
> run kernel code: copy_process() gives them a kernel function that ends
> in do_exit(). They never return to user space and have no rseq area.
>
> sched_mm_cid_fork() still makes them users of the CIDs of the mm, like
> every task with an mm. A worker takes a CID whenever it runs. It also
> counts as a user for max_cids and for the switch to per CPU mode.
>
> Nothing reports the CID of a worker. But it is one CID fewer for the
> threads of the process, which then get larger ones. The added users can
> also switch the mm to per CPU mode. A process with io_uring workers
> would then read mm_cid values at or above its number of threads. This
> was found by reading the code, and has no test.
>
> Fix this by not making a user worker a user of the CIDs. Kernel threads
> are already left out, as they have no mm.
>
> Fixes: af7f588d8f73 ("sched: Introduce per-memory-map concurrency ID")

That's not a fix. That's an optimization and has zero impact on
correctness.

Thanks,

        tglx


