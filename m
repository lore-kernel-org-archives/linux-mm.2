Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B510C606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjfiF14P
Received: by kanga.kvack.org (Postfix)
	id A2DCC6B05B0; Sat, 28 Nov 2026 17:46:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DE1A6B05B1; Sat, 28 Nov 2026 17:46:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87EFC6B05B2; Sat, 28 Nov 2026 17:46:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F9E56B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:46:25 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A81E816077B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:46:24 +0000 (UTC)
X-FDA: 85486013088.16.B8BC5E4
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf26.hostedemail.com (Postfix) with ESMTP id B0EF5140004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:46:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LjfiF14P;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905982;
	b=59KceVTZvktiPe87m4MH4X8kto787Vm3AQxAKxBQ5Uu5buXmQ2XnV5JT8E2QuDmUvAcFpv
	S0xHQvL/ZTlzEuSRs1Ydrs69e9p/wgvvINb5nhze/HqRd3df9IuHOifpVVpaZ4Ud/tbH2M
	HRNrXwX6qOTDrX27Qq/Q7e8X7VDPF6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
	b=kRDYJJa7fr4m0vH1xMP4ZNuVVvWYPJaemf6iud1zowGEZT2rTlXZ7iESiHiD3Bu6h7kdVG
	CY4KqIii44RCLzGBCSjfzDzQEa+GLUMn4QdoMLkssnedWPmb8HRF8MHs181a8J0Kf2Xcau
	S3rhdP9SlYVu8f1usB3yHDuk35auQg0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LjfiF14P;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso2089137b3.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795905982; x=1796510782; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
        b=LjfiF14PlJpUM4z7AhLs9Wi6kzEsbFZWE0hJidzEd5D/YeBPmhj5ih1YW98TWwZQhY
         Wocgx+1hfboEWoMMdBhK2b7ZE/m2eyShECzwyuOPNnJLvIQNl2+WgutVhLh2J25G88u5
         B1UoBZ4txPYm3fkhwFKBXqWrVQGps6HzOp1dUOHnQPusyWqF/8Kdk+zH/ABj76Ap+GKS
         EIHiTgwu5gOgWmgaXaoi2K5elOEvjMobKs992tchxlmHStagpiNVwEKFb18ZnNX7wXP4
         0fCRcqH576cAai82iFGroQpq4YeuLdX4tWl1ImG851ESKe5pwdmEInnQ0ndk8w4EQABB
         XJKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905982; x=1796510782;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrezj/Vw82k8vChB0nni3Yulby60MtCtHuFn95tP6TA=;
        b=e9EzC8iM2ibgO3HGE9hiaG2CgSJEC6mzabiS6ACb+aLeVzLZRE2Fahw1oADIFWZyY4
         /3qwv9DgICNOl2mjygyFhzOmip5k2+3XvF3OOBjTuhm+XxwlRpiwwVsClLajwKAba8Oo
         zIPxMZEHrcx6feLa2RCgtpmT3sMu7858N6NgQENTaSieiMQYoD7YLH+2rpN8DvV1SAlc
         HIVdlVcc55IAFTA2h1wAbisVDbkyCEtgR7fUsQMSwVA+NrFDvWDUN65uS3hg3WKRfA91
         9lln1+uB+yi86AmP3STaB4t3Mn2X072Bi8/7VXe2hF/46ueiXyCA0xZLqwn9rieDcW3O
         Bbtg==
X-Forwarded-Encrypted: i=1; AL+hErHhKxGJckXBcL+beWcYaIJpiecxawGIboMwW0X2aCG2fqxCTgAPWV+K6/QRSO1HgZAxNmjsgwPngw==@kvack.org
X-Gm-Message-State: APuU4Z+D77lZRtpg18c+Kjn2YARMEG+R9n1OzWuZsfKtC2ZE74jdS8XX
	lOJB6xQKO93kJUC8UYFnF5s3XdO2GwDGYJy21TugseJQVDELTXarL1E=
