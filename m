Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C881606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRW1V9Q2
Received: by kanga.kvack.org (Postfix)
	id 8A2296B05CB; Thu,  3 Dec 2026 09:25:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 879C46B05CC; Thu,  3 Dec 2026 09:25:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 768616B05CD; Thu,  3 Dec 2026 09:25:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C0466B05CB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:25:16 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E095C1C4009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:25:10 +0000 (UTC)
X-FDA: 85502893980.24.D7F04E0
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5A91614000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:25:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=bRW1V9Q2;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796307908;
	b=Dkstd/juZoiQGCBzhDlEq9TeKyI2FaHWAON4oTEq20KWRmRFo3uzS8Mn3Hfrzlb8scpw1k
	dyzFkUB1EUbTK+MD/+Q9QGqn/b3t1b+8c5sVq/ycKoMwQkvLE26/6AcsedXNYBrtJtbZjJ
	tceXOLh4a26oZfNzMdEMQckOGbj+KL0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gBcGjkQfwe8e37VxW6Wm7d9A9CU0rmG9CRSJhixVsBk=;
	b=uW/ZYx4ysaS90d/SNFaaddcdsr8l4LTVWBlj5sQRMJrXP6riYPytrQPUPi0OY+6moErJnU
	wbAWtdZqO6ixLGy5k/pekjWUMZmSQ9cgfUOh18U8TA50oQg/hviLezxSnXvCMsveqsqlgC
	3yOSsHGzK7kb/p/Q2MwdMRrOJs1UjuA=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=bRW1V9Q2;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAlUA1225248
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 06:25:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gBcGjkQfwe8e37VxW6Wm7d9A9CU0rmG9CRSJh
	ixVsBk=; b=bRW1V9Q2fsvlyfFKM2NyyBQq2UlKqBJvGYYRmDIta/SffdeE4EJtD
	x0WYHR4QoN1l4MsZGVBhDmdG6W/3pZgmDCB/S1keSCAiGX+Jwgt3TKiF5eiwq2pj
	PSTzaQQhztzjIJ56xwPfCNGz5Q+3i3h2zmKF2U5d6iEl9i0Eqe6MwYdZPFn6vEQ8
	i2oKxbqaqCwjwScOyY7Bm95Fe+xFmV/VK5nMjSBCx/OWLYIZTHGhoBY2Ik4DKgYT
	FaOWXkLve6oJgDlTHx+cjTvnw8ZQpQqqVfZDxLrmG/Az8U87DXmqnQv4WdMl4agS
	s+yMQDJ5W0TyhMrJiQZzamY14gWKIRrgA==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja47jf2y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:25:07 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6bb639459e8so5714648a12.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 06:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307906; cv=none;
        d=google.com; s=arc-20260327;
        b=ds7sCfl8MuRAh2ICH9vi1nX2frAfWj7+Txu3PxDwiAL/c+Jk8234xxbf+DJEFvDqvR
         ruE3FeYlZohtx09jEHYoyfbGu3T4zvf9p+xlKJnr/71mxTR3sRP/1FVIM+3HsUvKNTQe
         r/pjQwEDiCwijIJfKlvWCgZ3bEKHkQy9Kq5y9+pskINrsJPW/ukrP7HfWj0BOGW5dOdF
         297AFKkma+FOMkTKpAKpeO7yW/j0s4FpsssWG2jXR4fhbEuPqSYD8AIGS9U4w3mQ1X4D
         psrxQnLbYk4x4YXUTpFF9XVmiER4xkcbzHt0tzTlvFJA28yJ+ygqdT4AugzHYcIp0s30
         Ji/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=FkmkZz5Fh3cyEJLSayAl0E9YyECLUPp77EIt1lrJWck=;
        fh=Qs/wBzmApoWZ9+eZntCSdpytF2UnfSbYu9fV23G1L7w=;
        b=hBTDG2geWIapD+9n99qkTiLwGEIXOKgwvTwPVLGXZCgRp3fDBLiS+U4xWpylrKWW/P
         /5UGnC7LgfM/YM0jjx+YdplFnzYiE6NIf+0YRJuU5w7uZUPR5AWrGO2JbXJGnQiFSKdB
         d8AwNgPq/Wuii82NCzJ+f1ya6ishfpl5slIVfMsec2zZioA1hoXPWLH9o90Wj7fIQvtz
         wEy+FOAkDd2jE/2JYIAHu2iBGDgN04fh+N4FZKYwx2kgHcX2j8z2b3AtXVCjrnKNDAjy
         WHRu93RcFXThmNvhlh608dYhVQRtmUFdyusPUBs8oxkBMRwXMlRb+tMPMqwMBGlY3dmc
         fC3Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307906; x=1796912706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkmkZz5Fh3cyEJLSayAl0E9YyECLUPp77EIt1lrJWck=;
        b=E6P9BEcpWsuf7NDus6pHRUqWxCIcFdGUNK0TL5aLR5/J8u5pnE244mTmSOieSTLFKW
         TJDLfoieUMHnFTGlV278SREkYk8pMi4+DHHDfZZEE0MtoOrBAqZW1oY8d67qJZfky9Nj
         rHQnrXa+BOEeM14gJj/ctOerQedrqihxDPZx2IFeQLxqzvUUbrwRQn+AksQbn7Nsi01S
         Z//vp3ISG8EmCfU6tET02V+Smgu1Y2yFrHdYDpoZAP5I2R88o7mnDZdAJykzdByYH4lj
         7PmfEHBiGV8nDraqS2MyNq2l6Qlrd8jnrt0ciEVK0VKLveDLaO57VXyNTgnNllLBLZtr
         4k+w==
