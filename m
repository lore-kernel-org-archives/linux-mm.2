Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4A1C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RPmooswu
Received: by kanga.kvack.org (Postfix)
	id CFFDD6B05B1; Mon, 14 Dec 2026 01:59:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB0276B05B3; Mon, 14 Dec 2026 01:59:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B78226B05B4; Mon, 14 Dec 2026 01:59:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 832676B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:59:18 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 117791C3D0F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:59:18 +0000 (UTC)
X-FDA: 85541687196.27.DE3B3AA
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6B871180010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:59:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=RPmooswu;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf24.hostedemail.com: domain of "prvs=0808629006=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0808629006=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797231555;
	b=Smf00qx2+vJdk31I3+vdgFCskfapg+WX6MqUdcMZU/GQjHuqGxcjR1x2OUPsBNEa95GcKu
	bH7+AlF8GSSqY6udYdyZYSphKK5Tr/q/tjfSmoeVQTv+rO050LlmYTCYGIlIaljn9/XDfQ
	20viRfNbdn6QH4JV9mE3/F8KwPa+OhQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797231555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jiNqs+2dhV1eO7VK52C0vq1k48DDTCfdGx7AGFS16mY=;
	b=BO+5CNzmDk9UO/YtmxK+Qp2Mxv0VRJg+31apStoeu7r/gtr/oWn4OdijNM32XfXssgI9Gp
	tHP4nUQALHU7pOossgKl2xjgezCx3QIuP4MPeSQ3aAgq9zOOICu/aQH/XIS/mtZhT8UeqC
	XAZJDN0uEokGXWRRBoFIJczToiDcTng=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=RPmooswu;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf24.hostedemail.com: domain of "prvs=0808629006=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=0808629006=alexghiti@meta.com"
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE4rCsg2790151
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:59:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jiNqs+2dhV1eO7VK52C0vq1k48DDTCfdGx7AG
	FS16mY=; b=RPmooswuCBKOjbW8CCu231SWdUkXYE718lgQhOnEBd05ua3rQLWGJ
	u9FhZjXu3Wl2nZvvpXxOmeg/lJo0T9VnCzjLXLipDllNSgBwXTZIgHCzatJW1ocD
	YB9Q5VRHhgCOnptA7UyG+iGlOwuFufrl/0pSzmHXm6CxpNV3YgeUu27MmJld3rP/
	ctQKQ3Wxomtzbrswb+Y1/UyFJPxkZPlMKMZmuCyKu/C7gwodOO2EeWUGaZtGuQny
	xaXebr9kLU+ke/NNDj3KY1bcPS0P5dfgZgQdbEuQnuZywNjTZNrY1o6obiUXXMaC
	tCxKcZxvRM2Lw63cLOycocCuG87G4CuuA==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhurmayep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:59:14 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6a615ab0c06so2045575a12.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:59:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797231552; cv=none;
        d=google.com; s=arc-20260327;
        b=Z8VxrSn6Cb3qyY2vTP8i33JuICl8LV358aZj6CztDdO5xFbOiQLWhmoc3lgopQexCc
         EwgivU9rzvhDgbG9sUUxGiHLPnQfSnoCXwwk3CtLtu4ilrco/DRxUVI2UDiCewF/B/OZ
         ghSfaRedefjvY0QtpF12UIjZdI8fgPhMPYJx6qpcr8x/M1+XgnibxYp4cx46xXoNEU4u
         GHG12C0HCIeZ9eZe9HGGcnmb3LRYZ9hZmAHH5E+SwknkSUFk+Gy3VHsnY44xEb82fC0G
         xCk0iJDzlWa+CtugKt2TWIC9nIDDxNyydxnOsBzmli+pJmKoGEYmkQhHqLnzGtIgXT3i
         5wag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=zdw65oKUw6NZRDfGeHbq8vWP4+o3ukTcnaW8ba5HFGY=;
        fh=OIrsW0ayfMwNdHI2IYiPT2HsuzKyEQdqR67H2RMonW8=;
        b=KlkS9CSvmOJM0EIhzomSaFoFyJ0cxkg/fpJGTmt5VLwyjs1KGu9vXsKGCXSCGPq5ut
         CnfTtgofPxZQUkgIZdGIlPHoaSERTwc09laHPlTIsX0azayVYTV2fy5sWrDHkDF/6J4q
         eGEEEzH5R9waQXR6Nk4DT3zcuZlWZ47S8rXl1akKsBbkWf8BFkUVA3HvZaQ9UGHHbCfa
         /BfmmGKno0CXDUhzIkEFOemUiOpSdclnFfI0N8WAFK1Ki0b/DhSZKhJLZN98fRFtV6Ix
         JqxbLBw3/DOBbblu5d63Mqvj9K6811P3squ3EXdHkb8M9O6Vz2mrrJ4MkBD1+Z/aJWOM
         UvaQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231552; x=1797836352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdw65oKUw6NZRDfGeHbq8vWP4+o3ukTcnaW8ba5HFGY=;
        b=zPuNRO39JwNO2r3G/at+bF5nAI3vcu8XVVf4+uQb6D4guX5RzSNNRmdcEepNWOMYX8
         DnnQRg6i//UEjzLZ2NCb/NlhZf/X4aujZkSYQtGdGR9PHeo06ZOwFE4mZbKzH0/DZWJc
         tjDDBZKfrXzKeWfGbnQblUPP1k9HW4wZl0jdrND+pyFCbPMl4zRPE7vWtLoTX0OCBdL0
         pczT4AIEa187T3Y+nJG6DEjTaC77IkgJjHAfrmXLlPCs1evtB0EbODoDJaLUGWcep0V5
         YnDof/JV70rmPJ5ahJN3ui2Q4u9GxvQ8IN+Rt+PjIysAojYfAj56TkoIbEYBogFo/Cft
         ECPA==
