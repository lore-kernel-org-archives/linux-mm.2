Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 216DB606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VIxGBZTq
Received: by kanga.kvack.org (Postfix)
	id 41B496B05B9; Wed,  2 Dec 2026 16:29:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CCBB6B05BA; Wed,  2 Dec 2026 16:29:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26DB16B05BB; Wed,  2 Dec 2026 16:29:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EE9916B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:29:20 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 804191204D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:29:20 +0000 (UTC)
X-FDA: 85500334080.17.0373A30
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7C797C0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:29:18 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VIxGBZTq;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246958;
	b=atCzV24SpGFdAeifjn0ZWpKwa2929ZKSZYyUVXhIAsz0schxTeqQo5Qe3DmnsK0B+PVWRq
	WkiGYAOzFITS4db01/UzzwaljC/EkS8lLoePqrhYw3G8X082ExVYwC1qOFPLODC/ynLx3d
	6g49XMPSWh1HktTlChnJhd38h67YCrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
	b=LvvQyVgEWaU6KaCkiCh3VxRLMmqkr0Fdd1vQ8gqKhvyMD2pQYYnE0JETHLdIJeIK2yrEIj
	DWivoMSElwnzpUbtQQ77MO5t+L4MqiNblbOta2BwaiBI/CxqrK5haaa3c4EvPoEnpITMqL
	0oA752gMo4QX1AJC+3GfRQMV81/mjKs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=VIxGBZTq;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213922de73so130523206d6.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246957; x=1796851757; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=VIxGBZTqPyjfeyn1DeLb4wTb/2MSyOg2JgtiEwC02fvmCGb3k2iyEOBA+9CwUNEQDY
         NrbUVV6FunAGvQ1eu8ubzF3hR6moAn863+zPSK240x+vV9BuXTvOvHdAyQb37j4mkaKc
         mDAIGejQrJazRv55Tt1wnjqYmTmrONySye4LWcgWYXK2NDYAHw2PiJG+Xz38Qg+uQQeK
         dy9cI7g+MbEZAPMyr7/9VCIBVD7YhyVDf2U7JK6cZ0fEpZRIhnhfgvlJRKfz3CN5wpJu
         6QfIJ/lbrROgkpXVKB9+v8m+NUIZTY2ZpnCjjQ507uVdDxFlR+64YJ+tsYkiI+CbXqid
         LRbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246957; x=1796851757;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=wX7BmsZRJ2JFOsiTkwlSUEy57Tc5pvPkCDMJKwqHUIilz+vz8FThBNN3fxm2oLSXan
         qCXAdscq8fsPhahX9Icu3ELkYBJCsnIALJR7+ihjTHjY4aADEofG1sE8/2VaJfTOYpZV
         mRz8IDw57tV+3HlL0TvgTYipMPvevR0ArR80I9kgan7vq0qP/uos7DljwKNxh+vlpmXY
         aXCmLkXL0sA2UMBfAk9RGSgQ20VCh3N3oC/nvpe/7Ko7cPsDhC/ltRA5cWfY0HQDIuAd
         o5cRFalQZ2xI4zZD2GCnbcpZYwkIR7+5oezjDZvqWBpMU+rXzSe2vu55WrfpTO37uDkn
         t3nQ==
X-Forwarded-Encrypted: i=1; AL+hErGDbUzRHVWMdTfiqa9VS3hss3Ce6mEHbBhjWGE/GyeGh9xzZy58LLPRz7x+ATQWwzMGhXQ1dg1rWQ==@kvack.org
X-Gm-Message-State: APuU4Z/QnzEaLmgBgMfUY4IBXYCnHNOY8zbabhA5/UT7HO5smy48hHR9
	WSxorN3fKA4aDRBz6kCbY0tEgcwP9XPO1gQsXPXhfxI9sEh1XTwCZZz6XMQUCvO0OyE=