X-Gm-Gg: AZFdTZfQCQdGj8JmJ6Z6ugAf1qIb2Cr+hbtmtve327bk4ZtUD7mr+Lgwmlpmc0xl3TJ
	Q7to0dn3UlrM5CZx7ShJ9ZfHJ/t4Q+/u/a8fc7eds7lnNHlteXcZgLrCucnXqFK0j3xpxBxz8PY
	bQ7wyfJbr5070k9RYhDlNKzQZnYneBgC+ONJx0hZX86eSitkTiZ6i1o7FwIBj6ucEU2KGhOclwM
	WTdpF/IoHFufhfvkq3etjl28KozN9yX1bBsnzZJ8XWehNqaocqHVNpY3GwWbIR4MFDZyY1p7HWJ
	7JiMmhBscMFiCGGrFm0dA5HGYqLmZTU7bqhL3+bfUFXh856RUl4yiusCJ57jV8mACdcoh8gJZKm
	iBruy3XuqwnzrmUFFwY9udllfOJ19apxJZvWNO04GKk4A57kJWOXMSel1ZhnyJ4aWuzUzDXCA99
	Ykcm4G/gGWnXDnOROLcbrTeA5DUBn9pXAPgA8JTL+u0DMZoTKp2l8DzCV1LIHMusmgEI+TUs6Kp
	wz767LWJYLTfyGzUVhjKnvjS2odl53x819qqWZA/bGlHt1/gRYcZoNoYoUMx5pHJe9gQdSyMlpE
	m5gCKFvEu+IOI57I5uAtHa8nZpyiKs3Vr/BxybCuyOEJoWia/7HOwQJhV2+VWtYs2OjX4dvwN8M
	nS2eesonW82OZxA==
X-Received: by 2002:a05:690c:9b0f:b0:8b4:dccd:6ddb with SMTP id 00721157ae682-8b52047d59bmr93867187b3.50.1795905981550;
        Sat, 28 Nov 2026 14:46:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:930:7703:322a:a2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520ca0cf8sm107688427b3.29.2026.11.28.14.46.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 14:46:21 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Shivank Garg <shivankg@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC v6 0/5] Accelerate page migration with batch copying and hardware offload
Date: Sat, 28 Nov 2026 14:46:16 -0800
Message-ID: <20261128224616.66122-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com>
References: <20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B0EF5140004
X-Rspam-User:
X-Stat-Signature: c6a1t9tmefdmh677eqbcykmnhfa83g65
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795905982-475272
X-HE-Meta: U2FsdGVkX1+MNfyScLLpkun5cFvx7qV5IglADQD+qIOiPhQX0U26qPubM6PVDu9PGHzdm2iYazW3uEPmKmBrl1wNNG1eZWhpzDqvbD98toMkxzZcxWEvS2UXNwgsSIKT9iM6SYUturDaq5juGy3g7GY8NbrqpACa2uNQPCT0fJpUZnjJjz2BmEFwz0zutVWurk9eoHcnb554Derxzqcr5unkJb9fGiGTxhcSysFGAnpMuOlSQ5bkMe6k2jCEl9a9wVT4/KCzrw6V/EUfrdU+eG9uzepdgR5YAQ8wfoNV4BCDhoqvnbNiQ/7xJD3Ew5m6f6UVpfAC0sWpjkRav2a7H/+HqJhltq9txpKFdjFBQLos8m5uuWdN3XNrKCUBaFQfv+eVvxHfphu5JlLNjg9mAJVfapalnIH3vrmToE1pfKnEy0k6NWTWGyuaE0SxsuYq7Y2dhMdMG7k2snhWTMWuL8CSrrteaZo+Ksj4elKrJFxvMEN2TrZxcL7o/SSuy0f5tOqAtv4QgzW2PQFR0iQTxXK++ooapiv20Rrr/J5R9/GARngtG3XnH0mQncfE+vO+0YlcUA93au5BlRQ8GsTZhvZZAZ9nT8r+bPErxmgsGrvP+ywOhbI+xn3P6lii3+i0kZz+8NrXZYgQQI7Cl6S+1rPETON+BKM+O4xbkouk18qgqGhY5MXFQcKq9lqJqbczcBUtXlKh7MRfrDsSunR3kj1jt5y2eRYDST47+eQqd9rJEyFX8d4TIoisIk1li9pXo91XF72iiOn8EdFsVTvYV3S9SW/MgJtB1RjfMh0Ig3KMRvTQ1qI9TfLr2oS84UbJqoZY9cAgxE8rPYJPBxpnMC8AsQ0i3XQlXqslvgpTpokcWuNcSlX2PlTx+fK7ZLgzhwZ4uSlcoXlfrYJSCQSqHToGcrSzuP9pk2bbRL4iJpiqb8aeLcYOrVxuMiF7pSCuGsBljWiCA6RAjVOR9uK
 cMRJ5u6y
 Q16/e7dV2KX9GqsBWI8lC+qm3c6iBstzlGIwRxJ2gPu3LGHeqdRihCn+3GxcBHDJyqZ1oVVB4MOlNsA90ztKk+lLgu7Agpf+xtjjCgwjLU8mlzsaZFdhZ2XykKCVnm+9E4I3JEhCIs8u+VT0dDL9XfTUycU5LRN54eMlKTe2mpRfHV6xVNocRLqf5BTTynN0wuy3EhPoQhndmg0farijHogF52mhvJFgVBSSXtJkr3M+8pvHm3dIY17zf7WQJzqeuw+pHd84mwEuDIPJr09nO7ueK/erOOP0RsaQXz16W3uXnqxoWv9ZaopzmDvz9o+bsM+LauStmwUFoePzBGbk11vQUQSf26lR3SRBTbcr/AbtLFJ3LGtIsu1G+kElDi3D6EasOmu6+f0ctgsw4Y87vdraT0O/6rUohZJ+7HQVTCzVUlyBaIHwP4z1Z0iOC446hxvTQCjOD8UxhI1yoQS3NkEwz7Dw3ri4fHpYEDfcltFGyAzX2a5YqQtoQH3SUH2BV/C/oot6DuUzbAs+cHX0kO1aDiGlCcZKhjMg/DYZrHBTxqJmo0LY0zatOrqIhq7Vz49ph+3FFO3/w1Oq+9vxNry3/bn56ProsqxiJ/Pi0Kai7UnCYVrNbZ7nP7D4Xi6huYDe7ftztA3DpdYD5DpFAs00W0Fj1rviIjaMeuPkilG9MX0uyatbRmTpjaBq1sxLRubBDZ5qy8vfesDb7aexulpL3xSbRN5gbkK9Bxjc4F95cA3fhQtC1l4eDdT1VKuxxrfL1sPrGWgLK4ODKOMc1dBDUTV3cS3t//qYhyHKdNz8DyBJaTTbIayLwqw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 30 Jun 2026 07:28:36 +0000, Shivank Garg wrote:
> By batching the copy phase, we create an opportunity for hardware
> acceleration. This series builds the framework and provides a DMA
> offload driver (dcbm) as a reference implementation, targeting bulk
> migration workloads where offloading the copy improves throughput
> and latency while freeing CPU cycles.

Hi Shivank,

Following our DAMON perf-event access-sampling RFC v4 [1] for tiered
DRAM and CXL memory, I evaluated v6 on the demotion and promotion path.
Below are the test setup, findings on channel lifetime, completion
ordering, and fault recovery, and a proposal for follow-up work.

How I tested
------------
Setup:
- Kernel: v6 on mm-new.
- Systems and memory: an AMD EPYC system (for SDXI) and an Intel Xeon
  system (for DSA), each with DRAM and a CXL Type 3 memory expander.
- Providers:
  * AMD SDXI: Nathan's v4 driver [7], 16 channels.
  * Intel DSA: the idxd driver, 4 devices, with Vinicius's idxd fixes
    v2 [3]. Its 7/8 (6/6 in v1 [2]) keeps a DSA channel usable after
    dmaengine_terminate_*(), which held channels rely on.

Configurations compared:
- CPU copy: baseline migration with DMA offload disabled.
- v6 as posted: dcbm as submitted in this series.
- v6 with dcbm changes, called "held channels" below:
  * Hold DMA channels while offloading is enabled (instead of
    requesting and releasing channels on every batch), and release
    held channels when a provider unbinds.
  * Wait for every descriptor on out-of-order DMA engines (instead of
    putting a completion callback only on the last descriptor).
  * Recover from faulted channels in three steps:
    - Replace a faulted channel after its timeout.
    - Drain all failed channels in parallel. v6 terminates them one
      by one.
    - Fall back to CPU copy when failed channels cannot be replaced.
    Section 3 compares held channels with and without these steps.

Workloads and metrics:
- move_pages() throughput (GB/s over the whole syscall):
  * 1 GiB of 2 MiB THPs, DRAM -> CXL.
  * Each migrate_pages() call moves one THP.
  * GB/s = bytes migrated / wall time of the move_pages() call.
  * This covers all the syscall does: page lookup and isolation, then
    unmap, copy and remap inside migrate_pages().
