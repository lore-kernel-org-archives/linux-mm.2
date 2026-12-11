Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BBA5606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FKgLpEAP
Received: by kanga.kvack.org (Postfix)
	id 931866B05B1; Fri, 11 Dec 2026 10:21:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 893A26B05B3; Fri, 11 Dec 2026 10:21:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 734896B05B6; Fri, 11 Dec 2026 10:21:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4044F6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:21:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AEC2340A83
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:21:31 +0000 (UTC)
X-FDA: 85532066382.29.747230F
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3E4921C000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:21:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=FKgLpEAP;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf20.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797002489;
	b=Zwo7B4iTNeVn+yQ+p/9/MO+UIeg2874bMJBCeEUjbkhONJ4Wpu12M7Ij+rFuiR7UWpD/7p
	kkKcWEShR/CmGZ1+ep2K89wtom9yRqZvZFQiCq55txHFaY6+Z9P39UmjnulMvS0SkuG9xO
	sJPXx+C59NB8AbJUsVZeykU43upAA3w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797002489;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gkiWd+3MQVUbpBORgF05wlMLBhj4MxbYZ9CFNSUfoSk=;
	b=Y8i+XCFA/9RA4uQ5+NfC9g4GgUTN9eFK1HixJI8Pqp2InqjdR0LOeoOaWZ6/b4FUTbN+O9
	/Li+jRr5aWeM7XLOAPO0RBvgtnMmi1y3Ctfdf0mMwUMgiHps9di9IHymrZvtbXzX4fZPlj
	I9qK9ebSBAQ0Cow4HYJJXr3xMimrRd8=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=FKgLpEAP;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf20.hostedemail.com: domain of "prvs=0805eb1a69=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=0805eb1a69=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwUIG1811594
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gkiWd+3MQVUbpBORgF05wlMLBhj4MxbYZ9CFN
	SUfoSk=; b=FKgLpEAPpMVJj9wgwUQa+ftksZh2dQ+123ElY9L4QZHJ9QPuqCZ5J
	qXemM+2AJPQmh6k7y1Za6OyAgZOOaH0L+m3OiDICD2lhW5nBnDa+lU82JYx6qdkT
	n1mfiJXyFxaaaXMRvAfl+kF40xsOUd/KkjKdPWdOSDqkHwjNV2LQbgK8I2zLUiqj
	1yO09hGCw2UfdU9P0H8Ac9cEgqELoT3O8qLgn7yHvsK5E0E1XUq25DWnsVXa2Fnf
	5N1/JNoSD1vKZzGRp0lbOhDncrBWMq9xX3yIvsK2agZKc4VEdazEAox9FLkUpV6H
	VS8jaaQ9//adAHywWyuym3CtE3Ea0Nojg==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jfgjf4fwc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:28 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so799339a12.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002487; cv=none;
        d=google.com; s=arc-20260327;
        b=r6dB1QI5JCedJxit+NK0UW83yyrY5rq0ScmRQy587vVrVrt4NZ0aY+AMLS7nT+ST9u
         lRDk9j9FdePgYPHuM5tRxmNnvgG4X41lBHJ2MmLWruk9YUC7oBGxAhJXQ+tOyGT6mjMu
         xFFWS5hvYYTNk45BBVimI+59ZwQOMlj2PeJtlJ0Q+HOL5AkH82/Wm110tHFj4yuwjQUP
         Vwbv6F5C6S/nr1nbVyPo5EPt84aSyW79h+8RwPCZHTwy6xGbp5kr/2z7UvTmKoF/6saq
         j9Rk+qzZ2ljlb7kSEmTPpaEM33UfdWdiKTMTPuf8c6Q8EqRyEO+uIdtQjxlw93obAcL6
         Ma/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=A/SnZnT94liANvPba2sgcHBJtmVByF7QT69btdDPBIk=;
        fh=asTV/Ja6ds11VA3NQw7au1VKoBKPnIB/D1pZLDdBOOE=;
        b=lWfEyxYyDNOl8rEYeRNkZZhwRiWXh7fSQgRJF+naG9lb99r9/Pwx16PLdeqABEuECQ
         gTWk1QUsJfHSWhuUwZs7dCxqstb2qxmGPbUFcq/AjW1XOIY1P5w5eZNJxWoz6J4fu+Qe
         kCZa1kvcZBfsyL3eVHzAi3PuPAMtPHcsbndRzoWB3y4nDRF/wRu4Xngvmyw/qpAg3fc/
         juyBX0ha6UsQKYrmbmhymd0fsRn4v39/5W1wLgENkAS1wlmZz3PJOJgciyrcD9YndcgN
         qxs/eGXmh+3F4IulJJbrtw0+qMQDjHKXihulDIP9OYFfATijUBf9H27ADu9usNVB0gAE
         CRkA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002487; x=1797607287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/SnZnT94liANvPba2sgcHBJtmVByF7QT69btdDPBIk=;
        b=B/R3o0sn0S7JSjjm3bqB4pe26DCZAh5NQ7/hE9PKgoKxWOl71NVPwfOcttL/0Psofv
         +M3enVXbouGqBWpenHm8dN2dBbmNLNRfmIHlBAYwAY7VGTdFqHd5zbvxY6E01vUOV3nb
         56rDro1n7nbJSih6g0Tg3WlgpuemndgrVClBPR6Joz9sYZILlJGPJPwOtUCTSOyAOde0
         zd+yigpLEtCvVOcBKKLqk3FzEc+MUbpEKKSTH++dkNzzHB9CJrVOYMvXIVKueKilzSQA
         6maJMgrha+XdwSGP/kWWetG76hniHO8lEyO/FowYWDYqnpipY1+lUA1903z1LUDiBBPk
         PPZA==
