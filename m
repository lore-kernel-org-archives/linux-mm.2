Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7915D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qc+AGk8q
Received: by kanga.kvack.org (Postfix)
	id 4F1D26B05B3; Tue,  1 Dec 2026 08:47:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A2146B05B4; Tue,  1 Dec 2026 08:47:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3692E6B05B5; Tue,  1 Dec 2026 08:47:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 045CF6B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:47:20 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 92987160E9D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:47:20 +0000 (UTC)
X-FDA: 85495541040.03.7667CFA
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	by imf06.hostedemail.com (Postfix) with ESMTP id 95DF2180015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:47:18 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qc+AGk8q;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796132838;
	b=XJszV7kMksoJ+WhwP10VEaVn2FcXki+HZxGtM3jx8vyTLZw/GTIzA3YCqlLu2Cao5ufmQS
	6Rdxt1ghBhmIKryP9o1f5LFQxOFbdZ5gCVb32zwhNopc5KiUkUxoGBGwkO3v/25tOUi9xs
	2nRNwSonFlJmfqT4SX/Y4e9TfJ33zJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796132838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
	b=IjWMDqmOfnxGLDG2L/zVrTq5/T/9jQ7rlIUIQUm1x7gBlEHJ57jiZ707LxX3dwYCJzhImg
	ikWvuyA1X17YOla73S9e/21nO1tKM+eInZ0aoIDboEpNx1pujR8izB6piQc1ra/130YwQo
	m9Lf/KAad8vF81Th5DKvkNQ08gWGU3k=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qc+AGk8q;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94962d80d34so664301585a.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132837; x=1796737637; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=qc+AGk8qHw07tJXdmdB3SuPt3XuvkTJMGIoFaZJfOvsCRxxlUC+T+HI0srxHu6RC7e
         jBtaa9RFeasNnb8i4K/2sTofxLzY4kquTr+9GOC8B+bpFrAuLWqONvS3FONBHQJ3b3I3
         Pd0Ljbc2xJrLp2VayvPDXzlerIjEdSthRDIz54jCCpDxO4ihbGQCfpshK+9deLJScWh1
         bQN+u57xjRgHY4+9yXAeoM2lH44WZMJX0JIASIgM7npcNV8gKtiOHmf6qNAhGRqAnR8M
         6C7ehbbSEVwKCWMjyw0jfgWAxQwNeCCLaKdFIT5Yp5RutAaqKNEj/PcJjLKqkSZ+KE+o
         XUfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132838; x=1796737638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=SX4fCAwUBw15DZdyRpP/7jDtGPZjY2weIoq8Dh/eoG+l6dBncOWZTsWnY/vm8cNT3g
         xt3cYAlwIBWXDkmbSvWMCslSMEJsKsVvZVHXT/RV1ekSl8B3dI7sPmmJEoSiAfjN94Ea
         ECJDON5KWnxWAZ50NYt1AZtYkf/N7soXub5e7X8DQo/BaQWhCcE/JiUIvXdXc0JWvCFd
         nrUSsmnXf+nTnhTvYHETuBUaeE4zvsq8to8Mrf90pwtlq731FY2/xiXqNcsJaNLxfeSe
         1VGwzKr8pHUC6T/JrE0a/gcT76ynPHX5ALNpwR5eghUjQf9CJe2JHiz3NH0hn/uoiIiN
         hA/Q==
X-Forwarded-Encrypted: i=1; AL+hErFr0eSMGJGiV+Xsd52//bbKUNwmiBbaD4IX0Ws6x1NJn31X3qZ8g0HK9s+G0lrIu5og6g8arl3bwg==@kvack.org
X-Gm-Message-State: APuU4Z9VKlBf07f0YpHIwTTjF9Bz3r4mQNE8RXM4UWSvyixdMK6fLWlr
	EyULqV1k4r+NHtvoT3IQ8Lze+SQEmntFHOUvqLNJtPPi1cFNcykhBp39nsSaAW0zXhU=
X-Gm-Gg: AZFdTZejXYCJdP8ntrzMUdo5UDR56umDPeDjpQfuUKHhxfMk7wpzM+nvy0FSh45FnGX
	E0yhzEH+Lh4Wj+5iBA4Jp1rIethTjCFo0dYcDLy2pIwSUMsuZ7OcLgOMIcVHOIG8aiYnmNqmBeP
	Wqj8f03TRvDmAv3bvr+pZ4U19qWIro6m9q6PapdC+gKw+lr/Hiq/ADDhsqkopXACgN8AWmKxQv0
	9z/oxnK9hGPd9LKpM1RbKYNlaWECSGs9kWl+uuV2n4kMmzcdkxg4RsFfMCVu0WdEm6umFWuTTOs
	UuH1iQ7IRVlI2UkTqQj/U8SWFbvci8PZUeDKo9ewwxc2BsZE5ck3CVuYNPLWaTqKx0Tu2za3gMh
	yqHZhqyu9lA9mMOi4KqyjYoBW86En3ibBMDZFsxOeZNDgO8jpx9cpW/ueLx/DBGNaWZ3u7RGM5b
	zJRf0uKXIBIhdPbIHNQMu2RKqmxaa5BJ4UBh6KTGJQNtY1mWah+zuE7bK8E7IB3Zh3LJTXatdIQ
	OaV8w5S/VbYMOj2mBiCRsidWPxsyqaQ3OBLJS0fr+/iHaPyBxBlzUKCBUnq0odGzqWy44ICv8Mp
	omWbZcHr/trxpa7PZvW7Y2ta23zArJiW9242790bSov2yPWJP+X2zJsFcTlI52OBprVXkJGklKY
	dMQ0+EEs=
