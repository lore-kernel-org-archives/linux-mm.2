Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31DFD606A338
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XGPEaE+w
Received: by kanga.kvack.org (Postfix)
	id 56C186B062E; Wed,  2 Dec 2026 03:56:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 542DD6B062F; Wed,  2 Dec 2026 03:56:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40B0C6B0630; Wed,  2 Dec 2026 03:56:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C59526B062E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:56:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 195F8C0236
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:56:57 +0000 (UTC)
X-FDA: 85498438074.13.81B20A2
Received: from mta0.migadu.com (out-201.mta0.migadu.com [91.218.175.201])
	by imf14.hostedemail.com (Postfix) with ESMTP id B2C9910000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XGPEaE+w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.201 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201815;
	b=HbwX+l8xk+VZRYoRUW6cfRGAQGiahDKI3nmPhFjTcUnQ65vLbaShFrmkfzLA1iGMoIk7OE
	I+h9C+TVFo3hWQ9l+SZr2vaXVStv9sn6Ctzib6mHXpOzTy3fWbP8tN1NWTUgzN+vGZu8WT
	ZT+JaCurtXr/j2Lf3OgLkmFi0v41d3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EFqi8zUEYOBDhw1LW/q65ZlXnaWk/rCtcg24n3k5y08=;
	b=ZbeJSNbOcN+WeVDR60xeeH8eVDfleUqOAjcauGXoQPC9UGlNA87DpZIQmko9gABIFrmxGz
	gQeLTsz1lSS5jjM5TP7zZIzGPYa/HZciWsdJoVsgfDSiHuplMo9YhZSKTqXHJfOvUBKibo
	k9KeFfALmypA7yKPKH+FRXpAb30xtUQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XGPEaE+w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.201 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=5HG6WME14fsPnA9rhLNXbSGz2oLDpXzNuaf98+3YOaE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201813; v=1; x=1796806613;
 b=XGPEaE+wwoctbtZI2ImwLEBg2zc6Ph5UttCqTenHkdD0dOaCkI1d575X2a6jdOfF7ZqGopGo
 4sD9jDn43EFJePpx3/QEsDTez1bjVhZNWbocXg8WFROFBFOXsh7vTrujTbPqq6pb2xBEnCPaAoa
 vk1smd/MO+fc1BdKmn1MlURE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id bccf2a15e139ae63;
	Wed, 02 Dec 2026 08:56:52 +0000
X-Mizu-Trace-ID: bccf2a15e139ae63
X-Migadu-Flow: FLOW_OUT
Message-ID: <f1deab93-4259-402b-869b-50cedb555e2f@linux.dev>
Date: Wed, 2 Dec 2026 16:56:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/15] sched: introduce for_each_process_rculock and
 for_each_thread_rculock
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@suse.com>,
 "Paul E. McKenney" <paulmck@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Oleg Nesterov <oleg@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ye Liu <liuye@kylinos.cn>
Cc: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack3000@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>,
 SJ Park <sj@kernel.org>, Gregory Price <gourry@gourry.net>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 rcu@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org,
 rientjes@google.com, shakeel.butt@linux.dev, xu.xin16@zte.com.cn,
 chengming.zhou@linux.dev, will@kernel.org, boqun@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, urezki@gmail.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, tony.luck@intel.com, reinette.chatre@intel.com,
 x86@kernel.org, paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
 pavel@kernel.org, lance.yang@linux.dev, mhiramat@kernel.org,
 pmladek@suse.com, longman@redhat.com, mathieu.desnoyers@efficios.com,
 jiangshanlai@gmail.com, qiang.zhang@linux.dev, dietmar.eggemann@arm.com,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, mark.rutland@arm.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com
References: <20260921092101.89285-1-ye.liu@linux.dev>
 <7842535e-ae71-4de3-b16d-14d55b514df5@linux.dev>