X-Forwarded-Encrypted: i=1; AL+hErGep3adoHVBM/XwKBymlvW5lLXMdp288SldjDJE+LiCiFQz2c0/WNLZuDpUlCjnqDsFqpCaOQbSoQ==@kvack.org
X-Gm-Message-State: AB4q+uH0J4wCQkbdOot64mcfszFyw+HcH1P56+pk+SJl7izyUKbVvU1K
	j8UKbbToIDXHpjTicI8u7gn5sMkuHjC6s4y0KfvrmCLGzSynRWpD5TCKz310PZACUHndlHtHTev
	1SC+dWBT5Xzo2XYUnUzbU4ZgaR8C5dz/3+4K7E+jBtH9x6rNoNbuNhafzAkVD8aXMr/lKcjGqD3
	xhNCFJySmRBRYFstA6BTNjFg809A==
X-Gm-Gg: AZFdTZeuj826teAdNX96AqhtaXjYhDGTtkj0nRN+XWib3gfrTntO01dQ7AxvO4e8wS9
	wJGqJYeZIO6Dv1CmyqcszGo4TfLtzaMJetRXg9SjKFPYnnHNh2mIRtYp0VsTGqVf+YVPLe4ziXz
	0UcH2cSS0ZlaOBQ/cf8gM9v65FXLUQOI9TRMAL1Styn0H6HhkeIIMMH3HG90TuDXyXWqYN5bu7M
	Pg4OkW0TeZZ/6TOUA==
X-Received: by 2002:a05:6402:42d5:b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6c36c195815mr2678940a12.19.1797231552468;
        Sun, 13 Dec 2026 22:59:12 -0800 (PST)
X-Received: by 2002:a05:6402:42d5:b0:6c2:a9a0:a69d with SMTP id
 4fb4d7f45d1cf-6c36c195815mr2678924a12.19.1797231552048; Sun, 13 Dec 2026
 22:59:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
