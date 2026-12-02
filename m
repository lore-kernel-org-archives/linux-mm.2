Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 233D1606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=h6CNAgTY
Received: by kanga.kvack.org (Postfix)
	id 2FFB36B060F; Wed,  2 Dec 2026 03:59:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D6F26B0612; Wed,  2 Dec 2026 03:59:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EDAE6B0616; Wed,  2 Dec 2026 03:59:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E6C206B060F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:59:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0061880212
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:59:08 +0000 (UTC)
X-FDA: 85498443618.03.13CF46B
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	by imf22.hostedemail.com (Postfix) with ESMTP id 27DE5C000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:59:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=h6CNAgTY;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201947;
	b=r6AOk73+8i5aNMpPFT2Xeb4+EwDBymXsRfHla+cIUYPZqBy4LU3Cs0zsiqQOzwm//I/3ui
	EgRCsR4f53TARJRC4syoRA8+DABueq486eUQEZTnJ0CAhQdq6RhuH8u6WluGcjAV4OsQa+
	jVklI9KF7lD9emBsLbYwtVUlvT+toEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pdt04Q+lP75LEv98gsQarQnrKp2EgQoWKPkV0LudkTA=;
	b=Pm6tV2mtQV8pMZBz1Mzdf3jhmElZWzYMUqFMkzeK/zqmHOtPkdBoljniv7Fx79M2aNjijD
	NSDFsAh/2YIbVt8VSNShyF34GYh+yDIKWNj+S9+6b6rerjD7o4d5bBojQsycdZ5J5RMyZi
	kfANndxAN4QvxUd9rSy+3C5iffC/KSY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=h6CNAgTY;
	spf=pass (imf22.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796201942; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Pdt04Q+lP75LEv98gsQarQnrKp2EgQoWKPkV0LudkTA=;
	b=h6CNAgTYhhsFBs4Pfnhhpwu9yH7acHuhpoy70HdKAiamLXFl8mKaZBrwItqdGARmf2d3z1AAxW6GjpLTPsLKDcIhrOrMrK+dQ3yMd9YfpGfmDbdAmJ75MelY02h2CUL92f6csA6m7tUtlPB2UmpjU0FEfTZwdk29hSsZldw7g/0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG95GVL_1796201935;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG95GVL_1796201935 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:58:58 +0800
Message-ID: <1bdd5934-39e1-44c6-b9c5-6bbac87eeb24@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:58:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 27DE5C000C
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: uqhege9fufnpwz4s4zxhbf5yjnp1nfcd
X-HE-Tag: 1796201944-169231
X-HE-Meta: U2FsdGVkX1/J6waOgxwPQzeZ4BvNEMGOl4SehpZgfZ+2bBXHxMv4GTcOCvKNDa4UlyDTEC+SYCed+bEr9YaD9QKwNLfKhy4mVuYI/Yk18ThepCzDB99C/0/RywwWC+B69RCu4K/Rp0PllukBeMgI8x8f/z6aCx/gATLZo0pFh/8ubTbrK/0EnZpXF4qnbyusGaf+2pYSiWcH9kITwodyFWi2MQdg4eldbrnNTzX/DevuqX1zvA0b1EUe67J7aBo76Y1z5yC3xiLNpdDZhzVJ2uI/tu9HymscegTyco4Y0tdJxPgv5KazFPmUzHrSbxt90YhxRr8JKBOoS5f9FBAYdphv/WQSPFaa1Z0t1qJ9IakwLIvck3olHxhiQg1RE6KPZ7U8J4S+Uk6damJSnTS48kX8nEe1RAegyv6fTNbhhdM+wWEYt1vMT/JqU0TeVqAZJCz7F/BF8xtn8uC0dzVbBbSwFybx/ChRVQCeRZhVTaJpujsd8YWUs8OtgJ2g7IeH04XN+bKe0MdJvWz3C6oGf4cq3ShLeao1UaBpuy+MstvVM2JqKyqi/Uxf9ova+sZ6KQl9oLYkeMPIst8kHDTeHGkJK1vi0G/smPXrzOag5xxABWq3sXz1yAAqUd9b+YD1o/HhCNWa1Be5yulONzbo+u5+7+vZlPZz1Lu8nvBRtm9wyMld9QAqqeHOwBfm7e1F2yS7MD4y967Tu0akfmYW6n2IC+euu4s1mq0zx3NC6VVZbKMhX/ewflo4+gvufSRSkYyAPB1gO3o+8rE9tajRsuToQXvCcpT+dpRd6538RpJh5brkmrg4VC4fWbH3E8iGnKqQIUsUBMf+xynO9xeM+pj99As7g13QAYJDMeXGikZzgUAJotcCnHJzTxEj6NkpdviM7iKmodl2yHg0jjEuc8Y9UGVrn0FdnFmKc1glPxRwP3NNkEkg6+d/iM/zRNCnm2cfHIK4t2UySy9OZRp
 QK8mGb0v
 ntXdtlpiBEnVaSpNRTQbYM9rGoQ5JqFFk5+jyTIsrFMIGvR+HZusJ8v0769f79+cV8aWL1eESWJGxuGNQdl1kh8gwe3zRT5jK7e4aCS/ZRDf3b8rdb31Y47x5RS5xYU/6cClV5YcZ4IPy0vylSaOqseeX9JzWOmkfHONq9A0Q0z+MKQO47bAahqT1i2jsrtWge2SxS5pYPYcIMBQnGdpgFRw5xI2JQijcTeGchozaArRbuGanUW/+DvGX7qlJSPLtSL8aElZaPOvVysf01t5ozbpuHnQaIwp0vJRqXuJkaqWvhb2SOTyTP3tV+SQ0LqYASOlIgPJg2xYzcPLBncjk9oXOTAdvMpmQ7TvUCptC40KXKWwxQA287F/QEQMswff0xxtg98gZ5V+KDfPatwM2BTxmNY/zvQjVLzv5htuyKX1nDhRO20jsLoDh5qnSbLcs1ZefMGHhVulkdXc8PupAFJQ8Qas/282bEOEwg7yt8ZfK792Rc7h16865sbkG7W3HG/HyK9w7lQRnAmTteY4sx8NOUU/gjuH+df54IDA11ojyBAE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