Content-Language: en-US
From: Ye Liu <ye.liu@linux.dev>
In-Reply-To: <7842535e-ae71-4de3-b16d-14d55b514df5@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7q7i9w58u4ggqxnnon46tye5cgq3ppue
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B2C9910000C
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796201814-435305
X-HE-Meta: U2FsdGVkX188tbhGFSyJxmgxyNXKdYKIbLRcro2MpgR4y4MSvPlhuHxXlNnoOTl7LQzrjK9wVd0/DrCxQP1ZCdejGTNplr2pga8pJZtn1nR+SAgdFk1nqSWMlgWDH1eUanTOVA51cclG+DMXn2AnXAfz2dMVfWbW19B/6OOQawwuGxHqoqwPXYxI16S9BkUVGLCBfxGYjvnnUO8u+B8tkZyvJqAX9+338OTfWaWIROg/jdblj96cZH1LCJE6I7ZOQBqRVt2nvsKy++44Tequ3KZzXWcka18FQk+WjOg0feFBXYEUdMFiG8IK3YxueveBTDRndQq+vERzQ4+uJwHwYEA2+2dWxZpIkimaxAhBjklKAj2UBiSMn0Z8S7znP600MGg0XdMd0z86Yl1kxXqOEVYd3vwVnBLFW4DzDCp5A6y4t+7WEF1h5PCUv54E+wGpeMvWW7dkxc+oNucsAaTuRHrHrMNgCKDtH8PYH2Bpwiy7lLbGsoslgpJoxlgV/kYBCJ4m9plDQMeejMARWBv1bGMl+NkWciGBR/2udIz4di9/QDnaOQOayawgTLQlXmsngzy2N3RMw1C+u8U+TW/4WiYlqqovQ5PAsROulv70U06rrwm1T4ovjnyQd+ylLLCazjXCUFwKj5s40un9NM+4tzSQpRIbgXEC4iGZ0nfkyX+JvqezzsftBx5qycobLuXfGI1JnxH9sspt6kcS57ZM3mWVXhwnIb2Ci5X56awQRUo15eP5BvKwi+v5LahujS25++IEW3FrfDqNiVMbRso0a8buI8O/puu/u7oUqQnL8HuJ0Lo/kl8kz+Ov1X4zn9dWnFe8UnGsoJDzsWo2SZtq0EVGN8fF7d/+oy0NqLtfIYrTXueG8qU5EczAIPh+OCetqnqLRjjefadZE97k3XrX+uBLaxHd96t/1s8RN+M4mG71SzjDOdUC72fR7HE3t2qyu4KEQjINvAqpXeh6ipU
 3PJnxeWE
 Bb7hRAa8La34J0MRIrQ5IZDv+fX0RYlsHuY2eitPQDLmDAGVqV74Ose7E0Dcomlz2MmSY/rT5Fim7FQbEYBMXV6QUVfY3w6kUfsFs+JgAGMMo46tRcXqk2vBw8XQnFT4UJShMyXscNsHhi8ZTpTv+D1UKZqXhK+IktwdZEq70w6PpnSUJvSdjzMihRfHX37yVHCVtmlqr1kaQs/dp+qVeNyro940VjnMAdDh/4s+3XZuJ5MQcmd1DTmsmomBePCxhaSyMWt9LaE7fIG2jIIJRCthM8Tvkmjgns/BGnis2P5OP8ted4b+XHXx8l7zgfo0bfGdmWRYVgTM7eEWrCpabJgiJUR4hSgfkd2YsHLbIp5/MIbbfrcnS7A3MkGOPsNFDkd+hT6JI7hVXEE4EfFVycF3w/vrU9oN2poFGFFPCMCBfKGXHAHZaBwT8QerfmgWZbM2etzRiYEf2CjA9SVY05NkwFmE7FNPh57C9PrmJN1TmWwvtmE6yZrSnm5CTVcu1zDVsNwfkgCUGeDX7pZ5zLiei1LM53RlzYaxcRz/anBBK+DB/80bJI/pZtLGrp5gPRXdkHJuxTryUMd5n81u/rrqCypK2m1ELIGYiiMtNoUGBkGbsoYP97NhRIAdpWgI1gTfLcyxfMztuMh7DiTgU1SbU4o2xHb1hko+CnkJgbmejFnYsuQ3AW3hhvgr70nV971tsRRr0boN3uWeEcyZ3dBTQWnI+Engw/+N6ZowF/rqd6b2uPlVlMlBuJhHj0IJWKhF8g+JIVS1Wa2pYFGVIHRVKzn0otfFj5cBW8a4g0RC9bsvVh5JGphuiUedbEUTETnT3wFlyhf6k3GF2+G/vZTQ3Fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,
                                                    
