Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 935B4606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pKWt7gtH
Received: by kanga.kvack.org (Postfix)
	id B71846B05B3; Wed,  2 Dec 2026 17:05:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B22CC6B05B7; Wed,  2 Dec 2026 17:05:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E9DB6B05B8; Wed,  2 Dec 2026 17:05:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 74D716B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:05:49 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C8115120501
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:05:48 +0000 (UTC)
X-FDA: 85500425976.19.FCF74D8
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	by imf14.hostedemail.com (Postfix) with ESMTP id DF60C10000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:05:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pKWt7gtH;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796249147;
	b=ZqB3kUsNFPXS31IiXJEwsRkQFX4erl5oVglxqbBkU3EsGhWg2rHXFXJmE8QFGymaRY6dxz
	XuUcIG0waM1ER932eqPS1G25lh/EqPR/aHM4fDNLVcejsJoSJQd8RuVXnZ+fVVcvrjqxNK
	q+C/v6/qPmt48e74poAc55bKL5TduBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796249147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
	b=gb+a1+XoimAGpgWr5aDf3GlkBap+p755yMirMtU9lkkB50b3JTH81BrMeDEhfnUSo9K++y
	3UPhxTxSw1LXe8eT8GpjmTk6YTOliWxNfevDSWJSYthSD8J6y3ch90k9Di0bZVF7dAb5EL
	8i28OdUvzWk5An+huboDK9U8KVXnhBI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=pKWt7gtH;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92182125ec0so79177276d6.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796249146; x=1796853946; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=pKWt7gtHgvbKdvW6/ubYh8VswDI5lunud6cfmxr4LkvL0Bh4TqBi266QVjzrnp9nS/
         nE+b3/YuV3FdQeLXtNy868OCmu1lyNAy+ks79tAUAZtx4+jgqY3qVgVsZUKAG9jiLzuG
         RiVxOLv8lmZ8K6Pz3MOAMLv0cykyp9L8SDOXAi/3S3y+Fes0jr8PL/e6ZW8dKXhWNHTp
         aMnD9N3ntOrzgrkqv9KUtryakWmQFfYKcX4KRzO07kHSvyKFfCta24FGV1CADIo6CXxu
         dWG0MvhPvgNmM3+uKtJpRdFjdPSKWUwGVXe8liZyAG5K8EWOXyjHo2al6nPc0sRS5x5J
         QZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249146; x=1796853946;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=YoKo5zWkzHIK6zHHkKC4r+MJk4sx6RHOoEqkz3spE/G4m7fb0Ko2Om3+BC0RjWC+p+
         I1Ah4kIw5uTDhYjOYzYLD2mH8UxSObGP9qbUe0ZETwHEosgtYUqD+Hd3C5e0BGxpaXCG
         pJZsQoMTMA/6dfFZsG+R/Y2DacACdUgUdP3fr7z/oNp+hNxGlTSvwsfcVWSLaS5WTjTj
         B5FoheM33Djen0EGwu2ce8Wz2plxp5IQs8XA76DCimsbAZbj5rl+8W3NltdYFwQkB0DY
         BI2QMbN+N2WwREAev7vBvlWwkxW2vxqHZP8MIhT6OPogTApAHuWjZ7AFVsz4kHJzuia+
         wiFw==
X-Forwarded-Encrypted: i=1; AL+hErFRB5IP0Zs735kWdlSAmpnn950eSuzeEZyX6oVA0EAYP3g6pEbe6oQ8hZFzAMHzhAm/MHDuV7JRoA==@kvack.org
X-Gm-Message-State: APuU4Z8DgYTe2B1hU3Mn8Do6aXnZjJ7IfBbTu+LLjANeRmmgc5x2b+3b
	l+3avFRdcgpfMk0iksPJ7IU2XeefLqXC7R7my9JdrqJpA7fHcd2PDINcnA7Vb0kylyg=
X-Gm-Gg: AZFdTZeJ3pmOhrtJw9bOWZTFrA5Y8Zb0FPit/sA31g0Os7FTJtrJEJ06wIu0e7oBWad
	A5KpzauOzGTiMbX3gy+W1PqFbMxcD6bLF9jwWbrQdHKpepN7u/2MnyUMi/uaOPIqVu1OFz0KFAx
	EaDCi1wCB2SEnowenGS2oNvG41sHyhYR312PjaSzeS9lEJ+CA3zKsN/eqBSiJ4ZV2Y3LC2PCeJs
	VjdpQY4tzDyAtXAQ0sJGhYAedbRkXDYE9yObIdtky5z1Y8L4qybKn4Quc/VjwH64IMVhdjRZyOL
	wdIE8Lt6TPyOW9Dz7T0bicVnE8PG29UpcISJQgaugGwkyk5+P+m4/EtZSdRG1zx2oOIrj5N1Kcf
	dtd7S7DguJRTVCQ3FZ5FjDcGWKxEFCuLdD8+tyOZio3TBu4/jIK2j4IEhdAjf1/9GYSMcmEY/cP
	qVtk3yiLqjftTe/zuVFRrylyT6qyrJklSKfk/GWDhd5YWUIMZNb+PoLRjQ0cTZoNLeUR1w3h61a
	MhmVZBhggXV6GUCkm3UwhUzp6Dpn0iXz9CpSTCcfMSdBXWhBgWP2pZ+EcW4EmxuRZfzEg3R7X/7
	BvgV/S0CsXOWB1LtmCfuVRuL1ONTQF75mHLGG/YBHNBJ5/E4lpDH0qgT1kom91b3BQxXa4W5AtQ
	2ZABPa1c=
