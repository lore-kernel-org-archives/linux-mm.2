Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 998A9606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1y1eAHA
Received: by kanga.kvack.org (Postfix)
	id 501EF6B091F; Thu, 10 Dec 2026 13:24:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B2D66B0921; Thu, 10 Dec 2026 13:24:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A2E16B0922; Thu, 10 Dec 2026 13:24:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C26956B091F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:24:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 589C41A079B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:24:47 +0000 (UTC)
X-FDA: 85528899414.15.7A2F3C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4BADDC000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:24:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1y1eAHA;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796927085;
	b=HJn2YvKMljY3DcaQbsCFs5V1fIQY771VQaHrYeA3SJ3mWHwshW9jL28GoXFqPcNRzjLfrO
	hwDN9cbMQrIzNHnm5VhD213YOUMlslMatOam1c4qhoBypGjcYB4cAsH8wxuntwwpPSUbQo
	5yqybwTjbXR9PyMvh1/ETO6Uve51RJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796927085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tTdadvfhFh6oLOc/rI7NLNpYm3OykIzsvztUm8ZG4lY=;
	b=eTK2NAjXKQppFrewbT61tt9Uz0SZ9hTb4hkzoZtd9S+7CQJ+mW0jBQMbOR9Swq7/q3/UiP
	DtJncvXcEdZ9kV5NdjDARSIWqyYM3ZXdcAAeAjWHGINTGOFyuFFDsgm+LL6CT6P4shA8at
	3vMZSDfuyFO4LC/XuZH0T1msV3JjJC0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1y1eAHA;
	spf=pass (imf22.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71F414248D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:24:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585881F0092B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927084;
	bh=tTdadvfhFh6oLOc/rI7NLNpYm3OykIzsvztUm8ZG4lY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d1y1eAHA9t7G3CC/isQi9HTnilfj4URv8JVVI0ke9I8xGUmpZWoknewNVSkc2PHMT
	 Y8nE0njsA6AR33gGTOvTfaQ4R7LZp21UdUxpOiP/RFm0wuPpc5xqGluQQwS3wsXGm7
	 eo0/iNGf5DEC4EywqZNRox+a99aJ60x4Ul3zi729yr7c0wMzudvtRR4XclYsAEP6GX
	 vFZXIgEE4ohz3nwkoFSfWTLLWKd7A5lTBbZXCkvJ17B9C0rqVBfg8vITjIzjfagSey
	 +0QgRSJC29ZuMzsjZ0vYEROGLk7RevQM4KMuwAw7q4N83zpJTy5zlNY9sLZ8fjhRG/
	 NLLBLNgY56ZFQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5545be03b2so19983166b.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:24:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHK/s671QyLPGACToJhX88/hUd1OcDn2CUYUBDCbJW7VcgVYZuK8G0hpm87PR7s76P89E9Rh9zVcA==@kvack.org
X-Gm-Message-State: APuU4Z8GkgVoXEU86Rm2vHYiIoHJ2s/hFwlseuLH3SYsGW0VJbr46wFV
	NQALsNmEHGF5XFhzYAFK8vdfQ4fMercUJ7cebmPd06oJvGeE3EWH8X2FheoTORKtdRpbxuqi1lM
	eK+kORQ4+mLXZGFWFXypLDuVPtXXE+Tk=
X-Received: by 2002:a17:907:7b8c:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c55d0cd3cc9mr8420466b.1.1796927082551; Thu, 10 Dec 2026
 10:24:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin> <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka> <axrlo3Bt1EnMX7gN@gremlin>
In-Reply-To: <axrlo3Bt1EnMX7gN@gremlin>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:24:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
X-Gm-Features: Aa3M54pUR5VUKJ9ZcODEvido1ftaFs3QlS1itqcPxowgeSQ92_jfOgqTLWUktR8
Message-ID: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: m5s8u5jzts5ywyzu75ajs7d47o4ztw4n
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4BADDC000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796927085-502330
X-HE-Meta: U2FsdGVkX1+AYHZhAwZUP401cV4aGWBYV+bcrTiI61xXHbVtZ7d1XuQ2Da6cOBR4MpY60xwzhbXF3YR9qRwYLbvrZ0p1fCK3nd1+4Vf4dNcXrzEF306YIcrEt+cLGdYPAH/mCis/8cH00FiEHyd0kbMEnyYni7tQ+ofHzyTuS6XOmwEr6RnMZy0EqFPNkrYeJXuyMHDHzXIypacF9sURsQ336jEPtUQFRtqiYweEb7OyIAkHCTCDQKKhsXLcQG0w5GfJ+K9bRi7mTDtDGtJrBSDbF5vyCTm6eUqIft7H/PY4llokYWdfaxWH7Os05E5isAQdWyCXvqiZbgjaUfawv0pVN8Wo2Ka6dZqj0LjEGxhMMX2k+r4i6uMq+V7xqPb3PeOKP9YXDPF4yZ921M0B5gDP+aHs/H4/xbg/qKsHPjrYd2Wc2KRGLhFjYT/ZwANYPFUQ+P3QARJ9QgGW+jFHa+TTvEbDSfMhGSn/1emx1MLoLX7e4XyOtTNQ29f7tKYqvCV36Kre2I9k51rntwklzEI1tGWzmpJmp6ARW9IjYFcGnyOHJkoB4VK+Bl4HldTcm4V6ZOFouXoMXxCLrjR7pEzp098mHKxpPUJ1UALFn/+egiB5olV1WOhuaZi3HhtVoeWFDEzGU5fDEePDf8izcN5TeCnNJh7h9oEoYyIeR+E8hi0lsIaLmaDg+BtS9Zq0kC77MfM9lRHCdTgnBdZLwh4tNyMEhLzQIaVXAehf6lzhRdBZ863COzkIi20UvpD68f61iNcCyVxMVwjkSnOy1cLSQfymVxtiecsiglv4rQyXocZxeTFswX34FyLiCgbuNCag2zEYlFA7YWlENsjbExoPu1kzc+lOuN0EhUjFO7Y8wOjpMdn7Uf4zzRAIe+LlDenyQlYt5VP1LPWJpuRuKHj67b0350HEDzT7iKOdnUlmIlGQ9byrmN2mW2s9weQDvAWLfWDNLNhLvbI4wua
 ePSN9Vz+
 6wwePnoNWi/zM+AeUhBrkH021ItNmTQF3cXrOAek3JW8DmPQe0hT40NbkCjscfyZtZzsmBeti5+FK1Tizzl86C4shQYId4fdipv2/tIfUgdj0i9ZXdfh1PP5QfWZIYpGNbWlvU9KqyF/jv5pTWDrPtHzmVaspLGBA6JW3BbCklvM630Izs7D9+M1rjGHsBWFNcuEliqJ8ies+gyMJ6Kiy+jfJ/bTneOmJmVKznYyplqotufkZseA9QacMKc7Lrmg8jMIkqa0N2x0jcRNSenUsoCvHyJ+/YWr10tOIp0/JXiKGmtmMKTNFLC3l/lCGa/rt3bgnPxbfZR9JB9jKGz7+1QFiZSRdCZaZY8ackMTVWu1C5Lok6cF1aNp1jJ7w3lDmPmGGOchVdzldIA8MfGwowzW30nECBAx58INGJbQSmUZ2PuQ1T+ttTe5S0oOBacOVfcUpBXDrme9kkZgAnZ7FlPnZuUs1eE83n08qT7ACpQmbqHjYCerEsEIT6NjXv8r7zA1NhiGtW7GMkEsbsr3+Sa+8+Vvh8L3+N/wVAAafgRMO37SWKxTEf3VElPNwX32VusWbiGTJGAKBarI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > That being said, I do back up Roman as a co-maintainer and I am not a
> > huge fan of stats based nominations and more imporatantly
> > de-nominations. Stats might be good to start discussion but it should be
> > a personal decision of anybody involved.
>
> The problem is, if it comes down to personal decision only, that's the same
> as saying an M: entry is for life, and at that point it stops being
> meaningful.
>
> I think establishing that maintainers are at least minimally active during
> a year is a sensible minimum, and stats are the fairest way of doing that.
>
> And nothing prevents somebody who finds more bandwidth from being
> reinstated as maintainer in any case.

FWIW, I agree with Michal here. We can certainly use stats to start a
discussion, but I don't think it should be the ultimate decider. It
should be the people maintaining/working in the area, who probably
have a lot more context about why certain people could be inactive.

Yes, maintainers can be reinstated, but it might feel like an uphill
battle that isn't worth it for a lot of people. If someone has to step
away for a while and then have capacity again, it might be
discouraging (or just not worth it) to have to fight their way back.
It's easy to lose people this way.

Not saying maintainers should be for life, but that people should talk
about it and decide, not solely based on the stats.

Just my 2c.

