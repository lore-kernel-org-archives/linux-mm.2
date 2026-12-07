Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FB07606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jzf1sjbI
Received: by kanga.kvack.org (Postfix)
	id 67B646B00EF; Mon,  7 Dec 2026 06:04:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62C236B05B1; Mon,  7 Dec 2026 06:04:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F4996B05B3; Mon,  7 Dec 2026 06:04:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC4726B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:04:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 742AD40261
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:04:00 +0000 (UTC)
X-FDA: 85516902240.30.B1C15B4
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf23.hostedemail.com (Postfix) with ESMTP id 078A814000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:03:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=jzf1sjbI;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=08016d3d25=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08016d3d25=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796641438;
	b=Wh+FsHJTTArEv/juY7pGN+vRwNfWCzZsb9S9Lld4lQ+wzvK1MVywLlN36Fgyzhq4xzhKcg
	Ce3APcBo7va2Qeul/sC6kYfrQ4l1UZ3H01Uhb1Tjmdtmv2Z36uUfFTbsnQiL0u/b6T+DMl
	qxDUIPQicm6Em1d/yP78mFx14We/yHE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796641438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yb54w5XsIDGYikS2ib0SM5IyAm7BBDGMZGgGHtU5u8s=;
	b=bG50JlPgwYU10flLjWCkZRUrgrTayJaHnve95AEUJ+0HxsLt0SnQMPi6H3PdZZMoImbbjc
	Le2VFrjkbBUjdb7Db3VUNnpNZegqjI0BEQ59jTLU8cCc1HABJ0FJtjk4xuVG08j4/xE1tx
	dSE8Zj8ITX8NJzxbd/pzpnmEPHCElE0=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=jzf1sjbI;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=08016d3d25=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=08016d3d25=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7APoOi1187311
	for <linux-mm@kvack.org>; Mon, 7 Dec 2026 03:03:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Yb54w5XsIDGYikS2ib0SM5IyAm7BBDGMZGgGH
	tU5u8s=; b=jzf1sjbI0zFrua9sELJWAbs6MdeJj2H8WlPEcXv9xTNz7VWxL37Y1
	/nIvwxeNYV7Gl4GIN8v9btJma3U3N4VJJPimi5oVfde6AK+/cxRXSK09PJy5yeT8
	7YVk0ryExg8PfIZCU0jPT00sHPOjFn1J8eBziYnoX5vYn5OW+rr+YeXojYSvzW1T
	G820y+n1vD8xVdo1bmsd+VD8nyIJhBegpLGuM0lf4POc/9TPNllL4UC8kfMi+q2L
	EEGHbGTWXdYjEqEMjsrVg15LNY98/BENVMRSAhvOny+Zm06rbkz5QJ209OJIjrf1
	nvkZcUXKKHnFuRhhuaMIEn6hg9+qy03xw==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jcf5d8chc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:03:56 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6babdbe05e8so2508190a12.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:03:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641435; cv=none;
        d=google.com; s=arc-20260327;
        b=KdPAS1cn30n8o3RDp7XiohlSyjyNdsaiuOqjZlj9QwMqJnhtMEbo6hO4JZYZ4fSW/y
         bABA9Efqav+vYjwb0Q5qMH0FzQOXc8II4RxqOZnx4wD7zGUTRVjatDY1z9G1ltMOl+Mx
         JfMhxxGTzTDLX4kwTiLUJPTDPKeIGpABGL4cNcgjkn1psZnkrLeKciyOQRcaNPb1tUmO
         rvVrunVZDJxLWBq80hbThj8txFh9C3NONmV/wpIq8wyowM8DfnWGX8mRcBc+S2gzCn5j
         ozlcionLdXx14j8RUBKwpY1lPM9EnFPQUlsDktTe8az9tEdEF2XLtA19UtqtcQoKq0s9
         o+kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=rwEha6GhguAnOQzl5ASoHBbY+9MVjffmwprLUlMOBA4=;
        fh=qyZGoS55OkDl1X9Jj05oKt/K1A4SpkArQhgvFW4vBa4=;
        b=FY7ze9UfkjMinjZQZu8iU5aDrGqGf34tmxXYtIvhVDIzVL5pJVRNYdr1nvkzjHgMFW
         EA9hyQJI6zS36LRTZGiKJYv15EyfWOM7m3jJmHPFpPVhuOBHvPo0LHhl09XriOZL4Y35
         6hR8uhek5kH/QA8RLXLO2UI9Oa2/GkHXvrTQxwlWZ02Hu4GqBFB+xxUSRGswTe0i0csJ
         REdrxWdC4G6K4KOE8wwQCv5boTzCiM5C5nSB22mn2dZSYJ0Mm34iipXYA74SjKMxYwc/
         6oDh8NZAuXHR0KIGJpl2/5fKa4b4KQwYNxcUTe3dUnLBZDUNUDhZf7Tjx3rPgixMseuv
         dptQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641435; x=1797246235;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwEha6GhguAnOQzl5ASoHBbY+9MVjffmwprLUlMOBA4=;
        b=K6xTJ2F4dDJkL0yUslW+YR/DloRkBT/qWiCQM9yHBnz3CLIenDW8Kd72obEEkW1b2B
         qCiXiDqydmScEBHSZl/F4ux4mqhXSiaUTR3ILhrbOtwjZz3XKub6pV7y4CBpM2+i1y5z
         a3M9i9FfRwFVHLuN35J41E8msAKnwnoKzjmzCCoax76BSIdz9GtrAW7rbBcEI3aWoXOw
         aPEulwpZctd8QlbXH2lE7HvVVj/l4B1e18/38xw2bEuYCK62kGWIQNJYFzgSk6NY50th
         VLTbJ+zx208SsvXRgFSTqxXJNoeEZvpX+ghCYofwPMatT2z+4uFH3k2LT1HNTOfHpLPo
         IHMA==
