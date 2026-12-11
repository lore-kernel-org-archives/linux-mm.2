Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47FEE606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pjY5gekX
Received: by kanga.kvack.org (Postfix)
	id B99BB6B05F8; Fri, 11 Dec 2026 04:28:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4A296B069F; Fri, 11 Dec 2026 04:28:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FE86B06A1; Fri, 11 Dec 2026 04:28:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 853F66B05F8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:28:41 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E7B4A40977
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:28:40 +0000 (UTC)
X-FDA: 85531177200.21.2A9F3F5
Received: from mta0.migadu.com (out-50.mta0.migadu.com [91.218.175.50])
	by imf23.hostedemail.com (Postfix) with ESMTP id C9A9C140006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:28:38 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pjY5gekX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.50 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796981319;
	b=IE+H1XZwkWOc/xAevlQanFMeRGNEOtyzyaL+RmOM2eVlxiCyh4h1giaGU29OclizOIw5uG
	AFBwfzFIsT/nIvP1JgOJMG2/8gOtpJ4BzISFhZV3Qo5aIKS/CGPd3uQrfHuibNtmzc+Sxw
	cNi94tlvZ6bM6gFROIIQ+8thiHHKeeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796981319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D12wOb3NlCoZutL9lPt46FyKeEu6TwWZd1/nKM+QUk8=;
	b=GQGzWmK/GgsT3OYoEyWQJHk75NJw9EAqbSkyA0hG25KBU0A0OHal4ulvuR83UyD9RaxIzL
	IU6RVtfq0ckBncgzu/XgkrNLubDOV5ch6hZwBDra60ukSZD2UA0HIBdTqGmzufY0DtzQ2g
	mwUJ9OzF1PcUB5y/4TGpghwgivFWKGE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pjY5gekX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.50 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hFk2aLj9Hu6MO6sKgFeWhNuqsLfXAIOpfeGpD4RxAMc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796981317; v=1; x=1797586117;
 b=pjY5gekXOIHPKO8VP3YZ6/55ZBQrRNi32/mYa+JUT4et3re4TjgaOV8z6VTiagkmVbj7QxO1
 RZNU1T6GkvkG7WPMMbv+byuQ1kHjou211q8pAlms28+Bpdl1yLQTGpy9HED4L2HnCJf3PAWbcRq
 jmPofddizcjlA2ibjsJnWsBY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 68036b9430307d9e;
	Fri, 11 Dec 2026 09:28:36 +0000
X-Mizu-Trace-ID: 68036b9430307d9e
X-Migadu-Flow: FLOW_OUT
Message-ID: <1ff6f4f1-3fbb-48be-a319-c013416cb572@linux.dev>
Date: Fri, 11 Dec 2026 17:28:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memcontrol: migrate lru_gen mm for every task in the
 taskset
To: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, "Jan Alexander Steffens (heftig)"
 <heftig@archlinux.org>, Brian Geffon <bgeffon@google.com>,
 linux-mm@kvack.org, cgroups@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261211071357.3145640-1-ridong.chen@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261211071357.3145640-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: C9A9C140006