X-Forwarded-Encrypted: i=1; AL+hErH9dStxfnIBRDreHexcKYZVKxZCgQ1PIPF6nF52QmWJY87tsWivQ9+aqqw1RsFdDLGzzLnH7WxMqg==@kvack.org
X-Gm-Message-State: AB4q+uF2NcZ2ViXodOYSftJNv4xAtKROyvWVS7yfYdnUJu/zgn9C1yA9
	p7Ksdf9IznaUB1YGH9FNGxka0SUriSe3LyTv5LuLbs8l0ewBR0B2LrOb1Zgvs373EEVnox07Itt
	FPqlEhXy998NQ+4YgiyN95woN6M9wURJ/3frKmi1N67gLBtJIp6YgCcP21xBeXmTTNdChW4v6sI
	6GUAfR5VQy2zPX/z0fEmwtGK/p2Q==
X-Gm-Gg: AZFdTZc9kKiCkKn9a+S+xC9n6yAcZC+tuIKr66n2bBfY3sHwYfzraDvRT3y5HJWFcf+
	931NAUppXbqFbUfEUBkA0BGYzNGKu9gv3CQo1mu0JT69L/Lsax5juYd7FsjhovAKXqmGEbJ4457
	0RtbcibOCeBo9s8k85nu8q3ZZIsacekBFRngZiozHAEds3j4WfJE9u7vn99Q0segPdzh50Vppa8
	LfcyUTFPvR8id70NA==
X-Received: by 2002:a05:6402:1e8c:b0:6ba:8541:e537 with SMTP id 4fb4d7f45d1cf-6c16d74bdb2mr1832251a12.37.1797002486453;
        Fri, 11 Dec 2026 07:21:26 -0800 (PST)
X-Received: by 2002:a05:6402:1e8c:b0:6ba:8541:e537 with SMTP id
 4fb4d7f45d1cf-6c16d74bdb2mr1832216a12.37.1797002485946; Fri, 11 Dec 2026
 07:21:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
 <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
 <axsV3Gb2Hg2V26Gn@quatroqueijos.cascardo.eti.br> <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4wFjvV08oWfDr_7gdjRMafHWCcRHr0R5=4QPOjWmvL22Q@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 16:21:14 +0100
X-Gm-Features: Aa3M54qbNj00SgHg6W2gC2yR-2NRwqnkeN10zW1qUK-kC1iCEtZ8tcc-NJ74-ys
Message-ID: <CAEmasaVGWCA7qZXhy594mCJ9sWH24cca7FQFfqxC7hJc7=xWmg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Barry Song <baohua@kernel.org>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
        Baoquan He <baoquan.he@linux.dev>,
        Youngjun Park <youngjun.park@lge.com>,
        David Hildenbrand <david@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>,
        linux-mm@kvack.org, kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: WkiLbpEiknikAMYMbQa85hHuWd718TSf