X-Received: by 2002:a05:6214:40c:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-921349d1bacmr779593116d6.8.1796249145707;
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217c38f19csm214766566d6.26.2026.12.02.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 17:05:43 -0500
Message-Id: <179624914335.2841792.4127747354008823986.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: DF60C10000F
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 4asea8ba8es8ds5t97ences41w4dzinq
X-HE-Tag: 1796249146-118283
X-HE-Meta: U2FsdGVkX1/F2uWoebA3Lqit8Z/u/4Z8a36mpN7QriJj8t9t5r1OXGkZCTOETlwyxfbN2MR4Rr6TDka6TggTCxnwC46WU7Mvs0yZWU1PmzYeqP9M2mWSnrtAMBdwBn3K9wnQ/u+oPLB7ruv8RUijBGVjJ/9XaXRaYZH3ppLaUpn6zdLSjRK3mfg60ALFhcxFobJ6u8gGqEc4CSJAPQxs5cDPkOCf2vmEdazEYOfZZrHusGkUORiBtjGVZwwPFrEfsjXpp9ivNI4THXgAuGRWePDMm6fXK89c2PQS2s7EW2RWo6HmBXvsywNZ1HmyeKPYOozIhOfTa/pY9n56Er+SWRpmpOVq635BJ3kxP+OpIBXyYTgT8f5YARKJgI8r03xwQnzn/D0zov+ih53zqsIFOP0zgP58LU3QG5xe+BpJN+wGNd3kP3oqYq2QhuKmCH3x18HnAYMHGNC1gQsml/h85FjS08QcgDs/8QgDbidxQUMz3S3BjOpj0GIYwxQbk0/Ze4eooyd0K4YjkZNlZ5xiPAPrqsVG7vA1X9vJpUGeHbv4QwOeP1aLovi0YHIDEIn9LI1JNAmQR/rqKEID5o4/DShT2s4zStcRFzoKQJ6vjR+rWsY/5Fj2tjlNPktl75/gX1sZww/nFlvXet9+Fh/qWMSLVxgS41zBsAyHny2/su3bvFGN1TchLugPnqHRAh/U5Wjfd5f2IumZ16uvFhjz/UD8nP4PDarS9qTRrCt9rdM/rqtQtTIkzjaA14DJnTC6T95xDjG3KeZBwoCTALSw0e//J8AIrGQ2ydXo8p4irEBsU98BwSLNojGRUETRSjFek4Nwz8P3a+tFBdGQeSdV4R1i6uppKjuYdplGs62Fim+kB/15vyURhLdl8C1YyXIM6du3G+bKM7Oq2XXHjqCOVaxc3+XvA7yXjJJ4HbG3ZwGiRdpr15/aUAAYsv2AxRSIC+o1ZzcUjFiahUWEuZm
 q+CJK/7O
 rP8eveZi6Md0j/qdOX8MvjNRO98VNaNENN33y54fb9SefR4Yx9A/wlKDWGeB+YGtWJinZ51IAlsUmswB1Pum+wGRLP9fzPNWbLa57dwjRuW6u6woCMoIn7nLe0+mmX1Iois1h1YN091A6FESdIAR4Iu12uK1LvI1xI4y+s6U5/QN7RG45ZhYbMHevFPfbI/VkLmiYuDUaq8B9zcIHYw45CiWGrh0eGVqZdd5GMyCskXHSRFHSaqRNGR4Wn3DlNB8aeISVY/v+8uzh09EeaMk+CfWJVkZ5zk6p4FoYGRCaVromMydiyS2Mx+vUUjxYVz32ibf4CvJzkkvQ/l2KlZdlOw4jalrWEkFMvAYnZXkBMWiZhXAl8BTSu6LBsO+qCJhBOPtwwgQSqvcSUxW4HT8faEidsUrvOzPFClL/2Z1dPXHCT9EL1rR77v2ItT0wrF40OU/VpXnss8LVucyCbwGRj+EuPaC/hdm9LAmAGz6lW3LUOTBv19TFzY1TDACy+BjPXVYnwMOTF4qOzH3GRrC+E7aLbC3JT8oVvVF5XbWEm35HPsZpNp7ImNauIfi6a20d3440LShFR9p1XJ6jPyH6gl+nNg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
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


Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