X-Stat-Signature: ikmhstci5r7pmuc4fd1ido57m8zhmq1e
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796981318-752423
X-HE-Meta: U2FsdGVkX18kBFIfuoy6Ry+cO+14x9ikheYthu7VAIRLTe9LAbLHr+bpXELMHc4geha7dK50ZXjWE8nz3ixO1xFneumzcVSLGQ5O8swZDmpcMfM9llC0JuIdoVgwzfTu6Rb2pr/SYREIzsBb1fOiP21B0XGzSbjsY/P4Zt9iChunM5HoFhTVN83I9n7IK0x+jQMN4BZEtzodbEZkmaqB+eb5UCg7NZRt953jsd6kzGnNX/ugE5GnNU/GIoh8N/t5gVTl9Zlzjo+lARz5LmeIR2kexv47gOeqFQ18/mmiCrfaEO9eiZuEOI2HKX0HIjtuugrNgTEmCTGJE0XSDB3rWRPlVBSCfQ4wSPUnshpjjaYgaHTGruBLHdQ434A7J4E8NUQmXjv1b+AVRP46p47XKbEr9Jn4T2B+S4pLEvg635XQyEHkUIEDrB7eCfF3VFnBKf0qRRhYNunKZygz8j6y5HNi+o5S3o2JhXKCljshiGbgXvVh2Y/kE1TBSFHC/iBeX52NdW7hqbsCuZhY1iUWQzJNAXrlCXhGkeF6uELRijRCfQFW582dhC+nS0UCalapcQZ9L+H0GigPX3Nm5Nj2QN6hiIVuTSa9Epe0jnG6aamUvnndPnxEWsmOOLodTMNveKnT9uVd8VnIIjyGBM5wJnPY8x/29X3PBoprppsR25+Fwj4f/ZqtWPzza5k8EGeAzpv/tYNgpXuFxhinEPNHK8ZthrvqivtdH3iHxl72NhqQQTsjhxZflrc5cd2brJHjYjGUwt5XKG1dMI5qgQhigh0Yczppi28oaBZKmfbGHxdUcOi3tGPYZJbnr2pqva28sGX/+wT8fSfmQEWyAJcYz5wMHt0doXui3i2YAtS29sTxguBuX2ezQ72UomXyr3vpN+Ax37w1oSrArVisxaKFWExmgeJgmlkrUFK6FpISGivNNTaf8oe5WgMiLaJNU+hmxnbM6A3xEJUzl14EzRN
 3rlToPme
 vkZYe5K4S9pzQIb7qatM1p3fN18n3wepxt22i3mjSlPY14hMdF679ZY+zOhEbPv9hg4UgedRaZLvpNssWUXhdEnIidzStNYXtmSuO394zFpEwdCIA2kLt2FFaTjiGic3w6MNPEPzGHKDVBvKC+DKvhBV54BgJ3o+45uzi0y7XUvwclVUR2Ijc3oKD1SbXDaypIZ36cGbYgzgaufjF/Iktg/0bpW5YAaG2EFXV2+d5IISHWW1N9AA7eUK225f0slQd600TRm0gLSf+eX3rolazCaMBRqHMgp57g3RwMDClGYyxKInpxcxfXptIMKKLKZ/kYVXcvQlmNIzV/dp3Eoq1/YsrDxv7A+MS5phlY4/iWMgQ1OFdQGsi+4as+6BZpohF4mPiJsiZYOxfpuSi4lfj4LM0f90jUHplsslxzsfQVrva7VOkI2v2BS5jslsKeV8ST2j0djSA1xuh/arIikqXW7U1GTkbkHvPlbGNEg17jiB2IGE6+ASrtcHySqt0nfFB7NDoZM72ANM/RzmRufiX5ImKxkB2nhycm4fl99pqsWM9TJ9cWOuuVbtn6/W3/xY92V9ZM05WoghkzRw2QnZxkzgylzXTpNwKqEw2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 3:13 PM, Ridong Chen wrote:
> From: Ridong Chen<chenridong@xiaomi.com>
> 
> mem_cgroup_lru_gen_attach() only looks at the first thread group leader
> in the taskset and moves its mm to the destination memcg's lru_gen
> mm_list.  This assumes a taskset contains a single process, which holds
> for writes to cgroup.procs but not for writes to cgroup.subtree_control
> on cgroup v2: cgroup_update_dfl_csses() migrates every process in the
> subtree with a single taskset.
> 
> The other mms stay on the old memcg's mm_list, and mm->lru_gen.memcg
> keeps holding a css reference to it:
> 
>   - "echo -memory > cgroup.subtree_control" offlines the child memcgs,
>     but all of them except the one of the first leader remain dying
>     until their processes exit.
> 
>   - "echo +memory > cgroup.subtree_control" leaves the new child memcgs
>     with empty mm_lists, so their aging never walks the page tables of
>     the processes they own.
> 
> Reproduce with 8 children of a cgroup, each running one sleeping
> process:
> 
>    # echo -memory > p/cgroup.subtree_control
>    # grep dying_subsys_memory p/cgroup.stat
>    nr_dying_subsys_memory 7
> 
> and after "echo +memory", aging through debugfs lru_gen walks page
> tables for only one of the 8 new children.
> 
> The mm owner is not necessarily the thread group leader either, e.g.
> after the leader exits mm_update_next_owner() hands the mm to another
> thread.  Visit all tasks in the taskset and let the mm owner migrate the
> mm, so the check against mm->owner keeps each mm migrated once.
> 
> This was the only user of cgroup_taskset_for_each_leader(), remove it.
> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Ridong Chen<chenridong@xiaomi.com>

Hi all,

Sorry, this duplicates a patch Aveline Noir sent earlier for the same
issue, which I didn't notice:
https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/

Please review that one instead.

-- 
Best regards
Ridong