X-Received: by 2002:a05:620a:2310:20b0:94a:ffb:6efe with SMTP id af79cd13be357-94a0ffb70bcmr2642499985a.65.1796132837357;
        Tue, 01 Dec 2026 05:47:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2842980885a.10.2026.12.01.05.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:47:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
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
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:47:14 -0500
Message-Id: <179613283474.412063.4571680469394441258.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 95DF2180015
X-Rspam-User:
X-Stat-Signature: de47yqde7o1hcatrkgqybttk6ybmas7s
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796132838-520912
X-HE-Meta: U2FsdGVkX1+B++JpSjNjtO2vp6pGy15qsUt/UaEV1KgaqBNPc7IHsBQS/eq6vDRu3bxNAUoT4cshKhVcFi/HjbF8eJPZQ/kIDgdFPoXo/Ntvtt8n5TpIj4wNcedziwOqPESf0L+af0zxls3TeCxcQBIDqXdNx/UjTMrTQ7srFWYbMN15loaWwkHkMt34LNSao0uqwua+mgtmzfFG5jL9GPV837wPAsiCg/SL4ZVL4WZcl+A66HlDmn9PxkwnlUKo1CXoeDhDj7YiYFXDlb6TO82nuSY+0XNAJmMvwbiVic+bvEXLOoF5QtrIUA4UrXXCme+hQDvA3TD9NP7d85BQgb4fmt1z3sjdeWA0qYWy5+K7Byj1cNrkhTJDRHGyrMmHbrOqyz1Asvp+M007Stg6mSf+Yp6ZvqMqETHkjiol/n2Et8PBtenchuKVScHB5Jr0uU99mi73FNpEx2dOA+SrV/hExRhXV8/aauUSrIDVQ7LNT2njyg12Q7STzMKhstvoUnF7n7hZhgn+peuK9P7DvVDIrL7doZgfli/Py4bJKkmq8mWLIckQXOezzfsC3S42ZPxJeEmIO5D+/HtTbUaIEaGmSuKRBQCfNa64F97L13xV9/ynr1gAk7uSAFBg8MuRJt0nuxEYH65GyP/fuxh0VEl8pQ0J3yzNvGWnbrzxUait0hh9uixhaGd93rOcL0aGGICxPkEO9qnVyWErBEHueqq0Unrf7IX/LnMi9h3sbY/B4J7z8Ba3d5pw3UjPkXHDxPESRdvMM1FTq6o/4kOnPhGQzhZEeqBpQGDlgHKcv0I/qrzYOLqyJ+PQzzltoZXqSINHdV4ul0TtK1kpPWvFzBL4KpsPs4VuTow03rLPyg8eTUqaQC0C/PxvGuLqrwmEZFZJud/RHKMTFcOyrvLJDRVTMpZcXWakLG67InQmF6C/zoyh6BFASRM50EAviIyXQI5mIUqCHl90T7HjIr9
 T1ON3/3I
 mix10U7TeW37kMfgN0C3+iR9p2zT3CGRnZlg7/hQ/k2eWAlemIs0wDbWAbPeMRplObRumdFvIOLGTh3TJRl1J6gFZ+jZx1zfi94C52jHS1R16xTBR08vjz9JQzJQrPSkoi8J9M6rWrT90muHEHxdYM01sSXtE5pdWXWGX6ARdm0AR1C2C4g72hI21GyeJaIMG7f9YeVGJGU11JDPhu6IY4rOFmz9MKsLBk0nEsv+h8WJ6Jx7bJ/XSOjqFb+/8zbzeE4aEV7cF+ts50PHAG5N10r/muZ1/BqcVOhqr3LCcPldv8qWCu+Cr4RrE6pTAh8Ejldd33wn2ypuRMqTk7uxJ5Wk0jrI1fqEgYD6+1qKbbx58Gaqm/M5Qx7U5kKgpkAm05gsl0Y14WMnwukaGeZLrgtZEwbw4cwabCCsSEpL+KVQRUvS1pvIi0/21ELbZ81twvTy+4UVf9bch6wFAJ7zMYwOyI6BrTis05YhYb8/AKg0Ntc3SsoOgAwGvbpJl9QDKr0qAQZ6bWEdXtHRzK0LqWWi/kBA4P2gMtK5vZXbUmmPN6G07tSeEoTpOYTNCylE5jQUmCZpS6x82RVledqqD2TQthw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


