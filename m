Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58464606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cpsmkqNc
Received: by kanga.kvack.org (Postfix)
	id 745C76B05B5; Wed,  2 Dec 2026 16:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F6736B05B7; Wed,  2 Dec 2026 16:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60C666B05BA; Wed,  2 Dec 2026 16:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2FF9A6B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:25:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ABCD2C050B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:25:23 +0000 (UTC)
X-FDA: 85500324126.28.41E6508
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf15.hostedemail.com (Postfix) with ESMTP id C05C5A0005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:25:21 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=cpsmkqNc;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246721;
	b=c2bQePAT2D3TvRjHLy3lDTfjLEsg6Lagr8dUd/5n8XuAzb5lN29QBhHUCzwgXUw28GSADV
	3cZ8yVcl1GymRJWlxPt35IkxpWrZ4cRGIBUZNXvseZ82TjZwB6f3HYUqjmtob1icUjgnxb
	JkPIM1uUdjYEuWhS4ZUVvHeZhxKiXiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246721;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
	b=Hd/n7cTlRklXmTx91toWxUqkbejZ85uB0RDnX3VEj9bkQjew7DURyB8hC3M5VSj6QiycTz
	2Vr3K8jsDcdWE1qfelzUpz2Q70YyQHOMJAP23q+xFlysYlb260VRdy7gkzzbshKT3f3Lgn
	5uMM+Ha4JcR/S2xy2JWm3mJizHpnhaM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=cpsmkqNc;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5430f70c827so156434051cf.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246721; x=1796851521; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=cpsmkqNcfrNYpPeXB/2dCHaXP/q4OXTByHkvEJ3oUQaW438hBKNxLFu90Di8XJ4AuO
         bFVAfGn2gqto+X3/9sG+gKoFWrum/GEKM8PozB0JzlG219Dkcufou57/NrX7FwtUBbgH
         WrX4gXhC3nys66ccvPaofZC4sOUXpqvWWgkLgsKf6q92n74oDIB3oYztjET3SicNwpZp
         c4rjl1EHOYvGtcQts6qOQGGKN949ENyG/X9OvxMdPyrVhgjARVKQTD3xaBoaF9NbNBcd
         x0AgmV7hReYrBZD1Lt0jhQF8GWxGNRY7ajOZ1az/yhBameVZpu5z08wh+cW4N2xJ5ETF
         S11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246721; x=1796851521;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=H5kpx7peZQX4FburQZxrz3Q2WCYHBQdZVIxctlLtOhykfwcc1KGcmriVjh7Mt2N6/V
         JTnRCSR70FC8+aSRfZY0bFv0n41//um8yijyzLx6xA4vyUqTy4JECaofpy4hk48/esd7
         6QADVXYfst9akrKD6KGBfoSZHyR2/yI7d4oCtG3PePoHYIdDY/BSRes1Yh9EraLDaBRU
         /smHJ/m6Vk7JPEp6CzASJQ15HAJDOWAqc3DduA7WYBKHQgJY37T4iNdWVOts59aTm+GZ
         gRHbOR+DTyu3n8ySMpteCpattgoNyP1DYBh3aMZ6iOmeTbDgqDADQY5AVK1aXiX1KAD8
         tKpg==
X-Forwarded-Encrypted: i=1; AL+hErGKO0m/CKSVtxGOB4mNMXSziORfzADmL7/M3VSHmEdV4mcR0g5LfOmjBlahlHnvmy3dalp0ZRJWfg==@kvack.org
X-Gm-Message-State: APuU4Z/Z2N5SFfSMqea98iHLzk4IhkU0iQxwP/Pkg0JnX1cB+GAivabO
	EcAfF80YM/9a7rjsaAd3aCstUjLk32oda1uxwEKccOD3NcYQW36NAX+6s+0chV1yKp0=
X-Gm-Gg: AZFdTZflPeK7J61XTylYUSHjgsuk+anGuJDt0wIjHb3sy+PoMzaKckEfNo41qOdqNBD
	TJN998HvSe4mXYgidgf8jAmMbN3rjamDs7QtdfQc/wg21DFbuN74vrQyPs7tA2V54SjyeIAGcIl
	g9ydptF6XBbDKAiQuWLvgpAeEligIZXaiA6aKyWmaT4wqeoyzxCj74v2N4VPp29Bn/pVxJLc/Pm
	Z9Y6X5w93bm7oIfhWkwPofMOJoncLb+8Gl2+EAJgeuZO6nkSYgyor4jDiekudSWc6d+NO4lPS62
	igloaJ0Kr0gwamQST3XK0TcvHm5ojh0HAX6Yvo6c6euLJiHTdp2CgaqJOE5+e4573VTEXB2E2ob
	3u9k1hDlTsxERYdRgUd7YFhKMkgKpGYc0Xv+6KsJ3n5/6+7oeFTG69f06lKDbDsGi/r6FbItQx8
	njv1nXO3aMps8nfUAEpMAaM/UkU3uR0OMUqduZeYsJ4d2MP2L7AVbiautcjVZyGqKiGoHMNCPi+
	LG7pUWyXuPQ+4kYVMZ85MCb+VRmFAmPdq7v0k8L9dQDi6CQpNUjU0XVPC/O/97XuXVTi1L7F/An
	GU5Zj1oDUXuhbt1PFDCKZK13f0zoUWMAuFisWoRo4QPu6744e944bCdL2xarJ+wnNPMeySoHTDm
	TUOM/jI5454LWHtl0jjO+2Ly6kZUx
