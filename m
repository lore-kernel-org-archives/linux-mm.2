Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FB4B606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxbaKPgU
Received: by kanga.kvack.org (Postfix)
	id B7E406B05B0; Mon, 30 Nov 2026 16:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B07616B05B2; Mon, 30 Nov 2026 16:53:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF5D6B05B3; Mon, 30 Nov 2026 16:53:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 655A06B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:53:03 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AD40F140C36
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:02 +0000 (UTC)
X-FDA: 85493136204.29.920CF43
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	by imf18.hostedemail.com (Postfix) with ESMTP id E75BE1C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:00 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oxbaKPgU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796075581;
	b=L76tJ6NSClNrh2LB+suY8pPuWZdtEwOlKDbAn3m6aDy3O9FYmDte2I5ooo2Lc6Qyrbe8nu
	R4uyBY7atiLh23XAuSUkymoBCgFntY3JdFDxoakel+rF5ezCJ20iIU63K43dTt+L/T2IDD
	HzN/yzWcznMfWDc0RnrFTim0NOPlkIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796075581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
	b=JI0swFW6TQzfzk2a9NFhfSE6i2fAYgR8KweB4B3Ck+QoKTFh6bIribEefdUekTh3ccBC1z
	bXUxxAgykgymzsOD+9VKgYjCnCPEwhZ9kpisIU2CHsHN6PHWcaH/LEGBRrB+ppE1kh53II
	RpPeLSqe+9K8XBFvXlIOCGL3Qn1BuVE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oxbaKPgU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso4909836fac.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075580; x=1796680380; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
        b=oxbaKPgUp6oX4xgfQFxMP2dH0vH+BCXftZ9VPXN9cyVfMLrGjRYE+B/qs1zc8UNpYH
         favWYa3vPUf6kYkcLIvar0wLW/JJQXq4nRXKAZioL22hlB1MYYBvwGKNFneAvzmSNZph
         9fTvj4jDQIqhP2Eyxbd4evS9umRJVPVhZhtYGVfDQQn19UiOD/ty6uHYFS2+Z/4cKMdJ
         z8pDTGkUtF/QRAmMCUm4OZuV6sF6/NTw4/SARLAnGYtCp5/YqM1MsXqpZr//JL31gLnQ
         EUiBpvUbQ8mdFVe6XHseKV6mvzR2SbV0JhZTXdveDtV1amPsoXv2DAQiu4Cz8gEL8AEF
         ss3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075580; x=1796680380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
        b=cucleZGfp0RTqh1k7uIUuhEp2bjOSnYo/uu2GJe3OL2xb+ogqeWfvabaj2VaHBzZOX
         C5kJq3dlB2kWGYojcviWt5DpbOIe18S1eX82r3DIXXCAw/4KE3Klqvml5h04oB8vk6Dm
         GK2IDhL67gZL99vqxMv+e20sai3g0wGsjweYsDRSkf6zeCtx/9AweCsQZd7qjEj2ch4F
         ZSCh+/hJv1VYXXWivHVdZXG3jcKZyEW/f/MCvx1HDs2uch1FWgrsd3hYZDT0pxHl/zTZ
         ps2H0i++Vxnb9zkRWf7HAX3CTh/W572WYShMunOLa0f4avaNYXddQ3BZVIYR+modnZ5b
         XH0g==
X-Forwarded-Encrypted: i=1; AL+hErHNa65od2dHbMics0M0mfpiFbzH66V763EiBqXGaRtXYtagO9F1ZWtHxcahFZr8q0ejgywhrXFzqA==@kvack.org
X-Gm-Message-State: APuU4Z/75CxdxQaY+8sRDJRNoNS7iqc/+Qzlkt6CODtsVspL3QPCfVeh
	F9QDwIB91cqrL+RIWBvQjqxu+mqBxaZPk8BoyKrNZM+sp3p4llqLMdzu