In-Reply-To: <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 14 Dec 2026 07:59:01 +0100
X-Gm-Features: Aa3M54rSHEWnsE654l0KuWKsITc7iDR7APTIUj8p_UFKylzOIKjJJQ0Xcr6SgHQ
Message-ID: <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNyBTYWx0ZWRfXzi15lGKLJs4b
 dvFO3T+q7vA31M01Pae5CHwKLfJoyPOzNFB0S97mMcwEoEQHx3fPWZDOgL6TrswoI1aNUJSJIwJ
 ziayJALwnu7ptY0/lE3waOauNTqFJ3LYmHDC6sQ4PDEp97STXCrwGpybuQDHkWjBtSERyyQotKG
 skGY4QPes/NA4ugyV2xXwlHUpFxWCidnmyP5h5T/eeypINa1x3k6XoNuMopUDgH9vy8N14CUvOL
 ocKeNdlUP27aumBa4doueIiG3l018snrCC00ATv8vRxAOrP/fw+JDpzWkHiSGOpQqJ+UPBazWmr
 GOk7ccvFgsPUVNfMmMvHUcj4HMCjF2Ck3Wl91bddvpqaGe7Gt9VH0/oho8iu6Z49Oab1Q5aq7ws
 /bvJObgzUotQBbznzJqXxfBURmDT7avxY+5BNnJWO9ACrgo6iqgRDdsXAxBwxEiYrRuOzCuEa6Q
 kSxj7GVH82iWE+GWcBA==
X-Proofpoint-ORIG-GUID: VizNcyIF0GIIY2jB1hfYkLWRYYWbQU40
X-Authority-Analysis: v=2.4 cv=FqCQbGrq c=1 sm=1 tr=0 ts=6b1f93c2 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=y3LYQBjneai8c6kWpBwA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNyBTYWx0ZWRfX8DyNKIa6W5Qt
 wuRW5qR23dD6lIYXa7fRxSCwVCfCfm15NN2FHrbnjKt5/ReiJNaLm/TTatboS61QxrC3rA4QnZH
 RiXFXB0QaDnzW3u7ILHoZDmzUUXJQ2Q=
