Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24271606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XmUkjWOA
Received: by kanga.kvack.org (Postfix)
	id 1B2136B05E9; Thu, 17 Dec 2026 13:17:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1898B6B05EB; Thu, 17 Dec 2026 13:17:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0515B6B05EC; Thu, 17 Dec 2026 13:17:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D42366B05E9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:17:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F07C0A03EC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:17:32 +0000 (UTC)
X-FDA: 85554282744.20.7254322
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7EC78120006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:17:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=XmUkjWOA;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797531450;
	b=FZpE4JqZaT5BhOx/DBr7elbFsaCltcdefLNDPEDxpczdbQYRZsbK6JilOpBoZR43I68ghC
	Bh9j8jWYmQ3+T8syNWLqxraZ8T/3mArGDAk97ANGBgb4+MNvhElOrds11Zl1CyPVrMZliN
	cPeo3b/xN8PTYMFTWb7dvoWDTmwYqnw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iTFg+ntZXXQPoQDYiPqzzJ7G26nUhqGFErYEkDrsXDY=;
	b=3lVceAsw+QjFIfzxEaNeH/3jxQXvxuTlwOnvIHnunrfJ0VQ9MREBOqE3WIjFVdLjwy3sQa
	3bgfhC+yVEv4SU3ZU85Pg8cbY9Gp9TV9Rg7L8rgNZOsrkwLSuqFQzcz7RF1Ng9ikVOWE51
	sqGYpvGNUGpNrqegoqk59weSzgQiY9I=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=XmUkjWOA;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf29.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4O5j650442
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:17:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=iTFg+ntZXXQPoQDYiPqzzJ7G26nUhqGFErYEk
	DrsXDY=; b=XmUkjWOAZ131WiZ6oN98nX4Tq5te8d6XlcpdBiwxYjlrVkOHYup5s
	+a7rRQ/IWmBy/vS8zihylAUV7UftB36QOGOOnvAj0toZCzms2h/ppD8tlaAAQPdz
	ndmVhYeBExlIZszZmUkIMjPI6FNa9INJWvdcN4if++8rA9Rj4XbVqD682YatmOUs
	Se/CBZsyavUvWctdzCiQdV50lpa/mzaw1hV/xRJYQQtFthLZOPR6ZPC871GTo5W+
	usKTGNlhqjjwnFzUJljMsdLhPz3/ahZuYfnKwl7zoJuL71O+V3PQmChPVbgfLKWK
	FzWbBvPzuZN89fWa1LvHT3dckNStUVR0Q==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uw5x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:17:29 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6c368d49aebso1044214a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:17:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531448; cv=none;
        d=google.com; s=arc-20260327;
        b=hxf30Wcj7rhqfiwi4TEaFS3Zk8jSlb4GMwq786y0ze9JtQ7Go8254tsnYWRpAOTNM/
         fCWxZjx7Q33DMUizcfYuP+kQnXgSV8ILvBYM0bhQj0OVl/mY6thOnY4m/ZLvIGmUrfXH
         0aJ141wvouhdwAXOKZhjhKQusgl5FRu0RXD3WgRh8Ip6XUV4r1/2vvQG5OWD4TlpL+1U
         3wBZMduSuxSeBG9RG/Kkq0e/C/M0TbtTIAy3AaLcRHPf5Oyw0fwbY3bD9yOFQw+Dgezw
         3YhIzqIzkhTzmB5rXE4NoB+B7CrrViA8SgaXie6zXHPize/c4Wpy8W6aatVcy3A6eN/1
         m9Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=+TCoqX/BBAWiu6KmwDBX94ZKwe3I+p0C3bSU8K+U2QA=;
        fh=7kdGQHXFu7LeMJMnlgULVOD3yMsSWdzKuSF5g876aG4=;
        b=sfsnI2ZxoE4pYSfCH/jqnGRZOfLszfc5SRSuZuahIE4CQHqCexqGhs0kbXMrqcOJqL
         mlox4a6zXo2vRGdW4ZxdjX/JbfHbrVJbRHJjjuNKD+EdlnjgiHgYvIrw9XozoQPisG5k
         DZMBtNI749Z+2z10rT3IOuKvEL8IWAjzmf0+YdOdH7oyoZ08gfD3ny1RNcnO7fWZC61B
         aEdiu5CrZXC9bDBtYFBvA1K/Odx/zdYC23z2zvmD6VaP0kgVYDUOloFv0c+yii1drD78
         4kOZhue6QUKG8hehmLictNSz7r8km4yyCTecgu2wrgGoUFcSWi8c+A8pYkpVVO+gb2Af
         habw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531448; x=1798136248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TCoqX/BBAWiu6KmwDBX94ZKwe3I+p0C3bSU8K+U2QA=;
        b=VQRs2y9Tj+j8lcudCiKB8Z8M9Yv45Z3Mb4PLmnnFd6IEFJ4n2mKAry9A8gqxZsNHFL
         JVvGgNKs5Bh2xaTn1cIBsybjgm2llIkIVJzwb6Cv0/MB3ssAU+6/t/CZb7SrZcC618Mw
         0F1GE8/mxHCwCYnF7T99KZSYKihIMX5yb5yZHUfbs23oUEfu6gymiBeRxx12L9rdLTCR
         M/Y1RNnJEvhmc0x/SmO2kjzYgbIE4twTtCM/A+eVEGs6lR/wRCfM/OJo6cHHejeO7+CO
         xNh0/rCLH5VaQRvYXDVLBrZb/+xLf5L4Qw60vdNfCns4pJ9LPxbhYSktHTADIl3wQ8Q/
         ksPw==
