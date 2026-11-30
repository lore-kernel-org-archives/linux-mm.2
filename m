Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61462606A338
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=O6IkbJF9
Received: by kanga.kvack.org (Postfix)
	id 5F5046B05B8; Mon, 30 Nov 2026 17:42:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CD306B05B9; Mon, 30 Nov 2026 17:42:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E2346B05BA; Mon, 30 Nov 2026 17:42:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2DBEE6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:42:01 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A60B6A0C4F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:42:00 +0000 (UTC)
X-FDA: 85493259600.24.DFF0F30
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	by imf05.hostedemail.com (Postfix) with ESMTP id AA285100004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:41:58 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=O6IkbJF9;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796078518;
	b=YsTmUmyRP/QIZlDRq1QIeAreizhNXqOAsn0DoNpjdIp2ZUGaj4BR4IAMQOBW1MGIRopedz
	hP2aQYjkaKCtDYPeIjkvAxMJedTKKSQSFZjsSK2e2yWKsRRNnBcgwyuUbFcywYAG3diCN2
	xh/SHCFFtCtNrzsCsYESI38MLbNUxX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796078518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
	b=KvoiY/T9GXUnbkxTZ2jmQpCmRzQFD9YaFCu1ES3WyPPk7BepWO6LKRujb59Kk/HCmNsuoU
	HTSwdOVsCTAo0yhvNXiecCzczC2ZmO7Yo0HuPeGTHIfe5NbSdM35DSkdNvKtIw1dIj/Jns
	wJ4Yr1KZcXgBvBQ3vX0CLRP3xgE1yTQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=O6IkbJF9;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.182 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94961d90b79so1100181385a.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078518; x=1796683318; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=O6IkbJF9x9+ufOQ8gg8vdLrdkUu1leHYei2fvpooOw85hXFV2RLjlfs+16NErdgPag
         ksK4WVPDk8xddmeTQBMk4SgE0/V/YrWWlKA0V3z7YRK67HGUANYx8sliwknbQ/iPFNty
         I8Oj+6EFvskTOMm5kvjG9BXoKcUHrdNIkULv/iJQzlDMR+HvSoU2EBvndzTzLDR2WU4e
         4qC9EQ6mKhfxUJyAv0jSl49t/74R6kN7DdhtcA5B0ZECQhNQnoAPrhXzqhDum3O84uSE
         3Ghjki7gCEBV2SKn/aDeQh1qF9RGC+8Uuyv/o4sGTa5MHqz5F/dosUhyPSERYSN6RBGy
         0/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078518; x=1796683318;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=w3Q91sjs2H7X0yO7L0wQjGp0BO8V1RNLBW+4JEvU+BzvE2GaB9T4+B1mBa/ZhB+Wf9
         kQyzjii0cjoiahwfw4/tnhGwLVOTGUY6LtcJYafn1bRj0pjR3qfV0G4ZZCY/DlKObsbS
         7e5oxxPTEuv3SaaOVBJDUbYEVA6fyVTpb1DGv6qqPrL918pAy0omVUyR/Gcliv0/mqMC
         ANAdYZT4R3Bt2Pdx/B1JQI4tfeikmgfQvpPDZBFxtjDTFqNRD/92ZJ+7+bNYj4cVfyFM
         SDTIxcfAqTWazn/2DxaNBPIOarZXJTipUEzUz9vt/n5OS88i7BmZjtaKfktSNZhoA3g5
         x14w==
X-Forwarded-Encrypted: i=1; AL+hErEooXP+q2jlJEAPS9yuX54u5UR0uXbr8dCP690oWdY8oPYy/kiQrct+0QXBm7T2XJ2hNgZBIrnNgg==@kvack.org
X-Gm-Message-State: APuU4Z/+T7EdBVdJNjJugtTP/jX5Jyn+opNEAH+QJ2Fyw65gEPGxwFYR
	2O1SejU5j+U+nHtHNerufWxGi43kMCVdkZjHSl4R/eEok2vIDekprJnHd6L9ALwio1s=
X-Gm-Gg: AZFdTZfKG6XA6HaACoDINuEMURnfYoMHS30r2j+ws01F0uP7yKEjuEc8yo/P2Rnbyfw
	7NwLGh4iIc1uYA1m+CxWJGp61C1xNbfPJ8rH/TG5SaYX8Xkdc3nxxlRKxWLbYr+hzw+ICZ+YfMi
	bZmvmhJF586EuWoZDnjP6NAWfVtvC8MnGRvXvhDSQax2GgpMsWv+LhUtkxsHt2lYvH3YHx9b0yM
	Uuep634US+K376jqoqyEwU/HIpoV/3KU0mn/4kIZx4f8Tf6O6DNEw3IjoU+bo2qdIETx8Vk9L83
	7UrMncExWQtf9B6N9h5tdxl7FAxmJiTyjxAbgXhdeVwuVrjvJUprFn64OZUXnjyIKYD872Mhf3T
	Cvx3FeFVPPblMqyWzBIdP7WSIrDYNN+EqMXpH5hXItZofBwOBie/K37iP++d7Y7FGclZJXFCYGX
	xIyDCL5XIxg7xHQlma+xwQLW3WWeaCw4Tkad73Yfq1uWm5SZz8EW1q0yhxWVObtB6sJudR99fbv
	sb6KY3wIe8xLSMFo5O6cJpy3hlxvQSs5YFHiSx9zgzq2TMPR/Nup4Cl42v3HJbXfabzie/+d9uR
	G5w2dzH9aqIe1q8pAVEfBHgWm5AGSPrmoYWDMchf7kHtOp4SLO4klMVS/m7rIVQ26gmbmvINb/F
	DqmigdYY4WchfVZ3AaEnb/FtjNrUk
