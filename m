Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDD04606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BJe6NLs6
Received: by kanga.kvack.org (Postfix)
	id 0A50D6B0647; Wed,  2 Dec 2026 04:26:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07C5E6B064B; Wed,  2 Dec 2026 04:26:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EADF66B064C; Wed,  2 Dec 2026 04:26:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C57536B0647
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:26:06 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 57E3E1C2836
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:26:06 +0000 (UTC)
X-FDA: 85498511532.29.765ECED
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf19.hostedemail.com (Postfix) with ESMTP id CA3241A0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:26:03 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=BJe6NLs6;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796203564;
	b=NDdP38WP2p1nNEj/UiLZ8WNwYf3L5KA60m0KqgiVjf2ozrTvmDGvFpek56ej0lIJwEsXe+
	Dtz3i8E+guxjuRdK5YoP6pcFEXSXze5bCrxzxBsKunpR7jaKqTragoHgqy1HglqX+jo5Ek
	T6gGwY1FGZwUhvmoyqMpbBk4sOAmDeU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xq/QTCTMBtGBdJAvKofXD9VMp7lRhT9DzmMnjEZ5ua8=;
	b=qilqzZ7mrecvBEPmbFQznDSfG8Dh6pbPGjqqpdjutv2ybzT8TV3qVNbWmbclnPbE4Ok33m
	ECShhfo5qU9pw76xLW1Ac+01VENzObbeRGVHkbjZ46kng4ASWy95wcfEphyVe1WY3Yp76S
	NYyZhFdQEJfFp/yOKSqUdTvmCA6w4nk=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=BJe6NLs6;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf19.hostedemail.com: domain of "prvs=0796e891d0=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0796e891d0=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26q1ni1278441
	for <linux-mm@kvack.org>; Wed, 2 Dec 2026 01:26:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Xq/QTCTMBtGBdJAvKofXD9VMp7lRhT9DzmMnj
	EZ5ua8=; b=BJe6NLs6IkPTxe1G4yxsqyCd+wmZqU4gZdgYpycpp4KFxmRdqmyhN
	v2F5Dh4l15jxvqncMpLY2fmRPIu/vRdwwxHYy8gd2JduesdqQZur/z368hejDvbX
	+FnPOaWRl1wuWRKvo/X5o2VOGFx4vCN/MMwEXmquirj7Yb2CcOARGB/Nlbg6ujB6
	aBXL/qgpDzC7Fs2dnN5Rkv5jWz1b1Ika0ekav/i49fO7DUHJmJYZsPzMON9R3xYj
	mf49i0skbjBk10K8JteLJ65fRUDFpzWJOzZ+AdNN4ivBFq1La1ejPjRG0nm2tCK0
	eul5U6OL0Rj/G9qpvtUd+P0viniHstqUg==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9x5byyr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:26:02 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6a615ab0c06so14341083a12.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203561; cv=none;
        d=google.com; s=arc-20260327;
        b=kYDUSSHDSaFMiJYQwYVoDrYVnGDKXb4shRTM9uQR5NAQIuqTBpWjo/hBuBa3U3SKcA
         K2UBbNB7TTFbOUuqVJ6Zb+WjRHHTz055qh8kojT3Z629xJ6cHozHSfjqLX8dkxKubgay
         bvkw7IrYX66KUFtCd4bzRRyKy3rEpUXyHtEAWVxY6okg37UBCXcxf0zG+oLbpiOJr2z4
         OuNZCFJIJBz/c5ZbStD5UjZiGAh8optYltLdYAbFH9Y0lMmHraKXvdYu26xAmOe98vha
         dthxyvN7MjMxdGHACyIuVdWt0ip2lH8KZ+JdzvXwPkZ+27RgToWzFrM4ac2Gp3ABH5F2
         iKBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=GmkwY8SbpYY0Zja0gc9z2Haw70klq6bzHbUPmsu7RmM=;
        fh=TgarAHD7a7vCRjhHks3iKaWz5qYZE72h2UAyi+Lxy/A=;
        b=JH4XTaMg4VeElAcT3UX3UtSB/6uLxuUIJzDHV/PwwwOBm39Qdw2Pv3tK1236dN/s+b
         83zR0zt5QpPfW4STfwICtbtt5qHZ87k2g8Jp9xnBIpWF1K+mRUtU5tqMHmNf6I2tHsEB
         8+sz5xzD1kEX7HZyIeb83M/A4JsQDOW/nH/hXS6usN3rkpGAHnFbvgj9pFXJoRqwoTdt
         +vj/mpg3nAh2SYpYM1Bes6P75eXM4lL5IagIN/795b3FHFbb87wUUpJ6rDlSQtPM9zSK
         7Lw1P46VxONp9rCH1eV5MwuFwRCvI7rghjFWqopaAhdAGTDAU4ymXnK9jpVV+E5VSkvM
         +AmA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203561; x=1796808361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmkwY8SbpYY0Zja0gc9z2Haw70klq6bzHbUPmsu7RmM=;
        b=cM0YNvyRbEKgmrrwZq7zSsIImG35LVx2GEjy9KYzuUlakeYnhzxJzrsXkPIbBqt9FV
         oLAWx5osjEN0zVs1x21+BV7LShMtNZZm91gVSl969q+6CBgHIFHg6cvm4TS+H10wGzOE
         vlmS1PWtosbq2K3xcubMrkUSxcm8qTXFPwfLeI1NqSW29CrpUasFjZDs3peMvAvOCPJq
         xJfe9JcbOEo0TfTFObTtNqm+UW5ZeZEnNE2eSSwUbtAJki7As6gXLsy7EThR5hBPLoOX
         6oNtv9ZMmcbjwrDXHKZ9uTSR9KaTgCrEkIZW+/NQtMYrfnyhJu6TSO6eydd7lXM4GoKS
         r/SA==
