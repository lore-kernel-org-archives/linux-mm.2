Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA2F4606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=V2xH1fw7
Received: by kanga.kvack.org (Postfix)
	id 983AD6B05B3; Mon, 30 Nov 2026 13:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9351E6B05B4; Mon, 30 Nov 2026 13:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FBCB6B05B5; Mon, 30 Nov 2026 13:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BAD66B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:04 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 21F0240BB6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:06:03 +0000 (UTC)
X-FDA: 85492564206.02.FC71E45
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id F26E920015
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:06:00 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=V2xH1fw7;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796061961;
	b=G0Lxdg8vZOSmpmxM/BFRRVMPCTDEy+Js5FNIOLrLlbTOl1tTjfB3KuuunN+nqJfH+euK9j
	LwPuw17FqR+QQazVKDPROBtizsdfkuaLInj45yQgRLq2C6rHUqOY7blpBRpiIXBIchIyxd
	Kwu08FtrqieD7Fu+EVlKbFnsNGUCGTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796061961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
	b=ukpHjwycrPnOveRSRA+L3IoujPu4m/v6oxIr9ObV3GFjdYOIJUXAvkVwZ3E/5bW71XtXM8
	rYyt63tbDZzEnL+qN0o/k0QWXygXY4nfd9pxBqmEo4zekvaYWJE0dp/PaWH3V6lOBd/0mv
	pB5BRXWd0opasOcOT+q/7eJ1DVndsYU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=V2xH1fw7;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-536717a4d83so90643761cf.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796061960; x=1796666760; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=V2xH1fw7CDoVq4D/KXlWNQS7ZuGbOcP0XstJBZzQBypvyim7dLoXHBqN9SP3UcX//u
         xIaycmwxbGv5+bXy6B0QkMC334xMaRFNwgHscBIh+/9be/ylALJAyAn25wqg5Zeec+XQ
         7c3K9cGFDe2y26T+EeJ7b6Cv1XwbZUqPG8r5lbdfkoakuAZMFCnoZA7FyWWhACXIDFN/
         00TCn90K3UOSXwSBkyrM2HTGDpwdYtSxjbvwzz7cXVvXDxnYE4kwzJi8z6IXWJy48vpp
         L9IGwM2WTkwJkoMATG/WDdH9x+8w8ZkDXUEIhEcarvVAmCVAUQrgYCYVBh6YNR1DBd+T
         +T/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061960; x=1796666760;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=S8NRXJDTY1sLXiQekMkvHHiXrz4Bc1MrYqVEtFbLSQytztCQp8QvnYZccVvIU7skZG
         C7v80JqczjeRX+46BkO0106Nki7NvrJPn5X+RDtVY6xi01RcPCd6Dy/rpyx/Rc5WrLap
         bpwTasx/Cl5BUurTJNB5lIyA3p6UFLCtsF3bOLQKc4ZEQKf2sSRTEdBSbV7d1kGiSw3I
         9qtQX6Omu4+vxBn0TwsEse5rk8KaaPOQ0i3Oxed3feIYkU6Ycc36XzI2jbrNvkVGO11/
         MNACtrreFqPt5BZsuacicC7Yp21AW8LdpVYTYEpxFIYrqF7tOPQwRCS93VEyS9epcFtj
         2NMQ==
X-Forwarded-Encrypted: i=1; AL+hErHbtWzHYE07K54vdfiWu7QP+OFSQOi5Yd7L9UjKX/10u83XXlsOTBMk11xAtZZsIxa+niL932XAcA==@kvack.org
X-Gm-Message-State: APuU4Z/tQYBKiVJyAk/YMrNITVEs5b5pJux2WcomWVPZfFepiQ9UaO6o
	XKiMzkV0tv0oxu7FTOg7SG0J8Q/msMmijobTOKYgIkYPZzoqyoWPHBHPIIpvYRidhQQ=
X-Gm-Gg: AZFdTZcKks55kdIONZg2J0NRlrBnNXN5+zOEJunypalzCDMPYzsKrSQdm9EylBQNtWT
	PD5Od1diumnYrhO5lTn1qnw3mbyB4GeIg4HByS75UEWkSHsaXUYm3vod/+GiFY+HKcrj2yG4Ypt
	OtK7AyJpITBxKlLzsxPLgG9TWaK/FJ+OGqDYt7Lp43MNUtygh6LXzJSXZkKzUydlVVxRMVrQxje
	sWPn04RXlJFuXC8+XC6uV1jspmwj1a6vNlqa/jQdaVIwIsdXQRdUVhtuVwi/x7je5txyV0INEMl
	7JE/9Mv4sNBtgWIS2o8XadKJ6nwUY3Qh3ZcuZjMB1tdBMJpjOXOL2uPsJsf0LFB+ttbjmE4TD5T
	sQltmIRr/8SC1tqRQOLlE0iY3UgqxcPQUmCD8uI1SCyyxLn1dYZF0gvVUT81N7R9fxBcaZYift+
	Nk8VMeMo0fcSlib759EXaayrXhreLErPJDuTXkbgWOmaKmd8NwvVjcqbAY35hXCsYK5UOkMFwP/
	o6j+/dgOPVhS9y/3ffIDb1AjlDjjpfWqRiE2YcnD6NluT7RS0reu8+OPVcBK2sFJ+Rezu8FgMQr
	EgcUzBdmRXrX5VN+yLpfeHqAV6sg1Ja74GoQKLoaxJoTgHGr6xBeJlCLGruGCmWOPW7y3JQkIHJ
	t1pXhHtY=
