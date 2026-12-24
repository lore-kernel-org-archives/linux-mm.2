Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84320606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 04:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MzbOEa/r
Received: by kanga.kvack.org (Postfix)
	id 792056B00EF; Wed, 23 Dec 2026 23:23:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 743BA6B05B0; Wed, 23 Dec 2026 23:23:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65B4F6B05B2; Wed, 23 Dec 2026 23:23:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DCFBA6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:23:31 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 451E2A0AB5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:23:31 +0000 (UTC)
X-FDA: 85577582622.10.26BA964
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2241C100009
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 04:23:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="MzbOEa/r";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf05.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798086208;
	b=rgOQFJYlwXHbQeyDJuAHQy5MnYCD4geDHbZcFsZyFOxpcsA4QfWLUijwjDAi84mcB9j9BY
	zFtE/36i1jQGuIPXpEnPkvKswFLpqnbFFVmzh5hxkYYPoFFXLqzMQjtjtcnDEgrIPfhSfY
	UG5TFcDdYM+zQHqjLLMX7SFpvMWJ1zM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798086208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZxM2n6Pwic96YZxYtotD8HJy8TiCfThVG6I3751Aing=;
	b=413v/2lc8HIOAoFVM+BYJUTbYxTATrK6/leUzabStw8gKKZaUvBSg7M3lu06loW/qDA/Op
	fPcT0CVZHn09etFYHevvJ1TD20lyO2ACKl60ckiazWalUkfkXWPyxnYKXMqciygzud3UgU
	7fZ4uuev/ijJC/IwXJzUbFyHhTWEEcc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="MzbOEa/r";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf05.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZxM2n6Pwic96YZxYtotD8HJy8TiCfThVG6I3751Aing=;
  b=MzbOEa/ryCm9iJ12JZxx5wb7Wl1t2k/u3+xgLG5TZHsiWtNdbkMKAvAQ
   Hx6i+fmnodiR5fzwseF1in1MfyrJPpaaWxi6r0kyoYNhrVhtsz4wV4Fz+
   uj3L2B7qS0NCv7n3ueY28E48cf6CV5aVEq3Xuv8XuiQYlykk2pAY42zPf
   4=;
X-CSE-ConnectionGUID: UeORU7gpQi6C6lzgg/38Pg==
X-CSE-MsgGUID: isOXBUR4TmSn9chZ96khFQ==
X-IronPort-AV: E=Sophos;i="6.29,123,1794870000"; 
   d="scan'208";a="311810566"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:23:22 +0100
Message-ID: <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>
Date: Thu, 24 Dec 2026 05:23:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime
 at exit
To: Frederic Weisbecker <frederic@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 David Hildenbrand <david@kernel.org>, Rik van Riel <riel@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Frederic Weisbecker <fweisbec@gmail.com>,
 Wanpeng Li <wanpeng.li@hotmail.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
 <ayv_8S2TCUD67xbA@localhost.localdomain>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayv_8S2TCUD67xbA@localhost.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2241C100009