X-Forwarded-Encrypted: i=1; AL+hErGHViAvRL97DpAP9DWH54JAS94xgbPI0OiyNBJqoN00DOMoomJwEo0p5LtpX/phB76mSmk9T3PfvQ==@kvack.org
X-Gm-Message-State: APuU4Z9NPM5KjQ10zUUiMvwGdDDruJKTYw+XPdCFEIHKt8yYLSjQl7yK
	vv+jgF/l8UVGb2C0KBTRcfjSwmpaKMrZVB9dEkkS2vORNAta3jN2jrK0ZjRc38cHWNYvyHdWaKe
	Ck4pgDjzpbY+WIF1EVxPtsvxvTy7UkJN6RaDFFF1z/zm13uyMBQYB0lI+JYvDGy5KTUrZi6aybF
	A2dpE+ZtCEBAEiqK9PDjY4Dtjdmw==
X-Gm-Gg: AZFdTZcndy4t+x+iUmRbXLmNyFO5YN0ohVE43dpsJ/avL7muSGoXPXAOh7kkgF2Dphd
	NuHgE+oPejVJX5evzsuNA6FjHFXdZbQ1NL1fra2W+P4epRwuiLJDvyShGkT4dpcIfOsFx3XpzU1
	GlaPYZZ4XT67Tdx/BESBNFQpJdY+sPntf6cvQYljuSFYX5+Q56Ivy7Gc8Yyiju3akn2ClKpx6pb
	cS3sWhsa1dOoXRieQ==
X-Received: by 2002:a05:6402:a592:10b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6ba37ebfc70mr23388704a12.34.1796307905464;
        Thu, 03 Dec 2026 06:25:05 -0800 (PST)
X-Received: by 2002:a05:6402:a592:10b0:6b1:da03:d01d with SMTP id
 4fb4d7f45d1cf-6ba37ebfc70mr23388660a12.34.1796307904837; Thu, 03 Dec 2026
 06:25:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com> <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
In-Reply-To: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:24:53 +0100
X-Gm-Features: Aa3M54r7_Ayse6Wa5m2aU2cCEJ6zucgifPCio1bA0O5p40BAIzJDJ5PYCuxsGaU
Message-ID: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX05JF5Lx5Ld3H
 M0tXg5DowOwDBt/VTD/FJkPy7KX3pCwCXKhFkSFzW1eCcQbwyaWgfS5tNflSf3wVDd52S2bIk8j
 1zOYggPq7P9E2xstdhkhsS6wnxzFAtk=
X-Proofpoint-ORIG-GUID: SneUxqfX9JPBsohCg2fJyedMuIaddR5Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1YErAnulER8M
 OAd+eRsHNR3wtEtqyqxDlAQOo9GdZp95bCEobOlG/u5tfTUuYmjqMSiF91VIg9vIpk+vBiien+i
 QZDl4rsg39ox/byqBnrvOf9UlZBgxJXbES5mh3V92sWAiJGcAZ0EaYuL+9Z6WWRSzXHvQecSykb
 TBZDURGUdqh27n7/fUICcMlQTZZk1oH90K3I1oRzEKICLXNX6G2HU95DF3av10nDCWlvpDbmNRU
 8ipQA8ZxJn4M3MSAiAGq2GZzONnQVIFocC8wWU8ddkLraLP+ZuFVqIu46weg12UmfwxjdGc4nPL
 +W2cbjuckI/HHVzDpZmDEpxOCuongTJkVhaYp222e7SZAMAADtEXrToO/JVMmUXJT6pBdMlNSGs
 nKCj0QAZAzLpyqP8FFUa54UJWu3fPMH3c10/YjdAkkKsROFYdBjWVA244a4Eqg0Lrglit6P4M5E
 8ZRAX8TbkKXqD2+82lw==
