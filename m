Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 193E5606A334
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dVAlKOAQ
Received: by kanga.kvack.org (Postfix)
	id 3F3346B063B; Wed,  2 Dec 2026 04:20:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CA766B063C; Wed,  2 Dec 2026 04:20:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E00E6B0644; Wed,  2 Dec 2026 04:20:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0E9CB6B063B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 988E0140222
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:12 +0000 (UTC)
X-FDA: 85498496664.30.E5DE59F
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7D48340006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:07 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=dVAlKOAQ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203211;
	b=Dqmf6oBY+LsB7tmXEcCUujcnUyHkW1/TyV9GlEaSpstEyX03Zqtm6fqb6xerNDnPG+pgTM
	mG2KpzWvOy5DSWiorONx8fcyghs9qJPRyWMz2anfnCuvzZkqnQGOaKknJJg9ebBP3nQQSY
	vwgXEjxGvBagwMHRmkBPyr0t8u6eHS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aUzHNmBMf/janTiyO9ShnEG1c8zq6kC7nWyNPSKuM3Y=;
	b=znkXU/EBNxlZf6Ixy9w+IcqGhiZbUUP+hmDdAgd+eIXtNAftr1ljAamV5AdN+i+wCLX+uW
	PHUjpR2gd37UP9vBr0Eby7dNE9SekGSdv35fhQc7L46hzuU7uuQXwW0qMW8vsTw09BvZQ2
	oTzeQqo6QC/5PqP4kezRURkTiY1XGzo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=dVAlKOAQ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796203205; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aUzHNmBMf/janTiyO9ShnEG1c8zq6kC7nWyNPSKuM3Y=;
	b=dVAlKOAQ2UnL37BqK/vkTy7Rw4QFUzOwG7rUnOy+0GYsxzEMOO716JShC4paIbKpn3lLQun10asS2v5PTmzcpVWIbtENUf5AvN84EA7b+SOKVROhLzke/YaS5AJF40P/WbHbPePbtWHvUqFpoZS4IqPmHaF/PiYQI6Oi87fYXzg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=80;SR=0;TI=SMTPD_---0XG8khsX_1796203199;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8khsX_1796203199 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:20:02 +0800
Message-ID: <3385aadc-76bc-4ec5-8062-f52d79b236e8@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:19:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it to
 LRU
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
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wnafgn8smypb7838gpt4aefwm1pe1iug
X-Rspamd-Queue-Id: 7D48340006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796203207-119245
X-HE-Meta: U2FsdGVkX19DrPxQO1Jdlir31bg/3idIaX0D/qJJaY8st7JsoN1qANzfM5oj1Di2WHLzdrspqkBsfg45lzGwqjO10+KJADVllm30M42/UtUpxIXkrm3srde2GXdZ9+iSWekCfBIYCrsSB/54w4IzIuzA7a5jPk1GF8feY4y1P29vbwD+aY/xqIvfkh4F7Aab9LUvMHa7Wmm/uhzHNh4jlger0C0rTJ7r8jOfHKcYNLlVZOIwcN4RjmJ6Hw/UvZlqSyxZLef/G6qWMFruK4cSThARpua9i5Gj2xUqILOcPB9PuvNXMRLrtf33ewiBbV8DwSj2QDeY4tg+1EGnpqMu44ZS8HA0TCEpwW7jVIdfKD92dmeSwh9vbyoS9ZB3pD8ePzTPWAolYOcIVQCV465SoqWvCwPY05aNTfak2CRIu5VmbbWq49YvhzpZpU2BoxcMXBZ8qKBkA3YLTTvo031JbvOwEcbc68J6Dyxz1dMJuSbcuaQ5KErmpXapguATscUxDfSzKKN1vgSKVaCj58nma2Ip+kcBOSRfAifqe1XyhAjOFt9TpSNER2FCAanJS+r4dA3/LTz+Gp6PRjJ5u7lDWDI1RCNU2DcRZo1TXoumvIS4QvoC2LKScrxQLZqHLXLSvi/W5u4hCH2NiaMzIBFW4MWmemKofKhHxklcgtKa2z9clUSooXeys7DSXkA3IGyOPl/rThUgag+5ckfn4Z65A1p03q1UOPU0deOkAEQXvrBl9Rp4RC28vmnJxIA6E4hrqVCwBKO+KEFOPixSKnDHGIYx19/tqNvH1jr/3q6tJdVQ6pLcfE6V7X4nxCJIsPhpPI25+C+RI4Vtvw1exHlOdQ+3LXaM2QQDGypCOYFDxr4LGiY4ZtjwDTqvBIc4INvHXQD76Y9pPnXl7ja0DZj9yUf+NofRowPJSKe49oR48pmVwcq6u8XWJwJjkBgfLreNXv05drrWxEmF9iwerL8
 5kAzlVm3
 l/kyHCU7MJSvq1A2ufOzYdqRwzX5GKe5g8OULXCtTidmUJkOcI8m5wey+bRle79whcf3PPYoABZLXlM7YYpJ7uHta9r/ypns/y1/6Zgqaa7Z+Mny0VgnLvM+5q31Pbvq8C68yYzQ6V4YkDpp4iGyb3MD2uV9JwaHNRHax1XrjZx7My5HVkIoLFRC8MGBa8zQVaBBqMSfv+Ta6q8kihZBk7BOYbgDR/xtTmRJKTJ6LaAVqPy07pexOyZO7rHSZIfv8UK3HKigJlBffZo+glvYsJZSnajjuoGu9BdQs273HMTMo85t6vTK62jcEFhzcktB+9Q/OJ1nZ314MqQwVno2X26Hg1125OvgyWaDsh8GKiXJvtp7S1zwpu/hR+CK5E/aeD55PvU1b8bcNCrMZwd+JbH0UDoLld+0yCKn35ipHnBLO+Ag45QWxdCduTCkWzax3h0fyfszzgVi2Ldw/PIDWghoffUfzVEeGSIdDiY5lJvplIfFZIK/Houl6AizQAjyXVZrNFIVu5DXkc06dF3wX6PQXQVaY30FS4/T/V7yLuJjei+iHgaa3s2ZfymqpKtcyvBnKBmiLZxtlkZ91RCrO5SI5/QgNNvj+0QtBUm+b3B+adMPUE5SCrJ6QXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>      collapse_file()                  SHM_UNLOCK
>      ===============                  ==========
>      folio_add_lru(new_folio)
>        /* unevictable */
>                                       shmem_unlock_mapping()
>                                         /* misses new_folio */
>      xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

