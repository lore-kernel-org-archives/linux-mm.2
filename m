Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D44D606A681
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 12:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2/dthvA
Received: by kanga.kvack.org (Postfix)
	id 50CA56B00EF; Sun,  6 Dec 2026 07:35:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BD8C6B05B1; Sun,  6 Dec 2026 07:35:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AC1D6B05B2; Sun,  6 Dec 2026 07:35:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17B236B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:35:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 95A2FA8420
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:34:59 +0000 (UTC)
X-FDA: 85513502718.01.0C09622
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 83FD64000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:34:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c2/dthvA";
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796560497;
	b=xH37EPi3vv3DQjOJkkpGBf75DSsWa+za93rwnIdpOvpUszi3Y6vK9ItcylJyKAnndj6oAN
	5DmjivumMx66Z7K0XR5VkHqijtr0Yv8T1YAsCXgXjQ9q7h1dk2sWEKnk1EcpCrmpmrKmTh
	yEt1eyFNtRSU5WgIMZKxcInJYRXavMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796560497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9QJo2/tnkUN1m1e2iKHsrRQtoaQLvPuCS7H4isUOE1c=;
	b=4GT8wKq47ALTc/aXJWl0DdNyT92nEAyq5IhCP8bnycH61hD5uacK1x9Zyklf1hmgmZkN8e
	GRXByShb/M0D4etymYYd3xkIe3I6vkj3z88YzgCqt9qToIwCi2Yzv06ZOtKNMazB697Via
	Ky05mK1AQSQwfZak//ZWutsGRQVxvis=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c2/dthvA";
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 759DB4139F;
	Sun,  6 Dec 2026 12:34:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F9D1F0093B;
	Sun,  6 Dec 2026 12:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560496;
	bh=9QJo2/tnkUN1m1e2iKHsrRQtoaQLvPuCS7H4isUOE1c=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=c2/dthvATR+LsoetZyhdk+IjsKfHLkCdaGYc+iK7Cye65+Adhms5TOZVlWLix5w+g
	 pjtBGbVNFmiz9qAkXdqXAE3Nv+KqKJyVBGy6ubSvbM1NvuIUR1lIX/kev67dR8HIen
	 VwfPUkpMjQINrXG73u121li15PnCc8dQUoUoLxVZWC9ucFG72ecI8jGhskvsp8hD12
	 LP1rv0KLWObFzFp7d2vykmb+lFiYHZWWo4CDwv03D/CN4Ees7Vo9v1/wd7iBwSehu4
	 rbtWXwLyk3I4iuogBeXc1JBZI0H331qtvrm8JNmv00wuXyZgNRnAdQsHA608aVTbeB
	 aF2FvNfdl+wyg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 30DD9780043;
	Sun,  6 Dec 2026 07:34:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 07:34:55 -0500
X-ME-Sender: <xms:blYVax81kWz4fPKyPUIiuUmit09aJT05C7xINVwwksuReWUUXiVjMQ>
    <xme:blYVawhMsGVvDq93z8HUqBzKaP6SnDaokEAcdyKbppMbkxjMdY6EeS7RTNtLySyaj
    aBWFJ9iMqyfVZ9eDk6j1HiGmheWrS6ETPjYICBQR7FdNgL6cOqUeRvN>
X-ME-Proxy-Cause: dmFkZTGw10cBVCgDY1aAcdJ7FC4KC1X7/3X9Y/O0magmqJzvFjA6Nn2NUvkno9AAgnzu2j
    qcZDRZ9mKTbhYbJ4PnzsONtNwdDcdHsL6OI3Xb3SHdSu4/GB7tR3JRFlKf+L0SnCGrVQlS
    HGOq50WaDsKxIyUq0cAqs8OFuXFJSU26ri0l0PRNjzIqv6luTXnH3ua5zYi2Ih07Q6tst2
    AewQFg6SfHIRTtdTZ80zh3OHtI19XMokB0mk94JVG1rfu72set/8LsBWSmP0cVxlk+ZCok
    NkiVR3fMQx3Z5zG22c0RK6i5MAXLpS4WrrEsTh1At83K0QvH6GLjIMwtADMiQzcwVWJiW8
    DDBcYpo6+qtSg34C9XUgazlckCEo/dqf1/CeuaHNsC/BJLuXHGgJI+Ntr7JDvIOFbLT7DY
    mUBhBO2r0kX1OOns1pl23T+nFN5Nsj/g3gQn5mqC1kRCx5oUBiR+LRkP/Sf8kP9zr1CAtU
    YQgng6XDF9ZMgHiiiI0suAUPa5SntTvrkyvQ5NZujFbJk4g9PnDy/n80Oto1Xwq2sPT6Bj
    QBY+Nob+F/IOhK6EgJL3TLMADqcJpz5sOwBMn4Hk0fRJ7dZqqP610m5blSHGRdgYDoSV9G
    wQU7QQaQHUknyI63VEh5zkb1dkCgNgbgqSYgnDW+a/485j/cTmpH1c2sC4bg