X-Proofpoint-GUID: SneUxqfX9JPBsohCg2fJyedMuIaddR5Y
X-Authority-Analysis: v=2.4 cv=FqmQbGrq c=1 sm=1 tr=0 ts=6b117bc3 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=X6d4i-uh0woigkoJgOEA:9 a=QEXdDO2ut3YA:10
 a=1oAhN8tkTtOBK6_UvoHx:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Rspam-User:
X-Rspamd-Queue-Id: 5A91614000F
X-Rspamd-Server: rspam12
X-Stat-Signature: s3xmkxi5zsst6pcefok4hzj8m8k9sasn
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307908-492873
X-HE-Meta: U2FsdGVkX1+fDZwhxQcIZ09NhPatpjbAGkeX/JRQFs6kwc0vkg+q7K+SJTTZtc6xTQYLQvtHrufSLzyIgH/7E/HRJyVBFzC5A1Z5PQmScggGYGA27D9IL/TW8rNixzcfE+EbXyvnGnyA+7gir7Wi4BhCcikOKkc6jLq4bJ3rpRGPEWV0m8rbdHYNR2JNjNt4pRORdwIneP8HjrDwYxYVrU815IfdSHXwaw4Kw3XhspofrbzLkqzehCQX9gkm9UWikUmj02lb/VuPoIlS3zhpDu9GrkRpU1zTjT2DhPkQ553X39onZpogguz8VFomcLtTuUHPEpHujsH2TW6NABVKmsKvjmUwIO1wUuV2eo8A6n/lBYbECoDQnqtAqlkjJU34BaTSBNu0HIc1wXH/Ub8cRoU0OTA0oCLgmmf+Mg9lL7wapAiv05dwG14LUUXioGmbmj903Jv5FszF9uX8oDaQVYfFWyb0sjdGI2/knOlx1V+J0hezQ1lK97VHBL6YWI7iljCOfgRFNQJl7i19NDNbgy7uMX6SFirNSDjgFOg2gH3/KGUf4TGhg8hZjD3ioIzlwYzYpeAYhmTc0Amk1hyZCsjjnpD5zLBX2RW+Mwh7czGcPxx5n7QeAJfSmkfvbVs3IsX0GquV3x8LWhBxXtKBi9QmZr5C7SXByMoAVEuGar9zf5OX/zlpTs9DAggwDCMv0WGiU3G1r9TNrUw+3oHuqtdIGmJPODa63FGkkGpncoyGuOWfdLZYdR8mNs5jh7sb+xJu7wu24axoetikmlqt+zJViwljJ24BHRN0Qcuz87KLKCPOnet8iwSiHx9AV/z1vZ/3rTealtVy92/XUIXbeqwXdsFJPmnwzSn3fE77LR3pewbe4N30Kshu9/CngLaeYUWSjwKoUg66EJtBsTnV0BfM4y0qY6reCBR2unUhRi7Ra7LB1cwv0XSYU/9MI+p0pohPNAIGIhOiOrlBNC3
 eHvdBp+Q
 d5OaSsvS+/xAgsf8NnEL7IJcRkdqrAS9OL/G2CZB70j5tCzL0X1axPFWFSIvaEubxrdcvfSxydWDK/VzGL1eqvhbVlbIQRieME4+8XtesoqLKu2hzsPG0axRxMEkfviQLy2tk/A16URf5kGg1dWvXaqYaMPJ4bvUbfmZbIZCk59hOwH+ogNhdhYcKcAgTfMot4hJvMNmJiZcjYGACczT2ZQiQPZbl4aI+B+eMBi27VzHy/TPEO4kU1ekBog7bWvBKA9BhyLQUd+Aohe5rvgpTqvsquVfLEKlspGObGqcHCmXNzYySKIjuA1WWV2HX0hxFlMt7h2GruslmnRwA6XZvkWkwY2sUuhySqAJrtqywIFBi4eUSexuvs+GEVdispmxOae0uDa2T+EJjY92MbAqqC/KEMq0OcxuHCeLmx78bKSCQ0rz65jftvPjydGxsN6yYaAIfBH6b2cEgwbVVTH42I7fKhSrxuYPhtTwu03yanl/sLEkE2u2gRYsIcvyIehu30o2/bN01ytgUEmtK1pazft+lgGA087X/3Q6jH2QtCwTkGfQM8NW2R5GjHK95R5xKlqhEzKkGgep3FkteNFHA1gCx5En0yabHX1MZJ2XYAT5IF9KGvQOLZhU4y+POWWSsaeMi9Y/YTICgmBKKbITlLtunyGBTR7De5nvRnmfZy9m/rK+yX5/2NuC43+y3EvYmuJSaR+9k0k4y1HUV4g+lbUjPI5SaqpTVePEOv9Gd4QlAeuUUYc6+BEodoPycAB6Ktvlw3Zcbm3M7qBE8qXCxlVMkIH0DrZp0uJKi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> >
