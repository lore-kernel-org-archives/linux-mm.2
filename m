Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEB03606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fEM1VShL
Received: by kanga.kvack.org (Postfix)
	id BD3B76B062F; Wed,  2 Dec 2026 14:38:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B85216B0630; Wed,  2 Dec 2026 14:38:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A73C86B0632; Wed,  2 Dec 2026 14:38:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4177B6B062F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:38:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CC79CC04BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:38:48 +0000 (UTC)
X-FDA: 85500055536.17.C22C97E
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9401A1C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:38:46 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=fEM1VShL;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf20.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240327;
	b=Npj3KrZRwy8z5BtKIG7t0RfZk0zRS/5BUQOz+oaxwaiCRikBFLy2K/UjfJeiAUAEEIiP1J
	PAAhkevMulqECsVBwYAHjx9wrsGcyNFjEzfXOwUKcHUmzC8eR9srDMCdudBAXCExHHd9e1
	cz0vCmfz5hDrf3nnWRxCFIgflms6KeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
	b=cGTEVhgvjPyq7UqeBXPJUR5prCOLyoGSaEh3ACCaaeiXwcLh2Xd6oUEi4eXetkqHNk/Hqf
	ipLUGbL7nINd5OsD902qBk0uYEUgag74TKnyxi30F+asvSJHmzRryvk8oBsLRgyK41bQQN
	yk70GUeq/kqF/nD6zcRYMy9cRLHfuZo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=fEM1VShL;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf20.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso97134695e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796240325; x=1796845125; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
        b=fEM1VShLd5TTf8msYGFc5WYWGHdqQJQRuGEwBOTs6TGDDs0EMuyD/lBFI8Qc+IIwkQ
         +dgpq0KEq30/VFJ2AcV3/aJEP/BMv9Hiiq664Z5v7AqcxOSE/V8bltkUazusjjLtNi2c
         +GIc5reeet4o/qg9Y0rgLvs3fmDyI8XP/T6CJJlncYUuIoMDn8NM835bNvlnYr8q7+IE
         HRS8/H/mvMgneC7INjtuAjjDzNGFA1H7BpfsqqhmKy0FkDDCWLHcG0Jmhsi95/5N8NPA
         FTmXoDJS+M8lyYpDFQIK5DFe1pPc3x5GhWull1iwer58hVEkheC4z36zqw57V369PTzb
         IT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240325; x=1796845125;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9ro9pjsxfyCih70OvlUoUPBc3TPtP2aQQ9b/MQ26NDw=;
        b=NugjmNcujzTSxkrMicrahjD/08c24TTpt1pEnv243AHV163YuqzDKgYqSUy+x5T5ZC
         hwO9hYpJkVMJeJH64gi4fw1kgs/Nftn5HxWC8A69QOu2vVk0TBDB2eaBhykE2tPHq8Lm
         lm/PYzARd8jnIEBPgY3upyi14rnuaKTt0HX1HXya1iZ5+POwAcaNkexrKag0nO4EJBVW
         a4xrBuSexPQ+0K6SwN/u7QXD9F6HY5nv/mbF6flf9M4AY9bxlJ8iq2o2uHL/eY3y5f3Q
         aiN5J+YTxcnTcp0bV5IWIybxCUdxZcH1SD1v8thqED0lddkGLYFj46KAHleNexl17o2u
         /8lw==
X-Forwarded-Encrypted: i=1; AL+hErFN9LMLIz0qVRMG3ccIJoHHc+7h0Wpi4oBMwWBgToJZkNbVjYZpBkmhlhPkGj4CYjDyHdWCZVPdFQ==@kvack.org
X-Gm-Message-State: APuU4Z9fSI69CtEE6cKeKzHvQEYVBKnopZmb/lNN0bBB1hGhwrVSxxKH
	vsNS48n33w+P0cLA7lQmydQpb53CBThffE9ratwnpYGgEqf4hGDST4csyhg0MHRAJE0=
