Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AFB9606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=i1PxYuRm
Received: by kanga.kvack.org (Postfix)
	id 5042B6B05B5; Tue,  1 Dec 2026 08:56:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B4E16B05B6; Tue,  1 Dec 2026 08:56:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CAA36B05B7; Tue,  1 Dec 2026 08:56:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0EE5A6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:56:04 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 93C93C0EBF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:03 +0000 (UTC)
X-FDA: 85495563006.24.2940E51
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id 988EA140011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:01 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=i1PxYuRm;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133361;
	b=Cyh2fcl84+hvWVh9eqc1/DvJjaN0j5ctCUG8MaQxILznQkdXxEhMpbrqcbwdFOGIMXGNCl
	Z3wytsz6RM/309DJdVIGKVtJTtJieo94FNuIhXHglBLt7IQTxioixBVECOqoIWpqvWO6nz
	lmcB43R8PMNiyVGjXuHMhj7U6dRAfRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
	b=XXcOXlckUGU9DdegkDbTQwpz+YVqzX3qGvVYzL03GloFULuexjVoGMmlPoIkq4wydMas/L
	9svsgnanqJtyL1zt6TI6gPiIcItu5E8u9bCuySwG8c2kH0ROyxlO4ND6FQ2C6Gt5d1p+G6
	uvLKkBrFsJSCDa4JXTcl5Aep3fpreNc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=i1PxYuRm;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.44 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92130d3ee15so104837096d6.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133360; x=1796738160; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=i1PxYuRmb1JqzRhzTYrql2zxYO9uSbp/e1/o7eqv1R3QtFN8WUMi6ERb7FwPbB64Hf
         0CNe4ER1IgTQcRp5Agvm5V1I1lXG4UKjvORGocSAxTrCyWZb5qnrR6pVqgi1vdB9viU/
         smKOD5c3yGqZPgvHjHMLsKECiwoVeKXUKYHeHXb4+KlJAxFfmT/XhF9gNNIqb0idZAzX
         zdtbz2KkAA49OHECOp0EyAkJMXPmzfWC0F4FFnx3KWTEpzeKYRSy4eRZxFwaFHoXuUMt
         y8nFROKLi4mVcIk4MIz7uz04pJEENSViMyPNXgSiYW46LSf5vjClLpqMO6WAPFJozxo6
         RZCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133361; x=1796738161;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=ES5qqAt48l4xC2+VDy4ZwSjQ1gfrVYXGzGXX3g9IYxjjyYendVPkDm9irmrU/ZTclS
         +AxQ7HOV3TeM9+xBaGnt7YfvAoFCY9ZNNvd5dawnzqxir6k+ozPs2Fp9RKlub2EkViS6
         RluC7SI1AN4oCdanee9C1VDliUZ04QucDGDr+oTfuYKD9TUYlElKiyYjOB+CxY4j4Wp7
         xfPNiXJTlvdXcA5a/woLjQq+TZwPTev+g5IJzyg5I5Q+G6vSd25yGTQneT/KMPwIkMiT
         YBACZfH9YlQMvQqqXSghW4103/czS7GC6x5DqBDsDOuLviOaLhlz56Aup5hgBhJSrNbu
         X4Aw==
X-Forwarded-Encrypted: i=1; AL+hErHCE/X9sgZM54zy8gD6OV1cO5ZGh1PmQ/a2VxIa2vfSwX4ea75dPycRUYK2WawPzboMK3fZP0A7aQ==@kvack.org
X-Gm-Message-State: APuU4Z/xPlJejj3yOdhAcSop0elOIL5kKRPj8MwqPV6whxhb2H7fPWOG
	B68azV52tMv+Px6IwYDhen+2A3rASJBOKiizdA9cRDd/ZhVxAAqq7ObUK/Jhv+U+OY4=
