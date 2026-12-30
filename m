Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 331D1606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 11:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNHsqxhx
Received: by kanga.kvack.org (Postfix)
	id 4BC356B05B0; Wed, 30 Dec 2026 06:15:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46DB36B05B1; Wed, 30 Dec 2026 06:15:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 383396B05B2; Wed, 30 Dec 2026 06:15:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 14B436B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:15:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 823301A0B20
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:15:57 +0000 (UTC)
X-FDA: 85600394754.20.B29FE6D
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf23.hostedemail.com (Postfix) with ESMTP id 48C13140005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:15:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=CNHsqxhx;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf23.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798629355;
	b=n7utTVvVkzibUzaIMRqxW4PV47bBtmtgy+ikPmnPcZpqs3nVietpE87dCh+acuMsor+3fY
	wf0xdKb8K3rsmyT0xn727UrUN0di40BH215RE8bmW94NsIfgRUWTRl0S/BT3CnXrldsMag
	EzmMR/nOjMZB5nrTwBBAj1Wy1+clk6s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798629355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
	b=u/y+y5843FFogHNW3nyWpPZWUR4ifB4frq5M8nppRtUrAwI5ZSP/4hWI1T1La/AMwLWcSA
	DbqqGBYj5B51rMhM/W//9OWDGXcMWDScJ/mp8vMa2PdUP5FbnDFgJe08wTYxX9qtORUVyT
	ZaNHU3iiM3vXAwmU1ZNRfJVXtEuHtes=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=CNHsqxhx;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf23.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so50977325e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798629354; x=1799234154; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=CNHsqxhxcvdxsWdooFKWl3iT6h/+5fy3ivfQi0jRUkzObN3/Caq+hxEh96U2TfnNpa
         Abl2hXs6GsevlqwzYZymQ6Zrbu8nDrrBhICm3Gr7qBzwQqS9PanQZ6+Y+Zj4/v9ApxnM
         orgMJXXdahfuVYcUpnMnrQDxslFlrEtFUM22sqtkB4Z45dN/GZ8nofJ8ehrfu8iEusiv
         PeB4OVU6L8fPwaIToW7Snp8k3zmFGwVmw+luNGhnlGIoSPRrCFz2xw622Ec5+HWEaDWs
         CMboyDp18Gj+uaJUzz4oMSCNLi7gkaDIYqPuccWGoYBS8FB/S9bB2sdsnoCy7Q3IcNla
         0ZMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629354; x=1799234154;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=mhLoVRRwS3UqiBhuwT6BD7xTH1ssSdtDO+UBEnEIfOWTeNCES95Slujy+ymw9VJeFs
         zgsGzaKkzfX3VbOUufdb0bKXsw3WdBfwjfn7KJvJEU4/5dffFMai7eylWiUkXgtSZJWL
         rETnrvLvBhTYpg7eYJSUZkQ+lAdtWU1Wy1qrUVheVIb08ZN5/yZVAZQez1K5OyDY4VsU
         n3M2tidkH8qEKCMAd1Hj0my2Js7W5fdlQ5uSEFSkrDcWsLCrVIEGj1lIJslpR6oMrBic
         sr1+SWEph7OI6lpWWVzmjg1T/KlTp1NU3GthzqcRuSLQdzJIb+IB2UemtC/Udws53ycn
         SzEQ==
X-Forwarded-Encrypted: i=1; AL+hErH0I4/DvPAhlQ8LVbfwOGyYJuDS5IhTHQvpDTdQEbSzUNG2hpjZHaBuxmUzJ0TJ3ZB9ERdVp3HIBA==@kvack.org
X-Gm-Message-State: AB4q+uGFDdWZ+u6S9es3NLdv1v+RmQP2JnWRy0SDPRX/KMiTRciWMQJH
	OP/h6p7+HGJMwtHnJMNBndiDMWPfjgfdWymkOvpMVKu9DgmaOD5+VLxh6XPp5ewyyWQ=