X-Gm-Gg: AZFdTZfdASKaDJA1aX4Kqv91uGTdg/ZL2RDN8oyugVX7AVljpnBTPQZcEvP961g1urd
	LqMcZ1Svpz+HqrWDX/OBOTqQxvsN4IdIroXCi/Wf5tlA3ITCYSNB8dCxdhyvKo5kdz0Qgk0yZAg
	HZ14Pq+nOR7nEERKmiSeA7DhargsHnEBqUglSRvNlzNUhfojxxH+Uj9U+hrlhynS6on9GzKNAbf
	NFulfWOsgD7T9KF2IGoF2apH1xPu8WgwLar4kmtnV1cxQbJQcfqsgHa4QHovBsm1uxI5Ft5gjLm
	qmXhSAVGTOhVvrYHGGkNzjjD3DuLtFp8qX2+SaxhbUfXfFiMay4GYrfs8mMQN/9wJDQhjffHvZ9
	aiDggL0PhVYhsfP3W3jKDuXizpXLXfBWClUb0naHnEGcuclFIbGinWyUcrakCrrohSE03XUNJoO
	mSj19FSDRouuL2HXIDj4at83U7TQxLrXlbs0MLz+mKBSnQf4ZyRfkfz+8bdViFEfHLlVl2OQA/O
	MExR7aSeIATlOGj+J6wr303QXqVqosS0B8nIuysMyMPECCE2WogAUieRKuwvllyvQAY4g17034a
	5dDIgbeDGIpUQLO0CNt2j1DUN1WhES+cAIzzlJw=
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr887202295e9.24.1796240325122;
        Wed, 02 Dec 2026 11:38:45 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm10400465e9.10.2026.12.02.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:38:44 -0800 (PST)
Date: Wed, 2 Dec 2026 20:38:43 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axBzwwZJe-A8IOd9@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
 <sashiko-outbox-246217@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246217@kernel.org>
