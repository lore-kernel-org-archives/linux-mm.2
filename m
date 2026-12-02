Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62BA7606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cnQTeJsq
Received: by kanga.kvack.org (Postfix)
	id 84C386B05CB; Wed,  2 Dec 2026 06:47:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FBB76B05ED; Wed,  2 Dec 2026 06:47:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EAF26B061A; Wed,  2 Dec 2026 06:47:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 485046B05CB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:47:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CA92A80211
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:47:05 +0000 (UTC)
X-FDA: 85498866810.17.891F531
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	by imf20.hostedemail.com (Postfix) with ESMTP id 970421C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:47:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=cnQTeJsq;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf20.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796212024;
	b=uLTTi2KHlDRGVoHL6LhrQDZeE+b5fMMfM24CIuWUdSTnxrE/zNeVkYm1FcoPyu+pIkA+EO
	HR2G8B1EapP7TxY+NwNWaKq6+s87elHNoB6a7B5UHEIdfoNfLGfSGb0Zm4ehdab2OOLDth
	xw+kdq/PFsQoCM7J/s/O3GNX9Q0ZNGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796212024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3AVhcX7zdvFVmnxK//ApGlIX+BlFYnkW3n4U+CIxYvs=;
	b=rl1wmPvFODx3Knu2x6QEi77taQc8riWFkIenHDSFjyp4OLEqEwphDOGWrOVcBA5QfKzKyf
	ggG7wS7T8qckPXGgy3d99PGDwzt4yg7ELFt9KsovGSRV5nVVxs9YDao+LDXqcYlsH3OFla
	q7towaMjMK9IiZ0xTMvdcdfXmdZ2srs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=cnQTeJsq;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf20.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212019; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=3AVhcX7zdvFVmnxK//ApGlIX+BlFYnkW3n4U+CIxYvs=;
	b=cnQTeJsqh4xwYjKX1fscSfLuSpHHKJzo6YqkMcPbxlmh1Tc6pw5U07ejMRdEr2kcA2/rRsPvEMlLSp6dnie7tSsL14RwqlJ0c/PGbbGeCWUUG/w69cLj2P9lTXy2tqqLxZHqigs8prD3wctTue5Myiv/QX/H6FhZ20hchTdE/7c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R731e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XGAFJuz_1796212013;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGAFJuz_1796212013 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:46:56 +0800
Message-ID: <5a59f5c0-14e9-4d0d-b039-97c179ac44a8@linux.alibaba.com>
Date: Wed, 2 Dec 2026 19:46:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/32] mm/shmem: don't skip parts of a split swap entry
 when punching holes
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
 <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: b99dfg3r9qn7cudpnwrngtczwu6dt9n7
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 970421C0008
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796212022-397197
X-HE-Meta: U2FsdGVkX18wi8pvO6A2KcmxN2sIrIZ2tHHSLriFoHaHubVyJ8R/HiSbfKINvnYputKbkt6JEC+esq6JX0V2ulXUF21LYHhkLdvbFJrpN+9LPbzhs4+/4cbFlp7v1oJwfAcX+23qhnD+mqNPLaawq7OMH1BqMvicTk1iWLHF0dNmLmVmCL1StFU2Ir+p+B2hiS/MMi4FxS2AvOF6MUPvc2p1NRAfXAiHYXJOVe+p97CYq1rwZzDrXg+t5+V2SPRRNMeA8nLyK04PIdVl9/gOoEf49J9vGyHic85a6A7RgqF8nQrLjIRxTdfnYAMquT5PYVZYM1vsVfl4JSc5st4++NJXdUBhSiCsPyy/d55Ol2SN32tcpKDarxuU/nt0rSmPOgKUPwUULIU1oKL3M27WhKto2oyCzQgELu6/9smNTYJ7bX+kbpuzVDCodEGflK+ClBg9Bso9rNtJ9ExZRkExDKzhb0dNh/iHRfIuef+curzh6CptG1DKqy7BS4Ll8ndU6UotWnQVmqyMbO22KhuAh7nu/Vx8+GmWGLAE4TYt4k4YXM6bhL8CQAkoQCIAq/+j5kzMzQCWCHVYRTE53cErLUOMyu1jrx/B5NhaS/BmCx7lJVMbyOykfbZZJm0NV7p9IQHDEVi/HOIHa2y8qQRY+mAGQg7i0NsxkpL+AMuRnZ+Un/eDC5k9UmIxGUVO/ZNsv1QFcwZ/r0qKXEqaJ/T76rOxbV8m4/8vGAtu1w+ERYa1baSrbx8iAKfNVZtv+DXWHLjrFu0wOzufWL+J+7sPabjrTYeDCh/waaJYwRr0+gibYgpLz9LCpxaXJWW1Ym0/YjldDOfEUJPln7tgGR7XszP6dh9ZOleGtpTLzr9kU7elQ3OapnKZsdTUJVax1h465AxCpg6n6DdZTJl7YKY19dud2Os9DTRFkReBpnkzc5uZ8RjESMhygY0AvH2lD0yo6VtzVBzqv42D6C1OQe1
 Eh5BI/Rw
 5NNAXtGi/ANWEVrIGulzEyFuAF5cprS4cdxD7qDLJGosflI1Shf6VND8yaDDUYlERrPNcxxaY83jyv5l2EzcfNNLNrkwUv32FnvX9V5EJHNWOVDhvanBhsu0Io7KdY7VtYWY1jOYNTeTgiZ/GPB4cm0D6D3QXC0IPtYM6LCEiEdAoRQzK4p1U2WYDvTHCAcqIbamWtuYa707XW2GUZetYoQaEH9rDy+AiRGHQ97LQu1eXc7mtml60tQfpkiTH1hQ7DjbbJwgo/0zKxe7g6sXQnnpFdlBOvGwhcbd/eQhAFb+LBOu7UYyFY6kTC9P7QFm5jmQa0elZrl8mQdBhEBY+BxnVC7Pss0XtGfDIg6mS+hzqGtCwMj7nnYLNv7crSIBzKDEr1G3zjfs2HxXMOBAa/9w5IJhWmA7Fg+UTnIHm3rxPL3Kxo2g8IkTNhpxIKDcMOzgo/eCKz+VD3PCSxrp3Oei+BfNqKcHyhGlWdkCaWXQKxdm+o3AS2Up7SrxgB/Ia0TBp1fRe5hG+oc5jkYya91GrG7AuTNfv/yf4EY9sGKRTo/s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>      hole punch                        read()
>      ==========                        ======
>      find_get_entries()
>        index 192: swap, order 6
>        index 256: swap, order 6
>                                        shmem_swapin_folio(), index 200
>                                          shmem_split_large_entry()
>      shmem_free_swap(), index 192
>        order 0 by now: frees 1 page
>      shmem_free_swap(), index 256
>        /* 193 to 255 are left behind */
> 
> While truncate scans again until nothing is left, a hole punch only
> makes a single pass and does not revisit these entries.
> 
> Consequently, punching a hole into a shmem/tmpfs file with large swap
> entries can leave old data behind if it races with a read of that range:
> fallocate() succeeds, but later reads return the old data instead of
> zeroes, and the swap space stays in use.
> 
> Let's fix it by letting shmem_free_swap() return the number of pages the
> swap entry covered, and looking up the remaining entries again starting
> at the first index that was not freed.
> 
> As the first loop in shmem_undo_range() already frees all swap entries
> within the range, these additional lookups are rare.
> 
> This has low urgency, as the race is hard to hit.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