X-Gm-Gg: AZFdTZcCNeguSFEvCivMlj+MYxrInAuCxYP4XPJR1o82u0dHiRo7iO5Rca9l5HO3RuY
	8302XrLm6j1oFHEDyMllgZAxRKV9SHokzMyT51At5xxuW2/JBoVyJXLxXnMZo3TQP+D0lWOTVuH
	X/zZspt/1gcT08oNLjN1j9iPK5SlW0Nen5QpymuebqVjELBJbJiDI3p94nozQuP7WHXS7Fc4bEZ
	bSEfqPFdDbxbwakUoEFhZZwSLXFi+ujg2JGCs3auEJRNdWrCTz8EX83DwfVZZXt9ST06UGR75wU
	7fZoIHiFKncRd5g8MKpUrPpG65crCLN15UUXef1aemXMVViwoE61DPYE38QqdF9tcj0yC6a/nTG
	0Q/3vyQAOLOYlYFslTilzY1+6W3I+3115Lzbn3uY+qPo5TA0oRCYcSjPFNynbTdK42mOW2OcvYE
	WnJ3IqGI7ASmuV+68t0ImJfBcjWLkPA+WWjvUZp6iRysh7YmQCrqTRM2+NdChIOH89rxJoLsy8w
	WQOp6adtcqgZInDB9GLVyS9D/vA9zvEH1kPRtN2UuZ3jVmTM7py3D4fLgC/OTi9wsEH/jF7aWbX
	NV9QtrD7nHV+bHDV5iGIVLrBe3s/DTFIO4RYGhP77ZKTYGeQpNXlh+8/GVKakg==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr437467185e9.13.1798629353637;
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm840131785e9.14.2026.12.30.03.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Date: Wed, 30 Dec 2026 12:15:52 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	vvs@virtuozzo.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azTn6LM9GN9YkXrs@tiehlicka>
References: <20261230082309.51723-1-aloutndoye.an@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230082309.51723-1-aloutndoye.an@gmail.com>
X-Stat-Signature: qr4uxh6ztpopp79nxtp5mpqxqj8ce6n8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 48C13140005
X-Rspamd-Server: rspam07
X-HE-Tag: 1798629355-557362
X-HE-Meta: U2FsdGVkX192RCzpx7DhaA+YmGa+aG0anBLgfjXhAMPOoLrQc93DmRVPeikvb149Thf9Ywumj4Q7pcWg5lUHs5FHQ2HPrBT0iIcK9wCcnIx6twKqg/AcYFu0tjmMA6+AaTzq5iSa+WnHNo53aFX6E+bzpxTEvPDujbjIFLjXaxK2b3a1Hc6N+VIbjhWVpuYTqnO+Dc5WQnqJHIJyybUAB7dq+hqhq6Z5A2/1UkS3IFFd+PKZh6LJyX+ad5pJjtTeXYp2iA+miNlp0lq7uKUqtTGUD2TUWlM+poFrub/j/L6NoV78muvYJHge2E1/i6JPnl1OFPNe3DuirZxfJlYwp/RTEOX3FciaaSu8F2xbVfqgJGID7uQ/HQJrK9Bhi1PQQOEz+9+jicYWifQhdasiQX0GJcDwgYlNqbzjFSjUDIjggS/fnmNlHBTGMTUKUl2k07EKn6OMVCdgJ24+PDkMX3/VYkttmKYRmYu9NLDClPAAu47HY/G3UGSBZY2LtCISoobd0rvgxmYLIMk2+WbdJMiZu+5xeo57Ch2I7Kl4D3/YCvTUboczZt2vJ9+TE8FSdO4497UV0FjJZlCeH6sP9Vo06Ng2amHxQOqU3YOXTR23PSOugjXEGoWZJHgKLfoz9FCpgAr2Mh6adk0tVE5U4BTYsRRBsaS4qho5oRpQ6FgHFGNXHbzGZslHiB2oceMcJMAZxply9RDyJL4yeKgLrQY/duqY17+aS6MOgGypWKAIPJRjWYwvcXFRtLgZWsS6docgzSMnGseumrF8mylk55Tv2hrUfSL0rmclPbeFuMhqqdi3bx2+E3mEKA5s6Xb8EmK+RHliguoa0NeTRyfAhZnvRMFrMQrCbB7xzM99zFMiSw7DS7pHioW9M/WRmFB3FbABtTFQbZUbWsn65yq/gbINqCLoFsFqFv+wdi+dKE2jM3nLXB7EIZlKqgIu6wFo5LC414xLg6XSZLRBBNg
 h3b3Q7R+
 vyi98SkKf/mBJqKZDTcEHZPB1SPsEIReKfWv4BH1KQubzeB1QhMNV9gPByZsFxLQLADVpJd7Vy7t/ErWjdmfuP66V0HuvdvJm1+csGniFiWq0FIxsgshN9c+hgbWuQNcjrwrtoN9ytrgjK8cedGQqb2XChZlvw6bxG0qLr1Wo1qeTAVxY5ueItnkdDN9RwZEOcxPvro83/aT3/eWatih0Qm61nTwS4zB6daSTZCreFv6ZkpbL6X1Q7LelCFLv1YMJUDLL2r4r+6zoTmwiXBPPXWH6iABnplq7TzznKI1zPIu3rfoLr4JA0twU+6ouGVIewAsY4x77yS3ugtO6Wq/i96aDzAuZ7HEVPozkNa4OeCXdD3TXGC/Qy13yS31R9Hmwv/AHd/tTBJlMaXJ9E9nV0lJfMz0ZRjaM+dmd2rNitQkIx8WLaVDe3GsP4cWT/Mml11GCR1g54T8XlTg+qFMBeGMhT1vytVRD1uXm+aEIMhYNSle6CXjtQKMwzmkIWkqL+IRVWIf6cn1+ffzo1HOJxHqPf1EjrfLTBsvMJLf4GF7lsGHZz7sXq6gNZ41/Q6fZYlohDzsMLOvGdQMO/XxdnC53Trr5t0f3MFfeYDRORa9I5q0K1A2/LZG8gk1Zpn7QFAMBEb7lNIXlR5fenpnSVE7GIcR7Jq6LMwcENUqIDbYTDc6Bzea02oCgdoGnYaU3tZIGyQPgcXVYle5/dCv30xLTAfWGcqujCo4b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 08:23:09, Alassane Ndoye wrote:
