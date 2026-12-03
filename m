Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27EA9606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2D0jP6S
Received: by kanga.kvack.org (Postfix)
	id 314F26B00EF; Thu,  3 Dec 2026 16:49:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5916B05B1; Thu,  3 Dec 2026 16:49:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18EA46B05B4; Thu,  3 Dec 2026 16:49:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E507C6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:49:58 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6FFBF160149
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:49:58 +0000 (UTC)
X-FDA: 85504014876.29.A7DABB9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id B43511A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:49:56 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P2D0jP6S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796334596;
	b=b3IFFKE4tZD9/tsDp7qtsfZ4FT/sY06LfdUlfZX9LNYaQsgUEz7CEkMGW4VheK1v0GJp95
	S1ZhwIqhSBqD683POV4dTSy8pCqHsGLk4T7t8jA+FZd0k+vraZufM+yCBKXnayr+YrQ4HN
	56LJKhua7lPKokp0U8mt79TJ9nRLkYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796334596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YrHnEiAo9zOquepBOarHxAn+DPddMJKO614isEMXKoE=;
	b=fu0WoxqgWCDUz+7ltUV4nKLLUknrV7htXBcnZjkTuxjfK9T1UH/2tgUm5wUFsbwkmFbG6N
	sxMa0MNTQUHyU+TFCxkoBof6xEOrre0IsUiZIZ7gQXifVfzNFMrgitj9GtBdBU6muV51Ou
	dzIqWNYuJmzqCJdewQnVjFGgIbTLwX4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P2D0jP6S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1B8445189;
	Thu,  3 Dec 2026 21:49:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC41D1F000C2;
	Thu,  3 Dec 2026 21:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334595;
	bh=YrHnEiAo9zOquepBOarHxAn+DPddMJKO614isEMXKoE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=P2D0jP6SCGh0WAoquwF03EyVctO7XHleEAFD6gYsfX/RrEpDmrtv03iLYlWuCgDR+
	 z6ccfSH3g2bpPkZJRt0pIgLgNmYZ2t31GJC85moaha6bTNTbpmX6dcCjOaZTyhq7U9
	 MQfqSTOy/UTdgRtINycrMcwG1T3PLs+Dyl3HJMg9GSCwqWVF3yAfsQC+SseF+NGZqq
	 9xxMAObB4U41s9b1Ntak2udDOz8rDuznf75Iv3nOsDtmsulie2vOUgtYrwWOuFTxzj
	 7E+vnc99CGt33OFx4BSx8NU+MkMcnHxoW9o6Py/tZ2x17g96O0hXedjIX1zyuExFhu
	 MfdZpEEtDm9SA==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,  Miaohe Lin
 <linmiaohe@huawei.com>,  Naoya Horiguchi <nao.horiguchi@gmail.com>,  Mike
 Rapoport <rppt@kernel.org>,  Pasha Tatashin <pasha.tatashin@soleen.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  David Hildenbrand <david@kernel.org>,  John Hubbard
 <jhubbard@nvidia.com>,  Peter Xu <peterx@redhat.com>,  Xu Xin
 <xu.xin@linux.dev>,  Chengming Zhou <chengming.zhou@linux.dev>,  Kairui
 Song <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Qi Zheng
 <qi.zheng@linux.dev>,  Shakeel Butt <shakeel.butt@linux.dev>,  Axel
 Rasmussen <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,
  Wei Xu <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin
 Wang <baolin.wang@linux.alibaba.com>,  Zi Yan <ziy@nvidia.com>,  Matthew
 Brost <matthew.brost@intel.com>,  Joshua Hahn <joshua.hahnjy@gmail.com>,
  Byungchul Park <byungchul@sk.com>,  Gregory Price <gourry@gourry.net>,
  Ying Huang <ying.huang@linux.alibaba.com>,  Alistair Popple
 <apopple@nvidia.com>,  Michal Hocko <mhocko@kernel.org>,  David Rientjes
 <rientjes@google.com>,  Vlastimil Babka <vbabka@kernel.org>,  Harry Yoo
 <harry@kernel.org>,  Hao Li <hao.li@linux.dev>,  Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Chris Li
 <chrisl@kernel.org>,  Kemeng Shi <shikemeng@huaweicloud.com>,  Nhat Pham
 <nphamcs@gmail.com>,  Youngjun Park <youngjun.park@lge.com>,  "Liam R.
 Howlett" <liam@infradead.org>,  Nico Pache <nico.pache@linux.dev>,  Ryan
 Roberts <ryan.roberts@arm.com>,  Dev Jain <dev.jain@arm.com>,  Lance Yang
 <lance.yang@linux.dev>,  Usama Arif <usama.arif@linux.dev>,  Kiryl
 Shutsemau <kas@kernel.org>,  Dennis Zhou <dennis@kernel.org>,  Tejun Heo
 <tj@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,  Yosry Ahmed
 <yosry@kernel.org>,  Muchun Song <muchun.song@linux.dev>,  Suren
 Baghdasaryan <surenb@google.com>,  Pedro Falcato <pfalcato@suse.de>,  Jann
 Horn <jannh@google.com>,  Rik van Riel <riel@surriel.com>,  Jason
 Gunthorpe <jgg@ziepe.ca>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
	(Lorenzo Stoakes's message of "Tue, 01 Dec 2026 18:59:01 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 03 Dec 2026 21:49:54 +0000
Message-ID: <7ia4h5gughkt.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam10
X-Rspam-User:
X-Stat-Signature: ytne475dqhkebdpqcht81n9koec5ep4d
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B43511A0012
X-HE-Tag: 1796334596-877652
X-HE-Meta: U2FsdGVkX18KAWigEJEo6W2e1fmGMFIxDXTdrR9VxPlpZKQgGY7XX7Ul50pkFpMpj/yoSLKVC9faowdvm/vRQgtn6pZ5/bmRPdWBh2AcMAXtkn6emTFJCIEMDHD431UUB4Nqk+D3JMr8o0j2rpRSXHekT+IK4GVX0e9Gl0BKpYbV5Qfxe1yrXfEwKwPqwNU1DluXTZyXHAZ9R9rG/NuiMV/dgqI4xMFlS55aMVrJtcDpe+t177mCdzn67CNd5zxUsbCnDCN8/VmCysbXiETRW2H1NTZwEHCae6mRgljEzy4/9Gn7w7QmwfxeEM8FCdBJ1uVLVJfvg57mkAdvoujoJlbNetnWiWuV5o8lI4ROIF1ge9uF4V9LAelXhXMKaKFp/V/e2w2+uwQY1e+j3yzZQNc+ttY6pLqcQHtGCLZERtC+z6v6tDwsk8DTynDB2eMBoWSXT/pItNnX3E5ZedN3Vj8ZZZBcwMn+IezzIllzLpTwSKExeBZ+3lIG/tXmH2ygIT+IZJyKxk9FGDRcLPtprlyz95KzND+c9wL+JCElmNsZNEwKheEB/lGKXLSa5GZsyu06c7ZRLHvL6uqbdPaRFv1MbZkw+RvYy0w9Zpeaz51LgFl7XSkEOcatelriOjMVIvQYk0QFkH9Ll7v9KVRmyg0G3tlSiXHcyjo6PAitiJ9Wm4i1xldgXiiC1shELKQSAr53mN5yBWARU8UgHWKKklJ8DBdNlrek4IYeRilZodoOd2hGMgB238I+CBpxexjnFrD6YWI43CdlEr5JKOdxXdI1MU4y4Bx8qbmRFQisKc+u+s4wopK8QXrTBs6LVj6itxLlXShK8HUm3YwmEv+6yKvMTh351iDdnAtZLqKp1oILW5qXRtEi7Sd5zfQYNtSW27RMpjwRRBF4L/0NAJ2+YLvo7JeU+omXvW0cLjVPnmPygVYori9Dxi7ERaNn3n+vjPhIAH6eeF4MoQGZicq
 wWt37CDc
 7dr3uPr8crpAatbn0CGNEM8Ej5CVyEcgXuDHHKJ25RpLblXVjOaKk5qBGK39xN0dkWmdSO8gX6vJWtfryuD5F7xaP0cLGEuMSwcuXu64YmUHK5vPsFhq/BI6G+Pw9EP1u6uKxVbeHPHWVk1YVUWHab8FPtWM/3KQuWHXaxTiabFCZqsxqtowOygq9ibygikO0ryhKV2JRU+VD9sai7S0sYH4KBc4RM9FotBgdeNaG7zrouFeskacgWAPUSG/PmuxLsgctt2Yj7pvTylDCMcrg5nHqsxqEYQ1ZAP9Jw5+bx2r6KHB6TWcTmG4JK7F3a0NFzuGPLJn2yCGyZ0CKCVzroMAHXdWepMWDD1ef1qT+Ial/7rQII21ciEj4klDE9wr3nASKl9QocjJZ06b7uTC2KpLZ+wIS7Sxj1kNIfgDu1c2nyZSiHcjGSF5z7DOhvPFcpg9Fh5Uusf9JRMCzHkl58Dl6aDuC1sLrCVYBbY7b9NeILRn6zf1taFEOng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
>
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
>
> Remove all three as reviewers.

Acked-by: Roman Gushchin <roman@kernel.org>
for removing me.