> On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Chris,
> >
> > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wro=
te:
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact with
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > I feel it is too invasive as well.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cache
> > > > about a folio being added for paths other than swapin? Patch 1 reads
> > >
> > > I am actually thinking the opposite. How about we avoid loading into
> > > the swap cache if it is not a page fault? The swap cache's folio
> > > loading assumes it is for a page fault; there are other counter side
> > > effects as well as shadows. If we keep it that way. During writeback,
> > > let zswap load into a folio, mark the zswap entry as writing back, and
> > > submit it to the block layer. Then when the io completes. There are
> > > two case. If there is no page fault for this entry, free the zswap
> > > entry and you are done. If a page fault occurs, the page fault handler
> > > can notice this zswap entry is writing back. Serve the swap cache
> > > normally by installing a new folio into the swap cache, but don't
> > > delete the zswap entry until the writeback completion callback. The
> > > data on the block device is outdated (useless).
> > > Do I miss any race condition with this approach?
> > >
> > > This fits into my original design where the swap cache is the top
> > > half, tightly coupled to the user page fault. Moving data between
> > > backends is at the bottom half of the swap entry.
> >
> > Nothing seems to prevent your approach: the races we (my llm and I,
> > mostly my llm tbh) found (the slot freed and reused while the write is
> > still in flight, a second write to the same slot after a fault,
> > load/invalidate freeing an entry under writeback,  swapoff waiting for
> > in-flight writes) can all be fixed.
>
> Thanks for checking and raising the swapoff case, that is a good
> point. I am thinking zswap writeback can just add a reference count to
> the swap entry for the writeback and release it when done. That
> ensures the swap entry will not be freed during writeback. Then most
> of the races you mention for swap entry shouldn't need special
> handling.  Swap off is different, draining the page table is not going
> to free those swap count own by the write back. Because swapoff is
> very slow and writeback is very fast in comparison. Mark the swap
> device as not in use then wait for outstanding writes to complete
> before trying to unmap the swap entry, we should be good? Can you
> check on that?

I prototyped your approach with my favourite llm to see what it takes,
and three things stand out:

- the zswap entry has to stay until the write completes, so every
writeback now holds both the compressed and the decompressed data at
the same time. Since writeback is called under memory pressure, this
is to me the major negative point.
- struct zswap_entry needs a refcount (a racing swapin must not
decompress from an entry the completion frees) which makes the struct
grows from 48 to 56 bytes
- the swap count taken by the writeback conflicts with exclusive swap PTEs

Regarding swapoff, your idea works: stop new writebacks to the device
and wait for the in-flight ones before try_to_unuse(), otherwise
try_to_unuse() finds nothing in the swap cache to wait on and keeps
retrying.

Is this something we want to pursue? I can spend some time cleaning up
the prototype (my LLM wrote most of it) and post it as an RFC.

Thanks,

Alex

>
> >
> > But wouldn't that defeat the purpose of the swap cache as the
> > synchronization layer? We would have to reimplement that
> > synchronization inside zswap.
>
> Swap cache as a synchronization layer is designed for page fault
> synchronization, which is the tricky case to get right. That is why I
> don't want unnecessary complexity in the swap cache. It still
> synchronizes page faults for the write back case, independently of the
> writeback itself. Zswap, or the swap tier layer needs to manage the
> writeback lifecycle anyway. In your original approach, when writeback
> finishes, it needs to install the previous shadow back.
>
> Another point is to consider more advanced writeback, such as writing
> back compressed data. In that case it shouldn't need to touch the swap
> cache at all. That is a very useful feature because it reduces SSD
> wear.
> I argue that keeping the swap cache off the writeback path might be
> simpler and more optimal overall.
>
> Chris

