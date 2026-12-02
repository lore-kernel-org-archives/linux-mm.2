Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98C30606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uQLGIQyo
Received: by kanga.kvack.org (Postfix)
	id B5F3A6B05CC; Wed,  2 Dec 2026 02:29:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0F246B05D0; Wed,  2 Dec 2026 02:29:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FDF76B05D1; Wed,  2 Dec 2026 02:29:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 77D8A6B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:29:34 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 100431601E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:34 +0000 (UTC)
X-FDA: 85498217868.12.DEC3223
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf20.hostedemail.com (Postfix) with ESMTP id 883201C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:29:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=uQLGIQyo;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf20.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796196572;
	b=oYnziHgsGkQ2SLYzo5doSBJRp8M6yL/BQCvJqBwpOL6yNf2UDtahxCEOTuUFnAqog080v+
	tVNAup7yIt7sZaCf3jSZoZUNJeO88CQ3Ra03iRPVx15dxsbaqnWUy0YQ64hXbpW7rq9iYB
	VKcaIptHJbomU0zJhSJvRJZ3N70vo8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796196572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xAeVQPXuzyV0X79lFkXPVtzT0DtarNilaY89SeHqtWY=;
	b=B0o7WhM2bhVvCDJqwQdR/VbjZcM+W/GDj1vPMUFcgeCppwuobioBI/IiZTPkVMYXTtFXHS
	LBhkKMjbLzWC/E6AB4hY9zCyNq4c/WRJuHIZ6EeHh2Mq2wT4b+ltgrOvlzziuer0lodUgH
	rIpofLqHMIYv+/089DVDhyCf9e1iLlE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=uQLGIQyo;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf20.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796196566; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=xAeVQPXuzyV0X79lFkXPVtzT0DtarNilaY89SeHqtWY=;
	b=uQLGIQyozuDU6DXdS3PETq6t+wud40ukcpIXIQMLeAkTELAH14j/90k1VqtgxNKut1s6atoGB2S0sM91plyxCxa/KcXv2zav9F8fMPYJJDKp3qZ1szHJ+mdVmme/I7/GfdNpgylVKmTfDmx5kPQPiAPiUsTFtXDE77NNrzeKTq4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=80;SR=0;TI=SMTPD_---0XG87DUL_1796196559;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG87DUL_1796196559 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 15:29:23 +0800
Message-ID: <18f0d812-ed97-437b-8afb-54a55ca08850@linux.alibaba.com>
Date: Wed, 2 Dec 2026 15:29:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tt1ir3sttrf6g7ifpz4rarjkca9mc6hg
X-Rspam-User:
X-Rspamd-Queue-Id: 883201C0004
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796196569-313841
X-HE-Meta: U2FsdGVkX1/aDTz86zQ0zeJJ5N33mSk4Wf+uSsTWNFQtpaGvGApH29dDdTA40qv5qMPQ8z+YB4arHkMaEWWhlaTVSLAhO+AnL9CHta4r9H1aarZGnEweaeebQxN6lucfEZOmKGCZybkxOm5IUF5CQbBjfBu54pA31Q1/P1lofggwpLr2qkpJo6RP+D3ynq8HJxdOGsBu/u3C5m5u+G6d8+NSwgZK09QGhFBKuTxaR6rqa/OFmMJ1yXroKaDtdl6dhokZF6DReV41hG0Ok7qyohHdNkcZon8dFdTlWqWy8p7RrhCJsEz/k55cuAxz6r0i+A649OuV06jYTldrH+0K5pe3fmUOvksgynTko0zqp1zjNhJJCEXnExsd3gXkwovhohxJxunO9Bk6YLAexEQ3R0zfOu9I7MHtLG7Bi7zoJtrL4f356yqP8XsIlSbFlRyyAZGw1mZxcBMI3CBFCpIV6jextr7edP1GzV0HS6UWfS2NfnQhrNpOiCfrwZC/BoqTg+EmBAwQwYVQ0iZFECcCkk8pcVQJa5nBH3pcu2iKtSx1uZCN4AgKRPxmAaA+/tYqSno4QV7uMkmwoVBoGpkLBqNun8oubk/mdPoGOyWaSmzaD0HLTkiQBQ+Jf0CaF9nJguNjsnym6OthRJCMTEeyTFGAnHaLv2rWaIqJrpUAws6Gb2Bf80Zy4uli2Cb8BdFEODKh11EQgTV7lPyoYptvQgiWKu/viFHRDJJDJP320GwkjOPq0s64sexW2Nvoft8SpGDv1qRGZ7GJKT/kJfo/VFJugrZxtGBJDUDZ+MQNsK4DOzELIZUpmNuwPbnSAy5GmS0D9r65LRU1TrNOgJV7QJ9deSGNEPTIoWgu8gc5bygJOSTXt54e1YG0A/kb2tQGEERt0umDv9Bl7ngeNejf9Q8iG81Iak8obAgLp3OHpELakHN4FjCXMEnbjd8+Hd7z/vViteXNvCjiTj5REp4
 EX7yztN9
 v0zi97DYZzSZcOjMG9ZYFScXsqsXwkm1ahRAKOIf2V+FIEvZAYkYDNNSAag2Yy+eKy/XINTlNxUJ/IWORce9y9Vnsb+bHt53LvboifiX40nfOiE83Yi57MDNIu7/Tz0ax/bLf40Na8INJ5T+d+wHtOW4pmMKmo1gqT7yh9/btUmeLrc6LqW60Eky9mE7gbP2doZpiXHq4pynIYabKqA8RqTb7CT2vwFOvkjf3R1Pa2cDCawAUDcWg0OFIrxoxP8T/Yb80CZxFLvqlwH35hcd+1VbeqC8XKNkYMk8HXyLOg6iRQCu8vG7WGx6Gd47uN8yhke4aXdjY+hfQhyqQWfFnRdX/iXwzqZPx9DbU8G99/QPzxDK7wdVzICnkArX8g6tO2HqrEESbrP7HxRehtBlbckJCp2e5dtMeK0lQepzyIZHY6E/7z0QAOq8Ln2cichZfytvCUE9+R3cN9di0uQKC634wTRHbaeaNSC/LroODxRjyrwEQWvVvnDmTmyaEaH6pjJrmRW2DnuoQmLKpWAs8HoVBWT9doFZKn33Q4R6INOre/Vc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Agree, this is not a stable fix. I remember I discussed with Hugh early 
on that the smaps accounting is tolerable here, since xas_get_order() in 
this function is not reliable either. Anyway, LGTM.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

