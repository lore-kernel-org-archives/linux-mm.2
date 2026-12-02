Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6A79606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rWNjJjHy
Received: by kanga.kvack.org (Postfix)
	id 5DCDB6B05B8; Wed,  2 Dec 2026 16:55:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 567116B05B9; Wed,  2 Dec 2026 16:55:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 407926B05BA; Wed,  2 Dec 2026 16:55:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC7806B05B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:55:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4AF161604DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:55:42 +0000 (UTC)
X-FDA: 85500400524.02.D234F62
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 650FB100008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:55:40 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rWNjJjHy;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248540;
	b=TRk8Tt6gLXUbyRmYSRAXWDZ2W0TjY+ux28BEX8Q/3kVzrp3opz1RzDB2YmzVJEw8ivDCcT
	KHexPhC6+/9gVYfk/uRMPPQ6uFLMeUC7And59riwVNnNu141tgzvg1sIWG4wDCoHitNqxR
	MLsDmM7t8MxQ24Wn/U6dwClzvnGtAlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
	b=QympRNSqsnyPhwI8Q9yMN1OYLP0OkapO4ggcsS8C4nEziT9cXSpDMlvroq7/jS33qy2kpM
	eORoWqFhi8VguJ90kR+zuGaMfGCQtdMtReDYy8/NWIw8bqfjZUrX45DHzo7LUPzAq/R0Ba
	14KXiAzNtUl34ExZsH2yGiv8PUzg2tc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rWNjJjHy;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961d90b79so1333563085a.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248539; x=1796853339; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=rWNjJjHyRy0f/mv8axwqfyCvEs68F3bngrHEbTIbaoorCt+CbKsg6jeTwxEFrSLH1Z
         Eyh9oZqYjJL2pCGEJRFQd8szygaQ4CFxWngiIIKzd8cZcSZAGYULy7wnGMUPjwqDWZAU
         E2Pr9UY1OjowweeVtKmzFK1xAVyWxDdALxVcoXi7xPvriuJgm3BI5xfgLOu8Eh2Kq3Lu
         ismYYYMnS5kdx18gtfdj/5Lmj1vQvK1XjdIC6UHn9V9+AWZh3itGYv6e/jLSgiuLNldF
         HdgBJHPOxNLs/fN9Z+zDfHIwSRWJ8AXDuSLDSURzhwiDHR62tlWNhEGE0CCoRqzhTh6s
         Vuuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248539; x=1796853339;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=pAzwHpmyT5z39eaS6sktJ2eOPihDY3pne5IPOgdqR5o0i/Gha6xMShTAEtpNbnht1s
         HRGvFBIgc8SY38o5eLTNtYO/H7y50SbfIGtkXeJdCVxZtxsdIT5ggigCDeontCYay6Zt
         h1aqra5AWgnB1QjsygaU65qQQAojp29Hw15NWO5ZNEfDNF/mFsaTyJMEaXhONC61NNRU
         O3RXnTHExwCXW7DJPZddzFL4CBIMR/l9T7my2s6QTVrM3pWGC3tSDd87WYZhwTmjTLyi
         A+sI9MV8OqniS6HT3erzrjew9ZG4xY2KIZO7hFaFuSOo2KcQC9wR2WXrGe5WPh0yEKcZ
         xd0A==
X-Forwarded-Encrypted: i=1; AL+hErHd+AFLu8J6aripdcNFZZvnldk1dnj3g4617hDWIVYEU+0RsuGjeXZxYXnZ3zCc+MS/wQ9oMn3sHg==@kvack.org
X-Gm-Message-State: APuU4Z+dAqAIKCIl0jcGgjClsXAwkUMeFyEWL/Gr4TjD27f4b4k5xgz6
	bC3a8xc2gYii17aliOSEbqdP8HcA/p29ERllEfeSwrKZt1XwEjN27vyRtYaadM5oSdI=
X-Gm-Gg: AZFdTZfUMTRQNYIxfUKaDWfM5wVz7zQMMyVv+OFkMwFtexXW2Hq1mjlB7Kmbx55O6dz
	ezIrk47KfZz/SWqO9jiH2W2VAMpDQZBR3bQKg7xqP5BHUh5cLi0iHcXsZItFvaikCFDl8BiW+Oa
	2H7JxAzgIqKwWTmvCV1HAdD9H+EyAeSi7Iiwm1ECjWo2/fm7naCBAaJld77GdLJ5jhnD/FxFqcN
	gGFKh/Wlrtl1VOp2CQbW09iqukU5NEMkeXG3vP2mHgbF7wBRuFLweBsPXJYhPIM908aYFtXJtG+
	+WMz3H9u+VUdJeSNekDCEEwPBLzG3yTzQSlSl59aqOqQfhreGPjNLxVS9mpgfXHuTSFYtDbSNcB
	EuqpGUFicQqcQbY7WIOOKlYul7j8EJWMRZ+Gs6Sd1Y1511hE/liGaZJI0FPXpDya1dThXTjrDP3
	9Ifurle31ownh4FIFKLFYgKVTteKnhkeTEH5t2c+pnEGU8RJUtXpDClVKjRw5GqjNayc5GIBC02
	qTtYOduEGAl12TnL7BxVv8J+mDE0GIDb3ZdJHF5gti37MIXVGU+SAK5lHCbcSzv1CUz81W1yoku
	3JvHDxNeRT11pQP6jMEvekw7jXRfIuDyfKhyfj18jEwaIE2MbdVvnslz2e/WDu5x99JOUx8i/tt
	fnKqDOBs=
