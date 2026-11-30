Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9EF4606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Xai6YVnS
Received: by kanga.kvack.org (Postfix)
	id D69686B05B2; Mon, 30 Nov 2026 17:39:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D415E6B05B3; Mon, 30 Nov 2026 17:39:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C58A96B05B5; Mon, 30 Nov 2026 17:39:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 556AF6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:39:26 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D0659A0B6C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:39:25 +0000 (UTC)
X-FDA: 85493253090.26.3C39BEC
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf31.hostedemail.com (Postfix) with ESMTP id D34F720004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:39:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Xai6YVnS;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796078364;
	b=Ugty6j7kvxqTK/TffJ01g2Zhb/SR25xga+A6p7tGRCuw/PyRSwxMPcin/9mKdgdQEJJzof
	ELkHsbttv5adt7+27IEOiv9iUX0WZ6fLZO3UtS+PHVctixwiRQZl3kxSPI1g3kULDz5kK1
	7ivGTa7iISw8mQHAqgyiO8ybP1ss8lQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796078364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
	b=H4d8mtAYqjPseVD115UYX8GqerLpanuOuYPLqbs7e9vacfhnmB1I6Fui4eZxLkuHsQAlo0
	CiHSKpaqv+h4rzTTx21rUBfq+TBJsHsthAVGNzTykEhj6rJjzdVM2r00ROaH+cAFIMunnb
	ukZVcjAY6J6z6mYiH4bY8RHrq/pUHqc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Xai6YVnS;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so96473576d6.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078363; x=1796683163; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=Xai6YVnSiGnCnaS8ISnMyLYeXf4eZUUorVmC1s4FmwOuouwEg2RPO/VvSszMIKRQ3U
         4su4qn0++kCSvIh0WUBTzXjdC1wd+vuWEzScai6JOwT5vUkClM/6T8CTwLdM85lrn3Wp
         cW1+st41FwbxVYpg7CQ9+NW9CO6eR3a84SMS/S+Yn/GtM8+Y5xMbmMx5zjOeLheiLa+4
         HlirIAaiRG2ndPHZqBIDfXSFZw6HgzCmLkPG6m7J1s5nItw7mp62vA1Dvz9cIIju8h2x
         CGm5KutmyxPx0ZYuJH3rLP4GaR6GTYANRhzHeqyhfG6C20GZoUDeM8tWbLYQimegPm+C
         49hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078363; x=1796683163;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=aIN2vPCNK/OaE4RN9/+mhtaJC6hu8JkiH5yITweModM/IIrHmUTSmaILyLJZnEYxHz
         cpdefKmzu/7hRedIs7lUUBTexkMdbFauf3HI/No1kMCrzdzofH+7UTdtJudZG5lPfgeL
         PuZ9Np8ZI+z+ka6okoFKYQGjlaK4lTeX0dvYunMy0MlA+cGosSeDqMnY1gok3L1Key8w
         E0DbC4+lByMKBuUE8TBV0wlDBJnxa82xhGysRJP8g/OrhNkKAHU6i+EzmQrY26x38vTJ
         CChO1uSzyEnGrzzA7VocSgj7WLJRg7KxE5xpxUMKyjNIGdsbeQJDmurTs+uWzNjwSunG
         qe5g==
X-Forwarded-Encrypted: i=1; AL+hErH5bVKJvo8xn4wcVEO9Z1GbKmPDZ5VUQFwJnhYFLGZpRz6ZkW0D41WQyDOCq0wckpCizEuwdkcbTA==@kvack.org
X-Gm-Message-State: APuU4Z8IyySt3zBGdE+Qo0rsmg4Edm4pBHs3F/RPnjbIHFknXMkoi0Y1
	muqNey2WUndZNhxUBLocp/VIimoXSWm2XlslVapEZgnMxPwVvyFT8HyII+2oSz4j3+w=
X-Gm-Gg: AZFdTZdo5GRGqnBL282X0Q5//TKaNcYeWYx39+gtp5s62NQQD8Ez/97FblDBQTq9TVS
	qlwqLhxZQAHN3O6PEpGiujygPibDA64+i3DaaiCkDvg/dC1TiImCqk37VeSJxeF2jFboLztfzR8
	o7XYXcXnG/Dvje4mbbUjuc1KXd2npPSJO/3u3CG5YFA/gB8gFseaGflK8VW7At2RyAW6+BzGp1P
	4BYrY60uNDmKI88FTaR1cH5RWX6sUuzIkp/T0O/qEF3vBZMv1iqdKnDruoK6OSY1jA5/NIeLt1Q
	RUvXFIs3FRXDSAaIvUmZaLwtA4Yez9Mrif5OmpxgsjWDnhq97N5J3mGWJsTWHc3d87QKaTA6Uae
	FyUwofMe8VNwPBm+pzjyXWayRZ/4gvrwnnXLQwQc36RIL14uR3Y2/qR0WjPBirQAViU8nyfamqE
	RQyeZWA/eR/78RTADBPz99p3AuranLY4y5QA4gLwFdze1JMxWiarbPuqT1w69SbyEjMKfj+ZWXr
	Wa3uUYKOOj5lh6yv5m+KUZhUgKnrJqcalmEQAvsX7KvPU0SuPeuzn37Hwm50MqlONavY0Tan681
	4PaK/jCs+IMWgZbm5SAVZzQ/tTsqN6E0caelN+4QCda1wBXhflKZOKIzrzBxm5rJv/FyMNu745D
	lfWmY5I208KC16tVSlPvgA4nxi111