X-Forwarded-Encrypted: i=1; AL+hErF4dPye6pAQw/Mmzlm4pICzcz40FZlwjdJUVgvd9ioLZ2B9fwUXJ1dvqL/cPsSG9r6okD4qKiWWjw==@kvack.org
X-Gm-Message-State: APuU4Z/dZBoe/7iNOYj6WaojRqn/Wt0uNy5zfVrQr7FL1H4h3j80eqQw
	QhIhtGJWCugpgVA7T0u6fNntbqWvFuWVP+dW1Q9QhUrnwy05Ol4N48M7cfPy0TfL3ewbbuVYN+d
	krnkoN25Me6ZOKC1Og8wqxBW5CzqScLVAfDjKao76B7fhH1IY8h4HwfGf2V1LOQnuAjsKHWIgZJ
	LzQZMMARWm2qgj1YUC/ED8lnDGCA==
X-Gm-Gg: AZFdTZfxv+amXtN8zwlk2VklDxOSVvCx5oRbVYTKPbp35oqmiwJ5JmeV/EsTT+uqSDB
	ID9SulZbnr30rr3sZFEVxVfKq0wU22UlhfVIiwHyjAvzNojAYIrnBC//pDUDiC/v9ejmRzuHMSa
	tUkgLc5AKe/XQbCpJwdksxVQisBczNHqZur8DyKGQcWdADquqcmUoOS+SCE9x+ztea+4zDWQVTb
	EMAB8l5AA2LhCEyJg==
X-Received: by 2002:a05:6402:1ec9:b0:6ba:38c1:57e7 with SMTP id 4fb4d7f45d1cf-6ba38c16228mr27508350a12.24.1796203561432;
        Wed, 02 Dec 2026 01:26:01 -0800 (PST)
X-Received: by 2002:a05:6402:1ec9:b0:6ba:38c1:57e7 with SMTP id
 4fb4d7f45d1cf-6ba38c16228mr27508314a12.24.1796203560939; Wed, 02 Dec 2026
 01:26:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com> <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
In-Reply-To: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 10:25:49 +0100
X-Gm-Features: Aa3M54rweSi8Wube25rV1GydChAM3ZnlfOt131BDH_tw8AtmBCYE3LxZstuK3Kc
Message-ID: <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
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
X-Proofpoint-GUID: fPAwHo65oF28SmiVo1mfscsXigArccN8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX6heJtbp4H2u+
 +hUDaBMoFp4qffv+lBulFIVFLuo7B/BFsrReBc6fI2xAu10ARpA8YANCMltLAwyIv8szUEU2llx
 ypuptyfP9tA9CgfOoWLIRQ3N369JETM=
X-Proofpoint-ORIG-GUID: fPAwHo65oF28SmiVo1mfscsXigArccN8
X-Authority-Analysis: v=2.4 cv=U9sHnuru c=1 sm=1 tr=0 ts=6b0fe42a cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=kLUFpcPoxPfhWMfyzkAA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXzQTAbkssg140
 +g77LK/byosw5l+vh+lVu/4jNp9/RPVkZlR5XHRAPbXb2RZVOfxs9qoP4V41+rO0x43cb3YvbZH
 RHZKoTCSWNZVURTRduRB3ixZzX17Hn0guvIiWcAlqat/UlhLA7CVLw9TsqnjltAuXnL3j+AR6N6
 QsrwUJVcCDvCpCXlJS8mpAkoUnV8WVFiMo2VWalxjKMz6+sv4Z+larmIaOG5CobdzYAa1P+wqCI
 R3r+W9Ni5LHrrFnnO2HjGH7poHtAk8AvKIWmXHc5TPBd9eCcC/jVYrdIIiydRHzT6W/30GciiYX
 F85SyaOioPlICV97kqkcqdmXRNoEsXE7rHA8+Jtq21KfESSK43ZPBgIKYBJErPlxqpKM+jPOMLY
 DWn0dVFDrUyvSxnNhCS3LCVnaxAj4N/H/tlCknxwsSJP7VpTfo2zdoxvrRNR1a8lSCmXIpTeQsy
 OX3ceYx38fkDZUMfpKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Stat-Signature: bg5zxn59b5833x8oo8khhohcdx5k3hm5