X-Gm-Gg: AZFdTZc8anW4y9nWxR5fPhlK1+QA+Ll1+mUhQd1x9PA2nQFhOp7Xu5s9y2Kc/2O9JCQ
	MYzuUv7is2yBR759SFr5SOID6c7IcXtQdGh7yl1oBnZxDp4A6qtyNxCrbzowDc1ukMJ+Y+iFBOv
	E2LuRJo6SQlXz4Ysr4IeowLfNlQImzLHT3BbD6/t/AUqKKPAapGpUKYJci2wiwu/s8fM7V2eu4E
	wCC+nCSuJOz97rUya/hL331GQTtRYqIdYReJ5PxF8q+hygZoNiY1Jl6v3OxNadQ2BbB89vX8vhx
	DFLbPUwMnydUNi4nBU/JFt1DY96OXBOsMmOayvC7xrM13QFhhB7b2SyGOpHzxCKCTOGqsxXHDsr
	8v9oFKhXUEjWB+yiBPthE6dP1y2GSieeOH4xqTnIIbSfNRRvgQC1KRdS/ie3chcY7aQgnNV59Fn
	ZK/bTIZZPWD8SCoLuRCwuWnSQVwHotsPC0YUclfxzEF0u3nLtNXyhQl4vx6oPpsljOUV/BpC4tV
	GREDmr2zX+o17f1vr08l9n+QFFRru6garhLEB9riIiXjKSHalserkaWYWV/L8OTdkRw6pnPbjPF
	PPKkIhurRlTfjnMbwvBpxgEPYiI93ZGl8cSuKzFC7xiMEuUnbeAHia/Noy9lfqyCrqDxR0nkuPE
	x2XHzdeg=
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr711625106d6.50.1796133360461;
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm321574406d6.34.2026.12.01.05.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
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
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:55:53 -0500
Message-Id: <179613335337.412063.6101109255640231969.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: 988EA140011
X-Stat-Signature: r3ch9fpzn1kse6bqddpw1bbs7r4xfazu
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796133361-441411
X-HE-Meta: U2FsdGVkX18wWxKhmFs6tiiwlAtTP7YVMypWRDvcLZeSA9qBv4nYYH3J0vtwhhrVAbPN2/FDF9hiIYM6MHH30NAA86RM7MVwSgVq4cq60a9VulWChdGIiGMVs8wGrkSPqp3hgkyb6PlDTc/Ocb8Fdlg0cDFT1lHyK5TR90gUuifDJEUnEIF9gtgJlwaNhAGRL05H/487FCNT5QfySF6XAOFudyoztSjx/XQm3dvUB3yMYfGPEe3iW3t4IaQIq8CdNLD5epjiXAiBSKIv6RhZHjfRQHpGumhTTvCMsRmJxD0ul82Rmx6fx127XPwYuaRcWcZ4azLnFBdOUVLEgz+Llp+uinxiQCZYQVMK0d5rBGRqz828yXiK9icQjhUZCHEfuASCpfuDlFcY/XxKtv2FBjlEL//Ov8FnUlcUmVch9CsS6w0vP0/k0M9pqShnleGBWVw5RBxH9/kGu0OrFgyKT6XEaaz35F3zlxmo5Nirasm0XMPCQ5DIDDx4oFUJXvqp+m6ZEvQnKhxFbz8MMXPfxwbsTiZOFHwiDuUCm9IcRRDSYVAPLchRZuMj9StkRNONImDaVXiKIVqqlemlulcZT0aM6pVRI5QgR4+ZXzeVdxOfQf2uBzCBRTwcnBMKZA4gimyRmQsOzZGSjVs9OsLx2szdtkyaluOol0EcLcQYwam7DAcxaITKQqV5kt0+KVF49yhzCl0yxOQtzU+6mXbOpLyUi8ceKgWouLof1v+NQ8E4aJGpQrgYlDC7DJsu5jHsdM1fggkoLisolwUVlF3dhkwQVPBRMHgvMfvKQUb+Vju5HXv+4ihwFqkn26mqmQERd5Bw7cdyiOwBXwdljphcovBktGCqHmgqFBM/1Kmc0jXvvs7ecNvNJHhsmc4SNcgoezydVw7ns7OvN35rb+QZnDqyGy8Apou0SpGctzFLIrj4DkbYvW1+pXwCB43uAPAEmliXo4uByset6EDl3V6
 9z9s8VCu
 x4ETXPKjiOwNEMO+CPJyKCkz3o7y7seh8SI1O/O+TTTohFJeX6qMeT7A0gCqbYUGX605YkaaH5bZ7rCpTBa2hx66co9gxLLsdpGmSvK+jLHH3qIP+V0DVImMZBJ3VFDBtgmTmtJBtqrPPwjaLFEKbr/W6exTEIkcyV+MLkg9c5OrShBOWSVPOtMYU6Ggh053swvEBObX3EX70hCt0UIN1nVUR8hzu8LZ4cmU5L12pwWfbWXkeTYeV+RiN5wSC6X699Jj6Lm9ZnMmBAyUgr27/MZSCQJCQj6prj/4nIm0rxhsqvvg/jFGp+iP6H6XyzClOoG4uAPUhxglQjfqngZvp8bgCu2d7viWtN4ANFqOw/fIYNjqzH1L/6n//UMCuEMDt7wL3qkU0iD9EGv5NFBTd0yV6j0G9CTk/+fKrIvLQ3c1u+AS/Fg+VidsyM/hOGwV/vl6q6WB2hoy7aVRwQlOKsNoQM5igUJrIwjEdNx2FvRQot2gjL091GddMB1oBSqvyyurIJoISx9mSYbywyOIVrl6dGf2YtzZ7PCHT2ruyKet/CF+D1ykTDx55LylKbu0BzclDwVzkc55i6J7m6NiEFQLjg2HnLi4byxpKUBqIy1SQ2xjk5HcdbkMnkeOOCtWAkdM6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


