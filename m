Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40800606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzuh9t2g
Received: by kanga.kvack.org (Postfix)
	id 682BB6B05B9; Sun, 29 Nov 2026 15:27:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 633546B05BA; Sun, 29 Nov 2026 15:27:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FB016B05BB; Sun, 29 Nov 2026 15:27:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17EF66B05B9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:27:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9F362A82C2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:27:40 +0000 (UTC)
X-FDA: 85489292280.05.3359EBC
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf01.hostedemail.com (Postfix) with ESMTP id A897F40007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:27:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tzuh9t2g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795984058;
	b=5cV8RmKBsofYghqRPaehm3QppD/0uahIs23Ptwq0GbAfEmGRaB2SHuksgv2WwAJTYBq5jI
	c5TFTS7RkII+X1IDT7XNScqUPkOBWnfF/1EXgYaNFjdvjSemtkt36J3Z3gH4WH/4UrISep
	lPygtHhW6y+mO4cxL5Gp53Lh7fmpjg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795984058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
	b=4hgVvvvlMF6jORNnxYViMvJfiHm7yFcl6/977VFjNoceBscBOB92pDeA2fC2HMejRY0dx7
	7nX/cimt5oHPSvZxkLpOrc2rSJXq73ZaMtpVK3iWyFC77V+78nJdN/mitq4+MbSBO92R2S
	9pCbSD4YonFxqEzfSNhY++u7jMs7jAg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tzuh9t2g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so6447688f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984057; x=1796588857; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=tzuh9t2gGugVmUdzao85+VocLiRrzKkaRsdIU3tklPEUkuMKgs5C+/AaqF3ow2JtZZ
         9A+QgA8STM2AyI7Fl30mkpZ8feIRItBYkd1IXc91yn+8wUd4RAsK5zZgaGwIcBOAJreN
         r+gYOEa6KBolZrPHi0etbpQk8M+D9hG9xg0tiMsNMPDVAoEopFLJpLlh3kK+BTlXI03t
         +H0rHswG+giTHYQ/SCo/JwNGkLVx6SUBmys4BM/lLs3H9UG+mPKCQ7kvSOGhg/SWjLMU
         vsXK/PGWSYPM4wsYIvmjWLABf0r34H8K9T4gn8gOxr3FthQSQNMOpMFvqwoPHJol+AaG
         ItPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984057; x=1796588857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=rGbKJnUWqKnzm7rBSpv/yefuPFNsVbmMmm+N85ohZLBEOO2eHozS4mXdcP3udwm0sp
         59CzzpT/P9fcHmKpi+Hrpp1or/IH4jInawFjNc42XPg9lPOJd/DGYg61REOTZfdkdVDE
         p8TthdOWCse4+8l/4GPyDQvyfNvKoDXtJvC4F0MFKCa9cmgyfNXBuG9pOZoLBsoO24Q0
         sP8mEqk2A5EvpPxGpSrdwreq+rZbgBHNx7C9stwtfuSat+cighbtuVP7JwZimAyl1/Ny
         I/TlpPTvJz3DlSoGuiabMN9s2yxScWBqfdjKbIf9asXV/3f822owiAlwURBCXKOyXAKU
         julg==
X-Gm-Message-State: APuU4Z/FoMdcvfajxvcx5sY/sdoviFKbkG1fKzbb959oJo2nMybIpqWv
	BIUVbl6vT1LnO9ifrErYhZul35aehf2/iE+GhFyzYHTk98h4yZq03BPr
X-Gm-Gg: AZFdTZd/UIqbIBgVaKn29yvu9SWheB/S79Uh80wrhWPCkI0KveF+IzB8ZXXZ2g/4Zg5
	5ZYM0BsLgNqiAJ8/1lvmSpIWbPM+hNLzfmK/kSnYN6/rPTgM7zcay6xyVTOOYk4YPARu6blJwYY
	aEkNGAoAxMyBPTAjDW/EsQp/8uwPVoGpwaNxy198i6JszySu+ZYzT6lyS2zqYy3oNQn+MLvb/oG
	sLdo7HTgqZE0/hPPV0843PK1i3RSf+1jJLxw6Q4wKz9OAVnCV1HErG+iSzR8LC4/Uvn/6wZNVEF
	jrboia4LshxGYUaB7JOeINqV1lwRXa2pLNZwvs92TRexXoO9CTId2aHTdt9hxBFEkvEhQoAm/bp
	4F7J0SV8ighRKZev+mk1fOqhAokaPWE9zBwVGSG2Vdocz71Fysw75sgQVxbAVzsmKxqQwFOKlcE
	6pmsg1w41Bws/FcY/NVvbOmrN51S6Y9lraKiGlIiTtvFUcKTYAK+/fiUeWjUQP6SaW1+xfOt7y4
	44X+cgqgu648ttR8QB4YZGJQQZ8isv8bXDRdJ8sVRBHWEHTXlAZtdlWQjt2aVtAUmEZAohZm6iG
	Zisrhcy+rpGd3nQ+CWzba0K/KnJ1db79udX1jX9QVkQqJw==