X-Forwarded-Encrypted: i=1; AL+hErFPuBIYTyrcn6lHdvlfPgazypuQXsWNiwX1SFjiUHTte5N6CYlwhOwB1/W0Nj+9qMozkHcdno/dMA==@kvack.org
X-Gm-Message-State: AB4q+uE06+lWodU7qYOqBS96153ir7AD8NzBpV3C7yFWUzJVd4EhRQll
	rjQsGYNEpD+lF90tUvqYqRK1TC3wM9KFaKJ4UrKGJV67xfIl7ZNEZmlezrGBx30yCcbnh4DiZs9
	01ySIbIy0kc4aNLliNiK7wCQ5NyYOt9ONXs2KZ5ZbeGLf1PQiG1f25ERZQ0a5MAdrWq/peoohxi
	4a6hMgaH9h4cmI/cnjPSUzb8pFAw==
X-Gm-Gg: AZFdTZf20aQSu8PMjSVSxWwCMv8WwWA2PThE/GVO9E+P06liKDgrDDOxKc6UOCuX2x+
	hNoDhNqPyHhP5iOkx5VDrKhB1zfUvt7N596OXJS1WxsJ07Ng+nIklijQpU8kOibdes3Otm8PqpH
	Hrg4sjdyuSl2E9p/+3FY9yygs8dEqLcdmJrHHu3w6NUkg+TVSTNm8Xj9Xzqpdze+kEVXwVBIwa2
	jw4TBgm2noqFpahAw==
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id 4fb4d7f45d1cf-6bcc125e654mr5543390a12.43.1796641435342;
        Mon, 07 Dec 2026 03:03:55 -0800 (PST)
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6bcc125e654mr5543355a12.43.1796641434908; Mon, 07 Dec 2026
 03:03:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