X-Received: by 2002:a05:620a:27ce:b0:949:9388:41db with SMTP id af79cd13be357-949ba9f1bcbmr6728232885a.58.1796078517821;
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2422051385a.20.2026.11.30.14.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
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
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:41:55 -0500
Message-Id: <179607851565.412063.2683253406086915180.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: kswjps7364q9cw9w6txbtwqnxsa7h3y3
X-Rspamd-Queue-Id: AA285100004
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796078518-858495
X-HE-Meta: U2FsdGVkX197JX3T9JDqMjWoa7jd8lnp3+s81y4t0rVlwQsP1tAkqArCqxHL3JOPZdF92ZRJLBSza9aej+ZvMgtGjWT2nf15AXIrwe+ftkWXJXLnTgbVpI0MuutwRk1UtvYvW3kDr8MZQEd6NPER+eV0XyL8kMx1fLsd5aZnjmbgz84EwMDWLDvhQbIRHSr08whopHLgLqnysZZaOHT6uuVvVDAIkdX+gCcTkwUOsX7O+GUZXhmLj+MpMmqbEjLDVkRLMifePX863WlsN2c9Z81dry5+CP/26/vpQ+l6o0piqqu4XnMk8KdGHazekveLYcXo1QkhibeDW6UICWzvVcjA5ZWnYNceQoYgHyO0xfbzUQZ7ErWClMDpsCIPJwIxi5PDxBZENZAfO+xJEaQ0xALeLlrudUnpGmR3axpqYdT21xhEJsUaUa4ut06D2aSkBN7KNkdQABo0sF54G8LdV7WkoM3RINKMvstXAIZJkN1HZxPi/hj0Df3kmOUkfWwP9hcfXcwvTZf63wzXQXQaDEmgKpYDUR5RjOAFKGGjL+kwj9a8GZCnQcUyhsuRBQL8tzW8DikPtbz91MmOxbNw0nqm5Zj2HZruSEiLOQpuhDYfCBorNfKFiqZbSHhOCW92g8guGh3K3ClPdacNRLWAScuG3nkup6r9p/5BJ5hh6oaunk60cRIaa2vT8KuqW7RLmJ1+HKluRXMDNcPCkN0i8xPAiGUeRIgcS44SE/aMNZ9q7Qj1epMsn63rm/n56LCUnUZzKzXjqso59OdBzyp4cZvrUeqoTERvv9OOJNKMN0bdOdCg+X+NMhSYvJp3jEu4S7T0q4IdBQBDiju+CBcL5Nn5RyD9wLGQl0E3l5/xxKRTMr4s9NIf/rZzzsA1F0anFU69/6yUq2XJ4z4dvEgfuaFwmf7Tp1oX6rQannqcaKISH2JsD+dEevDVPZH4QwKCiyno1eaF9mVnrQWj4kB
 dFEIYTPE
 c2Do0OD2IZioNY1W2n6FYYrodFIN/+7b5ut7X3AIk9ON85LyAI2FwOmAZQX9QbDXHhCB9WUcjTLmfsDI6eRd11luxcPZ8Xj+VgbVmNM/8V94iY0DcZ4oucm6KTK7AJCaLiFoeOZbRbWPOO0Uz8k2jzw0SQUGB1bKZ6r2lYDz06HjPzu2BeY2EHXHzFO5KIV64KIzD1yFbzskSzQZ3DBajnaWUtdq++qHQ83lVq3r37HChvzljm3AA2KQtybyEy8vfUlti4DvniWtrHBDHXcC0pPpLSS24uIQttSXDdPi1a20Gim5WgSL+88d1v6c1VaHdhyrzs6vFeRBDc/8In/PVckEMtn7ok4DTnmKXQVXrDtrs+FdEBkjWys0u1XAYI2JGg1txxXUh2aX70mdB3IqHsSYgNRwJ2Lq7lSApcjtkZBDTZb0wwnWn233jE95KHDHgtk9viUDyHL3E+OJE5EBSbCb9FXu1gXEpWHI9FIcgfjMcQCAtCsDsn5pMDW40ws0DPadZeqWW5nInnEKd/hC5i8qxlLAz+OQvfly5L2+cJQJKrZifWjRurnaJwMmdEbOsOY2Abt24cDv3uDrxk1qRCq8OTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the wrong seal reporting and that previously successful
operations now fail with EPERM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


