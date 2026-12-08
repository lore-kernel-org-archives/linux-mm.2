Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7B2D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/1yvqWq
Received: by kanga.kvack.org (Postfix)
	id B7B9E6B05B1; Tue,  8 Dec 2026 16:41:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2BD26B05B3; Tue,  8 Dec 2026 16:41:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1B666B05B4; Tue,  8 Dec 2026 16:41:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8268A6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:41:27 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 17CC74021A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:41:27 +0000 (UTC)
X-FDA: 85522137414.11.7D18C58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6324A4000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:41:25 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/1yvqWq";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796766085;
	b=Hoc3MiHwV7bSm0aL0oo9golsrQu4L1nszCqHPJ9lmK83KUcXC0KwiwYBdNkjmsxlZV4+LS
	pbt9uFHu2hCzMWzVwtR1GaPDbtBDWdgoMiHd2EOlQEWNJMhKRxDnQ5quUsOGYTUiFpHfgg
	kq5NGCzp9tnLGdATZN0Dum090P7wE6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796766085;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cwBDpLT0agowKb6z1Eqnm3JtiGvnEQeTGkLxycEGKtU=;
	b=Na1Zne9ewFdNNHk/luAgHzrOXG2qlzWSXYGRG01ZzpYQb84ZeqerEsqQDIcbsh8fy5mjNA
	e1G9xk5MOEdJ18Ylhj3AU743vMLXjRf5Zm1YAEIXYlLJ/AnJyAMiIkv7MJ01RM3Wfs4xKs
	bPwB/bap8mOFwEaWCGzJdLA+0EXOCGA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/1yvqWq";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D31645285;
	Tue,  8 Dec 2026 21:41:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DA71F0092B;
	Tue,  8 Dec 2026 21:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766084;
	bh=cwBDpLT0agowKb6z1Eqnm3JtiGvnEQeTGkLxycEGKtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/1yvqWqoOXPs24MstFyHZBnQcXqv2O5t3k2kwtEWoyszMLjmPzOp+xfay9C03TGq
	 Z2FlyVw9BDRnPctH9a0esFPvCVIzkb+a0a2lo+VXtKShkuJBjxhbkA2OymnSZ5nYEH
	 VWwlXOZNlymNwFky5tXK9Bl9ZqcpYggrdNqLXWtc5fMYn2KNLmuVThTZRXy3Kfl6cJ
	 7CdB70Sryrf61E7VdpcPNasKF6jYAt6gXhfpU7iZntW9Q2Whq2eQh1J6fPsVJfgtHR
	 sn0LivpTY9ksVpC2BEsRaFtD2BJHO2HZNfo6GYDvGGGMAZhLSZ7eq47ZPqnOVDKouS
	 S5JL+zphnQSnw==
Message-ID: <sashiko-outbox-257540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 3/7] tsacct: don't read the leader of a
 reaped thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org, sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-4-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
 <20261208195337.14861-4-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:41:22 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: eybjkpn1na8pjbhod9j4hs5z63qfwio1