In-Reply-To: <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 7 Dec 2026 12:03:43 +0100
X-Gm-Features: Aa3M54q6d0CaZhbuwR6yuKtmZKKEcMtZvh5dQQOMImHa2hjV6ebNuPxR5u4oKls
Message-ID: <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Kairui Song <ryncsn@gmail.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>,
        Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=RotQvymK c=1 sm=1 tr=0 ts=6b16929c cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=pGLkceISAAAA:8 a=I5vSYJZm1N6lZevQSfsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX6W5croao9ad6
 AWGQqQpy94VI5lMCUWO8J/kiCVunlTzue4a3CplmexMOIzUr1JKjhN8upsAyvbA2JLMp0cRMJqS
 tWbirWp2Vr++8FUf6V6apsObSN4yh4oDUuFrQqR96YKqc3DAEOTE1yyTGINKK+Iy27sRpgi5drI
 3UrMOcgSqkpzhtFRfP6axh2xWGi1Y6BbdUsunQm4w5MokbaofPs6eUb+qUDkWAENI7/C2lnmIrE
 1cmoAR8lSh+YaF55/vZNdH9oLvOislmrxg4+bTxT64KdxXp5HlZqjc3L54ChumK49HHkSiIHLEV
 kQIhkZ4S8rkPzw0OlSlxe3ujuBLBLWl9uTVc/2pZ3Gq/KMu2RtN03Fgy/D7xpmxM9L65JiTxwxo
 wIuGwycsaI7JcrkGlOORaWNKxiRpLiaQL7C0H9Jo0fT6bjocsVZYqNJO0V+aH6jqUPejiiNrXBW
 yS610CxLAxUeAtHnJzw==
X-Proofpoint-ORIG-GUID: 948PnTV_myV6V7YfzDenXfHbeU2u1QPj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX8CmXs05ErpOe
 g+6PWO1nEl8jpfBtfMdf9nYrC87eW8pC2AfIqKdqIQMlZ59mTZVPq+w0oshOlnyxyMwerPZWbL/
 ZlNJNL01OPV0irpiqbDaAlEawPuiguI=
X-Proofpoint-GUID: 948PnTV_myV6V7YfzDenXfHbeU2u1QPj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: sg1yruyso9ye1qxgc8o8mxp3adbee1g4
X-Rspamd-Queue-Id: 078A814000B
X-HE-Tag: 1796641437-480528
X-HE-Meta: U2FsdGVkX1+lS5vStvCcr0Y5NAsVDiPbDikRCbxBiL6jsj8R/9p6e/UK2vD/YGqBJfWScwHgk0qhFEq2lNvf+LtXCA1NMG8x2HPwhiKD7OHfCSSPqAQilxKn7FrOZmQM6SuxukmlO7WHD8HFbrOI7Sf5KP3fYzUh+qpqwhjbchvjL7ncTQ0zwnPD4aZkM8SsETDpimNo40Yzs+vc0Ryz/S30IHqtPPltwXb7/CB4Pl5lRP/fvDLT1lnJ/mQlCDBuWRytFX/iV4F8x+Z7x935g9UZOEgOfKcc05518f6qqNpNtypK8NZ9NK9nY5R/HSuFg2sD6GR1Go0j0apLiSjKYvlYthyQ0alGvryo02SRG8GSoaaEJV4eknB8gDp9CiQ9EtyrWtE95IFKjOUMEfZ7cbTKCwM2AqyQ/kWjqTLqzlm3JAAux+HdvGwYdSBes2B4Vhk8QHkquFoHfYUJS8JFTPojVCAVdvx++H64fih5fjyCxV+Ggbbc0c/99oofoxI2PKpOssiflNR9lA3h/vQq8OBLYA6Sj9Xdom5lrG9+PwIJU+1IZU6KWl1YmcrntIrI40ig7FVliewcaFYExLYWBbAPYw7qc9tKFw63JgFboJ9AcQzbN+jgR4WIy9UCuEbVACCuc/VHg8MQn2UqVzMBKfegv6pvcBrnsuQnryOxMpYEMJ+V+v9CSrq0+vsM6FYoXnMXOMoqqYEQMDqS38t18sjt0T3HToBWSGdGERdYk/vRvHizlAgMtO/XdL+DliOv4exfqZJcSxr7X2CjJj0Feeg6X/FlvHSDzcQmH3jQgEd4uJkVQ1dm9UGMw9WleGs9wJ+kkDWdzG6gJsUmsV8fqKJIleMuZxn3lvGr4bquCuLJoApQL6jSPbpA2WY0gqEVWvBMjmD/GfYJ8dwxmdrNkr4QMbWkEmgaAOmZ1XrjivbtGrBA419AUbO7oxp3AzO9qQ4hC5FRbci0v3+dKp9
 3StaXBag
 i8SLKuS+nfXpZa98mEK0Sk8hLwLVq4LjKkKlL7U28245bCmLyBl58rvydXHuzMGSfm58VtpcRbzYu9ntjYmZi/JsaWXneqC+/A3YvtcqCiIXMME1QFd+AF9qN+fIwTE0HRauw9ywubNb9P20A6gh9OjOTCJq/o6D8udPiKwyBrpe02BMqqBG9ZqaEdmYJk76lVUmhWoJ6+cxD7+9C7ob97eGvCJ3Q88405nXF0AVIJfVz2fanQY82IjLYmSai3lgMwJQGLFncJXh1e/KVhIXh83L8BNm8IWya82B+OS61kWNKNBCZy6dzq8kpi7SOc2dkCroCTk/g6cciZRTBF7J88qrQaR1a/qyUfgwfFRxyWutsAzZ8UPcujykHQ4iU+71XL3TYNQD5mqN6c9NzZ6MUzpu10m3TnTwS2u68fl/EsTWOP6BGN00pc1at1pz0S5nrmWzfHyeVdHHaCZa/J3u7hY6gNhx9QeAWvialjsxBGUIxTf1qljaUC1J4Ir0SstcajpNgf5bBsnDNU1rf7Sdf2m6UCDJN8vuFxrpCTF0lkZ9krwKIBULQked2RIOzzvq9lIfJ2UWfN4YhCioghgcpf+cvaeQMMpTpcOZeMgwgoEE/5XKRJewpC+mJZUDMy2MnguCrAlcakXdcXJn5cgOGrzWsirBRrgbkm1guiS9TkqQFdcbfskCgcmnOY2ZsHXpdu3JlB3q57NcmsUY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrote:
