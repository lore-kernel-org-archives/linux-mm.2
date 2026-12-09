Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7382D606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqOJny//
Received: by kanga.kvack.org (Postfix)
	id 91D456B05C0; Wed,  9 Dec 2026 04:24:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CDB26B05C1; Wed,  9 Dec 2026 04:24:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BC096B05C2; Wed,  9 Dec 2026 04:24:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C3F56B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:24:09 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A067E1C343F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:08 +0000 (UTC)
X-FDA: 85523908176.29.C3258C6
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf28.hostedemail.com (Postfix) with ESMTP id C1871C000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="nqOJny//";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808246;
	b=U8IOIuo2sRrYjPPFgPB6t7wcGlywm344YCulT1AwKT/3NEhVFQ2j6PAwYgfN+5IA019m6B
	g02t2MOeQHvc0VglWbDpCU7wxU5sze3cGjmTN2lW98byv2NJYJdG0Bku2i9NQJoCkyDlYZ
	vqP2xjObub23+Uuqn2/OTISWHUxpzBo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
	b=awVjSiHz59N2Hk7kTPTUFfBJYEPPyV0BdIRhrELA5FkOtIwOpbcsw5oQUZkODvMQGRWaNK
	TVl8A8ysvPDPMvg0RUscR/bHlrcrlhx4Wv58N9GNqhsQ59T1XBsCSmoRx7DQdqMsaDZQ2Y
	P8VfzTQbVAeiHFiPWS9p7vB7EQFFvSM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="nqOJny//";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6486605e9.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808245; x=1797413045; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=nqOJny//zVncjVXlWwOLrwFtLhoJ1OOjLYyizL48xUN63zddF4jokLunXm1kOoadhv
         STp7pzpAgGYl0kpO4PrfmtywiLzEq92bpvU7qeJTiVW4CnEIoAXO8UWYM38uznFq+46u
         jXmDrLlEEBtu2mQPyQb21pYCz3hTLlqHuZmj8VdW1mBLmU3iHIditVNPeL2dXtUzqNvG
         kS+ebTKt4azTrnqx7ocJrxAxjyQ3b59AdzdaqDveQ7suAB7zzh2ncUwJKPq4JncfxttM
         oXZY8VWYxjCtBDTMHuskS27EUmZAlDhr0NkRyPBF+fzBBx0TKFwQNVA3CPHdOaB3nTWw
         gCNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808245; x=1797413045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=uYLbZTEwSuHaCyt/C7AthKjIu8HDvx93WPJ0hvR3qs4BVcEExqIzBGi0Dt25lfxWzu
         F/+p8iRQoOnyhYB1TnyIhTIe/+96xnCdQNi8p+N6s44cv2d4+bfWlGaXmyG8lcrwEJPg
         HrOKoF2EgSnxQRN9Siz/2osiD2xlq2JMaHZdp4e8WVsqIZUiwT4GJXTh5gV+Om7FDbX+
         E66wVp8ySv5E5J5hLqlNc9ECR4UU+4YWqOXFUR5IKgBYQLkI0trij5OgGLpEEge2plQv
         QNQYl88xqvh6hctVJAKqsNensu4DNMUOsbuqHWXdz3MnxDbs2ERAU/+AGG2/9YrztGDq
         KtGw==
X-Gm-Message-State: APuU4Z/3i50G3RURCNluYxbb3m25ZjeqafZLYDjQiOZ5pqNFU4SQ+giV
	Rud8MObJxKTJgq8dva+2yyvW63XD4ce89p7oxQFMjUodcN0l6iBfY3SJ
X-Gm-Gg: AZFdTZddX5fk42SMnGSStExd4Iv5IeDuzztjX88wo/lm0k/JA8XHkZO0B6cNz8D0skK
	77qma2tY0ZvbgEWoprNQ15ZehUk3krl1R9fyZbIhdlHCPkIYAy+cpwWizAX47F535lvd9ia527I
	+Mg+A+rto8zq/YNLA4pcpOGjKyO24iItJNX1Y7xAdVDRXHGxcNU+poO1qHbx8xzV86Vp/S5CVH4
	I98lx7KeNoKWPpNOaMvXySYFEbDyblgPiAucK/91hH+OW0SkNW5IpZWk26jRFsImCZgJr4U+4+Q
	xWa+6R8AROyn69b2jdUU1+I+CsufoKDRNWBGV/VoJm7y2Wrfxza5BaE3CtMG7IShYWOHBFNUlxT
	VTheXRrZXWQeu8NXkT5j1yFC+0i+dPyvxswonV044NWVE3ujIcaZCnco8WPVz0F+soYqr+3PlLT
	PnmijivJqrsQCywnoo+LVEaCsgcioxmGDaD+h1bTUYx0Y4C5bEVm8TQWvIagM8xk7YTihf942Hl
	09ueyT9oXGCcX5rYqCu+swYwZ8622QGpfAida96k0GkvHkjSets29lIb4Dt3UN3y9OHeyxwXETh
	IFP/NuAKlitCILB5Y2HzFtLhJAR4k5d6Y3GEfmY9Wy9TO7PYryn4gP4GwgL450PBofUiH+uY7l+
	Q