X-Received: by 2002:ac8:5f90:0:b0:536:65b5:744b with SMTP id d75a77b69052e-55d76ad1899mr701612961cf.63.1796061959965;
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm135845151cf.8.2026.11.30.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:05:56 -0500
Message-Id: <179606195672.412063.17561164874502119.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: F26E920015
X-Stat-Signature: 7u7mt7jibbyd8uu7sac3adq8y3hqrd48
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796061960-3868
X-HE-Meta: U2FsdGVkX19wQYuWiyJC+AVjgxIRW8w61zvTaSre8SXlLe//lJjYiy6VJjkEsb6hYtwwjuvJvRki4t9p2lGgDVyTem0sW82aYcSPToSc3JyEkaAfzit9nL4mFbiLMO5cMi12s0RFRa4Oi1jHcRSi0SNOkf9UC79Bi24ORHkUHs2ODEUTiWO0EFUDu3WhG5C4KqyOJ1gIdiwuzPMPNL9Jibw47XdZYr/+j0c3sbza71o8DPVTnQRluE5+YFzFhsKZkOuGSwJFjckHXoe223c5lPI24jKuHpDYg4w5UHHjZBp4PqqnyS2Rh69+gz58azrDRj8h6mv5GFpy7ZIEuqCGQCi/Z6PTHYyBaRy4qNZnrAxTZ1xIkFouKZE9wQRtMqORcWg4jM+Enko4gswbf9v2D2J6K6eZNvHOwwEz17WpUKqq8Tl+Saf/9+u4KMUuwurECpHny0iXbiakDQIhehsx5wsykDUEO6F9jhBmxExysaWnVYEjMJapzbRqQINiNNwzSEqfltrnCZdXDsxKbfI6U3BF3XLTXBU3U9x+M1Q1wIwiqaUcNhTLLeOpV8Om8yLCdBBWeWhbDNnxQP6DL7xBefdOs4jIBEXuEfDw3boOsKZFbGtKpJzgoW84aFTIzgO6GmNrT+CkfpUcYdCHEOZm9PszVTfdZiMOx2aDtGf/DdYBRWGrYc9NX6XzYIpFdq74SC3iv6kdT3cUN5h/7Oe68m/ThAyfHz3o83ApAPSTkcvHKLuxjdeOdYRUie5UAJNz5nqCv6a9B2IG3iI8qGuLouGq3JnC5mUvGrw9MGvI8qH7EjHhq/N7qwCKg4DDrws6IW7CnCH/jiWsYK8cPVBvqGe5FRNVGdgHBzD9TxW9NoH+kNDOVFIjMW+OcP9kbmVXMdmHrhJgSCwJIykx/AYMimEyNgYz6etlOQZWBK1QmCpeocHDK9Su+3T2uYPHXSKaRIB3UaYeDKYGOVNj3ns
 o+bYAn6j
 bY7E2EfU/c3je7S2KUmvKaOUD8408X1EUCcCOSv7oA6X4HM0S4b4GJXVb2EroN3K+cntAbxBcdHh14srcrf8dfCzhfNo5eWNsKelzx1tj/OI6rQsGhl/t4JjUMKZNlOWOGFBe5dgsnI+Uw7Da34AjfWIrd0ByBy/cXGkH9zS2LkFdH51CtThz0FZCKEo4vnMBaGjaeSpQ7badg9L5TUUAf/ygaZZXYIKZDJWlI46vGLZkRJOnJ4I/QDwWCIfDC697mwTUGSkczVcxnFpHAplBIVqVHE353iHpqvRr34BNZRFTQSMxVwTlhFlk+Uxu+Si0/tmnoS23LwasUAnfZie2UniJHjy6yBUl5UuVMB5gk7ahWTSkg9M44+CyyXucsCo57kl0X/v1qG7V+8PJ/sN5VlJnE6uIW6PgiXTafnsGe8G4rLzpzLgCHmG4whfh95QjWpQgCJ9gjB6fGQrmgQAW7xOUOwzdp7QdjAvV5fMHh9/ZRNkzBTjMrCUe6RGJS4Uh7uHXy3pcqK9lHUCKG95Cn6GIyBwrIWmxBE42nVk8waFVL13uOPgAFoaIluOJpuW3ITK/eKf5kElnWDFXQvr1/nKPfXUHqQ5KPpQKqld1oWbR8wLd7i5xozOQ4sZOkadawYyVZ3DJN42s/u0=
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
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


