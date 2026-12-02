Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D598606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LOCIxOYz
Received: by kanga.kvack.org (Postfix)
	id A628C6B0677; Wed,  2 Dec 2026 04:57:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A38EF6B0678; Wed,  2 Dec 2026 04:57:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B3316B0679; Wed,  2 Dec 2026 04:57:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5922B6B0677
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AE424140244
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:36 +0000 (UTC)
X-FDA: 85498590912.03.5BD1720
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id 34428C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:34 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=LOCIxOYz;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf22.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796205454;
	b=yJqhpk8RN/dBlcnqp0/lmqMlD8DbJsNd9vPGppy1uhl3zvoBPNeNLm1CUdchwcntOxsMtk
	NMJw/+1IOkvA7klXI9HH1JR5php1wyguqnHUUwDQPBoRYnRdozJeDiQqLMCHWSJwuySWEY
	PvJcEhCnxY5+kPJO63SjCLlL6XcRSfU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xnv2Hysu474Wmxnj8qNsBDq6g+l8xS+GTIpVNs94tSs=;
	b=ccVvEA9Y3aBiz91I6SLVKterkqyUFwwBCnrhP82vUOX70jzjfb/uRHuaBCbZD9MDXoZFTa
	v8oT0C4GwYq8tO5paMupE3aqS1I2xXXXyW1JUyEbD//s3xeDdHChzoVoGt5IudkbDsQLvB
	5fgy4csbRf9HG41gq41KsrRwtXCETeQ=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=LOCIxOYz;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf22.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26ohwC2096551
	for <linux-mm@kvack.org>; Wed, 2 Dec 2026 01:57:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xnv2Hysu474Wmxnj8qNsBDq6g+l8xS+GTIpVN
	s94tSs=; b=LOCIxOYzTeZh08PjA3vBvocs69bN4A6nk34Qn4PY1YnGpORY01xce
	O08UrJBtjIirJwJoFnXCzesickfG1nuOfT64YgJoJG4SXqKfyTiMLDDlKol+hB3q
	M+IYvunD0lSWZb//+3Z4J/WmvQkMCLlXRltfau0R9+LMRpKaxpaCXx0eNcig21do
	sTyZ+wX1hbFh7PkaJJwnUq503QwyAEZ2s6xkdYqn/imlnGjr8nBeaCe4kEqRbQhK
	0gcIirEJjda+gNglqEj8U7egGf51mwC/de4IoGZYze2Ts75BdMChKMEZXzmlpSC0
	XDKh9IGmKtG2AlMLvkue0XIAS+vq4lRjA==
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja6523n1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:57:32 -0800 (PST)
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso1607401f8f.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:57:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205451; cv=none;
        d=google.com; s=arc-20260327;
        b=HaGTWOjvWNhdnJEafHT7B74zr7pXDzEtUnYAUCdc/FBE+uww5kKsKgnhicbHhhCVz9
         +B24eq1ntFT7KAMWNaNnwZW+Y2zQbQk3xIMNM/zrg0pOXeawOPlJ6HUbsobsOEda5hNr
         PDiPdZsYGb8Gei8sD0sHL1caDlc4AiRTctphF2yHg5Iv+0IIkste3vZ0wJg38rFQQqTV
         XLDwq0QmNgHCT/kzsTP9+q2MrFIkJYAnk/WgBR5oektphSzKgVMWpKN+dLqZepleVzhL
         YNcAis1kHxDuwlOsalFQy2cwt9og4+vTpTxw93+7i959SLXpxSdqtbUmnWOM00izOCPu
         18mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=xbn92Kb8GRRV6T2FlsovWwYKYnBuuY1G4N0AroGYBA4=;
        fh=WamKQ4qb7R2qmlmO0uD41tqa52kKRLGfhfl/0UEJ3ZM=;
        b=N2YoGe49hqdqvWyflxkeJeQEdnWh6XIaoXhNwAmquJh1PZucjX3zRBVBgksinGw9gK
         uS6XNgk4tS4fDgLDeMbH+veE2Plw+ES7kyd8S2WW6BHTeAR6zsxsumLTrt8lZsWqL4/Y
         IzFFI1Burpvm0FLq1zvWID1qIEQwszvUcNsodbGaTIHqLohcGZiicemdNp48VBWK2c+O
         K9f5O2b7NhMXSnjwDF1NvEBButGpX0GW+cOWOwo5j6+d8l+KIYXHHsMYf7XOzzeZy0SS
         s58BIhlDh1B8JMSFWjx+2xQEm4aeRn+dRY4nrawll/mW3eMUykZi6vn0Ogev8UjaU1lM
         urIQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205451; x=1796810251;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbn92Kb8GRRV6T2FlsovWwYKYnBuuY1G4N0AroGYBA4=;
        b=MnpLC/K5jkWoXKGDC88GrtBhIU6l2gy5Vv0zv6b2gGK97G/6/bqWxe9uMq5w0e/ux2
         EdGjWHXvBkw0qIJHnbmqx0Q76MvfSrzx7UFNqfpREzm9iUVk/mDk2FcqhUqkhJgVhXzm
         fHH3VU9RpkHWG1E583SY1p395easWQVlnhnmx6caQxy7Wwv636fsTqDBfoty36eo0Qkg
         95to9IS9YWaLJFruDETXTyQsk9GW4TjHm0tPPFkh2X6Au5X5e7oW2fVLTbw04nRursov
         UKrISkTanB98Bx+sil+3ZKq7TWjV3WNrdv5s9o6SJHD2506MgF1CIBuxl0VgjhwZharc
         w05w==
