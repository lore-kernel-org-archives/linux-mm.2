Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E618F606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu6g5MNG
Received: by kanga.kvack.org (Postfix)
	id 1E9066B05C2; Fri,  4 Dec 2026 02:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C1126B05C7; Fri,  4 Dec 2026 02:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AFCD6B05C8; Fri,  4 Dec 2026 02:49:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DEB686B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:49:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E1E06A02AE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:49:20 +0000 (UTC)
X-FDA: 85505525280.12.11E1A0C
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1D093100005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:49:18 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mu6g5MNG;
	spf=pass (imf14.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370559;
	b=B04u7RPm7A6D73VYlIQGuYnro8rswoDvKGvaxtizihVZAPo0MimSmMcl8HzRs0pxD0cbfB
	TrmFIzDtVxihiq1tmqXO8ECBd9yhRGeBsM5CiaHaJT4YCokJ5W/J1gplUgay+AShYm/bPc
	7PTJ8/GYASHqNnVdbuytynL25EvqwqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
	b=CpJsIUUvDEVe5CLu3Q2LyfxOSpz9WnOIp/CQ/4uqi87BocD5MnS0F21KFMt0yveusHt1pq
	79oBpqJ5WJ7xRPF+IeOBR3u5HetcgGv9m+abyLbpAvPZfyiKq6jTe1kzqUzosWcLLd5qrs
	P2fWvYEB4f5ft4L0UAlzI8TFpjXz5/Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mu6g5MNG;
	spf=pass (imf14.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so364280b3a.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370558; x=1796975358; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=Mu6g5MNG/LwrpZNvqy5YFSQF9KfVgg/1YDlWVianPTSBS6jfJpN8R9QsSwpn7rQ+Vz
         Df4G/kE61PEy34mbWFIj+1a9JYZhIUd2U69MXYUBpEsNDtNTlHSzH2lUqCmIXYuQML8g
         GwCLqByRrW9WwXr3VVAKPl6Otwy/oSwd9w9VkNzk0qi6ewx+e0NT4M/nfqsDkwOaeHu8
         /Ozn89qDU2XYS9d8YWzWor+yx4V6UUy8ywlwYy7aPurLQjJnOlrsVoc3tlP4p16V7NP6
         dPrz+SE1ED6sbF/1pSKBEyp23MzpbcsXmLynHECmJSR6U21wpp/BdNR+VgiRMQUJXllv
         Qm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370558; x=1796975358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=ELVURB1tDt/3DQSm7Tak6fwHFy0wQ15JTqnKRjDA6Y2CgOoO114ZFsfpuQiHO0f++k
         nS3devokemM/3aBRsh2gYT3a3ZZHFrwFRh5EIRN8CbaCmIkdavuS/WS1dsNLN5oPzgW/
         /8raxbVJ4IyPhsKGIE8C93BseM95GuPjGXIE/kRViiCVqbAtnQnC9NDqJVrKPO5PDAr4
         nhnVQE6cdEkd33oN1tlDA6rGj8FsV0IoFRTOnDcR1nUtXx4Kpz/9h+g4x2HTXTj/CWjL
         BPgyvHwLUpbwfAXg7LgKvOUX8N1I6q2miupbkD/XePAJMHPVI0gipkjuOQnJ9TWDxI6Q
         zfLw==
X-Forwarded-Encrypted: i=1; AL+hErFwEE+WdPFcBoIMJFlpvRF08H4Anl2uDDJvKNMBp3cxj/dpDPOdCibUNTceV1q7GHnLaDoBJiX1hg==@kvack.org
X-Gm-Message-State: APuU4Z8Wg/0DSH0ma0EfbCCBpUIizdRKewtpswhn3HoppsWdoYZWEK7w
	EezbsZhomdsZn6cBTfNfQ1Krmff0IVThJhl5fW5+ZkrEU2NBZVLlWpPW
X-Gm-Gg: AZFdTZczN4Qa/4zlgDySgZ7a1svaRqQ1BoW0rIPtkCh8zrG85rWIAhyBVm20npvckCc
	qFTUvNJsn4wOhFSQFxzo6JFtCQjP1MT5ulVUYnj2lZjiKKypTxssUlsOT2QKWUMJjkcGO0QRKFR
	0ht3kWOiQjmrqop1ykSyXRlP0SqaHtqC/jzB/Nxy+DMAOaqTJQPCOinZN1fwCzpxffOFm7NG8YP
	UdtJswNCZ1EGqf/exR36SZ6i9RSkrs2gn4Lo8yuYeTTi/CEBJlWv5GBlTIqIf1nPyIgnq5Kx4Bx
	w4eaxMOya4WCpFx9KQqBMldbYvwWtx2oKHg1VwxVl/YmsMhWNx+p7Zu9Vdesh/xTce9fKlu+2Zo
	WfFJD3JlqWhVbWk6ysBzeQJEQaVfyIfbfJczl7bF0zmrDKh67cPQ09U/yIdjQlIrbrSy4i4uB9F
	YNOscUtZM75nc3oN6JJ66CYbzavm+CY/WvUgawBC5SqoUwoRqlYj1v/SH9SU4FKDzYqxLaOlZWG
	VGqvjQa9C0KZhnO3zqUELJI9bzvfyJtnLD7bmel1641PpXHjX6dxGQmLGjaPa2PWcbYMSdJ+7U3
	lhuHHgYJA8MIRMyFt8N6kVNtFrYQqVnfTR4HA3n4tHhVOOAZU2h8wQZTJDzZ220flmffwR0x2kU
	=
X-Received: by 2002:a05:6a00:4c10:b0:8c8:a4ac:f57c with SMTP id d2e1a72fcca58-8de2a98ef7emr1339763b3a.7.1796370557817;
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm960593b3a.47.2026.12.03.23.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Date: Fri, 4 Dec 2026 15:49:05 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
Message-ID: <axJdeK035BMK2hE_@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
 <sashiko-outbox-248471@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248471@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1D093100005
X-Rspam-User:
X-Stat-Signature: pp8q6grbd3o8gmmts947e6x374fzdnpe
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796370558-400268
X-HE-Meta: U2FsdGVkX1/snYVWgLzNrJunfJ2oME0cEfPchC1HrjEkY2sBdK8h/DlbwuyNXVN+sMdv3gi+n8Jtch3ExPlK9sPhe1yX1vKsyNZxkyQtQ/JVmtNs5gkEHeJlSkb7SIr8LbyWvOFpa8fv8lrkoBmvaKMGJ8prrXtO7MhkNRHjdQV1SC40FcwgSfiSNM25QX03YWmc8Uzhukc5LBkn3TqpAJuIREr6q3AhBLWTb1LxrLMPre5zXAm/YvY0UFDq5fyXFkkZjK/YrL8Xf8I7dId/FszwKVkmTfztaxQ/ZeyZ5T39y1qlIAvumWtdWE/OcmOggLtrvquuNZk3NPNIapMnoGPvadYWHMlZ3K71gimzMO9gS7+l+S5oSH7IaHUvGsHfqcu2Ks/4bG4Eb4uUPFN0OsrvjfdnAIeD4IRNXvy6XeTe2nji2eiBdvQrCD4rq5KvQOCVo9WGCGq54EX2X2i9RXpR+3neqyLlHbmlRUtAN6YocuB2l0oi01lbHNoTEaE537n+t8gm0iY3AMYAnT+N4iNvHAXN/0rK4dKnuhSCQrqCuDfxfPnNmIJcK6eJ6GAJNLV2GOScuAi+0Y9GZ67ieyNYpBacfxtg7lEjtnilo1YuS2XZAc4k3dpKttZFEfuq3SIottJUaI4M9fAQxshd4XR3J67zzQWzKlHkk67y3LoCbswF+hh8Kh1ludJe3rUyWN9p6QotKUeFFahcXo8t8jdjl40/+ECSCmpqofKfOmhPtEKuOR/63tfgIx7GArSwEe06fqChzIrqjHttssjMaudsPeel4rZ6u4Ad802jkx6BPoofob4jdFosNDw6W8epBA5ghVm1g50Cs9UdCsVaYmb5WtGfiioGbPBlwQy8FQY1QpsVC9DH5T6Lx+UEkyPBVHDjJrXp6l+vAfiz5H2O2asL+sD4o6VvuC4pPJIB7p/i0OXAin35nbzXh7cjDF4LOmRojzp05FMWVFFNCgb
 PeyG7F9H
 KmuXgRqEY08J5gKE2LqPOYqQIvg6VdDNjchiHB7k0bE1YsEOnasVknMm6OBu9wrBaoNFXPtHgY7LQ3AOR/sTx2rNzJcXGLQ502INzMECoRJFQnKOVVUMiLLlFUv0Do538wA6XGwJS7EIMc4TsT60jjONSfWnWNfE4sdYUjx7T49w+5IGR8G+RPBDCldPqDAEfYPYWwilwZn7LbPc/hc5HlvptzW8aHWnJTP3kiekYgKzlX0ABLzupgUSyirYHfR15Ow30lphkfbFQGIXphS94AI7mLYgxiuy0pVsoza/WOrR+YbuSzIfQxdoHsnLDrP7VuZBqWfse/laIRVbqDOuliDcCbZmCFMTQ57SRepmzEIcqidp8bK/fLnGxZa0JvikRbinSBUxzv7RE/YLpHRggjSmQzYkv8gAykCv3F6RrtJbmFcOoPvJa1FpaRScxdvOnpqXKXMzFr79fNfTUW5kSU3VKvbWhBpmqZXUqqXnxmTjEolb28e+j74ZWBjErfw/6wb6rXzls6qChOHaGLRlG2OcGS9kuxOVdzM91HphR3i11Ke6RnNKCzAD1euxaWKw4V3EP6MIyNjURxK1R5qLnf+66t4Pp+nok8cbGvBCBpPaUDggmENc4eFfzvchpC64ISepmNecDX8ess/3KRbp54K16A0tf50QIyDQ8VW3vJLngZTVWA5/N8HMA3SGBNIy8QYp/pq7D/SovHZ2pbexSYOtlfmgQtUcgJpK4Dd4hgKeHLLU0s6RhdEAsnQWJHA7OhX6FB3S7nl2TVdmm2yHFNHgV60g9VmBP4y6A8SqZRrz2Nwi9jDePNOJdvmSbsnWB3AVwU+Gqn/PwQ1RrZzxaeE01TnPn9IY301ZUod0JHhUNz6ShwyNPb0nDndVp/BssPNGcR0H7FXQfEMZxFBAoASz1Bf++TsbFB5ie/uk7SNJ95ItqZr8qlR/ruX3C8kwpgSr24NjPVAm5F8h3tVWJx/Jwh3Jp
 qvZDWhQQ
 mJSbccfJHZve4NBhzlzpDOYMu8tDrztc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:11:35PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits prep context and upcoming
>   lockless caller
> --
> 
> commit a2034c75d6befdcd48b6458cbf4699dbb663c968
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: make generation page counters atomic
> >
> > No feature change, convert them to atomic so we can update them without
> > holding the LRU lock. A temporary underflow is fine: readers clamp a
> > negative value to zero, and the counters only need to be eventually
> > consistent.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Barry Song <baohua@kernel.org>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Reviewed-by: SJ Park <sj@kernel.org>
> > Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> As reported by Baoquan He on RFC [1], should this commit message state that
> this is a preparation patch and name the upcoming lockless caller
> (folio_inc_lru_refs())?

OK, I can update the commit message by a bit.

And BTW isn't it a bit too noisy for sashiko to keep reporting on really
trivial issues like this?