- DAMON migrate_cold and migrate_hot throughput (GB/s inside
  migrate_pages() only):
  * 4 GiB of 2 MiB folios. Cold moves DRAM -> CXL, hot CXL -> DRAM.
  * GB/s = bytes migrated / time inside migrate_pages().
  * The time comes from the tracepoints mm_migrate_pages_start and
    mm_migrate_pages.
  * kdamond also monitors between its migrations, so its wall time is
    not a migration rate.
- The two GB/s are not comparable with each other. Each is compared
  only across the configurations below.
- NUMA hint-fault promotion latency (us):
  * NUMA balancing in memory-tiering mode (numa_balancing=2).
  * The task is pinned to the CPUs of the DRAM node.
  * Its memory is first placed on the CPU-less CXL node.
  * Each hint fault promotes one 2 MiB THP or 4 KiB page, inside the
    fault. Every traced fault promoted one folio.
  * Latency = median ftrace function-graph duration of
    handle_mm_fault() for the task.
- Reliability tests:
  * Mixed batches on DSA: each batch is one 2 MiB THP + sixteen
    4 KiB pages.
  * Provider removal under load: SDXI unbind, DSA work-queue disable
    and DSA device unbind, 20 runs each.
  * Injected descriptor faults on SDXI:
    - A test-only debug build of dcbm points one copy descriptor of a
      batch at an unmapped IOVA (SDXI in an IOMMU DMA domain).
    - The descriptor faults and stops its SDXI context, so its
      completion never arrives.
    - Done with 1 dead descriptor, and with 16 at once (one per
      channel).
    - Load during move_pages(): 4 processes moving 64 MiB each, or
      1 GiB calls.
    - Load during reclaim demotion: a 144 GiB fill of a 128 GiB DRAM
      node.
    - Load during NUMA hint-fault promotion: 8 faulting tasks.
  * Forced completion timeouts on DSA, 20 runs:
    - A DSA page fault completes with an error instead of hanging, so
      the same injection does not apply there.
    - Instead, the debug build makes one batch time out, with its
      descriptors finished or still in flight.
- Configurations alternated within one boot, unless marked otherwise.
- Numbers are medians of 3 runs. Data checks found 0 mismatches.

> 2. SDXI as a second migrator [11]. SDXI is a generic memcpy engine
>    without DMA_PRIVATE, so channel acquisition uses dma_find_channel()
>    rather than dma_request_chan_by_mask(); I have a local DCBM variant
>    working and will post once SDXI settles.

On Follow-up 2 in your cover letter [6]:
- v6 works with SDXI v4 [7] out of the box without dma_find_channel().
- When no shared-pool client holds a memcpy device, the DMAengine core
  marks it private automatically on the first exclusive channel request
  (even though SDXI does not set DMA_PRIVATE at probe).