X-Forwarded-Encrypted: i=1; AL+hErH7pyWb7ha3NYD2DuIBi1PLDkM0eSkPYlpwZfpVY4DtfvIT7tCxm18eot9n8NIZKpGmTdwJw9HF2w==@kvack.org
X-Gm-Message-State: APuU4Z81Eoha7j5wZd1dXmjtBKXhd37HX8f7JSIRgguWFtphMPvwnYZy
	r+pybzR/975jhYXUBZCeE2/+O0Q1trlxBhLh45nXEZ+nbTIFTRepHaElA4HQ1Vt+9wx0AlUoHpx
	oXafH6z8A9wV3My5zFU7/PXYY6WeE3i16LiqddM+M7EcM0kwb+y2+KgCmSB6iIf22TYAVGfLhq6
	/psjlBDxILEjgVanVveQ1tMExE0SpNxgkHpBOCcMY=
X-Gm-Gg: AZFdTZcZDXpGyrxS9azDgeC/kJLuE+rdf3TwZ4pBxHY1Cif8EeORjEDSCI9KmucrqiF
	lG58oqWUxGA0+e7d5/k8fmd+CMJ4j3Baf1UaWM85kOzUkRsmKvnQxP4NAB+YtPUghq995CQYz/J
	horvNl3Hm6l7JWek+jdCMfSSqHW9377wK14dyiFP/syxmp04NtNY4LdhYQeSRF8kvCgbW1wx+0X
	In2RN2umkdV8vZ9MQ==
X-Received: by 2002:a05:6000:250e:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4abb4b86685mr75782463f8f.21.1796205451380;
        Wed, 02 Dec 2026 01:57:31 -0800 (PST)
X-Received: by 2002:a05:6402:c88e:20b0:6bb:d63d:e31b with SMTP id
 4fb4d7f45d1cf-6bbd63de54dmr6074294a12.8.1796205000044; Wed, 02 Dec 2026
 01:50:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
In-Reply-To: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 10:49:47 +0100
X-Gm-Features: Aa3M54qms3FZ5VPwhOkPj1sSaqG1N6KLpL_aYTXIejHBDgp5DDTmNWZuPOYkPOI
Message-ID: <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Yosry Ahmed <yosry@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1UhnY1lp9hGf
 W6N8PU7d5JUfa2yfks67jJ+F47tdmJ7GE6uvcSsFaKwr9RgbXTmpiBn0reheBeUFj4hsrW+oW2X
 1BNaHu57pTW7qrZcm87BT4EdaSvjatQcdBwehJdUl4Zh7M5yrSx1Mv59UGSAtFyx4l4XWSOsTs3
 b8Bk7fgcX+MXd9R1KEvYYTOQ03zR7uH8ZVNrJ+NNgeBlSD3KUv1SjDcKvXbZtpq0LjyedsHcwUa
 IVqJ7ax5Pc63HNt3wT2VnvoRk0G9KhbLREiChFGf1c8p1A/ly6nsPu5OPnjwG+e2ugs4r/Cc9Xu
 BDxe0Y4zHpuNC60ni171j71Y/G8VwOvGWNCDEXfS5oNXZU6vyGLK7RLFYj+ioSGpQGldSoows1k
 h5Aa3dg0zyxzq3tkxWK7OfPn1k7pNzVLGOwj4SEkPAFaSG5FakiaPVU9zvR4r8tNn0IVdWaFR9/
 4PB04XRXVVGhHTXU/8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/9xvrX002++V
 0hrbGiVijZ1qVn0m6Yv8r5xJNZFZyJxgDWlVciuMNiSm3phUlYjtU5/qRjlog0jPhvxm4uk3e3L
 6Ydi/SGcPcAFLv5lc5tdUj4SZ4oz/2E=
