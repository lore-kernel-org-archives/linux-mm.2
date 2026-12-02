Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A23DF606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uZdrvjQD
Received: by kanga.kvack.org (Postfix)
	id BD7D16B05B3; Wed,  2 Dec 2026 16:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB0B26B05B9; Wed,  2 Dec 2026 16:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A77A46B05BC; Wed,  2 Dec 2026 16:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A48D6B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:41:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1A6B4A7F5D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:41:16 +0000 (UTC)
X-FDA: 85500364152.05.132BBBF
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf29.hostedemail.com (Postfix) with ESMTP id 344CB120008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:41:14 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=uZdrvjQD;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247674;
	b=i8xhxbsjlqV+ofb0Z8zuvkF+WY3S5LUw2gEOB79WNbiegs6gpDPC8lPmgpNVy572X6/lQ1
	iKlSaTxaC+/HKXh8/LRkIMgUHC3XOzko6Zc1Az6YPTL/f4smNr5s6dhMLw5grz1pISJuS8
	H83z8BnJ/u3Yz5yzYp9sIQ9YxG5Z9jk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
	b=UrWLa8WYT++siMFuJvwLtnl020BwL8lvOjf1wy4/OjFUb27W+XCYNV4GMHFZx6rvy4YKxt
	H/gP7+hkFSQgezcVdUcBeZ8GekXXsbauNiPMx+ELyK7USsA1kSg7exwwG7kEeBR5AqLonz
	v1/X/s4UaYOQH/Cn7cOjPo+ViIDTwPo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=uZdrvjQD;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495d543b91so827071585a.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247673; x=1796852473; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=uZdrvjQDadpdeJbgnQUO7x7W0cb1CK1MZtV07WVi8u4Ar9zAkRtWzKxinpXZ8BCL/G
         ObrmClKPiZDJEPFmElCYJArse3EYnuOp1Glxjlo6d1C95sQ47jNGf9XjBzblFs6KKQGa
         NESHQpm6RFwna9LT5MpklmZqGoDp/qE3F5pwuZobfQlMdnQOPU6staCTxAajWQTiAw10
         664At/iwzyPXn15PXhabBCCj7bKpGf4UpaMLi6k5wRqHeqwUFaSQDEGjIX9qFSv34ZN9
         Ztc3J3Vy/JiZ6atUwUwZSep3q4s05SyU36EnXxN6ojA31M2pmc83fWfsoNQY6LoI0aUU
         /lAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247673; x=1796852473;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=b2hbkDvBYkJIZIAANkJ1TTdMtXV9e3gWHgTp7B68ZYd1JAtEOjsgjgyQIPw4W5b6Ph
         HxZUslMXcM4gxRayEJjGqjcBMFr2l73NigXiYVs+N9Aw82oK/t4ttIjFZ6ORk3nx2lJy
         8der/kSBuiu2Ao45R+btrFbGznlnY5H84EK+YFAiDLaYbtSrm1/z9PCZAOEIXsGX5p6P
         mT/9ti8YjPdyjz8LMmLBxi5uVKGZ3fsmv7VkT4SjfCzmCwYiutK6r0cJiX8Xe3ukg2T3
         Ad2tE0JOBBUJQHUBe6XHCac+R3EwSayZRSt/8XEJ33CouxbuV5t4OWZdKFD9/oUo5R3f
         MEug==
X-Forwarded-Encrypted: i=1; AL+hErEnslBtdT5JjKEaxGi8mzOAlJ78kHSo2C/YElEBFc2IX1v4a4rG4NwcrLreKq4puJ5JRdaVPpCKXw==@kvack.org
X-Gm-Message-State: APuU4Z8HVkqTkbWrn9Gv3npk29/8BlWIakV3iyTSQkeKVlj2eC1XC80a
	agxeSF5fkEQiMpZqEfWqE9aiiW6No0hgrg0s8DBiLE2IC8oH5FwQM/0ET7KdYNbSqBI=
X-Gm-Gg: AZFdTZedBnST+MfbaPd0c64/+LjixMHLZmJlyedcQkZUcwIm7IKXRmGX1XAjrVc/env
	CWD2QB5OLtc9j+8qEjQMH5SPPUBPk+3tDjXoW0yCwoozPi7oaerZNIzQz2A4X2O9H7hILCk+vFD
	6I54smJ4SpkU3PBeGu7a5WPItVHmPzhKpUXyTnZsxgL5tOKBkqOorEFx7MiowJMsTT+Q09wsQUk
	vQuYtJevf78qGFUDCaZYF3L3Atgbx03X37m8zM4RV2giguIddVnK3KNX6TwKlUZ3owCGVQ3fUAl
	b0Tm8zB1H+w8brpWGMKkNDTFardgBAISnaZjv+lb9KiUhRwDdIFdVbUnQIi7I0LnM+uUPFOhgyc
	Sj9XMdJsBAgJpzFXEqqcvbKoyqjYILCfHAuNxGNFFyytEt51RX4V+T01I0i60sSHcluogZO9CoO
	h+Wc5zj8YFqwrw1yvC//oMO4VTQcw9c2K5NsGdvdzChJfhuAJozBRrln9Son3FpKOFANRMrcmdJ
	36Kt9iJN4MiLpK4GAap8dKHr6LT64//xc5N0ya/+TDilmFgiFP8aQKuLsXqqw8egG2ljr0oTkYV
	XFVO4kl4kaNSc5RAIS1m+qWb33AKJpuDVhJpb7FjXs2BAxihTZTnpXabVYg0Bno/MyfQ0Kv9ljc
	fZWLHgfq0