X-Gm-Gg: AZFdTZeilCmqId9QdFNMJeQjdzJXQLZbOHPKpbtrze5/jh513+gu4PPHB8bloS5ulsa
	rUXhloEavq4C6cO0odRVcBZ+L32TdhIJnAd9LW/A2dPUTjVtucJrer8GdRCI7Ulv+7tYfz/z2TR
	z+qgnefaxmdvNLf06rtJWMNh4iWeDjk3GDtMoB2tLPftCVvr9NONgwbdOY4slOmqpB1vsi4kq3W
	FnkhJgxZM4gPpQPpp3R9+RQkp1kUpfiv0iefgyGcl41TNz69TUyLaHKr9VKxOyGlsgSvgOYOyLD
	xsAUQmxSiBjLU8k8RVpimA8T/UGmKYogY8DaTt0b6BX0etNTBMIN+6TXgknJ1tO0K0C+IER2Wxx
	3iAfgAqu4TVmhU6LJgEvZMac+G8OX9VS5f26uKGlx92Qs6WO2pVAt1450ZSHdFyFt9wHW/129lA
	8nE1j3yJe194V9SYiGJ+3v8kM7RjoS3AkRsd5Vub3D6qSBQfbbBeP7nadWyZINA0VOcCY6ZjwDQ
	HhL496Wt8yRicW+6aB601+MvHJCHuZuOHDSaigJBgLnq/c6qDltsYZCD5fJwOVElFmxYzZEjvRO
	Qkr8PqckWAqjcKBeVkn861yvwWnUox1MO90pBxac9giZodGNoDSFm1JjY2Wq
X-Received: by 2002:a05:6870:20b:b0:4a6:9418:da4e with SMTP id 586e51a60fabf-4bc85bf1952mr34341798fac.60.1796075578978;
        Mon, 30 Nov 2026 13:52:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc55895b9csm27808096fac.0.2026.11.30.13.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:52:58 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [RFC PATCH 0/2] Prevent demotions in memcg limit reclaim when toptier has room