X-Proofpoint-GUID: NhI27G8aRlhMEQlJOxd-DPigxxEncAG7
X-Proofpoint-ORIG-GUID: NhI27G8aRlhMEQlJOxd-DPigxxEncAG7
X-Authority-Analysis: v=2.4 cv=AbMkjHXG c=1 sm=1 tr=0 ts=6b0feb8c cx=c_pps
 a=CsXZvLRfiTx/ye2xXAwb9g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=VxisnaHVafaIRAWcx58A:9 a=QEXdDO2ut3YA:10
 a=F7q00xkr9EfWfQvbdVXI:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 34428C0009
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: k5aj74p63mz7aqqg61cf9umnfnuw3hz3
X-HE-Tag: 1796205454-581262
X-HE-Meta: U2FsdGVkX1/BO9Mzm3/RBiOBRKT8+A/iSn4YlDPAFDdvN35d9UHJS+LkS1mDr/67NanlEhgHxnuu/glpMpJA45VsTlnap316ZayAWbmLU8BqQ51ZMyVGOYprX5kaqYcxaJs78O3vdLykEoi0tz43vN4Fn+7+sDdYx5ydQ58XrbpxbWuggEiL9trUtHocvNPEvdWMmcnxze6UepsKIU6/6pST9fzwsQCasc2zIIYqmRYLwZt0FLX0y2+ofCoKSXc00/dlbkQlVJfPIiLHQ3DUpo69jmLuWY+WVLgw77Cg/Q3ZwX3XpJY7lcRDhn9tpedGUL9y91t9046zXwkoawkrG25k4ZkfHh8LhfYrrvbQQO4FlTNp6pdUHqLK+V+LqMfPsCMPfqhcCB2ZbBykNSrEAaLWqWzevnCMJtrsRgK0/kFnpYMFDCAvuDeMQrBsrtgF/NSArmrBfCqmGByHhR9h1MXOXk+NUCgIoRVoR42Un6Iu7Mr6PdG/AJbCtG9t5TFBa4kquxHmilRAFsQq6hsIRdrCfy+A2LQAilPnvRoyv6dPNpnCFMtfT9+gUtm0bDGoN8YvPEgWR2hM+yVCgS0YFVDrFV+0/q2JvUT4ScqrPfJuCGUujefM5j5WZdp+o578i0t1ImzMr7I9SZObBINPF05Ct6KFzngqBi1tSd7al7RUSOvaeDjqtViwgmtU85iLHl5G95DFBXq2eRV/JsRwrR0tA8JTewW7UCxjS0jbxkyJtuNndATyKydW+yVrRspWou+azNCUCD5YMHZ65IKNxuEprAjjNesAeCY7x4LWq+OisoQpK5b8pb2BM8GzPp2bbYltVL1YtyO23gwqZa5PdN5dzqwPoXBYODq3CiUGh0C73CpJ6mUe4fkKx7WD6pyhj1vSXQDolDjLTpvAT9o/LocY0dtY2dxJA26YjXxBrDYc2mBensdEXZKto91VGUlctCQs8gbqnJG4DCeYdU+
 rJYrwKPC
 WqRz+BUj+87OO5EC+y0rJRVBvLLO5qFB/Gf4XlSn5+GCsATB8HKlv4pzX53VoUJCcLAO3TN8e2tFfFwYNsq33a07N8OsrTZPnARZmw2Oa22X4poaA1tTwE6a00ot3J9OAydZsk051HE7PwswPaRrtLPPD4X8FCVSkjC0u6riFGCvgmB8Cdd9hYm+JglKqIrRFVtGaSC+k0oq2yoMj8+UVbzvf1YLmqBO/JQEhX+JdNCuNLXwCgv+CzSHqO1gZcnnnsEYT2bxn/huW2grA6YbztMvNPaJqlooMDy27Ms48GI27MoMbAeLpnpFFsrY3oHKYiB2AbZPpmBhc1kRkaMZ3em2mxMykVSJx7ftSVb5jSCRXadvpeRPhnA6wI+BsE5wxLTWOQjGyVPfdYPjVWMKI5pdMLSAaUJYOQhFXonF7n5boGsUcOTjxIJ1HAme1yHCyM855iXYEhfNZv8aQEEk4gTbgb0b1muQNvDBoO1qW86TVZd61oUZey1fVFj4lSD5OWhq3rAAHR+EWHCudIDP6e3WK6/+8tkx+XJ4l91qeFgw0buK21VhcBQVla5abNRXi5nXueP0JJCvqOB2hSmUtfeKXD05bmgpid7U+WC5+Gups/ZwFmlqfsHKcSz3RpwHEZ+6gW9RS08YFWrDvDJoWwAGvMlqRX27TisyEYaBfjedWai3enWNW+uHC3+iEnv0NEOqW3nV+LOPBPBb1TLuhzpCdp9Ecnz7SKVUa1xfDyqrnrPk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> >
