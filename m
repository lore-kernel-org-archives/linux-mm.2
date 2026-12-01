Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1D2A606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QTWSuXRR
Received: by kanga.kvack.org (Postfix)
	id D993E6B05BC; Tue,  1 Dec 2026 09:00:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D700C6B05BD; Tue,  1 Dec 2026 09:00:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C605D6B05BE; Tue,  1 Dec 2026 09:00:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 269DB6B05BC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:00:16 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A8E6A120EA4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:15 +0000 (UTC)
X-FDA: 85495573590.13.74DAC5C
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	by imf29.hostedemail.com (Postfix) with ESMTP id A56B4120020
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:13 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QTWSuXRR;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133613;
	b=PethFEaa2nfICV/908qAMLlk0Q8FjkC1vKfAH892/doO6ETDJ9EyMD8dL8Ka5Dw+vgNcIB
	TxEm8jrryjSV8CRW4+D2h3FeWplOQDuGQkLkCBQ/vNN4EKhN7MqbtTPD8oROLO3F25OVQ0
	m1A6ZAO9n0p6hVeUH2sdbINPKDTzaPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133613;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
	b=AqscES1FgR71RAwunDapeksq4D+FqlQdjE194Px4B1i+tfzTdZ49olcORP0o47Zi1UlKfs
	1nTi3pFpwxuOnP8yWd8pdxKaVyYNDKpAyzz4U0NkFnzQvf2Y8zBjwOSrhNz7Zkk+r8I+c8
	lqoYUszoMI3ZdNaxUPNTWanZk73rbtA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QTWSuXRR;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f269e335eso1352175085a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 06:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133613; x=1796738413; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=QTWSuXRRcc1ThQwQaeZbYMy+XOEghpdHv3Cr//1M10gTiFzsW9jV0SeRgUlJBjXWID
         /gnimLZvv6Rqk69iTZy8OdVuPxcr//aS/4toZw2XW8ob7+aVkcfv6X7BUHxdZwwhslV0
         j6Llroh2l3BYmjnDgV/Ezo+7UFKg7xiFyKMxP5ylVIBEeoBM1mvfj1TzOcoznwUHC16a
         gK2RzDl5HyEsPlYmpRbELMXAvhgR57x+lRdxtZUrIPn37Yf8vbLDO76OnByCihjKSSAY
         pf2Hp+pqxphMZghEb/VtZ97nXYSQPnlaNg03e8p5xHRkDFGD4/dUGvkKhDDROCcFsw2e
         GjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133613; x=1796738413;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=wPwpe6okxPQig9ln9ViJY13OVgC+lQDUf+BbHoDg9uAnDz3fB8+wbY2aYB7ehhGaOT
         JTp2N56/8qqI+Q4PXjiHu3VUFZ6N5JmTI6XJcnRiOQIbU/utstJePXEPkYyCPoXr5FpD
         Wz9M6Ql+C4AzMnO/LBFdSwjXfZx3FGCmSbk7/ZyF8+hdwwjnD5i64nBL5SmIcPMqKolE
         WRrcgOb03jfw3RkX6sSBJpX8v8g/OXVqsCXVsPtdm1sfxw+z/7PpEMP7EOINdGZylkvu
         X3w5KPqaqgW5IwOnxMENtPZvqaVpcbSZ3rr48/Y1ePFSkhZT0vXrenAoAYshoW0ZSZMT
         whqA==
X-Forwarded-Encrypted: i=1; AL+hErFfTwuDt5FumtS2XpZV0iUfXxm61nZxPff1W3pjgwpAgsnGaAYv0W9IIDlKGXt5I4+9AuVF7Skz3g==@kvack.org
X-Gm-Message-State: APuU4Z80jSxkOYfcuuyEZOb/34chfrcepHeEkexEJPKXximqDKI2Ocr7
	d6Pcp/6pRnqinFBtigOnhksA6wS1eZJHea8jlTKZAUbZZX0k1U8Fwro/Kwf4FJnfe8A=
X-Gm-Gg: AZFdTZe6O8RKvE1OuHNu5eBaAism8ZW/z3wLl1hElRfxSt2+Cc4L34Ke/CFmsU075lR
	b3cUJc+VujXaEs+CYru2wZEFf2acE3pH7c7rYO/a1PUC8eYTVUmBHj04Z41CRjz9mCik1fplDS+
	5rmdG8plHtEdLpcMuAtJzWBtjnu+g+LuiMlTSyq30qKmOSSmOnAeSYaakA/IWHdir2xJRv3D+AU
	pk5gWhSccypumd6rCdfYP8cvVEo2ZAF0BFiB08ktXNmEuXEZ7Lzr4wfRMGEt5PQxgFIGZ5P+4g5
	RX7ytsL7EQn0RVfQf0+ypBagD4C4gQcWaoWApcj7UM5tiOerubogzfQDq0ZcGdoCbxr+mVZQS3a
	Pw9heCN+KVtbYecv60NfPKoGm5R35b3wdMp4EtWEdFQAvn0fyANQXbc+0B70bn9idqpvx93Ewie
	1th4BC7iMWoO115KR0qwLHO2ATLCILHGyoSwAQ/Dd5r9wONSOHEFuV572q4xkkNafvHXaDePX6d
	jmzI1lFlZX5XiRkizmbb3UtbydcK1wBDOOPMuoxZ5arQUjRUlwVgMLwtC4qU2gvD1bACui2G20y
	FAJdLqrFg3qVA00v9+Qa4NtJy15FTdRignEXljo9IHRzKw6288YNcKkzt/b7g9ZXnTwz0v0+dS8
	CjefTD4E=