Friendly ping on this series (v4, 15 patches), posted on Sep 21.
                            
Per your earlier request, the combined kernel/ patch has been split
into per-subsystem patches. The only pieces that still need sched-tree
attention are:                                    
                                   
  - patch 1: introduce for_each_process_rculock() / for_each_thread_rculock()
    in include/linux/sched/signal.h
  - patch 10: convert kernel/sched/ iterators        
                                      
Everything else has been reviewed by its respective subsystem
maintainers/reviewers, e.g.:
                                                        
  - Reviewed-by: Oleg Nesterov <oleg@redhat.com>   (mm, kernel, rcu, lib)
  - Reviewed-by: Paul E. McKenney <paulmck@kernel.org>   (rcu)
  - Acked-by: Steven Rostedt <rostedt@goodmis.org>   (tracing/fgraph, unwind)
  - Reviewed-by: Günther Noack <gnoack3000@gmail.com>   (landlock)
  - Acked-by: Michal Hocko <mhocko@suse.com>,
    David Hildenbrand <david@kernel.org>,
    Miaohe Lin <linmiaohe@huawei.com>   (mm)

Could you please take a look at patches 1 and 10 when you get a
chance? No rush.


在 2026/10/12 16:22, Ye Liu 写道:
> Hi, Peter
> 
> Friendly ping on this series, posted three weeks ago. You previously
> requested splitting the combined kernel/ conversion into per-subsystem
> patches, which has been done in v4.
> No rush — just want to make sure this is on your radar.
> 
> Thanks,
> Ye Liu
> 
> 在 2026/9/21 17:20, Ye Liu 写道:
>> From: Ye Liu <liuye@kylinos.cn>
>>
>> Introduce for_each_process_rculock(), for_each_thread_rculock() and
>> for_each_process_thread_rculock() macros that combine the existing
>> iteration macros with scoped_guard(rcu), so that the RCU read lock
>> is automatically acquired before iteration and released when the
>> loop exits — including via break, goto, or return.
>>
>> The rest of the series converts manual rcu_read_lock()/
>> rcu_read_unlock() and guard(rcu)() pairs across mm/, kernel/, fs/,
>> lib/ and security/ to use the new macros.
>>
>> Suggested by Michal Hocko for the oom_kill path [2].
>>
>> Signed-off-by: Ye Liu <liuye@kylinos.cn>
>>
>> ---
>> Changes since v3 [4]:
>>   - Fix patch 5 (cpu/hotplug): title and commit message incorrectly
>>     said "thread iterator" and "for_each_thread_rculock" while the
>>     code converts for_each_process() to for_each_process_rculock().
>>
>> Note: Patches 4, 11, and 13 received automated reviews from sashiko-bot
>> in the v3 thread [4] that were verified as false positives:
>>
>>   - Patch 4: claimed the folio lock is dropped before collect_procs(),
>>     leading to a NULL deref on folio->mapping; the lock is held in all
>>     call paths.
>>   - Patch 11: claimed mixing goto/scope-based cleanup in
>>     alloc_retstack_tasklist(); the goto free label handles memory
>>     cleanup, not lock management.
>>   - Patch 13: claimed mixing goto/scope-based cleanup in
>>     __set_oom_adj(); goto err_unlock manages oom_adj_mutex while
>>     scoped_guard(rcu) manages the RCU read lock — different resources.
>>
>> Changes since v2 [3]:
>>   - Split the kernel/ patch into per-subsystem patches, as the
>>     combined patch could not be applied (Peter Zijlstra, Steven
>>     Rostedt).
>>   - Move changelog below the --- separator so it is excluded from
>>     the commit message (Lorenzo Stoakes).
>>   - Indent loop body in macro definitions to show scoped_guard
>>     scope (Lorenzo Stoakes).
>>
>> Changes since v1 [1]:
>>   - Rename macros from *_rcu to *_rculock, as suggested by Steven
>>     Rostedt and acked by Thomas Gleixner, to avoid confusion with
>>     existing *_rcu() list iterators that expect the caller to hold
>>     the RCU read lock.
>>   - Improve the comment on for_each_process_thread_rculock() to
>>     document that 'break' only exits the inner loop and 'goto' is
>>     needed to exit both loops (Thomas Gleixner).
>>   - Rename the stale 'unlock:' label to 'out:' in hung_task.c, as
>>     noted by Günther Noack.
>>   - Clarify in patch 4 that page_pgoff() is safe outside the RCU
>>     read-side critical section (SJ Park).
>>   - CC all relevant maintainers on every patch (Lorenzo Stoakes).
>>   - Drop the mm: prefix from patch 1, as the macros are in
>>     include/linux/sched/signal.h (Michal Hocko).
>>
>> [1] https://lore.kernel.org/all/20260904083001.553587-1-ye.liu@linux.dev/
>> [2] https://lore.kernel.org/all/20260813092933.562028-1-ye.liu@linux.dev/
>> [3] https://lore.kernel.org/all/20260907081334.1152889-1-ye.liu@linux.dev/
>> [4] https://lore.kernel.org/all/20260911075800.491472-1-ye.liu@linux.dev/
>>
>> Ye Liu (15):
>>   sched: introduce for_each_process_rculock and for_each_thread_rculock
>>   mm/oom_kill: convert process/thread iterators to for_each_*_rculock
>>   mm/ksm: convert process iterator to for_each_process_rculock
>>   mm/memory-failure: convert process iterator to
>>     for_each_process_rculock
>>   cpu/hotplug: convert process iterator to for_each_process_rculock
>>   freezer: convert thread iterator to for_each_thread_rculock
>>   hung_task: convert process/thread iterators to for_each_*_rculock
>>   locking/lockdep: convert process/thread iterators to
>>     for_each_*_rculock
>>   rcu: convert process/thread iterator to
>>     for_each_process_thread_rculock
>>   sched: convert process/thread iterators to for_each_*_rculock
>>   tracing/fgraph: convert process/thread iterator to
>>     for_each_process_thread_rculock
>>   unwind: convert process/thread iterator to
>>     for_each_process_thread_rculock
>>   fs: convert process/thread iterators to for_each_*_rculock
>>   lib: convert process iterator to for_each_process_rculock
>>   security/landlock: convert thread iterator to for_each_thread_rculock
>>
>>  fs/proc/base.c               |  4 +---
>>  fs/resctrl/rdtgroup.c        |  8 ++------
>>  include/linux/sched/signal.h | 26 ++++++++++++++++++++++++++
>>  kernel/cpu.c                 |  4 +---
>>  kernel/freezer.c             |  4 +---
>>  kernel/hung_task.c           | 11 ++++-------
>>  kernel/locking/lockdep.c     |  4 +---
>>  kernel/rcu/update.c          |  4 +---
>>  kernel/sched/core.c          |  3 +--
>>  kernel/sched/debug.c         |  4 +---
>>  kernel/trace/fgraph.c        |  8 ++------
>>  kernel/unwind/deferred.c     |  3 +--
>>  lib/is_single_threaded.c     |  5 +----
>>  mm/ksm.c                     |  4 +---
>>  mm/memory-failure.c          | 16 ++++------------
>>  mm/oom_kill.c                | 20 +++++---------------
>>  security/landlock/tsync.c    |  8 ++------
>>  17 files changed, 55 insertions(+), 81 deletions(-)
>>
>> --
>> 2.25.1
> 

-- 
Thanks,
Ye Liu


