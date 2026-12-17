Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C77D6606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ilrKO1uK
Received: by kanga.kvack.org (Postfix)
	id 6DE7A6B05E7; Thu, 17 Dec 2026 13:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68EFE6B05E9; Thu, 17 Dec 2026 13:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 556EC6B05EA; Thu, 17 Dec 2026 13:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 313366B05E7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:15:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9FD2B80402
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:15:54 +0000 (UTC)
X-FDA: 85554278628.06.4D67EC0
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1274A20004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:15:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=ilrKO1uK;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf13.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797531352;
	b=5Q+arn7HKbWopMsOXhwIt+tPhqV4K/96OvxcU+LkwsZ6KZDokRz4IbY10UyxS4Qc7+V8cm
	QCPuOyCc2diHKaSFz4jFjevFaAh5+U+qIrYYAjYFFmKP9YxthJzercyBSUUtIBlaZD3jiM
	nprs/iaBp0WJkwmoM7OHY9/lXEVBk6k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RqZIkDNV1xsqtQOPXWFvm/N7Dt1C/IyYlXTotB7N0RI=;
	b=pLblgFoFmEzCkmDl4M0f4gT/0o+9ci8fjKeqPU7gSDDVM6jnuzOShT7QJsAVG5fP4etuRu
	VXJt0asiYqJe/ZY3SUWBmHeFWb6xiJEFQ0saQ2K4eCzFsCWE92inKo4FKoxH8vGo0YiPje
	0Py4UPUrt/FqRHCZdKKkMvcaucIbmEw=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=ilrKO1uK;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf13.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com"
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4Pnh1135356
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:15:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RqZIkDNV1xsqtQOPXWFvm/N7Dt1C/IyYlXTot
	B7N0RI=; b=ilrKO1uKvVBduxu/baImhrbSfFzW+kIdP6Czz0xkqtDw7NQ30l5O/
	YPV+6cWDrFH+oHYDFCgxHCcJLR9uY2aXDbMPYPOwqw4l08w3SspK1fDPdORquww7
	v9fHkryiwskCRWic9keFryZyjmzbumVAr+j4WOrkXhRBW88N3vaHM9rC5aRmyTu0
	AFD0SUpGB0Kogo3UI5zfOsOXYpSSAvtjLeiCji0uKgI+I1xOmMdTTLRrzufuV0A0
	xqQIY4+U4+E4h7Dx6tWyQFQ6ENoseWNE9gwq0Bs9uNYzcZw5ezYRU00bxtzo6Xzl
	xrnLFTQLFH4D+MMKTzezfwo2HwRPBdIag==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkyav03ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:15:50 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb766so904401a12.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531349; cv=none;
        d=google.com; s=arc-20260327;
        b=N7w119ZkczWSqhQxia/kgLJm+Y5b/I9Zqs+1BRqHwJ8puAcxV1MVo+3sfQr4LP7EU3
         mbxM1WKJp9oSZIh+pV3LmhUxtfcrC6dfz4R83FCZPdhqr6/KEL4ojvBBhK2rsS5ZzN4g
         OQHD/hQTuEdUXpNt9xdR6beAmZ0/+LXLWUXu5jg3mIsl6C6GvD7Uap7HqUluxKtTVeHl
         6ZtfhQ6guE6a4WIL4ttBG0APmj8C5M9IcdciZltFg+RbQI+Sx2anWF6QhpWfc//7cxf1
         igHOlIaLl5wZ1oGi5yzrmUG1mkVHbAwSGuU3Hm/EySxU7O1R+gu+ZXnhz+Lx4vyGqSNc
         6UlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=nWi/WwbwUqq2Dms4JozDUJpFEwBsH1OiCFtRqdsocvI=;
        fh=ED4xFH8PhT+G8sgYOj+RgM8UE0jwMdCuMRMRCdOJfjU=;
        b=i5VRUk2itXXhgv2rrSnjNrOBH/0JinK2nmXXwCo+vJ3PyM1E4v3KrEShf3Sbu/U2Bd
         QnTmRaqQJUHegKZmnH5rkm3jY8NVV+ZOOqf7rqlpGIRcc9BpTGaOxQ7uQ6ciIir8idaA
         GckXCFxqGuutxC4UVhI6mTyyFYVpimVgpRqKn1W/gJyIjJAKR3Z+tcnqvVHAbSPL4pyE
         Wge2YXc2glIicrD4zO182KQqfw3PpIziwyh418Cdi4KstBzndrYN8jiwY0qgTa/8qChk
         WyJxa2BhF2eT4kz9+p/GEEhFX2suUE04pMOe5KZtjgnPI2Gq/izU059jWx1TqiY1LKcv
         flRg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531349; x=1798136149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWi/WwbwUqq2Dms4JozDUJpFEwBsH1OiCFtRqdsocvI=;
        b=I1/GJTPkWYToHP8c7WbeEI9n6UnltMoX48jFecVilbIy5TI0ST8Z/Z4kvKCzoCXQPz
         GeVKgPRS4850WjxctwwNtPax7K9mSiKR0RrBQwD6cRfmuv8ahVKFn69LmlApVYmjpadL
         JYHvmqZIc6xQg8sgFNqGPiky+apP+WnO9EekUzukN5ku1SQDOYIC7+mWPSsw0KkaJ82/
         DOBhR7x0PXgmHGorGr5v+2be+TqmfHYrBcvSYdTW4Xro6pSjiHLwu3qo3nGLqWPDjjTe
         xXiBG7KpNx6kyLhZSTxTKOogqWbWZa812HH86CDsAojJPvYUEwEdPtuZAA7qfXFHLqie
         0zHQ==