X-Received: by 2002:a05:6000:4211:b0:4bf:35cf:ba89 with SMTP id ffacd0b85a97d-4bf35cfbaf0mr15953567f8f.19.1795984056930;
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69136700f8f.24.2026.11.29.12.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Message-ID: <a3e3424b-194c-40a1-8106-735f3fde16de@gmail.com>
Date: Sun, 29 Nov 2026 21:27:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: A897F40007
X-Stat-Signature: bkubzi4z78bz4aqgw1xp5b9cdtpca58p
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795984058-306632
X-HE-Meta: U2FsdGVkX18f/GqFhYxXXv3YssozmnjX0N2b3FR6brlaHUgxpe0KPJwhAIifZiPj5SbSrXjlVqgccxke8dr8kffqyFpGexhTxj3K5k49dDde8qAtvfrg7bzYPtL0v22Lml5YaYjYv9hIYhjUwGTKSs+rc/6cmZRpJr37/0W2v40z69z7JUMBKLUhVKxpI809p1De2NkzfYlksgtGLgaV9GKhHhaLroSrPCcVosQonzC5J9LQ0dnxgqLzwwZxqjH54P3ORNKTqNyE7kaXG1bd2sNof4h69ZrSaBJ8SR5fcNowcuUxwqr6Uv83l4tdvh7ROxNDIAy2V3nLKiXwlNuH+6meTNWg3lwjzj48dihjP5SWJ3y6MG7BpVCoyRH/mVSbQ6Hskpp2e1q8JjAQZgd4BErdpZrYWolZddeQdE6rNZL6xSiODsS+4vC40lh99ZvfX3ZyCvkuIZmjCuq0/G9/8pWWGnDgrN5BSEPkDJ1l+wcCPQ3KibWEAMjATbUirN/NTkypQHNgD60KQ+jQWbWSxm18kQ9AbyhPxyBA8pNi6OBopkmumruRzPkP2wPzCeeF5i+IgorNWkJZuvcvuSCaGCDpKoVxn4Lj+uSlZnIKN86f9PUYHcx+bNLSIec+3SYDQbj/akyh0qqmhGMqC0tDnnNcuAqNHV03kER/XH0xdQ+JGRaxuB5W68YQQAch6+mTJd0a2Z8wk6TueSPEeOLyJ6mY6pNm9SOo4O7O4JEMCY4xIDd0PA9S9p9v1mOjzVEBKgI3Dvuh8/ceXMkJpGfBN7xulDn1bQwefKkqQBmDbvqbG9PjLZosfWBasMFY+jpANKWQwtlfizuhiV+OXe32vjIBPIyTUh91b1aJKYbFYmRx/vHspSJd2AvDZy0zHiC/14MFtzyly323HZHQqv9KsX8hFrw7mZ2dxqhpvf7UMRgeY0bDy7qdQRPst3JXxXLk6WfNTWiL0ROM8YM9XqO
 skWSBOWU
 0Sf6c7BsIv5QJFKG2w8vuPE0w11qLQQ/pirRC6lczch1sbeApSgiRTy+oZeaLYz5e9Ih4rtSeEjhYArYKFqMBsq8TtfoVybdp3M/d/+qEOUmHOT6UXUUrQcn31/b3jFOTE6WLo/l5GLTjXzCDYgDzBzfkVqqCIvaiKxDq5HK+bX7j0bogMlmCLhoA095CN4i/H6U3tmxEFVmkfTqSN8ahwelUE/vdF9i+Sn1JijdSPjZncXHYLKmxka5MVyhCCfdENcHKh83p0lM5IqVC96E06/vlISYuFoINGk/Mc36x/nSTw5TsQsmMloGxvnJBMP/CKwdNwIOBhsGTm570dsjh5FUsFl02F/fDPvJrJDL5FF6WA43mjgrex2e5KsUowmcASHqwX6D/toxaGBdU7c+PeGzVX4Kv9cazI/R4z7eT9CsWGM0XdR4N8RZ+MosXj7Dx0Rn/EJ5zwyWkgKtxTh6H6Dr5lQU54kNF5tOLlYUz5NPnD6u5IGx3HxTiXCHuqhUh3KDzx4GXyJFMepP+0XLqiGV4NgIsoCWSgScVhjxOg3PlZtT25Gfn0tZ/OJQmYOilZ8Kvz2tTS6SjQuL1dqjkbnsRIUhBeulkoGfxgWKYqEa/fWzwEXNJJN2qfQfda7Kt/RJcGZ7Ua6OJo8mS+DdjcStGL41uwrIstOIp6+yjvXO97mAq+RzAQX3qz+W6HAtgCerfB+8COhFkmlu6gihlSDQOlmb/Ag8CInvf4WFP07+CzY6h3WEti/n1Hj4UmHh5bxF/7tDyfQAGV4ZlSvUt93r8Xw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

