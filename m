Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 501DC606A33A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uDfjz5+O
Received: by kanga.kvack.org (Postfix)
	id D8EE26B05BE; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D40276B05BF; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2CD16B05C0; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A02736B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DDD8D406A2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:13 +0000 (UTC)
X-FDA: 85502821026.03.AA889EC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9A38A140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=uDfjz5+O;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306172;
	b=1ge4ptOpSzTUOa2Th+YG5e5hu4oD6YBM/50DVHW9gkau0nT5DqeiNEIIHWczsUDVuUf+me
	h7XTWuTUYw6sq4hn9AYaYLd1faUM8loNrS6fp+6S+fRni2Xp1U3TIjN7R2bj3Ne5ayek1T
	WcjWEgIR8iTxA8NaURKhcwQKFtjF63E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ch9btgGR+zqxLCbMl5L4LoVgSWxBmuAnLEaxG1JCgbQ=;
	b=JupLtUlp+USWi6xgGE3gHcjlUu5zDZ1VSnBszY7hakNuO+u0Ro2BkBymlmqBk3pp2MuLzv
	gcMmMtd9PvpO6xGrYfVHDahoGGNgX/+YAPA4Jd1AkMaFuit3ltLupGIUBHede0CH4YMDpV
	1Cq0Ads0F2LhpTkgrcp0PbjGI6WoU6M=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=uDfjz5+O;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf09.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A3749497;
	Thu,  3 Dec 2026 05:56:07 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8086A3F7D8;
	Thu,  3 Dec 2026 05:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796306170; bh=ZR1u/Hwqo13TRHCguYl7U0WO7eWBgUEKIc8+lTsfyl4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uDfjz5+ODkO5acKnpXujwQlizR2EBDz0qdND36w3PXIf7vpbhlJ+kWZS9MJ6mSWMr
	 RLjR8U1hnHHJmHwFJMnKlg7EpGENifVcn9ppiijm9HUIPbnEe+3/tqxP1RefwzYCad
	 3MPNhG4RqBai3GFK0/9u6mon5ABNmV7WrY1pqia0=
Message-ID: <cf57ebc4-25f8-4532-9b2b-853630c289e6@arm.com>
Date: Thu, 3 Dec 2026 19:25:47 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ehj5m6ce4owbwuopbfzdkt4zkgo5b6z8
X-Rspamd-Queue-Id: 9A38A140002
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796306171-865861
X-HE-Meta: U2FsdGVkX19LFRX0LQnaJx92nWfidFFiOM+sxs81HS4ktTEXG5Nad3RW5jkyfqJdyAQQksrnoudjPVNPiGaJq2kFuoaSPaGAuI5P2h7hsHinLKyZKDT3Vg2K0YTbRB9f6NA4mHrxwbV/4MBRBRGROUWLgnsfYADCUChp1EKcybkFIPOexmITFHYgAE6yP8C0IMv5u6WudRl970DWS3qsQffHTh4klcKHzMZLCh2UN3c0USs4vrP2Z1teEViO1lPRaoL7nfWRQOGH2LKCW57im1KDyN0qpIc1jUarMA4McvENt/7gfUAmMqP48vmhubqXm0I50TsrEskqM99sck1kUvvPWE3DgOq5qt9OOKtUlCyGAjsF90LEhFyHebSb3U6KR5H494tB5L/b/ql2fvXFOBrEekBw6fBKbdfxv2kcALM6wgaAuT8uIkpqOnbptGL8VDjewpTLeM5lFSiGNzYQWybCFd5NjhZmEUz42AiL0xX8Gld9tL9tvnwzrZjHhMoN/XFNEjB+KdJbS2jRhRh3qhdyjlGnpxXsKjpDjTy+wyCaXPsiE7l6cPh0rVz4zTkSAavMpIpJdqxyatDwOvOKM5k8JeXx1bOSm18FTH7ipCcjQnJmlaxupIqCjondz/EFsm3QqjbQS5Mn6m9Ix4XnsenwBtZn/I/8CAgL0A0IheTfvkevXPv+MIuAE4q252LJZwe1Tfo4r+sBsK1lQZQMfOcRYaDUN5X9ppI+n7aW+jzOHZ9SSwyqn3AwUFSrOVrm0VTRxAZZXAm0oPDt14Ya4IX7nznOTsqdkp8KQHnuzZMSZqoTGaikeI7L6O4GtHxzuxL/HP7b+BGoVBVzmgSvlhjAh7kPB4lFY94wNLIDq+/RS9pFnoYF814cw4HoXKT2kKc3Di5WGTvTTjymr4Illm9jLgCj6uB1fu2nObGhfuRyksGiGW4BN1vgCK/aimOz/ZseflnqSvVPnualqcq
 tN5eGngA
 ollCPGNAHflwEhMJm427GGFbgt0zXxXPiATWViBZWddlIfqelcym4xd0FTGgvoqA4xGJz7mIf+bm7XZe2GNuNp60l7xERCQAy0BVDwY0/z/Sik+VNPCgqkKxR4IXEK3JdqLjVA5znmJYsyc1uLl3HgPO+OCv9FztEsr4N8StrxwbFBvAHbNIPr0hjfms1z+ntPLyi2aDZbBdPlct/IapdonWAavbaWABqsdsEyNK0PgW9lfn1csqf5N7kd0RgekxysniVOOYp9o2vKUIDttwrcuMYL1Bnd1+8YdmMSt/DwusaHkQN7RGbyEL+XqgwQxX9XS8VO+PJYJrchksVwa5FvjPnusQeGdHQ8f5BGQu9Vzz0Z59zes9U6GRy2wiI43bkHRQgsH88+rqqAfL4TW0z4m3fmShKxINwVoQ11v3UmkYoBWZ2ANNyyfMON3Uuir1SVJdRf8Yan8gzvOO87Ny+E+NKOOb4ZCEq4Lwg9H6XzOT3IxnhO3t/aUBlZBVgkfEgYMlLQpivmka7xjjGyHbLyOl/dblvLEaTkB1Sydge3KWryFT86RRkeMiZoKqO8d/NYjd/sRtVRU8Y8e4/Fo6QqOOBy/7T1nOD6bNrQ0BlnkGtOsV5HoIhMcVDc8pmJW00YA+ukmxa/DE5w6ve63kZivWlxceRWzLUB5Qa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/11/26 3:36 pm, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/khugepaged.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 091e4136ba037..0495fb1a9e31c 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -4,6 +4,7 @@
>  #include <linux/mm.h>
>  #include <linux/sched.h>
>  #include <linux/sched/mm.h>
> +#include <linux/sched/signal.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/rmap.h>
>  #include <linux/swap.h>
> @@ -3372,6 +3373,9 @@ int madvise_collapse(struct vm_area_struct *vma, unsigned long start,
>  	for (addr = hstart; addr < hend; addr += HPAGE_PMD_SIZE) {
>  		enum scan_result result = SCAN_FAIL;
>  
> +		if (fatal_signal_pending(current))
> +			break;
> +
>  		if (mmap_unlocked) {
>  			cond_resched();
>  			mmap_read_lock(mm);
> 