X-Rspamd-Queue-Id: CA3241A0009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796203563-546252
X-HE-Meta: U2FsdGVkX1/MZnwQbxaTRjmTdLZOKgi4kEy99f/lDtVv26seatKAm5ezQkD55cQTz8J74KPfSGYECOkXAij/lsoiDpAi7eksUulnJspz2sVibZ+akUJupVtCvx5WGIujFsNmxvfsPZYmWH8rd13qsLIBsrdZgnWs5o72vl2wENNGKaGuXxckTOGZMTN5zJlxJGX8hP0BPcKzgGltv1qEgvbJil8W74/8IPYtNOY3CrLIznim85ahO34A5FK0JahQU584zXjEyJUKodpdoyobxHlrYO9tNfYERqCyzRHlPD6eoqY4pNKwMJbHJeuZ1A4JH+zXDkTnBWtdR4o3bnSnyKgWA/SPvuyyFEZuIq4/pewTAF0LfW8P9EtM/7Kq/s43/83YtkS4nn8/1bGcZSL02ndYhFLbEFyRd/gLBGabEbTx32p/IATA3Otbu+4Jas2EJvcWlZRxFWmXdDxuzKeReenGOiE05LjlPizRHhAO76MsmUvvN1fEG4JsGmRxiNI5ToopCBprGC8T5/hTEMeU9h6tOBSq2XtCIsp/UZd5LZc37CDR3KVhebDJsT3rhjlNYEIjZcAuLy03g9S8T0ZNi4b+ld/k9UZBah2jqdGbAcDNuz7WKlbzUMsFhjPgnzqRgwicTIocOQY90l7A9b07W/PwcSysjUmnbVeLVmuYwsZ4WN5CSXzK3buxP566+g8VpPydaagdBGaMlxWFI0CwzZCFqLHhGxfop9yKugJjXoiIghTOtfoMlkXwJVvFkkRNfnIkSX6mynQFU/1ldP97K1A1G4iRoHirYXR3TccEEk0yFCLXEjFd2ihMAWncsEWAQOFAL84j5soFtOtz77Efl55WbUdIrCWBdzKXO1TvekXLymNsoqx66jnQr8rG/8DpakdSrW1xpbVS3MiXWcBKcbJD27iH2PRyiF/qoTN/CYe+jW630bO2jAr0IPGnKcJwHC6GyLtvl7w9Qa7J13y
 Db6Jhh5c
 x+Di2ljRLQyNP7IXN5NEmBERvq5EzNVP6wb92bAPF+ltO9jDx+Xk53ai6MeHy2TWzDpQ1xWVkZrWg5jnLqRRk+NzSDSxn8VlQTSCjggcz56/wPMk1tyLvbsSoXf4J7rHICIDvvFa0mv8y4Y+LV1RzrduZndP1xgT/SW75R2prg5zAjeLjJbiAGYHpD+IKDw4yQX71vuIfiDPhcFgHTYr9lGsepeqBG1BWHuLqkxSYpqntwkBUAB2eRodiiGGpnAKamefs0zxKluHNwGug7wBppK0UfJqE1Sj8BQNDdMHjxizrD97Emf3V+wXxtP34ttH8zctBHGWQ5H93oNucD99sknmi8rpTF1n+rS+Utq/mqjGB7HWlr4ue3MjLW8xyCJ0NCz5TjogKTrcfF652Gppn13qZzbfq+1XQ1SKzLTcFTbTP9xV3JRFR8wG75aIW1jZ9XCQXPRlz/Tk5jnix/nP5YyUmEIqMtcgpblYQZMOpuHE5409g+1YmoX67K/qhLoFYI6XSUpddhxaOJd5y19IJwf8I3G6YOPrm+CaUYJPmwM0+eZ7zw6/7hIdldPNB9jVVEMDbJSlO7r8Nvd804ojh/5IUDehxzQzT6ZOx/8kVTlfdFp2BIuyOvGeXfGjHPJ8lgDlBII40MPcZNARxa5Jhu4uTeXyUh8H20Kz+C2LM26/DESg/HN9CSkBrtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry, Nhat,

