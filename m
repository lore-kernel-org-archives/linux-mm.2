Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 978F7606A322
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bXTr6xi9
Received: by kanga.kvack.org (Postfix)
	id 54C5D6B05B2; Wed, 16 Dec 2026 23:51:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FD1D6B05B3; Wed, 16 Dec 2026 23:51:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EB6C6B05B4; Wed, 16 Dec 2026 23:51:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 140536B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:51:02 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 79C6A1401E0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:51:01 +0000 (UTC)
X-FDA: 85552250322.02.3BDBF12
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7F0D214000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:50:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=bXTr6xi9;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797483059;
	b=WKD2g2uv+AaDWS/SKdHa2nPkwyr7QoOreBbT8zbsvq+ccZ/12iZbwTpF5aiwGEAeOYQ0I3
	gHcHUex5qXrKJexuFvFJL6xHkQF1nPtDGjrRsHq1aDEMO47C20ywdXB4NwC4qHoIkgYIkd
	ZD1TZ+QEnVUkZGsDpZtvcQ4A/uV4QQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797483059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
	b=D0eshaDyC3uF7ZHIsHtzwpH33gTaJ2rWdj/Efa/qOMScI9CA13SJtdZRJTLuSsde7L7lUx
	HF7jeL3d3R5FW7oiGEnp2Cx7JoObWSOtJKfRnJmDcvneUyI6d8y0S7+cneSZ4zNx2vNBAV
	XqFgm0z/LVYaFUG568d+Swa/VW+iOFg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=bXTr6xi9;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e7fc8265aso3108286d6.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483058; x=1798087858; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=bXTr6xi9UYEL3kgMI3Y9HqvRSLsVWlxD3XM50VwMZ+mVo3TtG+LZqvVHp4YNKMO7NE
         qkxn+0gVcsdTuE5sxGK0NsXYFslFvWpRBNDCCjy/fa0UbyifKbPllyZtLQaMzTry5oLa
         mjMsdyTS/eYMy98WMbzYP7+CWBogw/BXavQVlsQ8JjGlmQTeOYKSEri19qyNOdpVhpLo
         1c74DamU/danaPRJlbKc0q9fl2y9C3wR674hNn4Rv39E/FAT3bfwNg0ifkLd8z5nmDKq
         sqzSWU0tUC03Wpq9rPFDeSQUvtT7LzDHprJHkUH0CH4UiRPNuLjhN+0o5wCt97P86svC
         OVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483058; x=1798087858;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=ixHgJmaKVQMb30VZClkCheKtBOQGuaDAGymxLA7DxxRBKiqUSmNP4wHGqZGPZ/v86Z
         Ku10yhtt3AGVNGSgPR83Sdho87v5JRNRpQ+RxRkrE+SACQWZPO2Z49ZZju3aVikRdacc
         vV6Gp4OabSCSQd43GSN/3HtIpgeiZBIJqlGwvpaNlRX8BaL0YQdz62V/C+Ey7e/QXE+F
         poPdYmCWrnYpycBpjNsCjp4rX9hASFAfpXoBRCPQ5SyChRg+Os2NCERsn1eRwBpSQhWJ
         fqZ8V9EygWBg7ByqHJEorsD2bwnuZa+8EasLdVrkkG1ilDfcf2AP8dSFflAPw9ypp59S
         4/3A==
X-Forwarded-Encrypted: i=1; AL+hErEJwbPWCbJkK3spZ+sr0HDS0Lu1P/MtkTU8TR86URPy8Rwd1C2wt/DbgaP1dQ3qoqo9Fwb2ziuDXQ==@kvack.org
X-Gm-Message-State: AB4q+uFkDzhMgsWBdWSdex2LO/NBp8kGS0O1zoEtJ1de7sfNUldp3sub
	wmKgZq7Yy1ifapqva86h9jcvIZvt5t1k5jcIQ/Aiw5aFrDMVXJVcWYhJ+1+t7K6FGxE=
X-Gm-Gg: AZFdTZdJQgbQUllLF8K2ldg/PmcQ8qErY0eApLcqeWDPt3Z5bfH2X39NbC8FD6rjFrL
	wUPrlUg0cF8/mXHkNgZ3oo23NVs69Un2oh5/V3aPmiHWoVQ6pJdT68zqJ92GnyJ55GySb23BxOP
	T1MArAo3PSuNLPFHh/TbUwkL56mTAzZZXmDG30j073jaA57to38dULLPMwzUVNAgu6W6yPgykqp
	Vo5X5YeCMAVkBhGZrOGJnVFUt+Ib6rpM202CrPjDitjVzswOH4qGqcossDT/XG7DhHfhAmmH0HP
	FGF5TNAjQJAWoENH4Rbwgo5YRhC748JX6i88WFpZjO9+fGF+kJ8epBcagiy+WIOX5AxKh5gbYh2
	962usdMMpmx5gZ8CH6AknBw3IlAl0G6lA/0w7zcnawppunWxJbdsRD3I0gO8OX2FmFbaNRLrL7V
	NtjNXJoTiTSr938J5PwMgfropTtJRxGwXB0klIfsOwQzZPr+2lOXCSx9RKNMSebHAtyCi8JsmpU
	k2Hcn+och2Xj0Asc9WkKGo6rZ69fF9B9/hv9L5YD6V1pItkNgmZS35cs5ROSS4g2vufQl3xmtrB
	DPaqcFYZOdbvVh91j8Vp2hXMMbLFZ4JXqJWotAdVcj3cTimbcMuuEu8NglLP38lR3RJxB++LdgC
	wGEFcv9ZxA779mWogTvdubMdjqqI=