Date: Mon, 30 Nov 2026 13:52:55 -0800
Message-ID: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7548izwosugpbnf5sp1431senrkbj79e
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: E75BE1C0012
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796075580-158493
X-HE-Meta: U2FsdGVkX1/tQKX6k7pIVVTaIwvTApenDK10WtRZx3wyLsAdgGn/ioflg8ZOl7hppSsZw6zhjcs84eFPiTTMhQIp0t4UU9EpBdPZBP/M7+PE7nMezJq1Cx8EnSRVSpe1D2p9DZAkM3+aE0XPSVHyasSK/gD0oxSMoSM9EcOHIFHWrPU7dST4YWyUaAyll4h2D2RMgpdkQC4cwtzikx5P9jyf5avKuCbj2QBwgWBPiCUrX4G9+lOt1tkU3T/JcvBoQZ5Hyotz/xcjiHh5zqibdrr7Y+35zP6xqjYugACbj9Bq+HaLofyKh4cCFfog4xnpWIa6cgJoHwfGp18y1ZEoI1M9RxtR6sQ7HtUiZhn26EOBD9FQFuBcT2YlBg7VzBmd9QuCMK8TE1cyUpiah1axwPAlvLSXEbeP13GXwzLEeCFY4Mlu8IRoNhmTmVfrtc+hSbaOOw8vd8f+pJgLTyCclSKeVIIaaRM0vIrKcnTgNkqNUu78wTb3Qp1suXw+clxeFVfYlta2v75INpAwzKECKg7KOUn81A17eKRKqf1aYXd6gh62gm+ymyX4ivXV0qaD/dZkjCT9qaxEpvL5uySppOqWS2fbCj+OF4BHPM7G/+NWsoL0ylkMRW42EzveWn0dIUJ6ZqRgHPFi8VUFao65teY6wvbEm5MEF+JWTZaWxZWbulPE0yfoSnR8TL/uMRvOBGuZpWT1/Vzw/tZ7ZTjQLLPcwGEFcwJcNr8ysnsSSJ7J09hGZ8W9auT2lF4UPIBGx936ackgl/YKukfdt/ps28G33dIrawVxvg4sxFAiaOsOUMKtFrJWy+vCoofdFpzIOB+rqupAps5nQ/w8mboosHDpydzIr36mWq/vUBR/BdzGJGEj/GlvjgI3vBq3j+Vz/OR3OLeth+qfchBRTX0MJIjDzG01blE6oNWFla5UuGSgm/4jRFHgSPprK1b+gM2aN/PbxtcgY7SZ2xVxGum
 6mHULlHz
 e5J9+R39KqRKqtItzd8l+cklvtASCIzleSbHQlHU2Izowk8WfWhJyYtIn/8iuh9tsxE3ne+YVl788G+zkLVmV55NWvsPPEuToP4ec1D3gq3m3P4eH6CnteNFhWutjCGfVxrHN0hWgoI8PEbt+e6dQJZG1c7GGOR+twaOoeOO1p5bRDFBHBnyKNYdNUzJ63IEek++9OZPQzirO2D8qt11EHEcu1lxVSk37Wifey8rFEzKkDzJG11D+bTZuj+CB0wxULF72Bi05mqSJLWeFADRPiXyU5lVPzWvxg8KRJ5cbrsmiymfAt7x8plWpvmK58jZLQrSpyv8R4gCNgQcqRWpJIiob9kjRylr838vxTLtwfvlQEf7OUkLrx3/RUvLRyV77KK5hGE6d4KrogSMHc1jjnrp+AcaoopQcNpdGLf755xM/5CtxzZVGK+ZWXAcgn4wHaNG4YQu+5r7jpVsrbzdrU+TzZeB+vivwWu9QekJrIp8p6DGu9BQ6nnKCEWo4T8u4CwL3b0vf9uIiThnOL//ldi531Ota6dgf0g6rUw+QK4nuLhyeiRBduHFj3aW/GzxgntDgPqc9gyxMlpT8LB9x03WhD9K0kZ+9/csm8tADxOTl0viiNZ2PprqA9odkI1LayIaVecvEvZ7oDCMCUMuPgRcJMsM7xOJtuamDbnYhKdqy7eSbAdxnTEVYE7oYUXT+S0KWhS/XBASEg4N27o9yD3V2NEU8lF89efeY7Uawfbuf96Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On tiered systems, cgroups above their memory limit can still demote and
count it towards reclaim progress, despite not shrinking the cgroup's
memory usage. This is so that limit reclaim participates in the
cross-tier aging pipeline, as explained in
3f1509c57b1b (Revert "mm/vmscan: never demote for memcg reclaim").

The revert notes that in the undercommit case where the sum of cgroup
limits <= toptier memory, "shuffling pages out to lower tiers first to
reclaim them from there is inefficient".

In Meta production, we have seen this on undercommitted hosts and hosts
where memcg limits add up to more than DRAM, but bursty usage keeps host
memory well below DRAM capacity for long periods. Caching workloads on
these hosts saw pgdemote_direct taking up about 80% of pgsteal_direct,
so only 1 in 5 reclaimed pages actually lowered the memcg's usage.
NUMA balancing kept promoting the hot demoted pages back, and this led
the CXL bandwidth to be completely saturated.

When there is free space in DRAM, prevent demotions from cgroup limit
reclaim. The cross-node LRU aging pipeline is still kept moving forward
through proactive reclaim, kswapd, and direct reclaim when the system is
also pressured.

Running the same caching workload mentioned above on a pool of 50 hosts,
throughput increased by about 27%.

Joshua Hahn (2):
  mm/memory-tiers: move pgdat_free_space_enough() out of the scheduler
  mm/vmscan: don't demote in memcg limit reclaim while the node has room

 include/linux/memory-tiers.h | 11 +++++++++++
 kernel/sched/fair.c          | 28 ----------------------------
 mm/memory-tiers.c            | 31 +++++++++++++++++++++++++++++++
 mm/vmscan.c                  |  5 +++++
 4 files changed, 47 insertions(+), 28 deletions(-)


base-commit: 9f004372ebeb18fdeb699f9880a0e472df90135b
-- 
2.53.1-Meta