X-ME-Proxy: <xmx:b1YVa8GwpQZXOe0075IArmfYwHDWtD5KZIRuMkrz6SjaTEWdF78Tkg>
    <xmx:b1YVa4JTBo2CpGLs465zppG0enoMehyAm0ZS8Y06GvXEgLIdIv72MQ>
    <xmx:b1YVa45jA7SSr3IPUxfNIQHJW8LbZwFpjttDD836PmM9CdRV1jqWgQ>
    <xmx:b1YVaxknkMkUEe7sC9kP73hV9VPn6yTXvaAeiPpbGnWbmaQnv_zhLQ>
    <xmx:b1YVa9SxK1SJ9YNx6vSycgJcCRg6Zndp8lxOlMaA85AxucZYZ2zxRiZp>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id BAD0DF60088; Sun,  6 Dec 2026 07:34:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AOpDtXLsHCTR
Date: Sun, 06 Dec 2026 07:34:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796557165.1.218.0@kernel.org>
In-Reply-To: <axVANhbORkGcrITl@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org> <axQsx5oQQZVvd39o@redhat.com>
 <axVANhbORkGcrITl@redhat.com>
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 83FD64000F
X-Rspamd-Server: rspam03
X-Stat-Signature: mrgsmokcowi8xb7g3381xyogiamw46bc
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796560497-53801
X-HE-Meta: U2FsdGVkX18Je/exUjJnSNa3pOi5Mw7cgtg9qzFEbQ3PR5Lqv0a+8KhbV6rtN34L/mGnGUKhzh9kaX1KRPcjBAozfoH7XQp5WqRL90cx1+k6T2jChFTIdW8lSyBuUWPBNvDCZ4HRsc93HjI02h53BY9X+fzXFjPdSyaU86vuFFuvnC7UtzvX4uVpKhKLxC85dsJY1XA12lcbqGzYiIEFWrh9Wf8kYyt3glW48JJj9jEIxWefQaPZZVGFeGFPClITaGcyZauFcP3SfIlJlav8Z8nhUP1K8iDRdue8yRAvO8+Zsw/mbke8ZBbjiAnb1SWHb5fhO5xes5jZD+lSMZ1Lka7eQIV5e3p++a4MtboDRfqdqzLs+b5JpNZeghOaQKr1UYnMwAj6nr/GMJT0t6t6WMIJIvnEv4ILmMtXoRevJlxNiY1BwCGcMpl/IQCWjm0+Qx0FNjx05fg98zdon+DFzUfwMlaVtwIGBSfwbeq6EUMFVFpPVQbxaB+DUEc0UeQxzq+dCT1K6c4+QGe3NiTSPnmGr8Aia96KyovGlXBRMymoEFwFzAz4kzU25el6pSf9in9CJ7OsJFTldtt2ZzWESiUkguLt1lFccN3Y1rBSwl9Agl2W9/nN9UQkCr+kTrcNXOa2iyvA/AOAmpGhGvIFZyTKBC62Ocz4dNN773AvDnA7Z7VpjvGpZ3Dc9d5Q7Nd3mQjpSuiLNXLdLQ9km5Ld2y5dA/Or7tBnQ2JYnTaywEnEPuH9e0dTvQrjL84cea/Khykr3KeaNLPK6T/RXm+Ng5muwWwTk61ihx3CzMacsbPi0uyDGr5Zz9D05lhbr/XfkvXNuDApnWCxEj9V2s0m+d/PnwdTsOrD94/ROgQcOcFvsZpVP2YzoLSHG0lejiqPMx6wrCC9pIzD1PYDqBF0fjvEv90hKVlUb2B/4fJHVo9L1mYJWaAzq3v1nS0VjjZfbIVke2p1CcZiMYBMiVh
 hCHTPpSG
 H3QCUwnQCXFDKKylwyPkmAYPJQWr52r35EUYw29Xf3cYTlK895RnmaJhTZeLjvN/lMh3PgIBi98tP26dmEDeT3cZhcNw567QWUOG/9QpuNsCI1bWMM9xhKd93ctjvR7GSB+5L2s8y9VOymaog7fgqHKrvjYABOQCnlhO8zfqb/I/kDxeK1ESyzb5ccF9ZQUEk7RLO7WuYEtjOgZJh9fabIgTdaySEL0l0ARamu20UeZGQjRtLCK91r9FX5qzVXPMoKmulVSq1T75cNVyCyTOWa92KscA01rt+kt5YoMfBDqTVVpkgpKLXy7+llZm14nnRcgzW3FdoEqMpv7k1Jad9TgtutKQ5PZanEmAxe+jZrk2bLHYpQG1VQOhyYN+xww4I4wi+vQT2MurlUcl+kLb6JswZlO+3lBoDbP8j2d1TNTaIIDvLwoNMwtGj0KpZtZRnhcqfVGbOcgt06IkvkCpVUfGEclDCQdwHSbTOfisL38ITmSbCMYthY4zTJzHxVewkffdkqogIcOPqvhFNd6EcZ8IZ9sPb/Jtm4t9A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026, at 6:00 AM, Oleg Nesterov wrote:
> OK, this won't work if somebody increments signal->sigcnt, but probably
> __put_task_struct() can check tsk == tsk->signal->group_leader before
> put_signal_struct(). Still not sure...

The last put_signal_struct() frees the leader, so others can hold a sigcnt
too.  The end of free_task() becomes:

	if (tsk != sig->group_leader)
		free_task_struct(tsk);
	put_signal_struct(sig);

The bots tested this out and didn't find problems.

The catch is that BPF programs can still reach the leader in the meantime, so
its ->cgroups, ->exec_state and ->bpf_storage can't be left stale any more.
With those fixed, it's shorter than this patch, bacct_add_tsk() doesn't need
pid_alive(), and the pidfd, ptrace and cgroup selftests work as before, with
KASAN.

-chris