X-Stat-Signature: u74cedjf98g4c7jes6pmmxhty4gsjyxp
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798086205-183641
X-HE-Meta: U2FsdGVkX18vpl5FIJG9hKWFhROSquCLO2EueJpkzp7G6/l94VlHatOKWLNAuQ4qdw8fM/PHJEoileG/85g0HB/BItIXSw4KVGV3N6DNiGSDQaCkiBZcuzUmcuASW/0b+3Ly61apjotbeE3pvp/FDvrFuvQZtDIO8PBQHuCjuJmF6s8hM8nWDZcXK3xv0K0pW6hGgMD5m8YnOeFHaJ8TPQfSRyQyEAw1pAcuKQ8ypeCwj8XKNL1c4gH0IMdByrd018b8i6jcMnWLRKM8VS7EM9XIO3PKWgRTReNr4tYYqxsqZyd2PzrBpSMTEhm1qypUsi0+keoz154j9Sw3KEbTUYEE9C0mK8MYvEXiBE8peu3Sy/i2mJ3S32PDIpzJ2lV8/JEl9HtQWHbJzRJdAAnhCaSYrxYAMntLSwpIdden705BNHJub0OnsXlCVqL+V5bzh2W54hHYY5VR2rs9qWo9ZHQDw8mDzpzLlhnwhIXLU+6PAp3152gNs9/mThdbe06C74KRzIakqg/Z2n9F0OajKiAGz8G3qkQVRLlKrXV1/ASRiNVl7UrtNOq3yopxp/Eno49Fvc8tM3a0PJe+IV4HKC6aVwpAh5fmJD4JUDm0QL/SePWX4hip1HlXgJYcCzbNikw6fpHgYlUvwiNlMbD8yvOMMSNnFqByrpv+vKaZqoNMedZfxRhP2/MeDNVWxLPv0aCbUt9IxqeEKHv/Gs/VY1qCMBeV8A9V2HcdvIPuOFmF2d6FAxMh6u4HDBGtuZPRSU0w99a/OlhmSHyOs8WifdrRZqE8hE/okskFcF1C60bqrZEh2kLTR8GLErjjBxaHizq9PvJNMeAeSjxjpTLd63UmPeCKQrOr5IFvoutNO6kIKA4qprvLGaNQGfFhPMpKT9kotsk3rUPdDbCnWsbBiT7vA7XDsRoB9zc+MS8EDMIbujGOxqG9xj3BeTuDUNC0NPH7TS2XtdOva5YYZdh
 lnqZXFv8
 OlC2bcOUGlMdcTmGnaEFljBzrStz02wsmdFH9Eh2FQPOSFoooIhMH7Q/VGzI3WSaKhsyLH2GHQTAVf9LWRB2dk2//3yalB7OSo6Q7oDlT+VnipL1LDToswmOShC9vVScd0wbWbXQzGYKWHBOPF+NJ7kjaCXPjDlhjXBpL/A9FVHZKjd18H+NjiPQbnJsmNDEiFbGUgrc6o9xn25P75Hoa/5bTXZt/+kv69cBZNU9zad6HhtTg+KN4UFjCd5dzeNFawbewdmAYyBcJyyq+rxNM7rWeUBAiYQblg2lko9sZ8d4Qn47rsbkDsNbBq9oqBlHl4KTS91vsMHmfhEYA75RFHIDAc9Jkr4gCjyMGoKK8YAb6BZVmZeeO5tJgk0f/PnnuWvGTjr/2xj08v2d84L34dNMR7yCTv/Kh15XL0NEov9sE+Rw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frederic,