X-Received: by 2002:a05:622a:4d97:b0:532:abc9:8f4f with SMTP id d75a77b69052e-55d76a1fc19mr763773071cf.37.1796246720621;
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921cf1e78ebsm9347406d6.16.2026.12.02.13.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/32] mm/shmem: don't skip parts of a split swap entry
 when punching holes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:25:17 -0500
Message-Id: <179624671795.2841792.9232720270890845730.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C05C5A0005
X-Rspam-User:
X-Stat-Signature: 1a8f6sep5uyao6ihbty4mtkwhbmd6nst
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796246721-590029
X-HE-Meta: U2FsdGVkX188+DdWgPzIONao32pesiNR34ZP2saTMy6/pC+9FMBcmjYzTXDXuUYHF6WOGWMxW5JsplWflNOdSagBF5qOVmpK3YBPWhdV7rGtUBcri5WfUoKzxPigjStYAQ0pOi2hw3Sc6FUgIQAE9JQh5ag6+ZE4vSVkByj6acKb39XgPUwz0RuDw6nu4CH7ax0NBbHRZtwJfTzYuCnxRVLMfscMdSjSQcdd54k0JNnWlE3yywUuAhoI6HyRQkSj9L5k4jhPpbSSdJ1gEzGHcs2Yrd3MP/yHkBwOighmUDpgcwH4HQ3FRoV6F7aQKOn6cWzLS+ufuc/BBvj9IOLg8gY6oYSpgD2KHcTEcEk67a+2cEleuJCDe7iAztRXekT10Gr2bf1tLZfu1qzqUZ2TzCvPtund005UTEkYvkr3DWVplJtMSVac5JckyMMJkepNNKQ0vMMXftEn/xRv8DTWM7vqxaJuM7imQ+ELqQxwuhnOiL8G+MXNwm9iBRX+0Vvq6Gc7syVUZjY3BYFF9E/4KCoe7lVGyWZdYbKaNzv7b6wWB8JQmlR1c6thnPnmkiUgDcE8yArWCuQaGyId7FKsFJY6YA1Mze29YYdAZByioPMQ4CUxd9SXC2JrNTc10qGOzylB6aju6XfkbxnPEciBO3hrMna05JIOUig17tZGByWcxmmDHQUDSSYdH4/843mGfm73CYIWDcjTG+KoCdR9TecsMkPpomIa6Ry0WgTcdwMqkx/hOfMXb9iYlUuvuPhkgvnWVcM+IE4vU3OF12fb0pwwbK6VfqKc4smz/UIcA7taFYS+KgGg+xAzvZaCArY5+Qzczc8Tcld4VKpx7Ubrlm3/WoHHja4aS6m0U5D5mDDrWBgjlplvU7MzQLV8FU+T+/GHb7wcu9PEmntwRs5cqN8a6FZQ3Dxa8DNg03oxAcuTfBVSmMaqNVwG0zOBZZhHTHGOhEhEA4EuBgnI3Y3
 omPnaVGJ
 7qwD8VzGqc5p0OGNmxKx9LxXm6G+3Ptufvl5rkrw+7OtgljvpOFN4n9CsCu62IZVg+rlxGZp0F2/ilgo2uwsNv60tlTH2NBItuBmTxgLgP5ag321LQmcUosd83qZB9QbjXeC5BCMU99IhVK5Yrd3xEoYLx3VknrAZND9KCOrYb0RtyQ/2tLE2Ga1HFiBNhmHvuVgkC6nK9ICxk4VHDSBGoG2PY1TDmMigEt+oec1mifh+zl/Wz7RATPG6OSQlih4K3XP/IVHwJFxY3R9kWQ17tn7qarzVBUj62Fd85RzExk8PehuU+eq3UvAPVQz3xbletCtBD5hVIrPDmCnwU4+NFnryMDmSlBNj/w36MJZTSFJurgYvJXUjemnUhsr2bXKTEJHUcFbiUbjP25CD+rpAyklyEXCh2uGSsUbrn1PXsPdHTGBCsXAQpUzyYzgnLcktYGMdRljoZqViWwhGDm8Nxkoe+b6ktiyU4pTmgCauBX2XR7wxSsUn+he5SivBOb7DX56QRl1Lqny/6OMkBFka3kED5udJZnCdxWC/Y+JfLTRPH4BHJlahqcMSR8OkhA+xrQlaAE6A0+HTen+X9OU0euXJ0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>     hole punch                        read()
>     ==========                        ======
>     find_get_entries()
>       index 192: swap, order 6
>       index 256: swap, order 6
>                                       shmem_swapin_folio(), index 200
>                                         shmem_split_large_entry()
>     shmem_free_swap(), index 192
>       order 0 by now: frees 1 page
>     shmem_free_swap(), index 256
>       /* 193 to 255 are left behind */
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

race is indeed hard to hit, i could not actually prove that i could
hit it even with the normal tricks.  I did at least validate the
behavior looks otherwise unchanged and the return value is a nice
improvement.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


