Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56450606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WK08i5wN
Received: by kanga.kvack.org (Postfix)
	id 644EB6B05B1; Thu,  3 Dec 2026 03:45:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F5BF6B05B7; Thu,  3 Dec 2026 03:45:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BD6B6B05B8; Thu,  3 Dec 2026 03:45:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 237896B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:45:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9D97D1405CE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:45:39 +0000 (UTC)
X-FDA: 85502038398.30.DB64BE9
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf07.hostedemail.com (Postfix) with ESMTP id 170C340010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:45:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=WK08i5wN;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf07.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796287537;
	b=YyUJ1wMUm369Qg8+CgneFGUg36oGpF+p3wqliecN8nc+uOgKsmDC/VqgDyAAz/OLFNtfib
	I+yAJsYREFpJYB6u8qxrIPuBxk4n1oc6ieZD72pOK8sgkP4LePueG7iaMf2nCflt3k1mwt
	awykjKl+eWNQy/6t5RhkcWvKLPYpMvQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796287537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eabOQoUhO1+ST3+g9cyZx2ns6jyLU8yeJZaBH+5pQhA=;
	b=lHB0W7Wj9KHSEn2oDTp0UfrZ5DzEhtmWy8SV6euW+mlwMgFVOY2co1BIjCIIk70sBeBUY0
	uttF2PuEF1DrGCXgYwJ/BDQHiHUIzEXWndmqwkiJDju6N8s3njKENSRrDPNvxqudb4WxvK
	GkkNDmSfqZzDIpwd2BCuMGUtnkxdkcw=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=WK08i5wN;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf07.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jfhP3770950
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 00:45:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=eabOQoUhO1+ST3+g9cyZx2ns6jyLU8yeJZaBH
	+5pQhA=; b=WK08i5wNkd0xpimL/mqLjidfZv0eECect423clWV6vrDzqESnp1dU
	x1AcgePnRNQAms4sdkU1lAabkbZiv45AAUMowCXr5BnFYX1NEAEgH9oC2Porqe72
	BX19SaV6KBQI9hl++u+08WyT6VZTVSh/IIQw+TJ672jvIrP3ByfdWaB3soZhNTEJ
	IOAI3ApFhKNS7iAIGGjIMEL5OoRUcjmPlUvAiVfvM3BtD5Jufy18RNFuucV5mlx0
	NcML0nWFWkYKTxckVweSgGMmbODW0kXO/6RfCK4ohF/haIHGC4dj+KcV06nQzsGt
	MKtCNX5aIHctwwnOq3Mguv6cw61f724rw==
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52g442d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 00:45:35 -0800 (PST)
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50b0de2139so985044066b.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 00:45:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796287533; cv=none;
        d=google.com; s=arc-20260327;
        b=BDAZ5lgRnK/Jn+GHUviHrYIiOVVjH42lI/8zzlrgYox7EeW2G7fB74Me5/HQUaabWe
         4Ab8v1/2ISAcwfdT9haUol05nOPX5nxtpI/GJ8RWeCCDw4plQuDgNI1FCwA+KUpIpPQq
         v6eQ7tYSgUvKSs4SakxbGdf6NpVy+PBcssDCJs7rqanTEv3QzX7UvLuojJWeC+V1eryt
         JG3jwuivh0mQvfD7zQ4vEfY59BUlwoBYq8aBbNXUJ8qBllkDhdFAQQlump14l9joQSAX
         DMuOU0cV/M7D5DYG+j2Jj+d4aNGPpVPFhvaSIAT5O8/RXB4jjpBE+AvwFIGKaLu5nxOB
         mifA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=3DWZxoQQ1+Ygs8VQ3PsNtJ1SKdNAjUxvC7Qby5cK2e8=;
        fh=ZY85MEqYzV4P6JeOuF080GtyFLFbryXhaQo6Y13wg6Y=;
        b=erX8bE+iLZHExBOpEdyzFcSbKoJWP5/k8Y356hzzfbizXO3zUFYeKmd4z2qBSXCvkO
         Ata+Nd7CY9UmXRN+Kmuhqf77OhJiOFi2bvPIDD+elgbs1v/Tz6E/fbDStzc/RUdH/kxJ
         1F5V7S7z/kO2NMGGUNjNlqoixX7cysp/MhhPq4T9oSfemEGhR8VfzG0VxRbf0ThRvuEt
         HtIQDkoq7TT/5IceCuisfFTlXE+ZzEf7xGFPUaCtpd6AbUSPxR6BDpW37jCCRSuIGTxY
         XEN8Q+Crj+lcY2nkB9SMxBWgHOEEZnSRUmNcZZPpUL0sOHPqIq0jnATi43SMQCZPVplm
         EsPQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287533; x=1796892333;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DWZxoQQ1+Ygs8VQ3PsNtJ1SKdNAjUxvC7Qby5cK2e8=;
        b=SN5WV8yRMzlxfprqUKQ5VU4M8QRO4Y0g1/Unh7H2grTuODzvP+ciI0ailAP77t3o88
         3ZsInoa0oukTOriakjn1aCDlA/aH08Gixyi91NWxkTKWexmOXwjTkj0IA8fHPVz7k1M3
         3o9fvdGZ11JKCyJxE13EApwfsjYGPhw8pVzp9IQLYH/1OxkYeDp6IjzdaUE8rGGjv0IZ
         b0j/YzA/xHvFZvNT41/Yr45TatP6txZErYTlZMuhR4eSUMmkpthCm6xZrZYjy0QuRusn
         0tzoaK/mTduj3IGiFt+zjjv4Qsnk6yPk6ETfOeVq4dyQqYq8MUefQOOK+7DH9/80fYdQ
         HF1Q==