X-Gm-Gg: AZFdTZdMZpGyeMuWdEygxxpeuj2e1gxgRdXz1vPNPWjswKibER0iVO4z255BiyryCbq
	DAT0O0kuBJm5USNcRnfsohis6icO8YJpc9fiHA80aN+cIpdff2Q3TBwRmynmWnLb2tR9Wc99aku
	R5quB5X0C8c4YvuwM5C9kYyywNHFopTZg16ohd+utpS1MEzsNLVwNB3c7YeNhOyLfV5O9gtMWaU
	/L77YbGlgPR9Z80eR7bOJgMJAEV+aLp6tpIN5b5qLwaU+5oWBeqp5FgaU0KH+72SjKUx4irxe7s
	75ppIYDNt9A5oIV+ajuD7GrcqAWZhJ9af7uSMi+tbU9/TUWwNeJ7ZfJpRPcqMpKWwC7auvhAaTQ
	1J3tk1DXH7m3X05/VuomDL+Tg5CT4qBBBXe7dP+4AdV6cSsILiGonq/JTWJJj9NLrAOMClhatA4
	7bMTRaw+FEr9MXhjyrmGuOPnHBiqys2FpYZ9PJp/AWlUJpWKiOsqg+9RTeNEYBp91dEHb17FT4b
	mMOBU1ol0bO8u575QqXXJz/jIH+3BfCtyj9SEMXnOB964vdBaF6vu8pWtVegXJLg7NXR4O2U+eU
	nS2xBCnPt3xYM4ZQ3iWhEQNu2lqae+u6rLbMgVem9dNsJkTps9Sei8e1XuhxwpYyMNxUkXbzWHd
	qLY4AUeU=
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr150223306d6.36.1796246957530;
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm365958666d6.29.2026.12.02.13.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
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
In-Reply-To: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:29:15 -0500
Message-Id: <179624695522.2841792.15334442200160929358.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 7C797C0012
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bpqjgrjahst3hxhw16pc4thzjdgr8bm3
X-Rspam-User:
X-HE-Tag: 1796246958-445880
X-HE-Meta: U2FsdGVkX1+4jjGnUFbjfLho7v4wlu4j36VwRDiptXEbOcJTiHMN4jHpn0Qtri2cyTVULHCZMNHwarOj/u2vCLkZ9SStDhC8L+euCstEVES+qTunCZ0lTHbtgJAWP7c2HjkNhSu+bkUnim77zHI0UTuf2cQKUpXdJx6oxSudNJ7IO0vAkxv/E/lRtB5gSCvhr1EYkI0e1rGN6mH32gSkg8lZR1X2gFyMgmEMBIt1IkT5EXfDYS4NNrhVEkeEIj66Vi8jYp5na3Gb99y4TZWAlHYzQ4Jjbf9qRztGiaKRf3ehlFnG1TyukCUDv0T2n25d38XJb3uM9+oUtIpUwUUhHezReqAKxaJjMbPlV3MU5C6X1SKIah1p2fVuVZq1BEwbsIaqm5h5kbV12DgcMQ13QRDovgKsFcfMLDJtoWDK4p6woLJnzCTObJG65SY0QBCSnxLKYxg2x3UScBIRu2Em1AQE7OtJjUOBEj8uKx+9/VXCbV6wMUO8tpK30AytzEh4SNnnC3xfrrApqKXqICYxB+b/C2KjfdZFLLy1ByOaWkG5l160GWd48nBIrkHlBSvZ5clIudCYvhMCgGqaVvBtzMMSNFA3eqItFLS+yM4x1cqL1cxh2n3JANJBvaGodavFe9CdUgz5geaW5lxDwiWlaw1jDk/W5GDbpMA8j0zsMztrxvmFNudsIKtRq6Q1U+W06QtDKv0bx0a9//+dpnMhSAcNjlc+3G4KjuC3vqfwRdLVFXdU7lFTrRckNlpqPP25y4PbpHjh0CuuSPqadjxq4sQu+k8w4uRSs5GTrmTJREbY3s9KwOJuGM2vOnuBJjwRZaoiD80RkSnUlfzCzyO/6tdZwHUtBeE/EsR7NrByUrBFMGVpT/ySao/EDHLzVXB9T9+U7f+v3reyFdJpHqqXCBOAexyVvKWkYaaMmRPO0Q7O5b6dtJeMFX6zzVHrWE8XYd7slmKrjlqSo5t8zS3
 oTJ1h39I
 HAcWcXHvH8VKINYJddq+2ss1gswb2TpzyK0x1gAWxuI03yi7zvh0iYyhAO/HcA89gxWJqJo75/pLP5S+rdU/UZT+LW+BMzX7QF2dO55CQHo9IHfEHeEQ6Dh249tPqPO2OI5xV5WGJLRpGvByyKEYdkB9nd0GCo2+JYQ/PXZifwq2kXmPihtumN+hnqEJz4sTfWpI/HtJU81sUCKeEsEoc/2SAmuS75j6VMsi4iKcy10CcFYGU5Da3/3sMnx17jAojkbHGlDgv7gIbxuAlljV8z4hPKEzXe8GtTDl7npfzvgqsiz65i9x8fiEu+iAgf7YITXy82RQ0rbQBnxpU5C9mtAya4QtYyKkLy+Ff/UVyxxuOcZT0zG6uFSp3SFFg4XCH7EjHKo1JivKcXUryrrQByjUNC0faJ8rEqQ2i7slrF475kfVY5r11g2K9lma/vZEjU1Yam1oirZnXTC6EREK/5WOQCnl2sb4tgAQ7Hv86l9jvusOjrAaFK/baVxU0scdvNY0J55nP7dp4qlZ/eBl12xVBmqmHGWFyTbgu6DGlJwzJyBP0nBd7Va3pl6mJOOlMr4u7iVOWIBfXogwaEVnDp1Rk1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was able to produce the condition where the inode was grabbed / 
eviction stopping - but i could not produce the actual deadlock.

regardless, the change looks reasonable and avoiding the grab seems
correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