X-Received: by 2002:a05:620a:4492:b0:944:14f9:8ef5 with SMTP id af79cd13be357-949bab1290fmr6686616985a.59.1796133611048;
        Tue, 01 Dec 2026 06:00:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a536b891asm231625485a.9.2026.12.01.06.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, 
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>, 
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
In-Reply-To: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 01 Dec 2026 09:00:08 -0500
Message-Id: <179613360848.412063.4518613320510841501.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A56B4120020
X-Stat-Signature: cxq4og1wkdkdqz9cwp75fjegy95wqyiu
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796133613-977088
X-HE-Meta: U2FsdGVkX18za76yaiVRg8Udewigm8BRS9YKFEwVdqmzGvJ5Gr+XNnW5NdG9zHtKZNGHeq1jeHWgmZBw1CXjYlwkixSCtREvPzYTkj4X/9fvccj0HtWjmDHCeKXInhHv9LbM3GJ1GXRvN/dqlIxRAf4I6wMEfYaSqOxbzcRqpAuTumZWf3Jm6oHbamLEMxemkrBQz2Zuyfd3rg9pPz3Fby54O8eptbPkLWiapBXdlcxUta0VbzJV8VICgbbsffmbCFfg9ioqIH+x9r9ogtw8M2fkmpC1erSrDzkBTyz7PgWwjMsj2u0tPRO4Qj4sH0kVQjZnd521U0O69EgKWIQRpt5rMNze/lRO/7isyaTXLBC2/R0cPMXot6S6taoF3SrwIjMvdbb7rEjol12wZygMkqt2DgjXY01lv5roNF2we4D6wph1blQPa5tuk8KFk1/ZhR9PioByrn7SC2XqRAto/dwC8PtgW5y9ul94Q95MMLIa9iscvpnn0AgKVNH3pE5yGR7lG76oGnqh68AsnyxfQhwl7mLQy4Ud1fgB6xxiTkucQaVK1CdBFHDBukJFpiWkwPUtTxzlejeHQBn6yUHbkoDpnftuoNfHXDTlyVBN2VMzpOnsQDNvRUSnCj0x5BzWL1aavstp1g9McV0PcFOmoOO3rN+2YjjkTcVgNmIWU5C08RLDBll3+fMw6qPdH6wNh4/9xGXeP7/lYEzor1khwXslX31tAnBDg/TUctwL9m6Ftad7Hh0oxcue6zcZDMmo6aByGtbbmwFzo0LzPyhbdmAB/3wzUG0zsIuJ8ZvckhKgUtTSHIXNrZXPg/XZQKQdzN0c0XnkbdGPvH6yPenROS+IsT/Mq5KbWvvYIJQ/685ocACaOqrTAJ6Iuzz8sb5y20w0EPZShmD5uNG76ZINzn1npohkASsOx5g5rAJkZjQ3wcZxmZFaQOcVCDgC8KFC3jo+OfAG/uX3J8MSoA/
 mndM8KdH
 K56wdGZZVMASWJH23eBouXYCiC/V4K/XfJiCWWDlOIhScCFU02DhHgJ9Th8PxyV/VCpVEKn30cxp8GpW+DbFMXZJH32vHZVZJXKu+2bN8UANPQq+UXhZvsdPvUUsHX0rcu+OWft/txh+yNA9rfF3TUvEoetFYYbcS0wwofn/sSzjNK3MiwIN3ArSIDaRLPs4P/kpANeNW7eu/9aBanLSfaT/JUabx73aXXNq7HUctnJRyGPV4Za5X6Stlo5bwy1TJ9KcoYQpcMiPTYOjDy7tIF8+riEmf/Q7EqxenIh2FnWV2OTPFjYpk1RSzNlixdiqLU0HE3Mh7hV7EtANB7GqOS6n99ApftAM+jc5lqM4O7RGpOsLw41R8lH0VhiDM7ZRur9HKp+dJDfYBOf6mmY0eZAlDrvqtfVQZdaYhcXtO8YbswR/Ss4CY8S/M3vfYZ5i/+DZv3wosYUtYNywr6RCEUW0lSnv/ufJyklRk/dkF5tnmWJc0R5qyC0aiRkGy5UEWBDfjC93l3LLa+9IIVNZSkUPTA1Qq1hMOcHuGfdK2nUEu5EnSA/bR+Ggqzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> >>>
> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
> >>> If another mempolicy gets added later we have moles to whack.
> >>
> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>>
> >>> I think then this just becomes a slub.c-only change where we ignore
> >>> mempolicy is spinning isn't allowed and always prefer local.
> >>>
> >>> That also makes the behavior consistent - no-spin = no policy.
> >>
> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> >> this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies. Preferring local makes more sense for them anyway? And
> > if they get remote allocations, the bpf programs will just be a bit slower?
> 
> Cool, could one of you take care of handling this in slab code then? Would be
> appreciated :)
> 

still recombobulating from the holiday, but yeah I can.  Vlastimil let
me know if you've already poked at it.

-- 
~Gregory