On Wed, Dec 2, 2026 at 5:59=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> On Tue, Dec 1, 2026 at 8:40=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> > >
> > > On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> =
wrote:
> > > >
> > > > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.o=
rg> wrote:
> > > > >
> > > > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghit=
i.fr> wrote:
> > > > > >
> > > > > > When an anonymous folio is reclaimed, workingset_eviction() sto=
res a
> > > > > > "shadow" (the eviction cookie) in the swap slot so that a later=
 swap-in
> > > > > > can be recognised as a refault and, if the refault distance is =
short
> > > > > > enough, the page can be re-activated. This is how anon workings=
et/refault
> > > > > > detection has worked since commit aae466b0052e ("mm/swap: imple=
ment
> > > > > > workingset detection for anonymous LRU").
> > > > > >
> > > > > > zswap writeback breaks this in two independent ways:
> > > > > >
> > > > > >   - Over-count at writeback: the shrinker allocates a buffer fo=
lio in the
> > > > > >     swap cache, and the allocation path counts that folio as a =
refault.
> > > > > >
> > > > > >   - Lost eviction cookie at reclaim: adding the buffer to the s=
wap cache
> > > > > >     overwrites the slot's shadow, so the original cookie is los=
t; when the
> > > > > >     buffer folio is finally reclaimed a fresh, inaccurate cooki=
e is minted
> > > > > >     in its place.
> > > > > >
> > > > > > This series preserves the shadow within zswap itself, without a=
ny new
> > > > > > swap-table or swap-slot state. At writeback, instead of erasing=
 the freed
> > > > > > zswap entry, the captured shadow is parked in the zswap tree in=
 its place,
> > > > > > so it outlives the writeback buffer folio.
> > > > > >
> > > > > > Finally, the refault evaluation is moved out of the swap-cache =
allocator
> > > > > > into the swap-in callers, so allocating the writeback buffer is=
 no longer
> > > > > > miscounted as a refault.
> > > > >
> > > > > I admittedly did not look at the individual patches yet, but this
> > > > > seems to be too invasive. I also wonder how this would interact w=
ith
> > > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > > generic problem whenever we need to move a page between swap tier=
s, we
> > > > > have to allocate a folio in the swap cache, but we want to keep t=
he
> > > > > shadow intact and avoid reactivation.
> > > >

Yes it is invasive, I never found a less invasive way to do that!

> > > > Yep. We rely on swap cache as the synchronization point, so
> > > > unfortunately it will be a problem for all form of backend transfer
> > > > down the line.
> > > >
> > > > >
> > > > > Seems like both problems can be fixed if we can teach the swap ca=
che
> > > > > about a folio being added for paths other than swapin? Patch 1 re=
ads
> > > > > like it does this, but seems like we still need patch 3 to keep t=
he
> > > > > shadow alive inside zswap on writeback. I think patch 1 only move=
d the
> > > > > refault out of the swap cache but kept allocating a new shadow?

If you prefer, I can come up with a new variant of patch 1 that
teaches swapcache about swapin and other paths so it does not wrongly
count the refault during writeback.

But patch 3 is still needed because otherwise a new shadow would be
minted when the buffer is freed.

> > > > >
> > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > within the swap cache, and if the implementation would be simpler.
> > > >
> > > > Porting this solution to vswap kind of gives you the generic soluti=
on
> > > > that you're interested in.
> > > >
> > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > will move the shadow to that array instead (and everything else in
> > > > this patch series stay the same). That is plenty generic - it will
> > > > work for all form of backend transfer mechanisms that rely on swap
> > > > cache as the synchronization point.
> > > >
> > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > might have to add a type field for that setup).
> > > >
> > > > So basically, this is another reason that you kind of need vswap for
> > > > efficient and sound backend transfer :)
> > >
> > > I agree that vswap provides a better place for this, but I honestly
> > > don't like shoving the shadow into the zswap entry in the meantime.
> > > Would this be cleaner / more generic if it's done within the
> > > swapcache? We can always move it to vswap later as needed.
> >
> > What do you mean by "within the swap cache"? The swap table slot that
> > used to hold the shadow now carries the swap cache folio, so we can't
> > really store it there. I guess we can tinker with the folio's fields?
> > Not sure if that's cleaner though...
>
> Hmm yeah.. I honestly wonder if we should table this (patch 3
> specifically) until vswap lands. More motivation for landing vswap :P
>

Yes the virtual_table of vswap would be "prettier" (even though my llm
and I did not find an easy way to use it during writeback @Nhat).

But as Nhat said (and unless someone has a better idea), this is the
only thing that would change with vswap, so it won't make it easier to
review.

In addition, this fix then becomes totally un-backportable to stable
releases (this bug has been present since 5.9).

Thanks for the quick feedback though,

Alex