X-Forwarded-Encrypted: i=1; AL+hErFnOMwsT/4e3cW1OL+ZowUC+AkgjHWWa5ecVE8ikgi8bDF0ZXEDoOVv4M7w8Ym3nDhAVC0LLlSGaw==@kvack.org
X-Gm-Message-State: AB4q+uHzKhwsWm064KGk1gzjtUKc+MoaQzt+2I8nRA5V/+2f0sEVfDWg
	yEFaOuxdetimnVYYF7SHChCkKfNEXb9BWTsSS3tReOKMz9GWfxt+/IjVce19d5jpE2jGN1qVd5J
	MJFz2fv48MokGaUE1AZE1sszCkzpaJtErGOWVYy8EkBFJ/Ta/JtCc7LNVusHrNKXAfC7MGvATcn
	9tMCN3s65okzRI3cIUdYt1C4BK/w==
X-Gm-Gg: AZFdTZeVHlCVWb6FRZ3Fn8x9YXaEPPzG9y2GStKEpwadsBqi3fCJbYJkQbgzenqUw8K
	9iVGh71pa+sLrGHpXFrEOdPr5IyRGOPsdwmSz94/+gITS6p8nCgBB8QMMlKxGKSyt7+oSZs6Qrf
	SsZVknjm4xSWwKoLTQX8THRAAdHzznOBEozYdWDlvTRVFKR7HaFMrnRqdy1n+NOawVWcmSbGlrR
	lGVmqPMIczMinRv/LkSy3HVEhnr
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr1703707a12.7.1797531349249;
        Thu, 17 Dec 2026 10:15:49 -0800 (PST)
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd0dmr1703592a12.7.1797531345884; Thu, 17 Dec 2026
 10:15:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org> <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
 <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
In-Reply-To: <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 19:15:34 +0100
X-Gm-Features: Aa3M54o9iJWO5di-Eb9wszMacTNlttUq6cj3cRP53vAZFPOvcXkVDzKBjPNzTD4
Message-ID: <CAEmasaXmS+Pv35-giW6nvQv3aQ4A+mjXz_AbQYVaH9zy0V1mDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
        Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
        Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
        Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Usama Arif <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: cs2pPaEwIWU2Hf16nM-SUt9zWLEXjNX5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX8XUPZ6s90WtQ
 Bn4ZVzhiZeY74hYmJleGi9giVbnyksM7TnXrWBYbP6g1ZyPyPSv84dorB08hDdrEPlesOkbvFF+
 CD/hi6L1PeoYCVSKB2Q/Mg5o13H+7b0bYxf8tnYvhTolpBTcDAqre6reBb96L7Nhw3Smt5nAJOk
 rHlNBrNXHJgV6Yz+NIY7eN2MPOizYFkfRi2XZoFmxCyv/uFpHM43dKH9iZmnbTgHrlUmSVTMnb8
 1OVnn3tDKe9DfkPHq/FTb9Rtqn0/FH4WbtfkE0L4WNSEVuPVttNB27Uw4VdNvGj7dEjezwWK62A
 L3S1iUC1D5TmYO5BdBCY3wmtOCTa4oLGEB/sQKs5mTGuudw8f7CPrwQHDqPJQ0J78TYxFaqt3NB
 PY+vDu2SOwDB8/ggfMp6BrFUgaSfmRB3fMn4+fiD8tckBkICB3bvL4nxHHxc4M5Znl4Irzy4WZs
 V+GRF+h31Mo2i8z+Gfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX6EVxuSSU0DLl
 VMdgv0VJyn4A56g412wQv36gT+/kH3hD1uDQVF33Ce9KuxcaKM7YFrix3JbbkrvkPxnB/nxk1C2
 1iFgwjUJ5JEs7xUo2jO7PtsvLhyAKxQ=