X-Forwarded-Encrypted: i=1; AL+hErEFaPEKDB6rdGGwC3RJnIBpmOgi++qRAcw5K0346R0i4c0AInvIqCMNTpKUDzUIE1QJcu2IpxqKwg==@kvack.org
X-Gm-Message-State: APuU4Z/J4sKXKxcVS5zK/8kLk+SOcabMM2KLkgTDOBeDZJYf7p9cBAus
	wf7px09wnpO97HlVIQ7f2Ah9DIM3MLgdYOKcSdhIE2GJ9pIUkyCsn8vVNhIz2wtAcvO7W6o7T8I
	NyfxXEo7mON4vk1HLu93By+SjxwFpPeI9nsvuBtkpYp9LmFrbUni6hO/hxWg/ys2YXAoC+hMqbL
	Xsxs9NjDkJKXa4Sxc5fo3ZwQvxuA==
X-Gm-Gg: AZFdTZdbIqDlK2EzZSNgA0omyv0BFaSlTq3hTRxc1iz4+1oIfPm6GJOZHR9pQarvrt5
	EOI7bQgyUNz7Gnl9hUsPMv4HP61ANaXuOpOvktAFZtsskLCi47oT2pP3+rrQpZgwBOyawEzQOYH
	yOjdlsdb2enIjH4efnmDQp3UdCuc2DycESCEl2F+FcyDjAONZSDFjKBmvre2MOnmAwndfP8La9u
	NfhsrdepFov2izrpQ==
X-Received: by 2002:a17:906:9fcb:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c514ffada5fmr3135540866b.2.1796287533209;
        Thu, 03 Dec 2026 00:45:33 -0800 (PST)
X-Received: by 2002:a17:906:9fcb:b0:c51:4ffa:d934 with SMTP id
 a640c23a62f3a-c514ffada5fmr3135536666b.2.1796287532780; Thu, 03 Dec 2026
 00:45:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com> <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
In-Reply-To: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 09:45:21 +0100
X-Gm-Features: Aa3M54ogOXToUa4TCrOnKQ6je8PXOSTt-QxCkpxRCkL7dfjCIwt5au-9zPHxUfY
Message-ID: <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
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
X-Proofpoint-GUID: GUxupM8I_lAZEnfN4PB6W02x-AlpMrSb
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b112c2f cx=c_pps
 a=Ak8bExYEjeps3Jj0Zi+cTQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=3FmkP07T2Gxs72ePuNUA:9 a=QEXdDO2ut3YA:10
 a=IIT_bRn7abC_HnDGr_W6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX38gtAVdG5SiK
 B626qEhdPTE5w7O0JgHnAhqoriEMo4atpfio8wib+kik11FIbK9ZptbybhTdRsEODFMOffsLZuB
 muljTFdqdslH+GRlyy873nhxMad6gtU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX77psH9gfmuMn
 BIGYHYAtZoC47gvabA+KCzfSrqkSMA57cSZwgCqwqcEbp3Ul1O4qefTDKVzRYij+aL5cexTqiHK
 88iuQVStTuox80kHp1j34Z0r9psy5kRcr8829+RAAjg9jkDGf4JzS8mLlufUpAEya+P25uiZOn1
 UQgtyfDEwIlNYexFpJFM39VOn59cDEFfbHYFZkZuJ4I2aevbvPcv1+WKPHuR8mMjyKZrxEP3l/6
 aRNA4PDVnQS1udXt4OsmUueIf/j8gyd+H24bEzkoy3E/faP05DVKgtXPmBLZAst7J1CsI8oGrci
 a68DDbhW5Gfnf3NUKJdGQ1h0LRnPmsx8xARkJ3CcU9DeGOkJviJHli617Adlq51kEiAwUUXrIMr
 Kx3rkFvjRMSDRdGJR/HOEL4cBXZ4JEPFNoMBJZfeUEVP6J7DZWgBlsJt6DpyjoODMC+hNbnphxS
 iPkidVDYxxMs89dyjwg==