On 2026/12/23 18:08, Frederic Weisbecker wrote:
> Le Wed, Dec 23, 2026 at 02:18:32PM +0100, Keisuke Nishimura a écrit :
>> With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
>> task_cputime() then only adds the pending system time, so the pending
>> user time of an exiting thread is lost from the thread group's utime.
>>
>> Flush pending user and guest vtime in do_exit(). The task does not return
>> to userspace, so only system time can become pending after this.
>>
>> This bug was found with the help of verification and testing. I used
>> coding agents to help write this patch.
>>
>> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
>> ---
>> v2:
>> - New patch.
>> ---
>>   include/linux/vtime.h  |  2 ++
>>   kernel/exit.c          |  2 ++
>>   kernel/sched/cputime.c | 23 +++++++++++++++++++++++
>>   3 files changed, 27 insertions(+)
>>
>> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
>> index 82825e775499..82a27f9d951a 100644
>> --- a/include/linux/vtime.h
>> +++ b/include/linux/vtime.h
>> @@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
>>   extern void vtime_guest_enter(struct task_struct *tsk);
>>   extern void vtime_guest_exit(struct task_struct *tsk);
>>   extern void vtime_init_idle(struct task_struct *tsk, int cpu);
>> +extern void vtime_exit_task(struct task_struct *tsk);
>>   #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
>>   static inline void vtime_user_enter(struct task_struct *tsk) { }
>>   static inline void vtime_user_exit(struct task_struct *tsk) { }
>>   static inline void vtime_guest_enter(struct task_struct *tsk) { }
>>   static inline void vtime_guest_exit(struct task_struct *tsk) { }
>>   static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
>> +static inline void vtime_exit_task(struct task_struct *tsk) { }
>>   #endif
>>   
>>   static inline bool vtime_generic_enabled_cpu(int cpu)
>> diff --git a/kernel/exit.c b/kernel/exit.c
>> index d5e7bc2af804..125b1923a074 100644
>> --- a/kernel/exit.c
>> +++ b/kernel/exit.c
>> @@ -71,6 +71,7 @@
>>   #include <linux/unwind_deferred.h>
>>   #include <linux/uaccess.h>
>>   #include <linux/pidfs.h>
>> +#include <linux/vtime.h>
>>   
>>   #include <uapi/linux/wait.h>
>>   
>> @@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
>>   
>>   	seccomp_filter_release(tsk);
>>   
>> +	vtime_exit_task(tsk);
>>   	acct_update_integrals(tsk);
>>   	group_dead = atomic_dec_and_test(&tsk->signal->live);
>>   	if (group_dead) {
>> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
>> index 822c55a5e4a0..8241fb37df0d 100644
>> --- a/kernel/sched/cputime.c
>> +++ b/kernel/sched/cputime.c
>> @@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
>>   	write_seqcount_end(&vtime->seqcount);
>>   }
>>   
>> +/*
>> + * Flush the pending user and guest time of the exiting current task. It does
>> + * not return to userspace, so only system time can become pending after this.
>> + */
>> +void vtime_exit_task(struct task_struct *tsk)
>> +{
>> +	struct vtime *vtime = &tsk->vtime;
>> +	unsigned long flags;
>> +
>> +	local_irq_save(flags);
>> +	write_seqcount_begin(&vtime->seqcount);
>> +	if (vtime->utime) {
>> +		account_user_time(tsk, vtime->utime);
>> +		vtime->utime = 0;
>> +	}
>> +	if (vtime->gtime) {
>> +		account_guest_time(tsk, vtime->gtime);
>> +		vtime->gtime = 0;
>> +	}
>> +	write_seqcount_end(&vtime->seqcount);
>> +	local_irq_restore(flags);
>> +}
> 
> How about this instead?


Thanks, I like this approach.

My concern is that it could extend an existing double-accounting bug: 
when a process-wide POSIX CPU timer starts, cputime_atomic is 
synchronized with thread_group_cputime(), which includes pending vtime. 
When the accumulated vtime reaches TICK_NSEC, the flush adds the already 
counted time to cputime_atomic again. Currently, this only affects 
pending time included for the current vtime state of running tasks. With 
this change, it would also affect VTIME_INACTIVE tasks and pending time 
from other states.

I plan to send a fix for the root cause (probably early next year). I 
will include your change in that version.

Also,  maybe utime should include vtime->gtime?

     *utime = t->utime + vtime->utime + vtime->gtime;

Best,
Keisuke

> 
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 17f3cbd5d403..20d84ad2cf17 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1045,9 +1045,9 @@ u64 task_gtime(struct task_struct *t)
>   	do {
>   		seq = read_seqcount_begin(&vtime->seqcount);
>   
> -		gtime = t->gtime;
> +		gtime = t->gtime + vtime->gtime;
>   		if (vtime->state == VTIME_GUEST)
> -			gtime += vtime->gtime + vtime_delta(vtime);
> +			gtime += vtime_delta(vtime);
>   
>   	} while (read_seqcount_retry(&vtime->seqcount, seq));
>   
> @@ -1076,8 +1076,8 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
>   		ret = false;
>   		seq = read_seqcount_begin(&vtime->seqcount);
>   
> -		*utime = t->utime;
> -		*stime = t->stime;
> +		*utime = t->utime + vtime->utime;
> +		*stime = t->stime + vtime->stime;
>   
>   		/* Task is sleeping or idle, nothing to add */
>   		if (vtime->state < VTIME_SYS)
> @@ -1091,9 +1091,9 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
>   		 * add pending nohz time to the right place.
>   		 */
>   		if (vtime->state == VTIME_SYS)
> -			*stime += vtime->stime + delta;
> +			*stime += delta;
>   		else
> -			*utime += vtime->utime + delta;
> +			*utime += delta;
>   	} while (read_seqcount_retry(&vtime->seqcount, seq));
>   
>   	return ret;
> 


