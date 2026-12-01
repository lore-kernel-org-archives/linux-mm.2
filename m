Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21ED8606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=UC03RB4r
Received: by kanga.kvack.org (Postfix)
	id 40CA86B05B5; Tue,  1 Dec 2026 08:49:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 395D86B05B6; Tue,  1 Dec 2026 08:49:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 237416B05B7; Tue,  1 Dec 2026 08:49:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E64656B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:49:45 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B7D6C140E8B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:49:44 +0000 (UTC)
X-FDA: 85495547088.30.84C4183
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf29.hostedemail.com (Postfix) with ESMTP id C98FB120006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UC03RB4r;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796132983;
	b=NeGjRjh70FR+8KhQkWDw6aNj8JtAAxzpn5NSIykJ1q5R6rwIlEdGA/SLIFD59Bm1kkjdsg
	cHgNuEsJxiuRjZPBpqozFU+TvcwOUQYyITaMga4yORkNhLJLCpojo6m8CBnpYC1YLxdbcC
	3dz/t1Y5uAVQfEvCz6jcAzuey4XIJUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796132983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
	b=FeqZfgaXwUeA/fnFN41t8TQ/ndBYOui9H7nags4M3boEXEtiVkaUFRYXZ1ZQ5p0HvMtLF7
	oi0+VnvQqQA451EVaX28yXZY+vyCAYiKeogC7GElxSMKiWun6ju8RS7MvJaVF48VD/MylB
	lRAn833oJoh2fkoMMKdOSVNl/iY+OTM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=UC03RB4r;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53664b4860bso127705711cf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132982; x=1796737782; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=UC03RB4rOrX0ObHbE5HVGnU/BIoaxnug1S+vuYbfjCJK6gzxrDCtg6Dk2JJiWe58Bb
         qn3JT8ybbydnecybz1Ee21ku2So+tvVk+saplr5Z8UZ8wucTZJVregBp0nrpVNbFdN+1
         k9mz+Gr4Zu3TZ8qiBCYilUEifmmBZJJWN0RjguQpQGSLyz5PHWJaPbAkD4ZIU2okOpjK
         w1l8SawB0U5+Yd8+alBnOagV1LQriDMA/l+z3zEkpRMDbI5WLC7gV5LzL23/YqDHv4YT
         o1w+/F60sGRCXJ49K67cp7syI/x1QWXve/AmA8KGvqut/eoMMbpiw3E4h/6mZ4Zbe8Ws
         3CWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132982; x=1796737782;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=ZXpy9YUMUXwm14PbCHR2eMlmktDrWJfOoPv1+yvj85o3gIg8emPfzIBzjrw8JKkXjj
         jFII7Z4BYngHFZmH6vCwxeyo0xFoUOEylw5L3L0iMzdsJy7GzxkBroRKahDJlLT54gqB
         mzvNqOw/HlGYOlsR6lcMjdejp7B2dL7b8AxRok5eIBlmskfmordkPX6JMcN96VsiiNNl
         WVI93tESiCkgf7olnTXNrs41tbfbJFpI77mqLws5qlpC5Wm51Hoo/dQRt/SUB0ZI7cEU
         cLBPoPr5HtcK6zB27oaUEQIzZLtQ0BAwND5N4rkJFBF6FxyRDHQ6La4GvTwgpz0tFbhC
         0DZg==
X-Forwarded-Encrypted: i=1; AL+hErHkWhX8nQTmd2V3/+d0nCgpjTajqzYDmytyFzoeea9+GkHdcq62vOlvufh73aTUHd2gxJ4BJ9wTdw==@kvack.org
X-Gm-Message-State: APuU4Z9JbWu4gGhiJ6nazV6YNYL2IZgQUJ2ACIxybS2NChMjt3zUELxB
	gBzGGyTyV9NiaIKx4ztHR4JjcNju2gd3YoOtM8meXMSm9Ik8qwzUqrr572jH1SOj28U=
X-Gm-Gg: AZFdTZfSE01Xid37IAP+1YIoPUB44GQXXGn3WLQzGhe5Iinwh5H46zroOyKfkgItWhn
	AvdeS3R3VnLVVsaX5YCMlFEpwon4JTKfmqbGQLMzrTYeui2hXdLeaOQKnrgTVCE5fEh3d4HMrzU
	67bbrEghZunOcg/5KIA0g+9B/rzwSYEGvo9KBfWnoCTne/FWPE7q2HP94pwWFdZEFIcw6tKBYJQ
	+YrIHwNCGHKkA1ztYkQPrhYUQf4MHgJVDkSO9BSKVXZ3Aa0MnXxhu7ZkiUTgJkik0muOB4JgtoG
	5BBeT7tTnLa7LbI0ghiS5HZDPFL9tEHRPVuvppbvJv/wrZMZRhen3SZBBspkYVm/RUKosZcXkd/
	Qb8YEL8Uao8JFQP1h7hOsjvKvAhcO0ZCsaZA4XHfuFqK7P/5+GFQUNB2DPewfU1lmpJYrPXUbtF
	/PkfD7Ei+upMZykIIgOEAJ55jR6FoXH2ZS/141BBSIwEBbBghyhFqnfbrlarzP7e663EBqNjo6a
	HbOXLR1/HCtdJmnlI+JL3CMH/MyZl6Oa/uefVfvBHbOIsNP6RZUBKyw+m35Pz1pqBfZ8Wj7wSsK
	mJrGDPlykBn0XhNC7/i7K4jAAPqb8q9+L0B8yAcy+vjTsoc/v68AWZKGB79VxcMJZfGDCz6f7L4
	0brb4C/E=