X-Proofpoint-GUID: cs2pPaEwIWU2Hf16nM-SUt9zWLEXjNX5
X-Authority-Analysis: v=2.4 cv=APblVvzv c=1 sm=1 tr=0 ts=6b2426d6 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=pGLkceISAAAA:8 a=VabnemYjAAAA:8 a=VwQbUJbxAAAA:8 a=dRL8G1bYXlyfdf5bYFAA:9
 a=QEXdDO2ut3YA:10 a=j5kO0B45gQVIxiUYEfTy:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Stat-Signature: sw9x6cpn3kok1eg153uj6ogmos1ubo8f
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1274A20004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797531351-496991
X-HE-Meta: U2FsdGVkX19XIUsL57LBc/NaiPYgFrp5tYeiI7iyMoAY5fL1JI5GA+QGPKVd5ghAm0tTNGXBq4SCQo4cLulV9KkGGRvgrMFjA7qTrki81Zlaq2HWcH0QG7rDr1dXsgVSxMFh1HNzMQk8cIFoRsfBsNVNArTczrl2IGHUJNp1Vgv/EAeA7b7+jPpaUKbF5upI/Yhj8RA0k/Y5+Bmi2Zo08jT7OMFGBp7o4KNuQsKHhF/uwtcb8nT2pHUtuFJDnDI5k8WWebG2xgRDkuHT2Zcw4OelwTTC115w9CHDf8vRsOfz8/RLkBZCp505eLKFfhfN3K6hujKTbsZ+JhnQx5hNNicC3Ht3MgKIm9fe3bq/Wj2sP0pWhqZwJ/2TMjqDYMO28sEPKGZ79wDXkaV+IrcOGk+OLZ06iG/8CMvn2bDFsgp0ZUlnYemfz+kLC78zIeb5BlA6fCVcqLQraOhSbV6YlxXS9C+NGelo4KeZJK8OCdhHAMVqxSoEmzl+pEffMemXlCnkudN6uW2olVtYhj66dlcmTQ2+r1oKeQgUiRlElmeRvUWlA5xatPhQR+md6+bQ3Ym2V2u3KPd+txMmss9GgVDmLRmgfjEylOqRToaR2nWMwcBGvfDUGGbId6nkIU9RGHOdapBBDQcAm/FQX3s301vDY2dgPcRY2+120ZbGs0SGyQWFxQeXcsQppG/19w2QyS8fagFKlrpghvZV6Rb6Nu2KeZEbY8ybFB4+6xrHLKS2BsdWcK2PXBv4iiqv4+ze/TwwlBnHUxXFs3uYXbfVL1DkRW55xKMsBi7ulKDTCBYvToZcIop97xGusTqvCZ83iGfnUEoIxhkG4cigEyJ8tRKBehVidWM86Y+YKQZlehTmS8UTMb3nZTbG+vrILt+eDCMGhXo6QQlnXzWQZy3OxdUm9BdKEn/hx/osB/Oixae/DlxOREufMkvtSO67UuKW9Ui04+/1Q4rrj3XVAOO
 aapS+UIJ
 hlx9zN4ewOQVGDtOj6IShVIyti3khfj+4Ys0WKAvEn7WBl6P6u1dlmt6Z3S2+miLOv3Qqqt9SgN5xz12AD4/OrCXrCiRZG2pja6DOLiN1jNhJQnHBYSqx6AaXqh7rUfhdaLzen0Uz8tX2oQvHmDQBJT8HrL4rLlIfyM5SL0kRVCYeg3e4LobKwcbRennTUj7UrLNoOCmLT28DcqsCCC4JpIs1RZUubFLC3hS8jJwuuicqzi3Knzcf3Cg+vrZwPeT2Sb1Y5m/sev/Yp27gz/LPuKi93PoCEng5/I8A6SsFDcn3wpyA+XZy8IuvbWX/ZECp6zmaYtp3K87on1rxM/RCp893lGzIQ2T/uXZ9fZB/qermC6Mi8CEsWjCOsph02PjlfbhyWZIdIZBS+wTt79b+v7WvL8xAHHgtwGidIx7VJzl/6H2F8HmaCy0sTnxKLHFjICc8DZUe9imjOZ6mMmX0xfgwGpfT9BYUyuOdhLG6QiPjwHdqFlEYVknRrodZUrw8lQH1g72K0FOQ+SSjvYX14wzhxwXdCAkqeGzgfX4f7G2z61rw6yoJEJvhlJ5MBNlgMhELSsqSWqGWPcS4dsggXviKwejGq4CUFdIdprKbpwCKEiQIWjWhvT+NwTUFfkbFHeq/QZUioir6gXsBs8lnDIHCmWi73ZpVgCwYfxyKEku35uaG3E9KdoTPrhuCXA5G06ZxGVrY+KzNqhdxxLNqQ/gvtcubyFE3TI6ZsxsB2GRE6nXNB8GrAm1IVg32CAedZhsLHeM2ym1qX2NK6FlbZLrX1Rk1eoE3L4fCW0PqjuTNqpDiCuFhiAwCrxZxF9unMIzj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