X-Received: by 2002:a05:600c:198a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc0ed0dd74mr34720085e9.3.1796808245012;
        Wed, 09 Dec 2026 01:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm32988415e9.2.2026.12.09.01.24.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:04 -0800 (PST)
Message-ID: <6c69d72c-9dd5-48a9-8b68-09f37c95eaaa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zy5tgox8kb6zi7f56qd4jgji6hja6rmu
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C1871C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796808246-688119
X-HE-Meta: U2FsdGVkX18x/R4XqmkAIejGT54SwiFAlT+VMJLgTIxyivk/q7iUiBteBFkXyjJS01fSc2I/9DdR8WYGzcApJPa2h/9F101P5TsbT3/g6N8Axi2nqYfPARj2ZXmArho+Ztk5sjdQ1LOGj1wBnu5Ge7a4IkEJ0dmcURQ57k8Lo0N8rXQpVFoJDEKwBRrEzv0zFbDHf9e1unpFZze2HfPLyVOltu9aQ5wfW+lcUawEPyVvrvSsfz3mrCX0rPPzb0z51VWgrWlxMIPW05WOaJlPPnPRwWAR1fGFI8Bh/RQESTmh+Suom/GueXBte1aRvVyYHr2w2C/++7WYdjQozAjg7wzopeeD1rFZDHmUxl4lQ5cbzOywe+JXNzjWDUK4C6jOJtftET1O26hHbh+mRDTOeE6CMNthsThLTCw1AcLIN/Iv9F+JyvrfteC8c/ZJXLTDyW6/pHzVKqe0J96hvQ+Q+0W2wcTCaeSTu76NnQgbMDqdzy85QnKAbsO4B1MpdGujHPEEt76td1AxC3nEZIWbaFy/z9j+fwFGjjFEu8+c7iv6AzsTSGGvwQP6UlLTOfzqFViUhhAubLgDvaLH0G7s7RNG0Ujew9acNkRKJ0iEmBZwI8KS70s+6n/p4I0n2OfsnQckBG+KKNJGpO7jLV2vy6nIx8EkG9pFjQWcVnmjPjiwgzUI8ScqndgJhOJkjbSjC+86KfyOiMJvKsflj4fRj15gIhrYaiwxzvFRYuV+GhBcBmdBVb1tXodIm1Gxx0BntYCWtB9sJyU0dma3+cKI7fReE3VJ8uGHr8P/Nm/bTlu1+HPNbWVVsqKd1h4/3xmBQNUqQdTUXB8GNAuunlsoz2DQ9unnrV8IsuoZEZCKmakY7CN3Tqat3cfz90YLoPIw3EvySUhF4r42yRhENl811i9xSD7oPSpAC1Ap+KnFrvnvy3jGgMnbvHmRQPku8l5Zc9u2oU++5THMZa3J2aY
 WDoDRd4E
 NBdPHVHACBx/J7ArhEljOmgMUtQtyd0aTmosbDu4Nms18X5XrWN6VxydBo57AWffZvxJTms2+07Tw+tXKAmVI1nr/+dDhG0pxFsoy0R8dLP3WHJUvuAlxlodYK59PFhi7Ff6/pdTYdxpYYe9BxBZygWzNd1QooOyshmyjbSPd8m/hQIqmKZM5m5eIr8xbuWZMPiXtzFBL9Pr6yJDv465UtPSMWVoGO7TF5VY3GElH8q/vKn3QkZ6lvjYnSLlEOm0PKbpJ7iGi6f7u4V7kllPQediHw6ru3+eOWNCKNfHoDco10QNqk/FF407WkKUEtABVj3xPbkl2hNeM91Ar+lWyNn6ordV9o9HW5Fo4Dsl+Yl0JLAJBsD0WUWwTWycP4V6A4Rr2bz0hw6l89FMdpoPriRpxpdo/cBXk+aGjPGRyxsHrTpI2oDNoHnBLX/eszC+zhxVD+XsoISbxm0HqOU4mOiC7lO9cknAA+rUFaOa/aTbQT1Ykb+fA1rsYkUsQjY2lZ9r7sk75mfx7gp0qttCtMzDR5WCHQ6ASl1nlWmlfTR0ZG2g2u4baP29S6WxcZJT4nV1NCxb/oqNv5BCfxHswLbXW3joiSFbkjk8JvNic7Kta20XHOxrvBnkP15t+pWNoCN7wSqo0I2kGddBWK5fsHVmBdDSz6T5Z2h0Q5PFQlKrxOVbT2DlmgNFJqOJElt0VQOadWv6LUw3vn7L2INLcLh23rDTlsu0y18fRUvJQqtsw0cJaLy3wMojQF3d1RtE1huLAIQCxngjXxmdfo/ycs26ZTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.
> 
> However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
> overflow to 0.
> 
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
> 
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
> 
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
> sharing is not supported.
> 
> This has medium urgency, as unprivileged user space can stall the system
> for a long time on s390x.
> 
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