X-Forwarded-Encrypted: i=1; AL+hErFZr5jAib/4mELHS/suN+tmEUhWFSF6y5ozx+PCrTTHJYeWaNmrLv7I7vQyT9bthFt40Sqfr5VvfA==@kvack.org
X-Gm-Message-State: AB4q+uG2rAlu8sEZsMrt8ppFYTnWRLU9bS+5VACFkFpzndt94JzF40zA
	g/UyyBgpkzZmhV280JdDlTJd6+mB7E3Q/HtAl3IGFbM3M7tPRiJKzkuUYgG9svk6eDuCHvi40Q2
	b4L5ouhk2HVVScXIFNE675ru1qz3cktNBTJUTpw1QuTMvVOfhRbOiBCWP5x13+7l+Uf13WZlcQq
	VhAsUJMp/MHnsxEV26H81P2kiJiA==
X-Gm-Gg: AZFdTZfF0K0//5XYkZhLXW+/Szl+3eQJybroPNzTOrbx38BwkdsT4DuSM6K6/nYBHq6
	YOO7y1D/80Wqjy7WzE1MeuXAXnQhR5zBbyqesFKuQvt3wl6KfoWZ2IuYEyW+p7Esvn7YLxwui8V
	/lRiYbMO+ye2ZFTUz8WISEhtwt1zQ+tSiAertsHTD2N47ia1b97PHeb9tTP58aJMjPZ2ICvnZ0B
	moPIHTf95TFUoihKeN+i3ekk9Xg
X-Received: by 2002:a05:6402:c50a:20b0:6ba:1347:5cf with SMTP id 4fb4d7f45d1cf-6cb31ed6ff4mr1276939a12.2.1797531447704;
        Thu, 17 Dec 2026 10:17:27 -0800 (PST)
X-Received: by 2002:a05:6402:c50a:20b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6cb31ed6ff4mr1276914a12.2.1797531447280; Thu, 17 Dec 2026
 10:17:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org> <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
 <1c69cfb6-7bc0-4aaf-8722-2dd8fd75780c@kernel.org>
In-Reply-To: <1c69cfb6-7bc0-4aaf-8722-2dd8fd75780c@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 19:17:16 +0100
X-Gm-Features: Aa3M54odRpeKA7TvVduygS4_079ghREKl3DXioIkVdRa2mS-88Zas1KvOp3j7Ao
Message-ID: <CAEmasaWga9-7Lpf_nFThAE1A589vzxqU-P0T6=mq8njdvwisEw@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>,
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
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, Kairui Song <ryncsn@gmail.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX564iOYGVAQf6
 xS/S584GSCVYnPV0lku7E6SFxYIVq4VUHjIZabtKLj8Du38xEFRETxkT4FrDXO2tQ6nHkf73iEp
 kDoS3u/XJK9NZiN2rWNsq9VfiooitXc=