> A task that the OOM killer may not kill, for example one with
> oom_score_adj set to -1000, can spin when its memory cgroup reaches
> memory.max. The charge finds no eligible victim and fails, the fault
> returns VM_FAULT_OOM, and pagefault_out_of_memory() returns to
> userspace, which takes the same fault again. The task uses a full CPU
> and fills the log with
> 
>   python3 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=-1000
>   ...
>   Out of memory and no killable processes...
> 
> until the limit is raised or something else frees memory.
> 
> Before commit a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the
> limit of dying tasks"), such a charge was forced over the limit when the
> OOM killer found no victim. That commit made it fail instead. Failing the
> charge respects the limit, but nothing slows down the retry.
> 
> A task gets to the end of pagefault_out_of_memory() when an allocation
> failed, it is not waiting for a cgroup v1 OOM and it has no fatal signal
> pending. No locks are held there, and an immediate retry is unlikely to
> do better. Sleep for 100 ms first, so that other tasks can free memory or
> raise the limit. Account the sleep as a memory stall, as
> __mem_cgroup_handle_over_high() does, to keep the task visible in
> memory.pressure.
> 
> With one such task on a 2 CPU arm64 VM (medians of 5 runs):
> 
>                                      before      after
>   CPU usage of the task              100.0%       0.5%
>   oom events per second                8566         10
>   raised limit to task exit           11 ms     116 ms
> 
> and with 8 such tasks:
> 
>   CPU usage of all tasks             102.1%       2.6%
>   oom events per second                7553         80
>   raised limit to last task exit      85 ms     157 ms
> 
> The cost is that a task can notice about 100 ms late that memory has
> become available. Shorter sleeps scale poorly with the number of tasks:
> with 8 tasks, a 10 ms sleep still used 23% of a CPU. Fatal signals end
> the sleep early.
> 
> Fixes: a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the limit of dying tasks")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2086198
> Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>

There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
currently waiting to be merged later this release cycle. Ratelimit should
somehow help to reduce the kernel log footprint. It will not reduce busy
wait cpu cycles

The fundamental problem of an unkillable task being an active memory
consumer and hitting the limit is something that we do not deal with
otherwise. As you are correctly pointing out there is not much we can do
actually in this (hopefully rather unusual) situation. Throttling is
certainly an option. The real question is whether this represents any
sensible workload and thus whether this is really worth fixing.