X-Proofpoint-ORIG-GUID: WkiLbpEiknikAMYMbQa85hHuWd718TSf
X-Authority-Analysis: v=2.4 cv=YcsodARf c=1 sm=1 tr=0 ts=6b1c14f8 cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=Lcs83msnGlV0oiex:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=GvQkQWPkAAAA:8 a=V2sgnzSHAAAA:8
 a=btMTf3E1J6yQtoGDCcEA:9 a=QEXdDO2ut3YA:10 a=Z31ocT7rh6aUJxSkT1EX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXzYr6mZYzIwFv
 oCF7k/OH1HGqVFlOELKXVNtMDpc5pTAyGctqZzLRpTEYfoJ45s2cGHNqv8qaiLDYX9dCoBfGjEl
 9UROU5I02SJqA7xyVL/NfEMpDyI3Pyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX5GXtKouftHZr
 2U29Imb63R/HxdWI+RhzWMJlnUugThU+yom7LaldklObCmRcIxK4MLaMm49ZN4d5pKf9OMfDHMl
 njW79sC7gowH0fkNoE4ZGmaKLOp4dN+sVNQKgGlFp01NAwgiUCdeUVFQJU19Ohbd7MSbP5rbRIv
 wL5vFOBRQL22zrtikdk0sfBE5a99DeZU8ORuOhPtw3Ra+2Q9eDC8FviGkeuvlqV1WDyhy2Wjark
 Gz3FNJ9Dfaaf9ABFW33suWiKVt0SxrBxXrMDosnfuXiVJw88uYz8IRFjkqby2wScSkPu/RmBM8B
 lWtxHl0sZ6i01SBoDJz4El9ipbIDM9Mz4xSWhRJwgwFMie5h8c+eGi6eOfiTDThLRGqKt9QlrHh
 nbII4HUQtd/W4Kgt4urd4rStz9U1kgWKzQwGM40svXvwOWZbrB4ovYw1nLuqxG5Ip6/JCsRstzw
 F5/R8hcA86RCDclotPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Rspam-User:
X-Rspamd-Queue-Id: 3E4921C000A
X-Rspamd-Server: rspam03
X-Stat-Signature: cr37qtu6gtok3mfofazroyxnmpch18h9
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797002489-613371
X-HE-Meta: U2FsdGVkX19X0v0XSYNTfnZ1jRGt27M7ejvPbpqXzDYATUf1B6c/CAuJhyJ3w8K/emKKUqeo8/B6GYF5EOR88N/f01U7nR1YeueMHmZkLWgdQbuGVdIW5FFqsJngKH09T4tDK2JqCh+N9nzUOs1bHULo7BIaHNvc3Mk1kleNX2vzqtjBI3F0yDpllgWFnxXPCkqiEZcY+vuo+dtlYpyjcT0anBa0MCUqlO8GCzVG7XOOw8aQvZ6z209nRdPU7GhUrKvfZkRT5/ktHiZUCjGkbp4oIdSWUc5dKWAYfQpoQeRCuHDRH7DvI91MRV6BspsBsiyFzgrtAaVpVUjOQBnkqoWFlLoH0AHDgXL8LvTypvC8xSx00hjmFREFKzhf9ydx6B4mUNgruhv0Z2efdXYGo+F0+qna+fWbYi3MZPlVZsSSJW9LUHOSB98OwO/ZzaPJheqyFzec1OPjDE7zk050JiBwrIXaW1UeWNYwz/+8s9bgJ7yWXCuibZLj8gbMHfyW7bhw7r26XLbbunqWFihh5fvhSAawkgF1EKls6hCvyeBLfvRH2l+/G3iSnOuEJtVDWddCsq8vUpZXHO8UzOayxwSUEPWFQkcXdQ3g6Jh71ONazL0XOd6tRk/3bo3j4yReYHfB6zpVFPvJH/wZBJ+P8TxxctosWM0NxcdldBtLuBPw1QdptfZZpC+SbU04VMtnYfRrbmW2XR3rBjsbbCpuYs6wl7kVpbFFht2LTpja4bSGaXeJ4Hjh3oDYoGKBw5vu0Lg3kBbNU7yqyvNsRhNY4vfuZEmyIB2fXpnyZ+sVOYbvx/56fd2Mr99FeaxPLBYc8ifBhmsa27ZHP5KnFQbiLhDE10b2HxOiw8lx5l1Lr9xr2Ok38/HtnYiwJ2QqQpsUsm20TUMAkcsnMQEnNXL1UsAdkFfsI27bOJvdXQdwBN36OVYO1GYvwyT3j+gTBinHQ8TGLzjm1aq7bv/zL0t
 zKxUP2+1
 ta20Nvk57tn83W0VTcn/s+FJ5ctiOxTS9JzVxAEU+s0O3agfDmAZXRKZrc+1UpeU4s2IdI2BbctWHTjGnd6D+w8HGrJyefyvdj0+a74qFE5oSMbzfW52PSK7/xARyxA4/q9nUGyo/dhDZWOEisM2TN5ZL2ujOJtyj2JJZq5YZEzHm3AlmHs76lycf2fnwqjI9aALQzgJwsFXpT2tqxdowe7BVm4ViDzJgHgqeEkXCOk0K828vBaW83YNIPGPwq7crI+qsmDgVkeMIgpsU2lSQ7Kn8LKwd/YCrNokTN5V0LVv8Dq52Hy1b5xwbrybddlZUovAjB10CZxlnqcrZCREaK5TvX0xdjWqOBcoFkactA6P2+Od6yy+TU7MzuNwgJK+FS6G2SYRcJf2z6OnVrxGoPZGQeX0cgZXvscoQ64d2JSnOVw7gZ+4z35O/N3mbR5nvS8ArLtVGYUKlbejvJj0DDUCvoGbQiQDVEmQ3OrilSEIorCq5OwIVvZbZoeSVvDyYO4OoUlww43WX3Q/HvNxr0a2yAiN6glp2sYm/sjsgkebTMPbO6BWsOYaoxXALVqr17R4cubDcR6Nzl2yvIwYuaqoTOUWZ1YDz8U1q3Gt0B9U7esej0smALhfEFVePpxSjdvmdbDd2SP9FAk2GXXMfTG0+bz8Ayg+MtpUE4crc4ZQTwJoDNRN039eg0+5gsMDHdXXxLFoJrDNw6jBOKzM8yAYvKT39motQ09PhHOy3wx5LzMtEEu0ktd1np38cQiBbo520AWW48hrCmMrvYDYRgw1/3K/ZIgkCp1PILyA0wi78XHA1Oyrp0mS5JQVphfZ0TwrzGIYJBXCnCvlQOW9jWj1rMDOgEWswQ1FyzwTBt32mZhknjXfRc8aV63qT0BUM6l/60Jj+qcHBl5NIk15sV4BRY1+8uCzdsXvktP8gZixrbE5sZc3ZqB253T3/SIpHmtmNEs/KaMUw7Tf01wjv6qOTMDSX
 gORS0YAM
 o4JwwkKoyrHX2YfDKRQE5SMTXMd7jgRl7pmc1v9yY6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On Thu, Dec 10, 2026 at 11:18=E2=80=AFPM Barry Song <baohua@kernel.org> wro=
