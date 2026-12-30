Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C45BA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8gD45rt
Received: by kanga.kvack.org (Postfix)
	id 954AA6B05B1; Wed, 30 Dec 2026 03:23:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 903EC6B05B2; Wed, 30 Dec 2026 03:23:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 818846B05B3; Wed, 30 Dec 2026 03:23:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 15ACF6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:23:24 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 86C3BC0B74
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:23:23 +0000 (UTC)
X-FDA: 85599959886.05.5626F1E
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf24.hostedemail.com (Postfix) with ESMTP id CB65318000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:23:21 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8gD45rt;
	spf=pass (imf24.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798619001;
	b=po29KLfiqTq4oejp2D6caduQOBOJDlLPJgKs/QgdxX+JgLsxZgmnsLfNUGVP5UHxaoLNQV
	PjPbvshmmw3iDKPXxysRWHXRYqH7ejCwX2R7VvX3GGIyH8egLFYw/pYHPdlEyRDqRxq+bT
	L+k3QPkRVZhPBJxIeOyNTdPYZvenDr4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798619001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
	b=OqUHN4uXLHcTSmpR6OVoGza4vJ74KvKiJFIAA5jV4fpzh/ahkiRegCOsnz8l1jIMyHWw1x
	mxxvGHhwVD+SQkpO/ocmXIkAnSKpUXdkgtAF9nkLeXA7R1dzfnWv6jJjsncp4CFiAeEZZ8
	A1ENUGrmIVAwbV2CoivJHBD4A/t3/9I=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8gD45rt;
	spf=pass (imf24.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so7964455e9.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619000; x=1799223800; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
        b=Y8gD45rt7gSKiqDYMCtjGKmRLGwtcNDx61xwGOEjPW18EzqF6hYVCTefv/nudDGXSm
         Qr3Ksz/ljFvr+l8Vw7W4N0FJz/1y1hz44kVmhY8Dxn7nku7ZJQCAtSNC4wsYK1V4a+t8
         7C35xuidkhmosaNCyUMHMS1ClwijpM5VDE7iwEf5rW+aoo0KZL3CH2swP25ztsKoVqeo
         xb/ej9SRPycQWHcC4S632oGcu1pxa4yKABsBOzhJEe7tpNyS6rbFDbZ9uT9wmlmsRHQy
         K75TjSWoM0bnPRKZYjc3+ZXbgIRFlIFrdWx5HGL8r7VMZPwCflxrYKA6qZDw2x1Fx+rx
         vttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619000; x=1799223800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xYAjQLkLM65aSAhzG6/7MyPCKa7UbNR2hduxIbvjhU=;
        b=PjCJNaLOI3oy4jQPVg5DDM3lFveoww28IwU3lDPK4UqMy4Kewlut3+ZL1l/iR/IKba
         o/y3ofOt88PoNVzH6DMjruul+QhZkFkhaov46J/yTMbe9vSys2sSYWR18qEZxrb0Sss7
         r7JeLO9rhADPT9R3H+sH4O9o/RyysyLf5tTQSE3zPUNuIKNcm6CDg/82AxBhyZrZr413
         r6zkKunlJY+HQIJ9xJHejz1clLbxgsGu3oO7W0wqjP8PhqcNNyQ9dS/GPnu/n9adq2DF
         D7FYTO/zY0TCj8G8+zZ01Frfpgq2jWKL513BDshvsOMgZIpcuoUP8DPXKgcI3Nw8Xuv/
         Z/jg==
X-Forwarded-Encrypted: i=1; AL+hErGavYh2lvEi2PEz4oJVtxaPB7p3PXanQLF9I43LSCbqynkJQzkFLzwyPQ/uvAUXAwni48tSaNcOrA==@kvack.org
X-Gm-Message-State: AB4q+uEJz+V8HiCDalfTVqU+vCFpGUr3eoGlo51wzbU3E2rkqoTjrlgP
	HX5xNO+dUDT8uSbv+jYXedIcX9xPMpBzGg0RAEhztbIxfiFnoiP+2+Nq
X-Gm-Gg: AZFdTZceOml81VKJ1CB/znSESoCJ//OripPgc5WRcf1qGy2Hx2drRu4zFKyeWxaZ5L4
	Sh1Y1MsvmECIqU7woDxMYlGEkEp+cHI0BNGwa4VUfG7TwYeJZ341TuRJKEeMLGfXNbiV8UxDXVc
	QC+JBJyDuWx7DQU7Jl6bz7PmrJyip0EWRxZq0gzVdTj7GvpVnQhq3NHDRMK3An9Js/Vzxsam2mr
	Ocnvbyv7zMlH1IxQmi7Jg5pUu4BbLHhQ/N6H4SvN+fVjNdqq5MKxcelQ5YkEKbsHGYsyojFFkBP
	iMtzNEH6M10PEQuwXJXdTvO/LaVqJ3HWhNM1Lph+Kks8JBWv3mMjsP5oq4Dd1mP7hsWk8JZ9wab
	rqIqO0iylmm/VXub/yTgtVgsl5A+R92t1qPbFv6Id7Dy/5Aiv0QBbWJ3NUBxz4ESjTI5mADVdLE
	jPukRO0vj9yLNVgL2LX8qlj7IJqQ6oGHtesWJx+63VZLOE01nu+sJihWNZdXtQX1TQytUmikW2q
	8E5a4lrv1rvgb2BxbV2mcFE2IzK7cnTjAM6r22TEiLUNa7mRRVWhANKlHoR+SR9oKe+pzZMd/XY
	qWDTv/B5Bt8KiWNkNgHbygyo1eOWaAYSptYKvGvEBxrPIW7n/tGXCDDXBpQ0FUI2NuPUxWk=
X-Received: by 2002:a05:600c:4c29:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdccf5d1e3mr308991915e9.14.1798619000306;
        Wed, 30 Dec 2026 00:23:20 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm68697005f8f.58.2026.12.30.00.23.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:23:19 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: akpm@linux-foundation.org,
	mhocko@suse.com
Cc: rientjes@google.com,
	shakeel.butt@linux.dev,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	vvs@virtuozzo.com,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alassane Ndoye <aloutndoye.an@gmail.com>
Subject: [RFC PATCH] mm, oom: throttle page fault retries after a failed charge
Date: Wed, 30 Dec 2026 08:23:09 +0000
Message-ID: <20261230082309.51723-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: axdha5q7qhd9wmyjpbf3q7xrcpqjxutw
X-Rspam-User:
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CB65318000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1798619001-660350
X-HE-Meta: U2FsdGVkX1/Hpa/GG9+tbIXF69d1KMHzHlJGAgIZIzsRrNQIlDbxD+xxDyIi+wPmJJ0KLzkZGN0iFxCElDt5ZggvgUsz0QTsdMOKFew47awY5h7CHkug2WFrg1ry8Dlaje2wxfgSSkNti78GUNKxheSuXSc3NLYSKm5wT3TEACljmovE8cZtYIQMaGKMUOVyqBzWM5wvgmTAv+M8fH7+NuRJLWv4OzzPhtKw0PM4j+YhS0sT6xkCKJ32LAJ/2EXklYT/UaS5w8chOUyuNbZFOmvC/3qWTLXGRNP71HHf2pH8vgES6dQVVofvi+UrI5YU4bVbxvieEJTMxpErA7YRdKYzm8iY1i/BVuPsld+14DTeMkWBxPk8gFjozA8cbkgJgGYd3r4OmoceCqG5AUYXo8xG3gkFyuzVkbDcmmjWx1gsRlKmWfJngah7WMU8Ew+Z8k4FgkKnpTg+KaM+oE6JEY7/NhZs9EWvLuj/3v1WShlO10/RLWq6m7/n1XqOoSO4uS3yARd3X+jTTT7WieR+S1FGPpeg55AoFk6fPs29K16GMa7owBTFkHJIGQNfXBa0cTpgX9zjzLZT7FjSS64eCMpiAz+KYxAvlXgmTzcwXXAOgI3XwRiYVRkd/J3SkHl9p/Fid7zFthaccXwib4uUFp3NBS7IqOUbztjEH8YXocA69jeG6x+aKi9iIG1QvgX2FjUf5VLxR9hG8hwoescjakJKth3btqxqgNkuZNK5lZvvP9yNN6K9z38wGHSpVc3P/QhWo1OB6ifFLfrXJlpYMD99IViB7la2P/MbVgdnIhHChkHHBgVsRsj471ngBPkI595t4Md3uLuvbNVxyOK3lWIlKdaC0+ejtr4M3kPx9qdhHy3Ut56Cr4SIxPr3whBWA/UR0iBD75VvhUKEQEMdR4urf9OXhIODyvfjSIa2IULhZWwfclMm0HHjeP1em11+RLCIdsMBvCTLROG+FBn
 p21CPxRt
 1A5rvtzi3WYjPkDlXjY0Uu2NIClXnXuRItQTgnRIG/N0E7SMi644BTwGne1qwkFCzmEIrr23LyEhg7nhHu6bf0HTlMfdfD8kegm1xZHW7jE0uZYoJr418FewtM1FDRvoF4KpW21VuT8x4VWMdgZGOOGtNZU7q5ZzKhsmwlY/4Co3Xmh/C82NUuFBplSyGDh5IILVNBqSLveLZL5C9CZ2Drjlz0pHYnOdtTP6KTwhGD1wm1eZ68sBlQG2AzLU3fBxI4B1aHERizS0vA4v0uud5k28eN/anl1vRAylU7XW/lP0U5nGIPi30JUxZMpAOcXYBjCzaAre+Mj5aJwJkiMLICEDnfEKEmDzCgjl1Xp2cEZkcQURnLC3pdsaf5rsSEC5pirGG52wJo6tDEi/sAmfNX4mOkz4rTPJ++lomSU1OuGPZa+A2P9mtOnY57rEfujhdn3AaqoYsxWpM23qFq91a6Bp0ft8ZdWpLkI66tlc6GyK/5rmXeYmeJXTrBf9T3j71jlLO9QV928dJa/TQSlOUg9qRJRfTqN+SpMsB6jpesHnm+1WaVM6bJKRdvmpXdDAZSGkHz0UD/BhN8Dn/I/el2KA5f0ZM9OxTzvGP09n+22nm6GcbonbfAm0pLJ2sqe7ZYZYLoKP0xsrBa3zyvkKxYOXzVi2IjFrFq5u0NKiQmhklR9hMHM5BWHxnz2gIBnstESx/1ITNDNipwdgGgJ8d3pE3vJ1L48RAggk2W7bUnbGoQ78=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that the OOM killer may not kill, for example one with
oom_score_adj set to -1000, can spin when its memory cgroup reaches
memory.max. The charge finds no eligible victim and fails, the fault
returns VM_FAULT_OOM, and pagefault_out_of_memory() returns to
userspace, which takes the same fault again. The task uses a full CPU
and fills the log with

  python3 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=-1000
  ...
  Out of memory and no killable processes...

until the limit is raised or something else frees memory.

Before commit a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the
limit of dying tasks"), such a charge was forced over the limit when the
OOM killer found no victim. That commit made it fail instead. Failing the
charge respects the limit, but nothing slows down the retry.

A task gets to the end of pagefault_out_of_memory() when an allocation
failed, it is not waiting for a cgroup v1 OOM and it has no fatal signal
pending. No locks are held there, and an immediate retry is unlikely to
do better. Sleep for 100 ms first, so that other tasks can free memory or
raise the limit. Account the sleep as a memory stall, as
__mem_cgroup_handle_over_high() does, to keep the task visible in
memory.pressure.

With one such task on a 2 CPU arm64 VM (medians of 5 runs):

                                     before      after
  CPU usage of the task              100.0%       0.5%
  oom events per second                8566         10
  raised limit to task exit           11 ms     116 ms

and with 8 such tasks:

  CPU usage of all tasks             102.1%       2.6%
  oom events per second                7553         80
  raised limit to last task exit      85 ms     157 ms

The cost is that a task can notice about 100 ms late that memory has
become available. Shorter sleeps scale poorly with the number of tasks:
with 8 tasks, a 10 ms sleep still used 23% of a CPU. Fatal signals end
the sleep early.

Fixes: a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the limit of dying tasks")
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2086198
Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>
---

Notes:
    This is my first kernel patch, so please point out anything I got wrong
    in the process as well as in the code.
    
    I am sending it as an RFC because of these questions:
    
     - Is pagefault_out_of_memory() the right place to throttle? It needs no
       new state and also covers cgroup v1. I first tried a flag in
       task_struct that was set only when the OOM scan found no victim. It
       touched six files, and that version slept outside psi_memstall, which
       hid the stuck task from memory.pressure.
    
     - Is HZ / 10 acceptable? Medians of 5 runs, CPU of all tasks:
    
         sleep       1 task    8 tasks
         none        100.0%     102.1%
         1 jiffy       4.5%      40.0%   (HZ=250)
         10 ms         2.5%      23.2%
         100 ms        0.5%       2.6%
    
     - The "Huh VM_FAULT_OOM leaked out" warning also fires in this case. I
       left it alone. Should it stay for a memcg with no eligible victim?
    
     - Should this go to stable? The commit in the Fixes tag was backported,
       for example to 5.10.80 and 5.15.3.
    
    I checked the Fixes tag by running the reproducer with a fixed limit of
    10M on v5.15 plus the first two patches of that series, with and without
    a4ebf1b6ca1e. Without it, the task finished in 3 of 3 runs and peaked at
    28-29M. With it, the task was still stuck after 5 seconds in 3 of 3 runs.
    
    To reproduce in a throwaway VM with cgroup v2, as root:
    
      cd /sys/fs/cgroup
      echo +memory > cgroup.subtree_control
      mkdir test && echo 10M > test/memory.max
      sh -c 'echo -1000 > /proc/self/oom_score_adj
             echo 0 > /sys/fs/cgroup/test/cgroup.procs
             exec python3 -c "b = b\"x\" * (40 << 20)"' &
      top    # python3 spins until test/memory.max is raised
    
    Testing, all in QEMU guests with small custom configs:
    
     - arm64: test_memcontrol passes 19/19 with and without the patch.
     - arm64 with lockdep, DEBUG_ATOMIC_SLEEP, PROVE_RCU and similar: no
       warnings. test_memcg_swap_max_peak always fails and test_memcg_low
       sometimes fails with that config, with and without the patch.
     - x86-64 under emulation: the reproducer drops from 99% to 3% CPU.
     - SIGKILL and an unhandled SIGTERM still end the task in about 2 ms or
       less.
    
    Not tested: real hardware, distribution configs and cgroup v1 at run time.
    The patch also applies to today's mm-unstable, mm-new and linux-next.

 mm/oom_kill.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index e025efb35..80630fbe6 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -45,6 +45,7 @@
 #include <linux/mmu_notifier.h>
 #include <linux/cred.h>
 #include <linux/nmi.h>
+#include <linux/psi.h>
 
 #include <asm/tlb.h>
 #include "internal.h"
@@ -1218,6 +1219,7 @@ void pagefault_out_of_memory(void)
 {
 	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
 				      DEFAULT_RATELIMIT_BURST);
+	unsigned long pflags;
 
 	if (mem_cgroup_oom_synchronize(true))
 		return;
@@ -1227,6 +1229,16 @@ void pagefault_out_of_memory(void)
 
 	if (__ratelimit(&pfoom_rs))
 		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
+
+	/*
+	 * Returning retries the fault. If the OOM killer found no eligible
+	 * victim in a memcg at its limit, nothing has freed any memory and
+	 * the retry fails the same way. No locks are held here, so give other
+	 * tasks some time to free memory or to raise the limit.
+	 */
+	psi_memstall_enter(&pflags);
+	schedule_timeout_killable(HZ / 10);
+	psi_memstall_leave(&pflags);
 }
 
 #ifdef CONFIG_MMU

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.54.0 (Apple Git-157)