> ---
> 
> Notes:
>     This is my first kernel patch, so please point out anything I got wrong
>     in the process as well as in the code.

Good work! The problem description was very useful and the proposal
sensible even if we decide this is not really worth fixing.

>     I am sending it as an RFC because of these questions:
>     
>      - Is pagefault_out_of_memory() the right place to throttle? It needs no
>        new state and also covers cgroup v1. I first tried a flag in
>        task_struct that was set only when the OOM scan found no victim. It
>        touched six files, and that version slept outside psi_memstall, which
>        hid the stuck task from memory.pressure.

Yes this is not a bad choice. Most notably because this is a well
defined place to sleep without other locks involved. So there is no risk
of blocking other tasks through shared locks. Slight dowside is that
this will only capture ooms triggered through #PF.

Normally we just assume that the memory reclaim will take some time but
with a very small limit there might be simply no opportunity to sleep
and this will turn into a busy loop effectivelly.

All that being said I would rather move the sleep to out_of_memory to
catch all callers. As long as we conclude that we really need to have
this fixed...

>      - Is HZ / 10 acceptable? Medians of 5 runs, CPU of all tasks:

Quite honestly, there is no great value to use. HZ/10 is as good as any.
Considering there is no other way other than external userspace
intervention to resolve the situation even a longer sleep should be
acceptable.

>     
>          sleep       1 task    8 tasks
>          none        100.0%     102.1%
>          1 jiffy       4.5%      40.0%   (HZ=250)
>          10 ms         2.5%      23.2%
>          100 ms        0.5%       2.6%
>     
>      - The "Huh VM_FAULT_OOM leaked out" warning also fires in this case. I
>        left it alone. Should it stay for a memcg with no eligible victim?

The warning is not particularly useful here. I think we should drop it
or make it more targetted to exclude unkillable tasks (oom_unkillable_task
is unfortunatelly not capturing oom disabled tasks because dump_task
has historically shown OOM_SCORE_ADJ_MIN - not sure anybody depends on
that)..

>      - Should this go to stable? The commit in the Fixes tag was backported,
>        for example to 5.10.80 and 5.15.3.

I am not really sure. This is a very odd setup and I would even call it
a configuration bug as there is nothing kernel can actual do to resolve
the situation. As already said I would leave this alone unless this is
a practical problem to solve.

>     I checked the Fixes tag by running the reproducer with a fixed limit of
>     10M on v5.15 plus the first two patches of that series, with and without
>     a4ebf1b6ca1e. Without it, the task finished in 3 of 3 runs and peaked at
>     28-29M. With it, the task was still stuck after 5 seconds in 3 of 3 runs.

        case OOM_FAILED:
                goto force;

removed by a4ebf1b6ca1e. This is exactly to prevent oom disabled tasks
to runaway without any bounds.
 
Thanks!

>  mm/oom_kill.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35..80630fbe6 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -45,6 +45,7 @@
>  #include <linux/mmu_notifier.h>
>  #include <linux/cred.h>
>  #include <linux/nmi.h>
> +#include <linux/psi.h>
>  
>  #include <asm/tlb.h>
>  #include "internal.h"
> @@ -1218,6 +1219,7 @@ void pagefault_out_of_memory(void)
>  {
>  	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
>  				      DEFAULT_RATELIMIT_BURST);
> +	unsigned long pflags;
>  
>  	if (mem_cgroup_oom_synchronize(true))
>  		return;
> @@ -1227,6 +1229,16 @@ void pagefault_out_of_memory(void)
>  
>  	if (__ratelimit(&pfoom_rs))
>  		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
> +
> +	/*
> +	 * Returning retries the fault. If the OOM killer found no eligible
> +	 * victim in a memcg at its limit, nothing has freed any memory and
> +	 * the retry fails the same way. No locks are held here, so give other
> +	 * tasks some time to free memory or to raise the limit.
> +	 */
> +	psi_memstall_enter(&pflags);
> +	schedule_timeout_killable(HZ / 10);
> +	psi_memstall_leave(&pflags);
>  }
>  
>  #ifdef CONFIG_MMU
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.54.0 (Apple Git-157)

-- 
Michal Hocko
SUSE Labs