te:
>
> >
> On Fri, Dec 11, 2026 at 5:13=E2=80=AFAM Thadeu Lima de Souza Cascardo
> <cascardo@igalia.com> wrote:
> [...]
> > >
> > > However, does this bug also occur with THP_SWAP enabled?
> > >
> >
> > I could not reproduce it with THP_SWAP enabled. thp_swapin_suitable_ord=
ers
> > calls thp_vma_allowable_orders with BIT(PMD_ORDER) - 1, and
> > SWAPFILE_CLUSTER is HPAGE_PMD_NR, so everything works out fine.
> >
>
> I see. I guess we should get rid of this ugly "ifdef":
>
> #ifdef CONFIG_THP_SWAP
> #define SWAPFILE_CLUSTER        HPAGE_PMD_NR
> #define swap_entry_order(order) (order)
> #else
> #define SWAPFILE_CLUSTER        256
> #define swap_entry_order(order) 0
> #endif
>
> and make SWAPFILE_CLUSTER has consistent value for both
> THP_SWAP and !THP_SWAP.
>
> But I guess we don't need to address that as part of the hotfix.
>
> > I wonder if we decide for some reason to make SWAPFILE_CLUSTER smaller =
than
> > PMD size in certain configurations that we would need to mask orders li=
ke
> > that.
> >
> > Even though swap out on non-THP_SWAP is done on individual pages, those=
 may
> > be split large folios and may end up picking adjacent slots, which would
> > the allow for large folios swapin. I can't tell how likely fragmentatio=
n is
> > such that it would be unlikely to get adjacent slots, but on a freshly
> > booted machine, I was able to reproduce such large folios swap in, hence
> > how I could reproduce the issue here.
>
> OK, thanks for the clarification.
>
> Yep, there's certainly a chance of swapping in a large folio,
> but I suspect such attempts would rarely succeed, as this relies
> on a contiguous set of pages happening to be swapped out in
> sequence and getting contiguous swap slots. Meanwhile, we would
> still pay the CPU overhead of trying.

I was surprised by your answer because even if the large folio is
split, the slots for the contiguous pages are allocated one after the
other, so I thought there were good chances for them to be contiguous
too.

I missed two things:

- the tail pages get their slots in reverse order, which make
can_swapin_thp() fail.
- sync devices prefer non-full clusters first, so there are more
chances for the order-0 slot allocations to be scattered

But Kairui actually fixed the reverse order here:
https://lore.kernel.org/all/20261114-swap-thp-split-v1-7-dfa8d4fa448d@tence=
nt.com/.
That would make large folio swapin more likely, making Thadeu's patch
more relevant?

Thanks,

Alex

>
> So let's just go with the change below as a hotfix.
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long
> thp_swapin_suitable_orders(struct swap_info_struct *si,
>         pte_t *pte;
>         int order;
>
> +       if (!IS_ENABLED(CONFIG_THP_SWAP))
> +               return 0;
> +
>         /*
>          * If uffd is active for the vma we need per-page fault fidelity =
to
>          * maintain the uffd semantics.
>
> Thanks,
> Barry
>