X-Received: by 2002:a05:622a:4894:b0:532:9ef1:729e with SMTP id d75a77b69052e-55d7693d3e4mr699960511cf.10.1796132981903;
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm309556111cf.14.2026.12.01.05.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:49:39 -0500
Message-Id: <179613297931.412063.11723247459504916236.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C98FB120006
X-Stat-Signature: gh8pwnctjzz4f917szur1xhrqn4pjq9w
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796132982-125470
X-HE-Meta: U2FsdGVkX1+hI7pacQTTFQwwowffflP++AekbLUC61IrBtW5qkXPXwGnSF7Cyn0dP3X+fnSfZ9QUElpnvT5L1eq7ugwiYCxY+App8+MO9uG280nlWsBF/VkzlLDykGyjIi2fnH3+ThYwm6kctpKAgIqMvOy4S4BjXi3gbF3Fn7CvlcxnaXjaPjGwBwzzbwmoosIHahnmvDH7pnWWnJXJ+OGxpD412f6jISScf5+h0SyuAc5dAVey/URXCmVnsAAE+/sIr+vtq4GHGXuGq8/G4n9FhBcPset/yLxq6xqSjg4z5UKyWQPNHNbUdABvbh9qutM0ReM0QAYOFxfr7YBfYAGfDpWk/Afk9IKTLvE9Y5/MT74vvonYrJv+KraEjNRYH61uY0IYBKU5AAWIP3LH8rWCmZNZQ8yi13/YTNKDmCQKq4mW6liOQ4EpvtclaRnhlIm/tq9UiukIbhiszn38Bg9jfFJOkU40iDf2bNGEFQ5p1pTpbXTBDpu5yutVQ0GAxw/sUdv50JRgzNlx0qNIIFOyo6ZUpH0ZFKgPXMmuw4sfQs8iQhUxYmZsuJqQ4Qt59a9fNTvPeQpbQ+rlwtXEK3whIBUFXxfQmDM19PS74DtGTUNKIzrjZjq9YtxQTfX1NfjCpT2//sJdlS6bf4lWKcCLznJ2q3Wh1a3bMWNTa3ltaOgZWy0dKYkX87gUhy8yYt73ectspcuLEgdC+8UHDFc3VLCqTFHyfKXZPepvWYjnJm6C3uWN/MvKqxuEq3qyD07Z6RkPrBgKHLjQOkGgDBTK+bIXB6TJHiXl5sM4OXVITOFt0ejbwBqoIxQ0KT0KImt3B58w2PaFF6tAX2+zp4QuPV3Pdl6V0qQ2U4Q6LDzJT7lFxOq6eKdWSfSwAst8vlp9g5BO2lvE1OIjjlqqmTms0eGwN2LHmQr903WrzqsfAhbbPamh3QuMN4yDYoucbvWFC5S5C48jWKcLV49
 2zJyB5+N
 m5tyDix4mB4hy6+v5hS2Uno0PLB+ITPlRz0+/AFieGTbJ0Nbn5EYOf7bX+Z4+cLy28WaeaAn3R5ED7HP1J7DR/OnqYNcfz4jfJftagcNfrmLFpVGF1BWRm3bLdCJZnHbyIxgMmy7PZ7dQrXdzzceqkM2YnYezSSP8/3Vl3jk5/ob/W993EuTGHBQFyayZNbVLqNs7TOs7HW+EdfTRTGR5N+9egfajJvFjy/kjZOAZ00dI2zXrQZKh/KddqfEqUU+UivB3zFP1SgmSe5L4RZl8RO5x1xlFfpASti/Gx+Y6veVVMkUFn3pCRHyQ0P2o5EsI1qf4SVJRBFGd6T4mP09w4llzFdjfN5K92IzNyC3ysl6DalaDu8SUlWAvoSf+T5RHgTKV+72tIKfuVt0X2zWWYEnovXDQs0s8dqSFAE6JojGWP7sRkPkkunEB51cC83WSuHkHHNaAeLugE8nQWQdW5LmFxKNfyspKogwgTyyPHk8sDe2Bw7+MadO/LQIA28A+dkc3jpL0EyXAMctNkt7MSHLXAH9XxJ+jEV0RGfdVlGleeTKis+DiqNKIpW1F6/+p4GH/ZlDoOSZKF3yMWwsFJG7KLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 
> Returning -EAGAIN simplifies the implementation. These ioctls already
> return -EAGAIN, including before making any progress: for example,
> UFFDIO_CONTINUE can encounter this when khugepaged removes a shmem page
> table concurrently.
> 
> QEMU, for example, prevents concurrent RAM discards and page placement
> during incoming postcopy entirely. Applications that allow concurrent
> hole punching and do not handle -EAGAIN could be affected, although
> existing races would already require proper -EAGAIN handling.
> 
> The existing uffd code already handles partial progress and wakes
> resolved faults properly.
> 
> Share the range check with shmem_falloc_wait() and preserve -EAGAIN from
> the filesystem in the UFFDIO_CONTINUE path.
> 
> This has medium urgency, as unprivileged users can make a hole punch,
> and writers of the file, stall for minutes.
> 
> Fixes: 4c27fe4c4c84 ("userfaultfd: shmem: add shmem_mcopy_atomic_pte for userfaultfd support")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


