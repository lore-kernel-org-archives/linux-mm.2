Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61697606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyGo/mO3
Received: by kanga.kvack.org (Postfix)
	id 2B7536B05B0; Wed, 23 Dec 2026 12:08:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 268486B05B2; Wed, 23 Dec 2026 12:08:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 130DB6B05B3; Wed, 23 Dec 2026 12:08:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DEEC66B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:08:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 34DEB40519
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:08:10 +0000 (UTC)
X-FDA: 85575880740.17.DA6575D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 869DB140011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:08:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="eyGo/mO3";
	spf=pass (imf23.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798045686;
	b=IIeCcqHEO2P4QGHH/zCupiqCkzQRZ/EvOPqruR7IeFvg/Hw7hvoG13X38dD6FiOhrTgbLg
	ldiwPF1UD7wTlMlRjWwiwx4rEZQxUJ6rzsgW9GKVmGlUQS1xLMhHruf1S44P7SNF9I3qLV
	eVRbubEp34LDT5+lT53NfNz1qziTSrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798045686;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uq5AHQ8oxEXZ78gMWLPU9+Sx4QQnXaTPve3y7uQq8tE=;
	b=nK45OlScmUCqYRgGHm+j5VnuAnri+sHXxv4fk24e44K+/1q+9sevLga7581aqrEvK6NA8/
	3ah6IWNNppQVotCBI2nvKhTCBMT0qOAyPUcIkmKoPXj9cps/Y648EU09/8ujtWMATzLFxJ
	pjfgxm6dKsQFKYnRiIcdpLmJHhxQywE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="eyGo/mO3";
	spf=pass (imf23.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6E7F4028A;
	Wed, 23 Dec 2026 17:08:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9C11F000DA;
	Wed, 23 Dec 2026 17:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045684;
	bh=uq5AHQ8oxEXZ78gMWLPU9+Sx4QQnXaTPve3y7uQq8tE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eyGo/mO3LTjG2feK7te2W25IWAik6oKk5yZ/L2hEmxObg6clzg7ZiqFvay5u3qjS0
	 TLmJImFeGI9D2TChcwf8x7NL1rGZlItgt6RIi1e7oirclfDeVUvMGemkQqKgYTLbKK
	 /Lh97tytiHrN4K/Tvx0dy9PGx6LbZ372UMoX/iI2fO4sNK1SzRo51M/EZ4shFkmsH0
	 5fVHeBG4QkbZEmYihgzbOsHMpJ4D5WIkJdAFnpqLkPyYzsa9M4R2A4Eqf1Q6V++XQ4
	 CMYWf+EJRoln1Q6x9MxV1yTOcK+0BzOk04TbhEeBuUG/zpPX1aPOSkN/80lS0KAZbS
	 xOU412Z1Ct5+A==
Date: Wed, 23 Dec 2026 18:08:01 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime
 at exit
Message-ID: <ayv_8S2TCUD67xbA@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-3-keisuke.nishimura@inria.fr>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 869DB140011
X-Stat-Signature: w9wn1yyaztigyxkinuguci7nmb5ru13u
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798045685-75878
X-HE-Meta: U2FsdGVkX18bEFTxSluxpgMOBuJtbOluLXNh9xlZ21e8Xs5FjPx6G9DYsr2VvjU5uW2zMLOT4SnUdN+SEgRETtY0PD6f0whL+GEAs8OYnw2xHuxF+QLE2A2vdQbhjWJ5roYVCq7+w5EmFUo9qmpHQrc9iyhiNWziy2cn2rw8spQBAOlvEkjT1v8nUmlMrvnxyxcIDBmuaJDbEA8A0n/LCu2suAJMJpYZnOCGbBnBD6z/RAVEHO/rUbhhhOMuiYuXkLXJCxAx1c4sPTpR5EIgdj9EWG2fBUlvtJIvypxQB8oc//nUIv5aRiY2TC1tdUpKwu/guYxPELCgXyH0KxHWze2Z9R+j2kbtkVvpnh2WrYK36OKqt5333wJGHwC4a2A1JNus1JN8jLe77C9G8+6ZVx9bnUwt7zSzgTXXfBd2h4G6PnakjRW2qBb8IhY2Bb/Qv639hLRGhXAYcOR/Whjq4DHcqZpXlQnmtYiDEPMwEs9/0ghAEaTBRdUXSNKPvV9k0+bRy+TOgcy+QSJpGnJVocYCmPZaVspX4IhZ7pQ0UFhn4v3Ei7W3UA6a2t3H3+c81jlfwSNfSAGybRYKIL1yV7mZmGhpRUH7XW1NJ9S3fAaLih/vE49xyDl1RLIsTnWeF5vHzrsqB2IqE0K0/E3ZBG1MIf9SyNn5b0huQ5t6JNpR0mVJKIoV9wUEAnrqrpvz3l4at8EgbOITZspYN3k/eZZCGwZsIAD8g3O0D1G4YjHCJwQNh48nW1bX2qXnjin/G5eEeWcBZ2QR/E2+2tUZgWSdkZTjnaQwximV94y485J9CAtfOUEqAnYSEP+USW0sY+DWm2KJaDKknxvvt2jr8ypt34ESoHoBo+pucev/i3yCnu+cV0FqPmhaC0kkXHblZJ6WCX9n12iUNeAYEK1v9OVLiWI8W2H7jQ5yv30PIrNWWZWIvKXc4oHDegzH9G4Sh0Otvr/fHqPgZv5wm8J
 Hf5Grs5k
 IGLv/gYLZf1JG3VZJbOGan9j2Mc17bvepueT3+BUhzr5F/kcXJaXv9xIZI1ViNnBJYjrOpGuEAodpbavYqFiLSAzdTQ7LYOGbKYyDSK7MbfePeVqx5LAabPqrW9rXb4iKeSo2FjhGd1RY5ZVOARTYnoap1RC3oSR8PApI14VXKnjJRBRpxukF5TQu4kYkzssyI6+CswKwJSwM3XAxECcbhRjpOmdsqkTeymq/6o9KBRtT2KkoalCaylYyq0+hURto9olAILZnJKeMMIIJ2JSLW+v8Ce0bIDnw7BqFzH6cZZHeT2oXuA6ZNIfL7oNk5vvacvzRp7k7MSSvxPQ07qLKjBgYT6AGRKSFVqMTjc8uiUIAVXToruWOIH7ttSUIc62sAV50AOaCFibnyuDraQvqhunDaK5hzCS6SgrDHTuyak1i5YPTVP40qwy2fR2fFRQg9g1fWjNrHk5F8UmyHcb6Z0j5Vw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Wed, Dec 23, 2026 at 02:18:32PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
> task_cputime() then only adds the pending system time, so the pending
> user time of an exiting thread is lost from the thread group's utime.
> 
> Flush pending user and guest vtime in do_exit(). The task does not return
> to userspace, so only system time can become pending after this.
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
> v2:
> - New patch.
> ---
>  include/linux/vtime.h  |  2 ++
>  kernel/exit.c          |  2 ++
>  kernel/sched/cputime.c | 23 +++++++++++++++++++++++
>  3 files changed, 27 insertions(+)
> 
> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> index 82825e775499..82a27f9d951a 100644
> --- a/include/linux/vtime.h
> +++ b/include/linux/vtime.h
> @@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
>  extern void vtime_guest_enter(struct task_struct *tsk);
>  extern void vtime_guest_exit(struct task_struct *tsk);
>  extern void vtime_init_idle(struct task_struct *tsk, int cpu);
> +extern void vtime_exit_task(struct task_struct *tsk);
>  #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
>  static inline void vtime_user_enter(struct task_struct *tsk) { }
>  static inline void vtime_user_exit(struct task_struct *tsk) { }
>  static inline void vtime_guest_enter(struct task_struct *tsk) { }
>  static inline void vtime_guest_exit(struct task_struct *tsk) { }
>  static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
> +static inline void vtime_exit_task(struct task_struct *tsk) { }
>  #endif
>  
>  static inline bool vtime_generic_enabled_cpu(int cpu)
> diff --git a/kernel/exit.c b/kernel/exit.c
> index d5e7bc2af804..125b1923a074 100644
> --- a/kernel/exit.c
> +++ b/kernel/exit.c
> @@ -71,6 +71,7 @@
>  #include <linux/unwind_deferred.h>
>  #include <linux/uaccess.h>
>  #include <linux/pidfs.h>
> +#include <linux/vtime.h>
>  
>  #include <uapi/linux/wait.h>
>  
> @@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
>  
>  	seccomp_filter_release(tsk);
>  
> +	vtime_exit_task(tsk);
>  	acct_update_integrals(tsk);
>  	group_dead = atomic_dec_and_test(&tsk->signal->live);
>  	if (group_dead) {
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 822c55a5e4a0..8241fb37df0d 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
>  	write_seqcount_end(&vtime->seqcount);
>  }
>  
> +/*
> + * Flush the pending user and guest time of the exiting current task. It does
> + * not return to userspace, so only system time can become pending after this.
> + */
> +void vtime_exit_task(struct task_struct *tsk)
> +{
> +	struct vtime *vtime = &tsk->vtime;
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	write_seqcount_begin(&vtime->seqcount);
> +	if (vtime->utime) {
> +		account_user_time(tsk, vtime->utime);
> +		vtime->utime = 0;
> +	}
> +	if (vtime->gtime) {
> +		account_guest_time(tsk, vtime->gtime);
> +		vtime->gtime = 0;
> +	}
> +	write_seqcount_end(&vtime->seqcount);
> +	local_irq_restore(flags);
> +}

How about this instead?

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..20d84ad2cf17 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1045,9 +1045,9 @@ u64 task_gtime(struct task_struct *t)
 	do {
 		seq = read_seqcount_begin(&vtime->seqcount);
 
-		gtime = t->gtime;
+		gtime = t->gtime + vtime->gtime;
 		if (vtime->state == VTIME_GUEST)
-			gtime += vtime->gtime + vtime_delta(vtime);
+			gtime += vtime_delta(vtime);
 
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
@@ -1076,8 +1076,8 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
 		ret = false;
 		seq = read_seqcount_begin(&vtime->seqcount);
 
-		*utime = t->utime;
-		*stime = t->stime;
+		*utime = t->utime + vtime->utime;
+		*stime = t->stime + vtime->stime;
 
 		/* Task is sleeping or idle, nothing to add */
 		if (vtime->state < VTIME_SYS)
@@ -1091,9 +1091,9 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
 		 * add pending nohz time to the right place.
 		 */
 		if (vtime->state == VTIME_SYS)
-			*stime += vtime->stime + delta;
+			*stime += delta;
 		else
-			*utime += vtime->utime + delta;
+			*utime += delta;
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
 	return ret;

-- 
Frederic Weisbecker
SUSE Labs