X-Received: by 2002:a05:620a:199b:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-949ba9a9672mr7660985485a.45.1796248539406;
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ae74sm3175677985a.8.2026.12.02.13.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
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
In-Reply-To: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:55:37 -0500
Message-Id: <179624853710.2841792.14507225594659927444.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ihjryqt8bmawnhtij8dquaddspkxzijk
X-Rspamd-Queue-Id: 650FB100008
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248540-99660
X-HE-Meta: U2FsdGVkX1+wij0MvAPdwIaYaisroPsFxY3vBJenkdJi4qFXPkLF4L6D2oYpevBF+Mz9byXmYKhuNyC2yJEZFTMb++KMfs1p23F+SD1CXnA5hhNC0k9gva1sKcjkD/yv4pyshxgHSyb48AjpyU1dFJF1xfV7tLOYscEzoOqHyElhLcd2PhjPYEV0FprCwjdkIJy3go6VbSTseCEYBfMlTqOyFAOikTeoAPBdJYtKSTrIlV66kBSQHhISiuSITXAMAC0RahoWavC1fLALAdBVGLMEJiYRz+hlQIgr1M4tsBw6pZB6FIZqQcl+yCmvGb8OTa+ueZiTniFrOQGH1sfVt44TK5QzqGmEveG03ZUBYXNl9ebpHz9sE9p8IOMtgoA9EBXbInHwemmMeqtHYR7WylKfKsqx3dYyi92YnXnaAAzjb6PqE+6lgeuQS1AV+89D8m20sPCLd8kpelFO8Ks5XSZAe7RkWUEnnR22XuABYI+DgysXRDtV3BEWMif+lNH0A/oO6YjsQKh1MFmvpF/AM/Vh4E4O/edOdECdTRt5T4nmxFKJ13o+EnSNYPgELIprUPJXCdtw6Ms/24ZSWm4RhhpT28J3Y2NrBQTlqF9WfVvcJ8QdG4rxcKqCQB7ykQ/2r/WoqHIWQJ/W0bW+MDbYXzqJBmReo/GAg+O8Rf1zWyD1wIskfhHPkh43tLs/V1PLYeATat33oEOx8NyB+pcpEE/ACTUzsEA3W882rRUNvskcUhiceKILzwyBt3PbyWEzx0a+BpPaGui8Wmg8aSd4j8domf8SnXhuQZoeEO9gKtsH3mmF0orh4EOlHseXl9FR/2cjaCRWLSKx5zviBLUwTlcH9xFPs8Nlyo3UeBeGklTaGq47R46G58iSbxzJ40dySPy/yiLqOpSWclTCuvP4/Y21epnvg5i3emnYlOabmsGukYRq5O71PWYBE50ybVjk+yAvRbXkoG5hT6J2ehf
 EJucve3I
 RpyEce45c4vrCiQARFomTMzkdPI8OMCiGlBxFBSsi/aKzYKvrH6EV0j2+Yu4qLi2GVZoZwfYLEliZVyrn0NnIRXeJlg8schViNNimTsnFWDCfmU1FtmaL49B9/puf4+xxIzhnb5ZS6KEj7tGyvY/zt/Yfylw8mR2DuXZwfmitCTCL0+hVRiptBKImFcMqhaxIquT2bRqfQRO3aTOFUEbWQLOmwNb++Lb2CH+5Mf6+qUEW9Cp+CuQfMBP58AyCjBJsws2TdX8oS8eCsT1jygftwVYnEmEO8DVxFOP3qzhuTa64xR8l2+xUkVF9KuaJDSHgbRwgS0FPhTPEAn8fM5dEYAiM0JDXa/A7+Rj8o3WRZX3W5REuQR/9ELcAhRiuIUvGu8tu/XERVmzLtNRTIEB8QvdXciqzyJzU8pHyB5eCPwIIgJIL6QuRgIQscQFGrVBrfJQTZt0PBokMvlJ5pW6lQGIqXDBTORQg8FGoile+wQumzYqSgvo3radH7xS4LjioIo58BrgWWAoSjCPD2Kb2oUSqx10r4MxhKKtVZ5AdtIUh0tJT42Ua6/iWTy9iOuJfJ3b6FWb9lYzPZdFg2xnfkkX3gtBxe0eYx2aUBY878PIUgaYneD5NATOIRBfpJ96DTl4gb6/c5L3Hx5o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> KSM can add page table mappings to a KSM folio without holding the folio
> lock, and only makes them visible to rmap walks afterwards, when adding
> the rmap_item to the stable node in stable_tree_append().
> 
> migrate_vma_collect_pmd() finds such a fresh mapping through its page
> table walk, locks the folio and replaces the PTE by a migration entry.
> 
> But when restoring the migration entries, remove_migration_ptes() relies
> on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> 
>     ksmd                            migrate_vma_setup()
>     ====                            ===================
>     try_to_merge_with_ksm_page()
>       replace_page()
>         PTE maps kfolio
>                                     migrate_vma_collect_pmd()
>                                       folio_trylock(kfolio)
>                                       PTE = migration entry
>                                     migrate_device_unmap()
>                                       remove_migration_ptes()
>                                         rmap_walk_ksm() misses it
>                                       folio_unlock(kfolio)
>     folio_lock(kfolio)
>     stable_tree_append()
> 
> Consequently, we can leave a stale migration entry behind. If migration
> succeeded, the migration entry will refer to the freed source folio, and
> waiting on that migration entry will trigger a use-after-free.
> 
> Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> 
> This has medium urgency, as it can result in a use-after-free, but might
> be hard to trigger in practice.
> 
> Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: clarify comment; simplify and clarify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could not reproduce a UAF, but i could trigger the stale migration
entry and this just seems reasonably correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