X-Proofpoint-ORIG-GUID: GUxupM8I_lAZEnfN4PB6W02x-AlpMrSb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Stat-Signature: 9oeikagw4ixe5ch4kqaenxw4jfmdut3f
X-Rspamd-Queue-Id: 170C340010
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796287536-343179
X-HE-Meta: U2FsdGVkX1+/A0rFf/x9RbiS7pnXBlNXcf3C2pmyj+8CRIPYep6g+j6mKwtI+7Wmf2A9hHEX5sylhc/qzPXpJ6bHBMOxkuXohZF9q/brzs7JRXMaHmgcQA8uu0sN4HzTLg1TP7tV/6e008fASeQZT6xTMTdXrpytFsJbmm+TDRBta7RHl+zhnj89LgjM3elMxpnYjhy7tZ5aaGDhtrdJCgjPy79fVqT9ya/46Nml0TpttSzgYBH5K5f4ifHuNAsh1sHmwc1eEEfUkvRYBQwUuK1e+/gMNmuElxq6LCP4LzulseMOcm5ENpGvaib4+6eYSpRqfjdF3FhXtAJVhf8z0cpkdJwtoJFXwfwXuTVG+he2IeJqpRU7OEowKfoJBqptCcuEGg9CKmfIws9BLrD9UcBChEgGz1sMrD0eKa9rdY0QMtxlJoni/RRpJJm0s8IklGtUT69dmE7+7YjQkQIjkNu8AuAMUxJAG9qrJfrDgpClLXO9pbXXLJn107PHJCT6fNgJeZSw3hbu7z1wFxouphJ+WSQaAPkDEeLXbD+swJioVzGJQph+IAW/0q+KwndmW9JXZIbVmIOa1gCrevIw/NNlDezeusFZjKojnpl6H1zYvY9jBOYLvQRYsOm8me9RQfuFDdMIRL0536+FydnWsM33FS7B2Jo0s6D4eqHFU0wKWrpkUjIa1wNbXPmxodqAOmrpea+9ZJrZGWKyPT4jF5imJtuKeQlJFDwrMHttnfl7LHJF0xg90fOXlW8+3b38DAMYpLS3Wka4MaT34JATHSml8tVG2WVDNz45mHVIXpqahEGjLUWvjVJzOKd+tzJt/btmDLdhOPmLlJpBnA84ZcjAyajuUuiMjkqBylNfkI5vEXBCWedxyyvVna7AiI5vTy8ztsgiYfrKUwdOb6a7VG6K/EQmX+KdB2KLVq3MoGV7lnvNczfQI0ygFd5HJYl6wvPBD5CHb8PqSg3tiFD
 2LhdjgQV
 0TZA13TaEAGSu8qb+mpwpTmz4iRzFLj9mKRSVwrXrX0oIAbWS38VyQNztNPst6SzvVvpGV9HCWfAYr7lSGr1La7+UqfSZVRc+r59aVWZwmN5+QDlgFbtIrhKUnhsi2x12eaz6IC8Gb0sXhBcinGBT6nQt4DyU3oxUK3GKGEZdpMhjBCoJNMyDKh3/tcktiKo2zl5VSVpSr/Ug2e8aRUQIovRilswNniHCbGMP3zxqPytTmAeb8mlNs09hAjKM+hdF2GilrCYjZtgz1Tu9nJFm9eyjbkt7UYPcmzRK7W4JyJh08eGy0XbwqtCD3vogm479dgwXT4v6LTCOzGh2vskrIF9ul4rQBMvCy75CIoG5XQxEq6+x5RoUFGtoeVz2eKe4MhFk26v03Ro/La3U0ZKVkTrEgN3OFX+w+5pgQy3g3GM/kIhhPOGnoNsz/fpxnjGJqnh9AJrjqVJeb+pC9SorvCQpaqT5FnN9iHPolhgfwdbwOM+AF24cNZsofoN0rMyCv0rKErdyovnrdVhC2dUGoVC+84EavYZ73NBm8g9jHMdT1Caf4hs+kGNBFE5yTTXLamhKhH3YQnPOq504v+N0csO5BJAhCEIMLG+OvH0iK6wVk+5Vt0HBadLaOws7rXQJNWI7iv+a46o9Z2yAnkXKczzYgFcEsRjnVEa0m/TAHVnJav76X5m6EU0lIa9VTbMHy88JT57Aka6eIyOxbuLFFX/sPqp8BdBwjjI2A0QZll0IJHE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Thu, Dec 3, 2026 at 2:14=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> > > > > > Yep. We rely on swap cache as the synchronization point, so