> On Tue, Dec 1, 2026 at 10:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
wrote:
> > >
> > > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > > "shadow" (the eviction cookie) in the swap slot so that a later swap-=
in
> > > can be recognised as a refault and, if the refault distance is short
> > > enough, the page can be re-activated. This is how anon workingset/ref=
ault
> > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > workingset detection for anonymous LRU").
> > >
> > > zswap writeback breaks this in two independent ways:
> > >
> > >   - Over-count at writeback: the shrinker allocates a buffer folio in=
 the
> > >     swap cache, and the allocation path counts that folio as a refaul=
t.
> > >
> > >   - Lost eviction cookie at reclaim: adding the buffer to the swap ca=
che
> > >     overwrites the slot's shadow, so the original cookie is lost; whe=
n the
> > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is m=
inted
> > >     in its place.
> > >
> > > This series preserves the shadow within zswap itself, without any new
> > > swap-table or swap-slot state. At writeback, instead of erasing the f=
reed
> > > zswap entry, the captured shadow is parked in the zswap tree in its p=
lace,
> > > so it outlives the writeback buffer folio.
> > >
> > > Finally, the refault evaluation is moved out of the swap-cache alloca=
tor
> > > into the swap-in callers, so allocating the writeback buffer is no lo=
nger
> > > miscounted as a refault.
> >
> > I admittedly did not look at the individual patches yet, but this
> > seems to be too invasive. I also wonder how this would interact with
> > incoming vswap and swap tiering work. Seems like it would become a
> > generic problem whenever we need to move a page between swap tiers, we
> > have to allocate a folio in the swap cache, but we want to keep the
> > shadow intact and avoid reactivation.
>
> I feel it is too invasive as well.
>
> >
> > Seems like both problems can be fixed if we can teach the swap cache
> > about a folio being added for paths other than swapin? Patch 1 reads
>
> I am actually thinking the opposite. How about we avoid loading into
> the swap cache if it is not a page fault? The swap cache's folio
> loading assumes it is for a page fault; there are other counter side
> effects as well as shadows. If we keep it that way. During writeback,
> let zswap load into a folio, mark the zswap entry as writing back, and
> submit it to the block layer. Then when the io completes. There are
> two case. If there is no page fault for this entry, free the zswap
> entry and you are done. If a page fault occurs, the page fault handler
> can notice this zswap entry is writing back. Serve the swap cache
> normally by installing a new folio into the swap cache, but don't
> delete the zswap entry until the writeback completion callback. The
> data on the block device is outdated (useless).
> Do I miss any race condition with this approach?
>
> This fits into my original design where the swap cache is the top
> half, tightly coupled to the user page fault. Moving data between
> backends is at the bottom half of the swap entry.

Nothing seems to prevent your approach: the races we (my llm and I,
mostly my llm tbh) found (the slot freed and reused while the write is
still in flight, a second write to the same slot after a fault,
load/invalidate freeing an entry under writeback,  swapoff waiting for
in-flight writes) can all be fixed.

But wouldn't that defeat the purpose of the swap cache as the
synchronization layer? We would have to reimplement that
synchronization inside zswap.

Thanks,

Alex

>
> Chris
>
> > like it does this, but seems like we still need patch 3 to keep the
> > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > refault out of the swap cache but kept allocating a new shadow?
> >
> > I wonder if both problems can be tackled at once if we handle this
> > within the swap cache, and if the implementation would be simpler.
>