>
> >
> On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocator
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
> >
> > Results
> > -------
> >
> > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup siz=
ed
> > so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> > shrinker on so entries are continuously written back to an NVMe swap
> > device (classic LRU; MGLRU off). Anon workingset counters over each run,
> > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> > mysqld aborted, which happened on both kernels, are left out):
> >
> >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -2=
9%
> >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -7=
1%
> >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -7=
9%
> >
> > Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> > reduction is not from doing less work. The run-to-run variance of these
> > counters drops as well.
> >
> > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> > within the run-to-run variance.
> >
>
> Hello Alexandre,
>
> Sorry I joined the discussion late again :P. was busy with a few other
> things. But as I took a look, this one is really not just a zswap problem.
>
> Swap readhead also suffers similiar problem

Oh that's interesting, indeed swap readhead folios get "refaulted"
during readahead even before they are actually accessed. And if not
accessed at all, they get a new eviction cookie when reclaimed.

But then it's all about what the cookie means: is it the time of last
eviction from memory? Or last access?

> and about 3 years ago I
> tried to implemeted something like hold the shadow in page->index
> until the folio is added back to the VMA (actual fault) and it worked
> internally. Because when the folio is still in swap cache and being
> mappingless, it's folio->index is compeletly idle. And given the fact
> that folio->index is suppose to mean the offset in the mapping, when
> the folio is in swap cache mapping, it's offset is swap entry which is
> in folio->private already, folio->index then can be used for something
> else. IIRC that's not hard to implement, but it might be a bit ugly
> unless we find good definitions for helpers and structs and need some
> smart tricks to handle a few corner cases. We moved away from that
> during the rebase because the gain was trivial for ZRAM, and since we
> mostly use ZRAM, we tried pushing that upstream, but it's very
> outdated. But will something like that work better? And maybe we can
> work on a similar approach? So we can reuse it for both ZSWAP / common
> SWAP readahead.

So I implemented this solution and I have to admit that it's much
cleaner, requiring fewer zswap additions and less zswap-specific code
inside core mm.

I can send an RFC and take the temperature if you want.

Thanks,

Alex

>
> Oh and, we need to carefully handle the usage of folio_add_lru(),
> refault evluation must be done before that. For readahead and folio to
> be actually installed later, we need folio_mark_accessex(). (This is
> somehow related to my recnent work with MGLRU-FG, but for now let's
> just use folio_mark_access, later we can use a flag to tell LRU that
> it's a mapped fault and not a common FD fault, LRU_REF_MAPPED there).
>