X-Stat-Signature: dzmy1cbjtze5j4tk9841jy89ah1eae9q
X-Rspamd-Queue-Id: 9401A1C0008
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796240326-228129
X-HE-Meta: U2FsdGVkX1/FtG5fOZVTx4H1KA05nugn3MBzETL29bvJwzlO4By4zSzBFpPOoJUCF39X1ygqW2lhYmYrcz5UOTKPZYfvjZSRw5b5oK+vALudfY+h47HTYBvPyfLZV21CYXbkfjwiciV9BcyWnjtHuydbEb1LGUF2wngMQ08gqyzkro7cIiqh3SNAYKqS212iu4V0ehfwlbRrzZe/eJX7KCyPIkYPX+xnSQGEaZ/K0CYMu2j4j1lpu17ZEd14YV7hEnnH7S4tls/1gfrRGUhj644RUhSwpNXx0Jici+2HcXfO4IEJiq866Ub9G2JnV59eC1Lm8oBA3wxLYRmmnjVCIu73QISl/KfyZ9eCcw1x0I9ygnSgi6lmFBcK4KFBJJb+Bs4B5YCdMW5oBTK6NgfgmZru7ZaLufUZQh4OwrVxt3Zr1X4cSf6Y3P/bAQqzUicrh1adDy/lQjOKXYGaMtjlW3y6wpGYUTbSqc4LNqlvBXWkE82lVWw2gLt+bHmQJpvacuQ7N69DqfS7ZqnQaJOUuNnYCGifxwtv81UtyXe49wB+VRNmGgIH94SqHADiteEsj1aSa9xe3fi1MeH4epLN0kz9EYpeZ+01/Q6JMYCoh/W39S4gtq02K1yabqCdupel/Zk7SVLR6QGKyr7hKYO3jPsloXoBcTmQ09VsnUprOfe8JNHMgbxXmLiz3KANF7ZvycBd8abi9ATEazPvNVxpmxTsb034qLTNxPCgejw+wPRQ/BQXOOIJ8GfvLsL9U0ONtdJEd4hY2EtzxU32X8z3DqwQI9++qvJ/KZFL9CbkD3HVVx+ps8d+GtCE08wDC8Yitx6eyBmXqzG9mbO8pjnfsfDbexCfvhQsq2TnD5MdIXMp3vUffAOKNGCgVhFeL88LqwlbstqVQKcr/SLwfW+tFLO5OIJ5QMZgkoxYM2HVe+WfalGa3q+JrjhTX3+p3yrKEPx68jmKMUz+TC9C7uf
 eB5ASR6U
 0xnkFL1Y8LrqGlVVyb46i4t6YlklTDR8P1VpfUzfDIimEGboPctla6Q2WNAJzQXfQmreYK4ZxBvtn6qkCJXMdoXw4SUjnABiIEUW2gnsPVQEkNG4Wb/81lpC2L+53kfmPEdAsMJBlZVfL/Xq4j+4H1gGpSd3m4hHPAMxki/Yur5W9YTFasqY224F+/L9teObi6ZU3WMxsO8xR9M6aPepjNS57gdB2qQspVNr1PB0UoEBY50mRUdthsvFPj7W8K0R0MbKJJmAflMFLJHY1qU5ffUapOAzpjhW1BXuehKHwZrkI6rbgZiWZSSOZT+6yymfuaQv4WbD90uyjOpHD71i4SrsmVder3aJeap/tEBGqitZ24sG3vKka6WAdagfYRfyKt2qvszWPNU4U+8B0eF2D36SPsl53vXVc+lkxMt75EaakKu8FV9c/eYsMSAQsGfsRuJpPjIP0L8mWPmBM+NLxzcg+by1A55Y0JDLUAfrtlU9FAYz1iDeydNUSCAJ6eixZAL4sOe38cV5PhZYdKeM1412Qfgbjtx1vjNTcE+yjZH0+ZxVwUoeCHEEK5HNSE0EZYwqb1Md8sP1nQS19RpTN0wBnLV1BIeoNN7cRj4lHfjF8JZ5lbeOGyVKSeuVOlTXfRL10UdflYWz6FalO6L9Batjd+9bYqtKwWuVBFr+aJmts6yHptQayqBaoi3dH0Z6gWnsQ+/7mzJwLUMuWqS9x4HkheJ9tZpoGg20+1xMaqZxfUWm4hi6JyFfVeju8J5tS0yGL7mlk1v+mlBs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 16:31:01, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the charges freed by RCU callbacks during rcu_barrier() remain trapped in
> per-CPU stocks without drain_all_stock() running again?
> 
> On the first failed reclaim pass, drain_all_stock(mem_over_limit) runs and
> sets drained = true before jumping to retry, so rcu_barrier() is only reached
> on a later pass after drained is already set:
> 
> mm/memcontrol.c:try_charge_memcg() {
> 	...
> 	if (!drained) {
> 		drain_all_stock(mem_over_limit);
> 		drained = true;
> 		goto retry;
> 	}
> 	...
> 	if (nr_retries--) {
> 		/* Wait for any potential call_rcu memory freers */
> 		rcu_barrier();
> 		goto retry;
> 	}
> }

Right and I do not see this to be a problem.

> When RCU callbacks such as delayed_put_task_struct() or tlb_remove_table_rcu()
> free slab objects and page tables during rcu_barrier(), they uncharge via
> obj_cgroup_uncharge_pages() -> refill_stock(), which caches up to
> MEMCG_STOCK_HIGH (64 pages) in the callback CPU's memcg_stock (plus up to a
> page in obj_stock).  Because drained is never reset after rcu_barrier(),
> consume_stock() on retry only sees the charging CPU's local stock, leaving
> charges freed on other CPUs cached in remote stocks and still triggering
> mem_cgroup_oom() in small cgroups.

Right, maybe something worth looking into but in a separate patch. I
believe we can manage caches more efficiently in general rather than
chasing for few cpus. If anything I would base that on top of Joshua's
work (that I still owe a review).
 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202095450.296675-1-mhocko@kernel.org?part=7

-- 
Michal Hocko
SUSE Labs