X-Received: by 2002:a05:6214:3017:b0:924:421b:f806 with SMTP id 6a1803df08f44-924533a8bffmr11938156d6.23.1797483058508;
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm35026316d6.38.2026.12.16.20.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks
 when splitting
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:50:56 -0500
Message-Id: <179748305674.2329398.12665948015953312670.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6dwoq3ngwpgr5nh758jejoayjz1pt8e7
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7F0D214000B
X-HE-Tag: 1797483059-122594
X-HE-Meta: U2FsdGVkX18x4pXg+TVeU6i3GOri++qdRC+0FnMcGLQEcjeNfaS3usxf/4Drh/rfvSG1Q2fhbj4kC3qMf73pFEsEavjj0DtSaSl//LwRxvm3e+cfN+38/gAvSMozjg07HgQbSDm6Lois4L8CeA3moFuCmT7GR82ajlppzSlx+HTnQeertPg3/lsuNifE5Gbxv8ZUEKpAsPTePqGBaF5sWBjfZaufhSCm0Qzh6EyeZ0R+r2lrVzsX8PIeMJvfgeskmAWev9tqVcMZwcZ3rFQcycWN/bg9y1YU0F1XqCjryjAYU201wgFZO+z+XuTcWJnMbTCJR3VhP76sSIVxksgywdDZEk3g2GRldA3E8dET61wL6vwGo2XzR2Qg/2MvRPXNO221/6hoKWhIw4T2K3leUs6g9koib6dZG5mOTbkDQbvKH9FNaVzaRqtX+dD3gvyrGZUWls8YGU/1xQAO2XEAEg+31KSkOEJUn5AI/tZslkAx4U44icLo/JN8kmhsgWLak0yrsnpyWsHnOgb+rH8rIoX5CUY5eFCh7a32Isl50JtUvztXzqwkBEUWERg+R9eQZn9gsMtT+4l03BEIytroxLpTlhYRHWqBiO79O2mcAz8XDR3BAPwxbbHgqDUPvs9WdoxXCxU7VNpklUeq5Yi1/H0nzgUUtJV8MAgy9W5D+leqq/fAlOgzodRmDC/xq/I8qBWqc6bzbl/u8QgY8iVevl9902ABLdTt1EfOh9fR35tWcc+kFWCA7l87NoeKbHBYp4f1wJ0oX6PhPBNeE2v7c5JCA4D2DydUjfknhgwkzbqXJI2iYJMvmpWyUG/DXxrm+KP8d4wqPGXu7hnDSN4477DZ11tKCJ7oBqj8VqQib2DnTgaVnqzIf+TXDoJb7Qh2vC3gTN3CC45ueqXyaU9zmp+6k8ps+u3J9A9xVaytNVXmC4XvTqLono1t+ulmjh+Wuzg6IUW2P5DacpY95Ka
 dUYa4I2G
 nVDAUmL/kzhXrHU3388cVVrKr4dwUgEd8puGj4PweBAQdEmBWBMr+04qvb00igRJGU8GiMhrHAu+yiyLK15WKeDhu91fakjO10qmS4b8EjEVWnRIDjrvAsVlywQK86NxyontM088f8i6hzczlDGw6UoI05LJMFdA2zZf51fSThQiMALwbrPY1OFrHvrn7yybjmLUXU9VmxlzMFFguZzJKMm/gI7VWI6SbsRI99ne5lns090sebnf0pL17cwje+28wRoXvgS8bOw4YwZYMfYUnmvb6JRjqoWIVd4nQS8EqNkOpTvxLzN3cRQShZUCeW4XFS6iZFGrajZR+BKi5sCa5aC3G6QCw+jGV2BPqjbE6X+l+lFoDZbM3tM8jbdKVtFm9bYZrVUGsGYNecAjqFyvKWlWhl+4llSris9UhJSIHHKspWoM+/ypru16eHAK7wZ9nd3t/QtjlNKYd6IXbHXnF5+OpStZo0EnUX1XSibm0KWQGM3wIcOM71MptbF+wiNan7sf1tUObk8LA00SxZ6s6sgxyvU0/67MOJ+tmj+uO/dn+eTClP/eoQHPd8w8EU/Rr6+ItspdeEZr4rtFZ0Jr4/DohFA4QLvk5VUh1fuHoAAeKDOG0FWzfA6+/B4MOfbyT+1Vk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
> 
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
> 
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
> 
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
...
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

lgtm, did not both reproducing, but from prior tests with
test_hmm this seems very straight forward.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