> > > > > > unfortunately it will be a problem for all form of backend tran=
sfer
> > > > > > down the line.
> > > > > >
> > > > > > >
> > > > > > > Seems like both problems can be fixed if we can teach the swa=
p cache
> > > > > > > about a folio being added for paths other than swapin? Patch =
1 reads
> > > > > > > like it does this, but seems like we still need patch 3 to ke=
ep the
> > > > > > > shadow alive inside zswap on writeback. I think patch 1 only =
moved the
> > > > > > > refault out of the swap cache but kept allocating a new shado=
w?
> >
> > If you prefer, I can come up with a new variant of patch 1 that
> > teaches swapcache about swapin and other paths so it does not wrongly
> > count the refault during writeback.
> >
> > But patch 3 is still needed because otherwise a new shadow would be
> > minted when the buffer is freed.
>
> My beef is actually with patch 3, because I don't think carrying over
> the shadow belongs in zswap. How much improvement does patch 3 give us
> on top of 1+2?

Patch 1 prevents the refault counting at writeback.

Patch 2 prepares for patch 3. Patch 3 prevents minting a new shadow
when the writeback folio is freed, restoring the original one instead.
A new shadow makes the swap entry look "young" when it is actually
very cold (which is why it was written back).

>
> > > > > > >
> > > > > > > I wonder if both problems can be tackled at once if we handle=
 this
> > > > > > > within the swap cache, and if the implementation would be sim=
pler.
> > > > > >
> > > > > > Porting this solution to vswap kind of gives you the generic so=
lution
> > > > > > that you're interested in.
> > > > > >
> > > > > > In vswap world, we add a per-swap-cluster array for the backend=
. So
> > > > > > instead of moving the shadow to the zswap tree during writeback=
, we
> > > > > > will move the shadow to that array instead (and everything else=
 in
> > > > > > this patch series stay the same). That is plenty generic - it w=
ill
> > > > > > work for all form of backend transfer mechanisms that rely on s=
wap
> > > > > > cache as the synchronization point.
> > > > > >
> > > > > > (I'm not sure if we'll have enough tags in 32 bit systems thoug=
h -
> > > > > > might have to add a type field for that setup).
> > > > > >
> > > > > > So basically, this is another reason that you kind of need vswa=
p for
> > > > > > efficient and sound backend transfer :)
> > > > >
> > > > > I agree that vswap provides a better place for this, but I honest=
ly
> > > > > don't like shoving the shadow into the zswap entry in the meantim=
e.
> > > > > Would this be cleaner / more generic if it's done within the
> > > > > swapcache? We can always move it to vswap later as needed.
> > > >
> > > > What do you mean by "within the swap cache"? The swap table slot th=
at
> > > > used to hold the shadow now carries the swap cache folio, so we can=
't
> > > > really store it there. I guess we can tinker with the folio's field=
s?
> > > > Not sure if that's cleaner though...
> > >
> > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > specifically) until vswap lands. More motivation for landing vswap :P
> > >
> >
> > Yes the virtual_table of vswap would be "prettier" (even though my llm
> > and I did not find an easy way to use it during writeback @Nhat).
> >
> > But as Nhat said (and unless someone has a better idea), this is the
> > only thing that would change with vswap, so it won't make it easier to
> > review.
> >
> > In addition, this fix then becomes totally un-backportable to stable
> > releases (this bug has been present since 5.9).
>
> I am not sure if this is stable-worthy to be honest. It's a
> performance thing and it has been a while, so I don't think that's an
> issue. Perhaps it doesn't look much better on top of vswap, but I
> think maintaining the shadow when moving a page between swap backends
> at least fits better there conceptually.

Ok, I still need to go through Chris's answers, but the plan so far is
to send patch 1 (I'll try to teach swapcache about writeback as you
mentioned earlier) on its own and rebase patches 2 and 3 on top of
vswap for later.

Thanks for your help!

Alex