X-Received: by 2002:a05:6214:8616:b0:91c:7a04:e7d with SMTP id 6a1803df08f44-9213498ae90mr668582796d6.4.1796078362782;
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d14d1sm308309456d6.18.2026.11.30.14.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 04/32] mm/shmem: fix commit limit bypass with very
 large shmem sizes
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
In-Reply-To: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:39:20 -0500
Message-Id: <179607836008.412063.11366741692063526398.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: D34F720004
X-Stat-Signature: 7tc8xegabjb6apqbppbhcte7f1um88ke
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796078363-905879
X-HE-Meta: U2FsdGVkX19IyzW3sJA2HW1VuDjPHpcJpJ5oyAJpc1CkFFszvvtj2Ba2hmO1fSWXT9+9HX0HRh6IJLEeQGiGqVV8VffaUvTjVprx/RdqCJiZys7pK8pVmbDDFxN/8vsC/m0UA3bMdXGsHfYoR1DygaRzQOc9FsopNVVSUTrhuPY/9sFEVD20RtdmqtQi/0lQeQRJTBeYrCKmddTdtq9RPCpyf5iAlYYXo2imD0kWdMtrc3austanznpJu68LwMDmwvS+urlSDoFXs2zMk5BhnUj6iqm7jSOTcrvX/CTK/wh6baz+ON3uJU9nteY/6GgG3UhrkjjCKPYEng+t2ULqGsYrGI6QjaUdkcfpfDauNRX0H1ChD5vttf4b/w/NrKe8gFNaiVtaiGoDNdE/NXGL6QXbhdvEBQtiuTpe9sUbsr0PuCS02RckPRQExWbkTnb3m3LT0HChtO90+ZElezf/AiPrnSKtznH9efLsYWhWckLeBuitelVuNJq21lpMmyCoM1047GVN3KkiIm5/FnyAwthEWVFWFAWktSHFd1fWSY0WgIOnOtVLNuOiChDvmPNeMo5At+b2lgq5QboxGMmJ2AnlmgKjDNH5gHlDdPwgXpML/uAexbafpOwGuYiSpJ8waBkCTe9TCMCdT0AyLH0FJBdlrwcrZsk2AMjYm5gFtQveWrBaIFsy6OmlHjPo6LiQSPltkWey1U89TeVNTZdf3c9XV9PQTMjj1hAvf/aTILnH/ByKKaioSjd3DPjb2VM+4gIAVN6fn4LhlZDzG7f85VdcnbSZw+SujT6tUwv71BgY+hxL7nJc/RjOFjpakyFhyVoCJMmroyHiRl+F3oNPIt81StVX2Pitiiw2pCAYn+dwXtmqTa4jf+acSkCT31TZR7TytlA65xtgnfdo9ophB712mzFyzj3SHYt+CM2f2SCM/qUj4hhvxj0Bvqu5LAZQ3DZvc+tIt+3V8ZoN/TM
 cicdSEQ5
 Yb4mdxW/KkE1JeRVnN/M+aDfox8bpu2bcD1d4IksfzRe2qLebzlt3vjaY75+gLAmYO7S2DundViUhu9sZlt9OxEBLcxeZkeOsKTAg1j60/cuO8uoMszvYz6uvinPyK8vpdP2AoDO4pQqRKxboZyyAlp5QZWQsUom/LWQVGItd0bIkHdNVKyCDY2e4344vLQGIBmaSQ025saVVG5wXqY/cxefFarwysA48BHJBe9C6TY6Hj3HeEPl+rTdf16JwDPb+SVovF/TfzB6lApKd+N3Bj4eSzAoHJb4sxw7m5ne+PH3di7iY0iAnZi5EUQwRmrdxrxS6NjwR6sdm5zm6hNm4KzhcY9qxQzpzm4+W8ksxL31Z/7kzn9X3o2Fl5oPkIqllvC+Fzh8wyn/ryPHs21tw4+Bvgcs0rCGzONsQlb1bM8ogHultVT41oAosvLYmkAA4mQiIkRONZH00c62j0C5bWXGe4gVwuorzw9hznbHwrh3synIBXHDG2DfL8lSwQ4BOVq8LZhHiI1DEzL7V3etPS2tQdLHt8iYvMtEq8gDCN5XXg5DnWPsUiPoBsLdOYWg9zfLw4ShDSRfgsshBOg1U49MO9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced with overcommit_memory=2 and some crafted shmget()'s

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