On Tue, Dec 15, 2026 at 7:20=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> >
> On Mon, Dec 14, 2026 at 2:59=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.c=
om> wrote:
> >
> > On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> > >
> > > >
> > > On 12/11/26 15:15, Alexandre Ghiti wrote:
> > > > A zswap writeback buffer displaces the swap slot's workingset shado=
w, and
> > > > a new shadow is minted when the buffer is freed, at writeback compl=
etion,
> > > > or by reclaim if the completion could not free it. The slot then lo=
oks
> > > > recently evicted while it holds cold data, which is why it was writ=
ten
> > > > back.
> > > >
> > > > Keep the displaced shadow in the buffer's folio->index field, which
> > > > nothing uses while the folio sits in the swap cache unmapped: it ha=
s no
> > > > ->mapping, and its swap entry lives in ->swap. When the folio leave=
s the
> > > > swap cache, give that shadow back to the slot instead of minting a =
new
> > > > one.
> > > >
> > > > But folio->index of an unmapped swap cache folio is not always free=
: a
> > > > folio shmem swapped out keeps its file offset there. So use a tag on
> > > > bit 63 of folio->index, which a shmem file offset cannot reach on
> > > > 64-bit. To make room for the tag without reserving a bit of the sha=
dow,
> > > > i.e. without requiring that its bit 63 is never set, store the shad=
ow
> > > > shifted right by one: as an xarray value, its bit 0 is always set, =
so
> > > > dropping it loses nothing.
> > >
> > > Yuck, abusing ->index this way is really disgusting.
>
> Which is also why I did post this years ago :P
>
> > Ok so what's your take on this issue:
> >
> > - should I find another way to use ->index?
> > - should I use the zswap tree to store the shadow (cf previous versions=
)?
> > - should I wait for vswap (but even there, after discussion with Nhat,
> > the issue is not easily solved)?
> > - should I give up the shadow of a written back folio? I mean instead
> > of minting a new shadow when the folio is freed (as is currently
> > done), just leave the slot without a shadow, so that the refault of a
> > written back folio is still counted but never activates it.
> > - any other solution?
>
> Just a idea, can we give folio->index a real value when it belongs to
> swap cache mapping? We call them mappingless now, and we have
> folio_mapping -> swap_address_space, make total sense to me that they
> have a real offset pointing to where they are within that mapping
> (swap mapping here), just like what we are doing with folios in actual
> VMA mapping / File mapping. And no more magic bits, actually we don't
> need magic bit to begin with, when the folio is actually installed, it
> will have to reset the offset, right?

The catch is that some page cache code reads folio->index before
taking the folio lock (see find_lock_entries()), so the swap cache
cannot take control of ->index easily. But I'm looking into it, trying
to check the current lockless readers and prevent new ones in the
future, I'll get back (I still think ->index is a good solution if we
can get rid of shmem/32bit oddities :)).

Thanks,

Alex

