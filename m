Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E87C460A2636
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOM/zTZJ
Received: by kanga.kvack.org (Postfix)
	id 01F9C6B05B2; Tue,  1 Dec 2026 15:14:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F39A76B05C7; Tue,  1 Dec 2026 15:14:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4FA16B05CC; Tue,  1 Dec 2026 15:14:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BC88F6B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:14:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3659E121042
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:14:08 +0000 (UTC)
X-FDA: 85496515776.10.2024267
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 43C3D40016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:14:05 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UOM/zTZJ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796156045;
	b=Qaeul9XEwzMHUIpURvb7+/eKZKZ+l63tAXoXpkx+yRo1Z7nuZNPCgDt90yIfssKbKgPvLM
	ZzlBqwz5bTBvx9PuRRvlHWAR/M4bCtN6chk0XrBeTHtweozvxbWqdQMjhc6YLa6QSUtrDH
	t6YV1lmr3F9/d091UYykpeL/faLfapI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156045;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pzKi1FrpEXEqZ1tueQ55X38DqsfyNrd/C5dgoS14dLI=;
	b=VffWf0EK/DAfpJztfcgkdDdssXqd7rG21mY8agkTDm4zJ5FMiRxZ/g6ZNto/kL1Zq/syef
	0vOFrBTQUvzA4SVHNKoF7VcUAyqS5AO+3e+FRuEiReSQ9R1uRR9AbyYJfJeF2dhUmo3CMu
	MaY7Y0zr2iepypJdLQ4/UJzPAbYLW+0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UOM/zTZJ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6556540365;
	Tue,  1 Dec 2026 20:14:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2801F00932;
	Tue,  1 Dec 2026 20:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156044;
	bh=pzKi1FrpEXEqZ1tueQ55X38DqsfyNrd/C5dgoS14dLI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UOM/zTZJl1UYbYp5ksaCjgfRCnBtgdQG8MV3aQB+q/aDOc/FEFy8aT84upB3MPF2Q
	 ArweVwy5PXubwKUx0MDqZNPWUbjuMCtn/3PelMD/YDipqeZAhanLdyjhkyMHVimsUT
	 bhm5e7OxvDIP/Y7h869Svr220e59YL3gA1FaF5l62DD2/w78oV2O9Lj1t8z77crueH
	 ReAxHYAbF0k2WBTychOf+zSiW3mNrfZTbU1dAv8egIMhjzT3hr7EaCqHt+7E/hUry0
	 g6IleSo1Ec3dWI13+lvdAHsditJIaxTkMDVHgMteN19KkvQDw+ReozYwn9/Gj6ycbZ
	 IwFpudn0WrJMg==
Message-ID: <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>
Date: Tue, 1 Dec 2026 21:13:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw8kM-3clJAUhGsU@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 43C3D40016
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 9f45f4ztep5i4hpqynm4d81xjt8x8536
X-HE-Tag: 1796156045-270866
X-HE-Meta: U2FsdGVkX1/5T7vZVSOXUwSiPVh+Y/LGPKjxEB2Hd5ZpEKcx57Jxk3+7qr+OfGRrKAIngm8JFdsxFDZMAca2FYONrEIJkaIAe6v8ZISBD3jB6LNMgq6nbc6IEVjdYZRi8hyKMQOfipHEnJcJwM+Wbqp6rerlEeflHPsbkrCCWuy6JVUyayNdnXk8h0Fzz8X/pNNAXMOffjn/UnZ/yy28cH1K9TwDagyupHDGRUWG0R9D575kf3a47tzqa1Lc6L9Dn3t6UcLc1JZgOkFgDSWVSdBGVm+SZ6vvbevSBg1tQJkk5xt8KlA8KtmEdAFeDhLEnMpDVHMC0L3Sew2mBbfLxXYt+q9/P1tTGAKDULQbksZ8Txex+xeTU63PUY2UANmr8Uf8vPkmPtLkjtCbN8uS76toIHbO5cSSu2xH1ycL786J6vkpz3xiUs+/2GlUDCOtxlUg2C27F/A89+wMB2b+O2Hi4zUKdhFfHK6R5kjnMyr83sVwR2mVxb63B/NWdjLbfB7nUWPSo/CjpQQ+8UF8h+OGTFC5hbE0uROTRni/OitMl1831WyX5nCRwEDrUf9rzvq1q+8faX2M5FXjsTLisDr4HHgIWDvLaagcnQcPyxTi4qszQbj0tqKZTqWFS1QIEnWmdIcqDHUeQYAr2LgsjnfxiRVyAo2X+MWSvqtZiVglTyk79K+6boL4DoTxpcqtCCiBKmS3bqMSVOa4cpk98Ybvy8v2pSMwQqD/o0SElfQ8XPXNLHUwfs2sjCfYWKiBk9ZqwrxQblAyc8Kr0QDq8dpTU9rHuWWVGjD4HZFXYRfo713IO8iNdZLG6ujVnP27b3Diaq+dZM0Ishi/8Gb49RzF+H4g6abVsKgvFzQD0SIBsKiCWEnd12WkHkzvCGk57eBbZf1+En9jgb4XLEfY1JuqP7vWCO5Gwy6WdOBvxmAky2IDCdGGjoQb6+P5zSLmZ7kolri8mnsUJU+ApwC
 78RWgtRX
 2ReLQi63omWB73l4EaXZ98i9saKMwoXEozS9jgEjc3WrQq8slWldj7CV1GkD1ROa0BXd1ilZiMCbf63QgOJCb6ISSZp/jntj0qzt/WZoogfQSDRR+Ud8aoddEGhF99WQtIDYodyJXntWLvULngin/9TKtnmUm7fqwwar18t6OGhTVK8ZKdh8DlJ6k6yy4wvAppfsJ1JHiIj9JKfGFULfhPfmRsCyDA+7uHHHvWDatV6VD3RPT3/dYZV0JADXWRevVkKkNGKiBXyQ8KxY221YDcdLVFKxO/fwuKuzUtbwSTiTSJSFLedRJdQyCEr35CM7zjCqeBZP45vtkm8I7xqB6l4d47mCWJYAa60uAjUSllmH7AfoG3FGizyM9EjraGuKoEvWHwTzJFfj4jtLJePYeUQN1opx1qTBZ+pJy/2sMA4YSi58sbyNRu04n4chJdR93o1jKtn63E0wTfGHp1+wQB9aLqEus/Y88TPPBi38eUqnG6Ii+hXAFFMVAxDtu4PbtuHXKZNS8QsJ1fkzbT53DqjtcdytiOURQsqZ8JONBcrc/1kEO7ZAW8NRN8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:51, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
>> So, we will have a data-driven removal process for the MAINTAINERS file.
>> Are we also going to have a data-driven process for adding people to it?
>>
>> i.e., if someone contributes more than X% of reviews over the last 6
>> months, will they automatically be included as a reviewer?
> 
> :)

Let me ask my 7yo daughter whether she wants to some emails to get into the
MAINTAINERS file ;)

-- 
Cheers,

David