X-Rspamd-Queue-Id: 6324A4000E
X-HE-Tag: 1796766085-621127
X-HE-Meta: U2FsdGVkX18ves2o4wzo0GbffPPYEl4ViyEVbvE2QXwM//w6y22IvYTFQxjB8lQKjcqjrCBn5NG7mInj9aU8VuL9KbAcrhaW4Hh8ouMWDBwESWtP7Ai9ylxlk+14dmkM6jT4O26viEJLwxlm0cYnDjfh3+hMUMpKHbQ2XiuXtMmVY1SPCRvD93Dl6g0hVkguU3R3jkzTfSYknzz5Da3lX+DzVgbGGY6gcBIf4BQAZUjyzsoFKUITUQ1fkiNo3GUjEiiox51Tsabb3V5WQnxZ6lJkbKLiMI/wJLcI324CRiGRoM1spCTRlpuXTdhSyT2bfxK0/j/sWb8KiawYkb0TF6mplzMXYJumzm8pfmBKY6ALjLr1fn/il12XW4QHa4FcMbBwbbt2mplv9vy5zNJYvTE9j799ClVdci73J5Gvc0kwiBcuvvhsUjsr+q0bX4xalVkXkJxzH7FnLpyF4tG29dN2jVIt7eg6j71YXOiKcLmMddOEE5vK6EgHVrTZ0tTN/Ye72sKZnx2WrUAjw1hImudrhltL637LDRY5AvKjzvHoVoLI72eUXZeatbL4TgUSPLxBHvnrva1zC3cPu/nwfIaNLQxfw4VlXo6WZfHUEF7YAJjgHsirzvKrzBLbtYTnDzc/80rCVLyIVcToPNP0sRh3ybGzysH2ObxY94aW0UkqJGsbhfvk6zL0hvmAZImcvPYPbJppfUQBIId2F0ltztqrq/gvsYiNwH/+7xlH54EjOoW9lesagxRdf2VipL/OmBTmjBfn7Rhi9STnxgjcg5JyKXHfreHJR1AHIsPgwpiSYuMME/fXIWnfQ1L0Wj9HneJcSW3C4XvJ+NJ9pIOT4X3C5BOjdNdXpr07XbZU0RaqkrNpOxtoE5reEDfN+yZedw3/LmQTjz+//4vcP0NwdLxNLEOL5fHlT2MQjDZOfYpo61h4CaQLq6BbofSW68H5HsScySEl1mquc7icLSu
 lIBQne39
 Aypk19/aKKzvtSSpaqtPWTtRIwyfI+AcSitnvi6IeGEMGArDIoZpeg5CkY3CbAEUTiYdxmhjJLXcNM3h00N30k06DpoxRuAGOhbCFRu9vIsNyaU0PJYVzmUv/bABpR5IMOtvxVIFcuRuG5/ImQpdNIIBtXVMBXsVGqKa1ab31/9nk0R8A5/FDmYx2Ugx0a0Qf+nBg/4AVLW4alJjRFkLJuZRTuH429Z2QBAZavFVH9Bj6Jfb+Evd43uT2qoqlVHVv5v0fte6CjLPzhMIgeZlsEFcU7MHwYPx9jXvlsZ/qXia6dseR7j5eT4P311Cc/f6tDI6bUTdOv00RJXwLKkPfycgtMhT+doeBlaLXhkbn29gKZMxr+Fspjn+0PXV5KBL75LbnGtK2iN10gfpUD70AEI7+n6ETEjZbdyyJrJn+PdhQv6EGK4ZVN631hXqai9hNK9/ddZOWdqFnsyVona14v/IBKjsd+HM3oozxWKugYh8sfe5zC30hcIK8Dl78/rCVJrbTh+B4zIIG4GE0mL7ud+DWANqw7EDeeiu73AmNM9V9rfCaIGzm64krwCx3cS2pJpO+E4j7tW5kybfiFhb9GaGiatC+y1eLHzr2OjJaDMU7Z6cCerHPi6lvBbs+jTEJ7S9kULc4d2fIF8MuRfo3c1Q66alc5u+CaL34nsyb6lQO9/DfOPpevprhDCcv4FNbjj/EwurmhyR28OBJe2W7i0XajQ3S4rGhXqcffrXYgchE4r9gWwRAuKusxF8KNMEgJzLGEDSWyT/TkbGLoGdx5B0rTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tsacct: unmarked RCU read of group_leader in bacct_add_tsk()
--

commit 7d8cdb7c70009185e79e5895fd1ae1fe7e2d8ee5
Author: Chris Mason <mason@kernel.org>

tsacct: don't read the leader of a reaped thread

This commit wraps reading tsk->group_leader->start_time in bacct_add_tsk()
with rcu_read_lock() and falls back to tsk->start_time when pid_alive(tsk)
is false.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..d8e941674fb13 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
> =20
>  	/* calculate task elapsed time in nsec */
>  	now_ns =3D ktime_get_ns();
> -	/* store whole group time first */
> -	delta =3D now_ns - tsk->group_leader->start_time;
> +	/* store whole group time first, or tsk's own if it's been released */
> +	rcu_read_lock();
> +	delta =3D now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_ti=
me;
> +	rcu_read_unlock();

[Severity: Medium]
Can this unmarked load of tsk->group_leader race with de_thread()?

fill_stats_for_pid() calls bacct_add_tsk() without tasklist_lock.
Concurrently, when a non-leader thread calls execve(), de_thread() updates
tsk->group_leader and leader->group_leader with plain stores under
write_lock_irq(&tasklist_lock) while pid_alive() is still true for both:

CPU0                                CPU1
fill_stats_for_pid()                de_thread()
  ...                                 write_lock_irq(&tasklist_lock)
  bacct_add_tsk()                     ...
    rcu_read_lock()
    pid_alive(tsk) /* true */
    tsk->group_leader->start_time     tsk->group_leader =3D tsk <-- data ra=
ce

write_lock_irq(&tasklist_lock) does not exclude rcu_read_lock() readers, so
this is a data race on a dereferenced pointer.  Without marked accesses, the
compiler can tear or refetch the pointer before reading ->start_time, and
weakly ordered architectures lack address-dependency ordering.

Reading tsk->group_leader with READ_ONCE() paired with WRITE_ONCE() in
de_thread() (or annotating group_leader with __rcu like real_parent) would
close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208195337.1486=
1-1-mason@kernel.org?part=3D3