What I saw and where it comes from
----------------------------------
1. Channel lifetime: per-batch allocation vs. holding channels
   What I saw:
   - 2 MiB SDXI move_pages(), each migrate_pages() call moving one
     THP (CPU copy 15.63 GB/s):
     * v6: 4.42 GB/s on 1 channel, 4.41 GB/s on 8.
     * Held channels: 26.25 GB/s on 1 channel, 25.63 GB/s on 8.
   - 2 MiB SDXI DAMON migrate_cold (CPU copy 20.70 GB/s):
     * v6: 41.38 GB/s on 1 channel, dropping to 33.09 GB/s on 8.
     * Held channels: 43.02 GB/s on 1 channel, 43.21 GB/s on 8.
   - 2 MiB SDXI DAMON migrate_hot (CPU copy 14.36 GB/s):
     * v6: 37.43 GB/s on 1 channel, dropping to 28.98 GB/s on 8.
     * Held channels: 40.88 GB/s on 1 channel, 41.59 GB/s on 8.
   - SDXI NUMA hint-fault promotion, median fault (CPU copy 147 us
     for a 2 MiB THP, 4 us for a 4 KiB page):
     * v6: 479 us for 2 MiB, 424 us for 4 KiB.
     * Held channels: 67 us for 2 MiB, 13 us for 4 KiB.
   - SDXI unbind under move_pages() load:
     * v6: every run warned (19/19 runs with a log), and 4 of 20 runs
       reset the machine. The warnings were of two kinds:
       - a channel request reached the provider while it was being
         torn down (ida_free WARN in its channel allocation, once
         followed by a NULL pointer dereference);
       - a batch still held its channel when the provider unregistered
         it ("... called while 1 clients hold a reference").
     * Held channels, with the bus-unbind notifier shown in my reply
       to 4/5: 20/20 clean.
   - DSA work-queue disable and device unbind under load:
     * v6: under this load it blocks on a full work queue first
       (section 2). On a lighter load, idxd warned that v6 still held
       a channel of the work queue being disabled.
     * Held channels, with the same notifier: 20/20 each, 0 WARNs.

   Where it comes from:
   - v6 requests and releases up to the configured channel limit
     (nr_dma_chan) on every batch, splitting the batch across them.
   - On SDXI, each channel request and release starts and stops a
     hardware context over MMIO and the admin ring.
   - So the per-batch cost depends on the provider: it is large where a
     channel request starts hardware state, as on SDXI.
   - Because move_pages() and NUMA hint faults pass one folio per
     batch, v6 uses only one channel per batch and pays a hardware
     context start/stop for every single folio.
   - On multi-folio DAMON batches with 8 channels (nr_dma_chan=8),
     starting and stopping 8 contexts on every batch takes 23-25 % of
     migrate_pages() time (vs. 4 % when starting/stopping 1 context),
     which accounts for the whole 1 -> 8 channel drop.
   - Holding channels while offloading is enabled (offloading=1)
     eliminates that per-batch context setup. With held channels, 1 and
     8 channels both reach about 43 GB/s on DAMON migrate_cold.
   - A 4 KiB hint fault still takes 13 us with held channels, against
     4 us with CPU copy, so small folios are better left to the CPU on
     this path.
   - A per-batch request can start while the provider is being torn
     down, and a batch in flight holds its channel across the unbind;
     the WARNs above show both. Held channels are exposed to the same
     unbind for as long as they are held. In every case the client has
     to drop its channels before
     the provider tears them down, and the DMAengine core has no
     removal callback that tells it to.
   - Registering a bus-unbind notifier to drain in-flight batches and
     release held channels (with your channel-reference fixes [4])
     passed 20/20 SDXI unbinds and 20/20 DSA work-queue disables plus
     20/20 device unbinds with 0 WARNs:

  workload / test             | CPU copy   | v6 (1/8 ch) | held (1/8 ch)
  ----------------------------+------------+-------------+--------------
  SDXI move_pages 2M (GB/s)   | 15.63      | 4.42 / 4.41 | 26.25 / 25.63
  SDXI DAMON cold 2M (GB/s)   | 20.70      |41.38 / 33.09| 43.02 / 43.21
  SDXI DAMON hot 2M (GB/s)    | 14.36      |37.43 / 28.98| 40.88 / 41.59
  SDXI hint fault 2M/4K (us)  | 147 / 4    | 479 / 424   | 67 / 13
  SDXI unbind under load      | -          | 19/19 WARN  | 20/20, 0 WARN
  DSA WQ disable / dev unbind | -          | see above   | 20/20 + 20/20

   The code-level details and a question on channel-holder
   notification follow in my reply to 4/5.

