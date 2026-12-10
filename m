Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08BAF606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YnJydehA
Received: by kanga.kvack.org (Postfix)
	id 0A43E6B071C; Thu, 10 Dec 2026 02:13:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02E1B6B071D; Thu, 10 Dec 2026 02:13:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E388C6B071E; Thu, 10 Dec 2026 02:13:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB8D26B071C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4C4E5A822E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:13:10 +0000 (UTC)
X-FDA: 85527206940.25.F9D8043
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	by imf11.hostedemail.com (Postfix) with ESMTP id 13FBD4000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:13:07 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YnJydehA;
	spf=pass (imf11.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.46 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796886788;
	b=MPO3fuUp/Ort/9z7ba20Wh7GOGC+z8dFxiQzbI9eUW71E8xPo1iSuSIdg31T6P5hh9qYke
	qdAfjtGM4IR1VHafPjMk9TCAyX1ydpmVUbAPNv94SyUgr9sOQA+ePxRoLcSxLuOckn1RL8
	QnOKN3si7bGOnWTBfPzYFIHLE343H0E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796886788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VM5UMf+EhAi3EENaXCKl1f94UBO77ECuHhLcx46ylME=;
	b=jfONYmsnrzmAEMyUgsupyzlpltiVtIpBz5WtsAaAJmg89Ls9mjcrj46HuBKLNIkCEZnoVz
	2/UZBnE5FG+xQQIUKhBqeU91rWqzO0UzBryaa9bon5lNcFdVTXjD9A67QW8wViiislEFIj
	bltSm/8rCDw0hwLQWiyzhAmK9X0VUbs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YnJydehA;
	spf=pass (imf11.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.46 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=X6yfAcNn2vx/Fykl1J3Gd5sutJOJA/Jju8AHauRVXzk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796886786; v=1; x=1797491586;
 b=YnJydehAFNovLw7Ao36UoA807kE4aqFezW6DOgE90LaPq9FzgECrDHIIIoESxmsp6oTkg8qB
 qlFcawVHvSItamn9jDvIednZg6o8AwMc9IlJglQ4Iym8nHHoKt/rPxL09AipTZROD+xjYR1F4Jv
 rv9AlqxEIvaRvOqdW+xm/TZg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 004828d0b2695a51;
	Thu, 10 Dec 2026 07:13:06 +0000
X-Mizu-Trace-ID: 004828d0b2695a51
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 07:13:03 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Balbir Singh <balbirs@nvidia.com>, akpm@linux-foundation.org
CC: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, bsingharora@gmail.com, oleg@redhat.com,
 cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/3=5D_taskstats=3A_complete_TGID?=
 =?US-ASCII?Q?_accounting_and_a_lifetime_task_counter=2C_v18?=
In-Reply-To: <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
References: <20261209162423.843454-1-bradley.morgan@linux.dev> <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
Message-ID: <ABEB1750-2222-418C-B5C4-2F6ECA1774CC@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wfg54brc1h7ced94b48duqq61ai7bikh
X-Rspam-User:
X-Rspamd-Queue-Id: 13FBD4000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796886787-283019
X-HE-Meta: U2FsdGVkX1/zwlU/vUEIgUSD54Id4BlMkud2OBgpciPBcRdaL9qxO5/SwS4bGUkFgNI05BPfnKqOYQ3mHvojRp7coFM416/6Iycoa/BzMJoxDrJcMg8ZvWEpzgsI9Xf6Q1qfBfLNEDm8ZL0m0HyftIWsJL8ndg6xjbFY1vvbOph/O/6zkjKEyYZpxoRpPvdVXn6SbvGXqu5my5Hxh9EFxU0yzKXuokhScoJRjfYX7uadHc2uCck3I8r0ti6E83IOgq2kt0l0PUMofiddcm5vQ5kX8GGpweOEwjUNZNcjczYjojlntwypARUoYw3B9gfuLkrIrNXtqxHrEvjd3OhMNud9kaSxEE/K4eJsoA65RDzmyJg3JZC1kyT/ac71JVZnbt5uChtopoYtNwnYoFauLBxp7xeVOKgxhPwq+rVDd+AXbD9Nby7D2eRFUtFfFKm04VZiA7RsBOBSOCNlQ6dPQZGowU3VJNqKAOIRYae3fULQFiy4pbF4B711c+WgaHHWPrOEYUkfM8V5BRO4oYJS27uU2+T03Tk7THoqaA26b9gMnbgN3s9uSPKJfY4Al1BJKW0rVO7kVlBRuhrcom3JnTR3/PwbyotNHhocwJZuMGFBSj+XsL3j7boK7VakE5izn6nerV+fLN3/qJ2KQmS/qERZmxwaYBsGlqfcjmxAU2HC0oQ7CESR29igjrT4iMZq8knSrl7USnCvwrVJwHkUeEAf6Jjgxl/+MOO7GVTDC/6E4t3MC3sF9xv736+fvFqLlGbowQcYt0XyZoosdenXkD46hnorNBz0WE9B6Ob9qHdog8H44OcOs5FxuFe/x4yXeyxJ+SciApkOgSv/tsOM1uHSqWfAjnRYhiHtp/owRmFA+rpd4Bi5wR0SY8lVD3PPucJ60fo8dGZdyVhIEYc2QPgvRldEUhfWLDZ/slKKYimid7plXaE56IqmA8SXNmz4iM/vgGRV1iDcdeUhQ6w
 t6T0AEKV
 xkGvPQBVx8UvveDOsqLcZLA2491tprsjfyR+xQDHzj8NOoX/3r7IaGfn8SLyiUD6Vd8eMQLhSf5w7JbuOWx/GAvUbRujwB1OJAEYxlcsjIijUOes6LonIAvJHmDK1Tq9sMP1oUt6GMqbeLxt/UKmpkmnmelC0uh59LrL6tT3d8fnGwO8yRPQ6fk3B96XQmvHjGgrgXXpCerOzIJEcFkXQ1isKfdxgPHtop04pyBoHdffO8mKeQ/nik+Gaqr7D9beEUhNLPD231OViJJd+wkAomqKB6Pve8/1k39ewXlOFj5KQE/HRf0BWYxPapNmwJMDDJeyu+XeIS+HMbQkqND8Uaruu8wzxMCqrB0vabGBR7S0myOTULRkg8ZtIuyB8BBe2TPLxgsghKjtJI29HlADYWiSza7g23I4aWpGLPLQB++BY6GBCrmEWwuJn77yki6jvWm0Ov+6qtq7B8H/6y7FnL1FcJAFWd1DlvPYM8KfjQtNGsOwdJ5JYYE/TQOkHPDA7hgHhNBadjXh/XL6LTEXocC1Vvr8ylovqLwCX9+U2T+f/ZTddrlcWBEMnLeZbL2vZmpdwzQAZyBkLHSDauydIzFbNki0cwR5Y7aY9vjL3vZoY1zHTxCxHsUDRr0NwGGBdqI85nPljTXYnVMc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10 December 2026 02:37:07 GMT, Balbir Singh <balbirs@nvidia.com> wrote:
>On 12/10/26 3:24 AM, Bradley Morgan wrote:
>> Hi all,
>> 
>> So this is a RFC, not a PATCH series yet. Dont apply it as is.
>> The semantics are the bit I need shooting down first, before
>> this becomes a real series.
>> 
>> It picks up the March thread from Thomas Orgis and Yiyang Chen.
>> Thomas wants a counter for total tasks over the group lifetime,
>> plus the missing fields filled, so he can get per process CPU,
>> memory and IO from TGID exit datasets alone instead of counting
>> every thread himself. Yiyang said in March that his retention
>> patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
>> and delay accounting, and adding the other fields makes sense as
>> a follow up, with a minor refactor to reuse the PID accounting
>> code.
>> 
>> Link: https://lkml.indiana.edu/2603.3/10973.html
>> Link: https://lkml.indiana.edu/2603.3/13249.html
>> 
>> You would be wondering why the TGID record is still thin. Right
>> now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
>> tgid_stats_add_task() only accumulates delay accounting plus
>> ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
>> a lot more through bacct_add_tsk() and xacct_add_tsk() and
>> exe_add_tsk(), and none of that reaches the TGID record. So a TGID
>> query or exit notification still has zero in ac_minflt, ac_majflt,
>> coremem, virtmem, the highwater marks, the read and write stats,
>> and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
>> there is no lifetime counter field anywhere in struct taskstats.
>> Thats the gap, or something.
>> 
>
>We intended tgid to be accumulative for time/ctxsw stats. The core idea
>documented in taskstats documentation was
>
>"When a user queries to get per-tgid data, the sum of all other live
>threads in
>the group is added up and added to the accumulated total for previously
>exited
>threads of the same thread group."
>
>
>
>
>> Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
>> and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
>> and in the tools copy, which is identical to it. Patch 2 fills
>> the missing fields in tgid_stats_add_task(). Patch 3 extends the
>> selftest in tools/testing/selftests/acct/ to pin the new fields
>> down, version, counter, and group walltime, on top of the existing
>> CPU non regression check.
>> 
>> The semantics, so you can shoot them down now. Counter counts
>> threads ever created in the group, not threads exited. That is
>> what Thomas asked for, and it is the number that lets him get
>> tasks per process from a TGID exit dataset alone. Highwater is a
>> max across the group, a sum would be nonsense here, and it
>> matches how the 2007 code treated it. Coremem, virtmem and the
>> IO stats are sums, same as the PID path does per task. Exe dev
>> and inode come from the group leader, that is the process binary,
>> and it is the only exe a thread group has. Group walltime in
>> ac_tgetime is set from the group leader, not summed, every thread
>> in the group shares the same leader so the value is the same
>> whichever thread sets it.
>> 
>> One thing I cant work out, and id rather ask than guess. The exe
>> and highwater reads use get_task_mm() and get_task_exe_file()
>> under the siglock in fill_tgid_exit() and under the sighand lock
>> in fill_stats_for_tgid(). The mm is still alive at both points,
>> taskstats runs before exit_mm() in do_exit(), and the exe file
>> ref is held by the mm, so neither put should be the last one.
>> But is that safe enough under those locks, or does the capture
>> need a different point? If it needs to move, say so and I will
>> move it.
>> 
>> I left the identity fields out on purpose, so the series stays
>> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
>> scaled delay max and min handling are not touched here. The delay
>> max and min assignment in delayacct_add_tsk() is already being
>> looked at separately. If you want any of the identity fields in
>> the TGID record too, tell me and I will add them.
>> 
>> If this shape is ok I will send it as a PATCH series with the
>> selftest first. If the counter should count something else, or
>> the highwater should work differently, say so now and I will
>> rework it before any code goes out as a PATCH.
>> 
>Let me review the patches, how do we account for threads that exited the
>group
>in the _tgid stats for the remaining bits?



 Same stuff as time and ctxsw. Dead threads are counted once at exit into
 signal->stats, live threads are added on each query into a copy that is
 never written back. Exe is leader only, highwater is a max..


>
>Balbir
>

--- Thanks!