X-Proofpoint-GUID: VizNcyIF0GIIY2jB1hfYkLWRYYWbQU40
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Rspamd-Queue-Id: 6B871180010
X-Stat-Signature: daa9g9trtcz5h73ph7i8rj89aiwadsgr
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797231555-642477
X-HE-Meta: U2FsdGVkX19hZ41jujxK9C+8r50MHX7IrqJd2j8AejEEAr0itg1kyfPs3MJ7Hc6LOf/gJ47LtM2KEcBUiVzLlVTiuMhnbIMRBGK5EhDilE1fNIaAzqiQFBXNW58+k1Y0tkUIl5DByiWwggd7aZQb8hBL4WxWvuCtE2OByciPrXEB0QF4UnyzV0lHcM2U4CE/DeobWo5hJ3b3ofsKr7qX8UVNh71/QYpZc+P6DzHANcQGqgD6m6xpDmMNjYMI0AdrFT96MBYMQyGGLLEtx1s8+RTtYF4M6M1M+1v3QR9Ll1qF4PYP04ES/+ukRGReaqY8wJuCZFiqpaIzlmYwFCrmGAP1pC5QvZmKK4ReIOlNQSD8b1b++0o+/rmJU2HGmNqjPWZFgB6sh1w4GYe3hXxq152dCMeC9I1yyvjgOjI6D4bZKwSwOHKfqn9QxNr+5CWP064oSoRptGhbE5KpjmYNRZ1JrOdRAfGmUYYyp/HuCt6DHal+Oq5wBID6Ky/5y724qQl9yVp8EQAHLqsUNGGt+ci1/E73V8m5yAszjK7Cl4BkyjQrZau4TbdsZItWhVx2WKWVfPVrXRowYuKGgaYOqnd7sde74pauvaYuA8bRGOo+TDFpQedgIhMzapkLPzJJ34LWJNGL0bKiR/JUozMzFuS3u/zUsazIGLW4XKJVDX64vMCgb7d1wHG0TKZiFYxFyJFtt8e1J8izeyzvtnpX7T2IF+RDuTfb96hgkz3lWDm0pGLOLZvwsCjUbV2g3mSKeSYjqHLWPd9U6XDrOCFf5rAUQw2AcgdfTvWLsyayhxvfk8AE46sItQOj9FB0UvMnv9Qp5O4JrATh/2wRIvKowHqroTowlapCVL8t1+vznG1iStQaMfJxbufRBqfYVFwZHcg27TWXh9IukFPaDImJAxg5z7dlB1cZEQZwfadktpR1nzsC7BUGXQq6inRvxLKkM5IzBtPZr5yun7CL+02
 h8ZTeQtn
 p+sDQFx81NMZ2G7gR9TJckqEEf/ebJ7sax8H+fdwIQIf7gCcOJsczUgrxWeCcS+g3KBxnqJeRwvgp+W6AYsILvFQNG01u8UFhIeZd5VJSVRit7vSj1edk83+MTIIO1PCY+scLFc7WYOPRb7xzDWiS8BeGOecxLdSmwivRQf5MgwOCdWryCNXx75JQak6jWlTaY/h3Mggt+UkrRB+appm9/q/eoMt2czapJQ2WV+vPnFIkqqSohfjhIHYtBzP/434C5r6R+Gme4lsHUqOqRL/0sLtRRIux0echjYDp9LqZnDVwgwmEyE2updmIjQMZ0hzkt+AcXjoS/tezufPVxtClr97xCwkmFDZGD93tPRLv8pMANm8poEWVewsspJCFgayql/eaL+pGRl2B1DoqNG9hglQttZVDeIimivGUg/qV+++fKlhCWCBqTIUCHbO2Ia6Xwu1fJXfZXfpqVzLeFq31m+xjI763vJD/iSCc3u6WQlYwqxYvykWJc1esyHcWOvDhZRcMQdKTtBzeAPkWQMGe35mO7bJRKzRA5P6lgZnGN7j3z93pznpk4ObVjUPARVzfXwG6kV5y6x1wNyDanHDB/ueMb+nHq1tZohu2jnaOOQpPzZ7vSP3L1z9oW5KtZLiHwcbthL1eonIcu+WHqHvfNkeAdI/S+rXGeeSJZRQhUWgpJuDm5gkhAVWHpSceuc0QKccQ1XTnDFk01H0h1qxC4RkqGOxFNRLS/fU3Zb72oG+JyJc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/11/26 15:15, Alexandre Ghiti wrote:
> > A zswap writeback buffer displaces the swap slot's workingset shadow, a=
nd
> > a new shadow is minted when the buffer is freed, at writeback completio=
n,
> > or by reclaim if the completion could not free it. The slot then looks
> > recently evicted while it holds cold data, which is why it was written
> > back.
> >
> > Keep the displaced shadow in the buffer's folio->index field, which
> > nothing uses while the folio sits in the swap cache unmapped: it has no
> > ->mapping, and its swap entry lives in ->swap. When the folio leaves the
> > swap cache, give that shadow back to the slot instead of minting a new
> > one.
> >
> > But folio->index of an unmapped swap cache folio is not always free: a
> > folio shmem swapped out keeps its file offset there. So use a tag on
> > bit 63 of folio->index, which a shmem file offset cannot reach on
> > 64-bit. To make room for the tag without reserving a bit of the shadow,
> > i.e. without requiring that its bit 63 is never set, store the shadow
> > shifted right by one: as an xarray value, its bit 0 is always set, so
> > dropping it loses nothing.
>
> Yuck, abusing ->index this way is really disgusting.

Ok so what's your take on this issue:

- should I find another way to use ->index?
- should I use the zswap tree to store the shadow (cf previous versions)?
- should I wait for vswap (but even there, after discussion with Nhat,
the issue is not easily solved)?
- should I give up the shadow of a written back folio? I mean instead
of minting a new shadow when the folio is freed (as is currently
done), just leave the slot without a shadow, so that the refault of a
written back folio is still counted but never activates it.
- any other solution?

Thanks,

Alex

>
> --
> Cheers,
>
> David
>