X-Proofpoint-GUID: fQKEjw_JaKleOs-jvFsqYbZ0yd1Fz_UM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfXzzP4Wppn3csD
 L3onlNOHRghxGf693eU6Gadk6T9NQxRGkyjIlRFgXYCh20v068JjKYh9SohKKXtMxxpaFKzVuvA
 7sojEOGMARswMD43mo39zh6xBONf5co5x8tKcKmKpRSW6EHD6kmfgSIqJjEc9MvIECyic8F7Xlj
 64MYqYh4KIqqKMfkryg4rBOz73DZH/v4+/0dNxDK8YwpSKyVHFiS1ZGEN1isRuAlHvFA7P2FTg4
 uDZl0iORoHgurEINQpt01vWf8i/onTQQIhp4GYlzoj77ExU+sTyocUePokslJZ71VPhe1K+bxTa
 DcT1RSfIk1LBcvd4HoUlVlpjSSB0bFcxXNQxM1yhx58+JcNr1zcO+ev0yfNwzMv636QJ0crPBo0
 2E/a3J9Yq9YY/ZGAgkeTg0jXfz17Hk69d0S8saP2wpsgMRthfj24kI3UTXOXNYAQNUFEHxyuLgQ
 SFg8gaxCp/SO98n2VpA==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b242739 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=ryU1XuhjH-UeJikQ4tQA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-ORIG-GUID: fQKEjw_JaKleOs-jvFsqYbZ0yd1Fz_UM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Stat-Signature: q79171jnyx9igezjw58y3oag8wkzku4r
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7EC78120006
X-HE-Tag: 1797531450-443063
X-HE-Meta: U2FsdGVkX1+Z95DSduE8VXGEvPbdObejt1S1i/0BbVix7/3ADIVxgFwOSFTYbcBd9CGakxk1kpfvp178Nvy8k4atyxyvXqowwYp+7pN2ANpUM8bSlBTOAO/rYxeLzteKybPaIfo23/uuLW3bdpdlSAaAmw3+ADn2wYJNBc2wAvy3jfY2fexZoH10hoRGeZJg/xaxwNcmlLJoS9CcOnYsXWbqYwudoqg23/5GNkup+mrfGIZmZ7iKdAnd3rxhCCBEFUK1PqMhWYhnGk7U0VzK6JTqb9eTJOwkvds/lhe61N6jPY4RwVjaW7AQInEUxKz5BlbWh4lYXdROgmyy9Kq13MuSNylXG/qvYN9VJ8rCr5u09vJ/CGXQLe3ZxEurFvrYw9nI+0ZUivzFANjK1guzQsvdXh73y4G1pvWnqQuCGqnZN/wM69ExFROc0TyBtTpvW4kvSZRxRMNHHhaVznAoeHCQ3yklSvMxFj6XwzWk5NaMBBtU1hDpw4brhhCserLQu1Yj1a8/cvgO9kyxCz647ZuzAM1uZTcZv46pxD9pfbYHuleTiu4AerCJX1mTVqx78nbE6NoCIqxqdyDbFO2eQrM1vNy9Olqktzy0XsQzI2QUUyBlZRXTZ/vGyIaiGab4Hvib6B5xSC1ByzDBww1I7TKXb3YX3rFEVk+miGN8zaRbhK1AYAEBvqesGMHjUq9fHlmxZMJjGqtIO20pqBU1qCg+wwuRm7yZRcDz6QE0U+UKEkqAcpBmQoEXCVzVwV3A0KUgQ+PSAY6+1sfc3aOQ3jLFWscnxPF/Hzxk8fJUL0omHEVtEfijo6YYQeSb/dTQu/bmlzEiTInv1U1hosUpow8R1yQ7qMpXpWi5dpg3gdHCz0M1Ns93da/Otl1x55BPKBlwOapQQH+wrQSpH+TVq90B6g2WiNZykgUXyB8czupHC2RDn5KYptWFQdCxfAaskJRVg6sqQHnCTf65K/C
 AvbLcFsK
 QUJqpJ55qPG27wsTGL3gr0dYS49cc33q6gwB1c5OMfXMYUK+1kgEcYpxRM/wQd23I5GfGD2zLZ2WzD371JfzIaybpgONA5oJ/tN7ev0Nm8nmH+CpR2oIOayKNmM6FHxv+6EQrBqDvTg+o1+QYeMC9nBSXJt9Vbek0++MXBmNu5IcYpqqy1X3EZ0K2a1HrrMIBo655ZLf3fodTKB9vXomSBmjKP3Bg0h871IZ58mJqeoqI45zqupvqf2lsMcBzuwtCgn1AHfi5RfaMEEV9IBEwR9tT3Erfhu8a9qxJdArGtuCjWtIVTqK0KnFG2AxKLGm5v7UlKZhlZOU2CvBST+DpuSarDiZKUmwokH5QZ4bpahqmdxXUF3/crmKp/MA4KioenGHfuKTcH3BHyJz8ozlKAFNv2O/ods35Q8HOv+/Se+8Z+gLLCrI9FWarG3yTtyfREX4G2+UiLBlc8L3CYZU06lr1tq+uD8jHSDAok6clKCdAx1GAHaYmK0I91/3X2b8BzydxXfCd4a9oa3PtGiszk5xPhOLG9HBKPKSmFr/AYEDmuoyoBRnRXstNX2XTuot9ucL6wypYIhVDraAKo6OSwgZMLriOopkB+mmElHkR1nMP9wOkUdrDft41yKgYqV85gzMPVbBUm+pdaZXqW3N/qX/eJFqp3cSfa2RYpncURRKemshw05VHODg+sQxnMRLUpuRvx5dQ1nlucDHwOhRI4DJ14gDaWbgGMIuMAAzcUBMSRiI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Mon, Dec 14, 2026 at 11:06=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/14/26 07:59, Alexandre Ghiti wrote:
> > On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >>>
> >> On 12/11/26 15:15, Alexandre Ghiti wrote:
> >>> A zswap writeback buffer displaces the swap slot's workingset shadow,=
 and
> >>> a new shadow is minted when the buffer is freed, at writeback complet=
ion,
> >>> or by reclaim if the completion could not free it. The slot then looks
> >>> recently evicted while it holds cold data, which is why it was written
> >>> back.
> >>>
> >>> Keep the displaced shadow in the buffer's folio->index field, which
> >>> nothing uses while the folio sits in the swap cache unmapped: it has =
no
> >>> ->mapping, and its swap entry lives in ->swap. When the folio leaves =
the
> >>> swap cache, give that shadow back to the slot instead of minting a new
> >>> one.
> >>>
> >>> But folio->index of an unmapped swap cache folio is not always free: a
> >>> folio shmem swapped out keeps its file offset there. So use a tag on
> >>> bit 63 of folio->index, which a shmem file offset cannot reach on
> >>> 64-bit. To make room for the tag without reserving a bit of the shado=
w,
> >>> i.e. without requiring that its bit 63 is never set, store the shadow
> >>> shifted right by one: as an xarray value, its bit 0 is always set, so
> >>> dropping it loses nothing.
> >>
> >> Yuck, abusing ->index this way is really disgusting.
> >
> > Ok so what's your take on this issue:
> >
> > - should I find another way to use ->index?
>
> I would definitely advise against overloading the meaning of ->index by u=
sing
> magic bits in ->index.
>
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
> I am clearly not swap expert. Which of the variants would be the simplest=
 one
> and wouldn't require us to deal with things like "On 32-bit, a file offse=
t can
> use every bit of folio->index, so the
> shadow is not kept there. "
>
> ?

As I answered Kairui, I'll dig deeper into ->index without any magic
as this is the most straightforward to me, I'll get back with results!

Thanks,

Alex

>
> --
> Cheers,
>
> David