2. Completion ordering: ordered (SDXI) vs. unordered (Intel DSA)
   What I saw:
   - On Intel DSA with held channels, in mixed batches (one 2 MiB THP
     + sixteen 4 KiB pages), when the last descriptor's callback ran,
     the hardware completion record of at least one earlier descriptor
     was still unwritten in 172/438 batches (39 %) on 1 channel and
     162/1740 (9 %) on 4 channels, on a kernel with lock debugging. On
     a kernel without it the rates were 14.1 % and 1.1 %.
   - With completion counted on every descriptor, 0 of 3266 channel
     lists (the descriptors of one batch on one channel) completed
     early, in the same boot.
   - On a 4 KiB demotion run with 1 held DSA channel, migration blocked
     in 5/5 runs after 109 folios, with all 128 work-queue descriptors
     allocated, vs. 0/5 blocked runs (at most 32/128 in use) with
     per-descriptor interrupts.

   Where it comes from:
   - v6 sets an interrupt and completion callback only on the last
     descriptor of each channel's scatter-gather list.
   - That relies on in-order completion. It holds on ordered engines
     like SDXI, which fences its interrupt descriptor behind all
     earlier descriptors.
   - Out-of-order engines like Intel DSA (Karim's v5 point [5]) can
     finish small 4 KiB copies at the end of a batch and run the
     callback while a 2 MiB copy at the front is still running.
   - In addition, the DSA driver frees a software descriptor on normal
     completion only when that descriptor requested an interrupt.
   - Requesting an interrupt and counting every descriptor on unordered
     channels eliminated both early completion (across 3266 channel
     lists) and descriptor exhaustion on DSA, while keeping one
     interrupt per channel list on SDXI:

  DSA test (held channels)    | last-descriptor     | per-descriptor
  ----------------------------+---------------------+-------------------
  mixed 2M+4K early (1/4 ch)  | 39 % / 9 %          | 0 / 3266 lists
  4K demotion WQ exhaustion   | 5/5 blocked         | 0/5 blocked

   The diff follows in my reply to 4/5.

3. Timeouts and fault recovery with held channels (SDXI, DSA)
   What I saw, per recovery step:
   - Replace a faulted channel (1 faulted channel among 16, 1 GiB
     move_pages() calls of THPs):
     * Kept in the pool: 645 s for the first call, 655 s for each
       later one.
     * Replaced after its timeout: 10.4 s, then 0.05 s per call.
   - Drain failed channels in parallel (4 processes moving 64 MiB
     each, 16 channels):
     * v6's one-by-one cleanup, 16 faulted descriptors: 140.4-140.5 s
       per round of the four moves.
     * One-by-one cleanup, function-wide errors (GSV_ERROR, 7 events
       across boots): 183-323 s per round, with hung-task reports.
     * Parallel drain: 20.1-20.3 s per round, and all 16 function
       errors within 20.52 s with 0 hung tasks.
     * Parallel drain from reclaim demotion: 8/8 runs clean, with the
       drain on a WQ_MEM_RECLAIM workqueue.
   - On DSA with idxd v2, a forced timeout on a held channel recovered
     in 20/20 runs. Without Vinicius's 7/8 [3] it never did (2/2).
   - Still open: on the NUMA hint-fault path, 1 faulted descriptor
     stalls all 8 faulting tasks for 19-20.5 s (up to 30.5 s with 16).

   Where it comes from:
   - A faulted SDXI descriptor stops its context, so no completion
     arrives and dcbm waits out its 10 s timeout.
   - A faulted channel left in the pool makes every later batch on it
     repeat that wait.
   - One-by-one cleanup adds a drain of up to 10 s per failed channel.
     Parallel drain overlaps them into one 10 s window:

  SDXI fault test (16 ch)     | without the step    | with the step
  ----------------------------+---------------------+-------------------
  replace: 1 fault, 1G moves  | 645s, then 655s     | 10.4s, then 0.05s
  drain: 16 dead (4x64M load) | 140.4-140.5s (3/3)  | 20.1-20.3s (3/3)
  drain: function error       | 183-323s, hung (7)  | <=20.52s, 0 (16)
  reclaim demotion, 1 dead    | -                   | 8/8 clean
  hint fault, 1 / 16 dead     | -                   | 19-20.5s / 30.5s

   The code-level details and the fallback-policy questions follow in
   my reply to 4/5.

How to proceed
--------------
- In a reply to patch 4/5 that follows this one, I give the inline
  code context, the small unordered-completion diff, and the design
  questions for each of the three topics above.
- I see your migration refactor [8] reworks the batch path that v6
  hooks into. Its RFC version also suggested that migrate_control
  could carry the copy-engine choice. I am happy to re-run these
  tests on v7 once it is rebased on that work.
- Would you like to fold the unordered-completion check into v7 for
  providers like Intel DSA, and have me post the held-channel and
  fault-recovery changes separately as a stacked RFC?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[2] https://lore.kernel.org/all/20261012-wt-idxd-fixes-v1-0-30a35a445077@intel.com/
[3] https://lore.kernel.org/all/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com/
[4] https://lore.kernel.org/all/20260822-dmaengine-kref-fix-v5-0-d4a4ee47d927@amd.com/
[5] https://lore.kernel.org/all/20260619160725.lfcxrbj5go67qy6u@wrangler/
[6] https://lore.kernel.org/all/20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com/
[7] https://lore.kernel.org/all/20261103-sdxi-base-v4-0-3668ccc7aab8@amd.com/
[8] https://lore.kernel.org/all/20261119-migrate-refactor-shivank-v2-0-f4535bd0bc52@amd.com/