X-Received: by 2002:a05:620a:2b9a:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-949ba8246e2mr7380654085a.12.1796247673001;
        Wed, 02 Dec 2026 13:41:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm3193207585a.23.2026.12.02.13.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:41:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:41:10 -0500
Message-Id: <179624767073.2841792.12585377635940907983.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 344CB120008
X-Stat-Signature: 4wdkmef57jy1iz3cdio3z5ba7ofend7s
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796247674-425140
X-HE-Meta: U2FsdGVkX1/14rx1mkeQytR0fsz8HnRl0uKY2hMqMOKyllmHXyp124JFnGGVi7c7c5xS5UVDKAD8y4SwGRDMu61QVbFfplOd1vnLGl3y97PNDA8QNJvQVIYQQuT92zfSErCxcBsBX0wt49CFYz9rEt6mp/Hgh3GdERMDJmx4zAlzTqhaq1Is/SJ3I+lqgfTioCMPqfrUYWAC/RYy3GNiZgB5WEDACnQhlGui9uIpQM+dCj7idvd/kWVAdOsE8u7pwmx0WKaFPhNKFLSYjJ8751YXHJ+KdCXHwSEJy/fMqZedoLSGZSoIc9HFm/jSqhUh1Gzk05eT/5DGlRAb5Z/RP4pwmEemSiy2AkJSkgaW5d9mY00O4RBBXaLiB6Ox2cRb8a3sBoaoTycMZfRLD0K1V93rtlOAgwNSlrqSblrAPV4FGRsCx8zYJ10AteezMadQ6VxPitIAYf7QBeLeLgP6HuWrJokZYSk1hOIiXUKQSluainn+DrDSHPkXX/2f6sCDopLXphyTIB0qdTQb9MpeCW0ZNIf2a4qtObkkIPkJhr5w60qgmV8RNjBFqRgV4xz1N2hWGG9pfe8C3BCPkgahQRkLMw/MSCeDZyc8N81d7i+/IGncAhLu60X6O492ig5EJ/aWmzkFBxKSuXlYg2PmOIhcUkg+bnwmPGur7QYq37zKX31t3u7XKzRoQcfyHBPFTYPXv94oP81BK6C2n1JTvL5aoA5HdFaIhBNvi4Pk9nwHy9ROvLb8K3JZrc3PkX7Xu3TDYsECpcfgsL6HHFgJRZsa6hXcqkwtoutoQ08p//rjHVUW5/iQ8W7mfjnl2mDOa/D7qQT1/apDdXPnl8Sg0DaOIbC+E6B6wBJUZ1+/GLj8BxXcQBrdT/iJ0pUSr9+JPgKsyZOT0SdBlC+BgIW+uQkNRzbFP/3hij6UbZ+SpH9PpIPjOjvV+60AN7JIwFcEqZzVs1EBe24rleUyKRY
 fGbNlNYz
 LzECd8ac21YO0AZxsf1/Wv1fx8Y1bGrzcRvW3++x/ie5Wp5HXibssizTLKcl+k75kW9fjBlM24DWrIM6EdLI2cz8lyMDobxuwOH0dOx4gGJB4QXPlcqHzjGrMjnERvZzlYvLmIXssvNtvO8hXeAeWFK737w1QU9lGk0iczAdCdb/bpcm7Mo7xkeCBpV8UUAOgN/YHWavjVI4plVvT8JAqMVf04qOL5EJwiQvDD9L6NCOSe0a0ZvmEHAS6zH8AHG53d4QhBqsyxNTw201ecKzmNCB9aaB91feLDlLH6NdwqmALAmLq70MD/kT1JeO+WoSLH+Q7f8a6ItT1zq8aweqPDzBuvrtNS72C/ZMDp17ChIrZ/iUIoBfAhUGtbHKJyiHRtVixRL1n8II/at/cbO0FR7VrkLHyGYklAhNLrkvm0jHTPIZHiNFGnb2y7JQSQdfEeqe8sRupc8m6xS8CpBurjAfd8DXQ/csgy6I3/a+JcUxxUZF/r8c5kDnBVgQGoXDfH36hkGOoSukKfGjY+gpytxveZAaneoXq10/sZRzar4nwhPKSpBP2sBQr1V2TNaXFQe3syPSmZtXQypr0NRfvNuaqEw==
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
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the warn, stopped short of the SIGBUS but looks straight
forward either way

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


