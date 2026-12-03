Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32CCD606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=he72NLb5
Received: by kanga.kvack.org (Postfix)
	id 546DC6B05B2; Thu,  3 Dec 2026 11:25:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F6E16B05B4; Thu,  3 Dec 2026 11:25:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40D816B05B7; Thu,  3 Dec 2026 11:25:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 01E7F6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:25:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 861F7120734
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:13 +0000 (UTC)
X-FDA: 85503196506.24.CFBC011
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0EB831C000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:25:10 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=he72NLb5;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf18.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796315111;
	b=cbtgWm1gFQ04treBzZawAKNS8DhZh5BHks8xICnOt36fqb0/8Dg1AyLg+dFmqjz+6JSfoX
	6xvU3g13d8XnpH/BFo/pwAdxoJY6yAJ6oX9zot5j8wnvWr3NSa6NOUtgK97Rj0xW41WiQs
	UXTbagJp17ru9v6hEbDkDdjt5WSz6Vc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z2WKWWVyz5hLcv8u4hisJXRGHfRHx2oEvM4bX1WjhZk=;
	b=sHlqF2xdRmb2GfU627XUGHhfTY1ucCboHFGsyTb0QLP1jpjl8ufVqwPrlsm0QArQcdQy/e
	llFTf7L1jPFAZoFJd/uhbtdcf5aOFEntiJOidBWhLzxIR0gOeTcHLW/SWWm9X/p58zJRPn
	NqpInheasSXaY2mOxEt9ycqYfznpdgY=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=he72NLb5;
	dmarc=pass (policy=reject) header.from=meta.com;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf18.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com"
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Foh4b2352404
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 08:25:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=z2WKWWVyz5hLcv8u4hisJXRGHfRHx2oEvM4bX
	1WjhZk=; b=he72NLb5oGXsuqHdlqNKRrGc3JcKmxG3EJGMXvj3am6m7SuS8l8Vl
	la1ENOHnfIlJucPo1cjIDJg563o+IaBHaiDNQor7lgB3S9wYbGS3/oogDQxJARF1
	kq3u+DtkMPhlKORAMNgHzK+EiFDD4wGcwIs9/mvsONeRP8VUjlUAV/vtGeZI0BF2
	2y9B+0v3aSqNEQOJSR3oNA6BTwsm5DZTfNCzvXvAyzjM4oToOZvyT2Qmnmb5kN7w
	YykBJaSZRWE7kQSVzUtYakZMZQANt/iXaFgB7N6Ocu3AffJZ/9L9wfX2RxAoDdhd
	Vgo7BFZrITQpLhZiwNvAUxJf44MkrO7tw==
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jawbvcrux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:25:09 -0800 (PST)
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c525b02d55cso2795466b.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 08:25:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315107; cv=none;
        d=google.com; s=arc-20260327;
        b=CLYCC+gvrO5uVsC0s3ynWYzWfHs6G1NXeO9gXT9dn3N5KQjGe45mj2DXsBLY6JUNVc
         hfPhiIA25IegsIJhRl5hC3ak52WDOLsm+VJWkcZZeKJk/rYiMSV0rhno7itViAj5gnt5
         hx+LRNq5KHfFFokKoiYlC89Wx27hQs90WmKZe+9PoyX6LKb4c1PpnDhPxMHBk7mWZwTS
         rci7MtZ0NdtWIxHjbvL7OWkWK0qMTAAbJLAd/YjqVk4+X5bSu6DRmP43w5UABl1LaP58
         gmgunqiG3dNq+U2CXCYyn6Wypi4O+G9cWUxsudQ99UlLvp5tYHCKaRc8AXvMLWpgM0Hk
         wy2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5V7FdKmCbvO+Kkx3UdG9C0JbtVLMwzElQJRAJUqpnBQ=;
        fh=JuJg1nQ0kNvBNuFEW7DKsvIChudjbfjgKZkWIWunvqg=;
        b=RaTRZKUNq/CbJp+/A6XPv9cbXlwX2CAtRb4GOwSEB8urcRrtGLkPTmweKk5yOg2uHJ
         k2a03phanl/6Ap9Nmc2lhypMNYRDtiz/5fo+qoyoSZ49be2ZHvKyzg/I8NKx6IMUVTQo
         quNu4fOmCUTxw96JYvrpwRjhoS1R98CcryXPeGAnhtOYaPbw9szE75nI+KvRb+XbvfuO
         vB+R+irSX3gEhhH8A6FTxBRDGG3SCrhI5CJSnpZ9J/g9vq5HUOwggkueG8QdFsJjn0JY
         8+AAsED90UVs3ghHodskyPLNqnkZ5zGuZF3CwuJBhCUz50rcRpstTv73xufdaN4oNun3
         +x3Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315107; x=1796919907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5V7FdKmCbvO+Kkx3UdG9C0JbtVLMwzElQJRAJUqpnBQ=;
        b=Kfld+aQA3UxN+r8alhBebDb3Eg8ARshXJ6mQqKNS9O8bi4j9kPp/0fIjTH/ETgOBfB
         OobZMBQM55jWy3pT+GSkZeOUxSbpqAxCQciisV8N5NDAu3PSvj3LtyX/gVh34GvhCQoY
         2xD5B8KIrNwZFUIviGiLooshmqkcOnicnPHvEAoIOmpr/80FbLqcJrA/85qkeG92Xu7A
         17l5SFKURpdlZN/dC2MFN1Gz71ZpFqUwPTRBjFaDeO5aAoEf01VIqsk9tIiJszTwtgGN
         3JzjOH8oIJtVV11GLBQFcnwLWED4KLh3fm4BPKKaYqN3dLnDRSyd3dHlD159F7GY4zXQ
         /Mrw==
X-Forwarded-Encrypted: i=1; AL+hErFEQhjp9VwOCE4QiZEAQnvZsR+mA0liQ2pQVn4wfq56M5zUYYGPcq0rOCTRTDETDLAwoNChMuOAZg==@kvack.org
X-Gm-Message-State: APuU4Z+kfrgdV2aequ8gPZM8jvmO/rkv/GYod2u/iWBMykSTyHWjR+RR
	YcfZPKasrCwSA9l77tt3e06g2eFDPyEaZb3h4oK3VBG4FXtcIo+V8ZdsCSiE6xP8BE8JD59FgYZ
	9C3VMM4GieJ1RGuY2CzYm1XIAbwDec8Zo46axgbx8zeS4ONfikf9p1luCKKc8xbB8GtRkk073K2
	yzf8DhvBGwz9gb32t0TsiV+3C/9g==
X-Gm-Gg: AZFdTZe25mJUwTSbgiGBLFTVbOefcgwrOtmwQP/Ok7dxEVTVFrsfs8JL9a+5I43NWtl
	PwxzVqJ+xsZAeyM/vvjnsAAK28szruW2X3Hs/6/wagpJ6g1lU7IPoAUk62lWiXU9NZ1lC+Dr2Fy
	2XWTAgfYqMAB8zi/ZZRHA6ejvMy1bpfM/Gl8M2dbPr0zMAnuPjHWHokecM/2u5pC8lYsspwqmJk
	CituU+7FpgdWwtXZA==
X-Received: by 2002:a17:907:fd15:b0:c40:9e84:942a with SMTP id a640c23a62f3a-c513aade153mr3684566666b.48.1796315107044;
        Thu, 03 Dec 2026 08:25:07 -0800 (PST)
X-Received: by 2002:a17:907:fd15:b0:c40:9e84:942a with SMTP id
 a640c23a62f3a-c513aade153mr3684561766b.48.1796315106469; Thu, 03 Dec 2026
 08:25:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
 <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
 <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com> <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
In-Reply-To: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 17:24:55 +0100
X-Gm-Features: Aa3M54oUD1a9pbJU7nSO0xbGOWGpjezMR_UEBa2ImhBa39E0B7NfIR33Ix6Jor4
Message-ID: <CAEmasaVDN6bMR7cJw2+77joQUcA1gU+AjE33CuBbax1rOrVTfA@mail.gmail.com>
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
X-Proofpoint-GUID: e6kWBAQUhGUUlKCd-uRGFsfUnHPjhREj
X-Proofpoint-ORIG-GUID: e6kWBAQUhGUUlKCd-uRGFsfUnHPjhREj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXwVzZlFl00cMk
 WqmzkToGSykOP8MWuPdA2XZyy88Mt8RK5lS2aCukFd3rPNCZHK05v41W9Ghm/GdS/yhsJB5QME/
 LZB2GhF14320QDnMnpYKYmgRRIg8EBM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX/2Nwhv02n+I+
 r+lq661VMEDM65dW54cMz3clGWnPI/toM/JcU50TV0NwmkN8e1ufHdehxQL2iM2+9RPn1mciRvW
 c9eUAieI6lhWfg5x+gHxF5uSZh2VrJo3ACk6MUuNDezMGhgJPHz4b3wiQfyQyj1dqNwZvlsKBpB
 1tj6Y/rzlTEj4J/wygbh26ocgd7c1CYYzPZ0l+qtJSFAurVeqBIRv8y1yws9mxnF0brOQDBdxGm
 UXINthESZKg1TartbVNUmnL8YwyXBMvE3rp/WbyuHc8c0fmw33ZKO4GAvQ/1A1PAIKN7jWMl031
 nbkOZj9bfaBSZl+5faLh1jEDO871lTeAOLTmLRp85ts8SskslBFUy1fl8PCYTn0RINdPfFoKujo
 5scEmP1q8JjCB9MGHXyuE2Td+fS/3PPWPfcSjiJen5lTE7Rxea6jFJoxbEjeOf1trTq0BAJVi0b
 5ISvqOpmAnHfjtmibgA==
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b1197e5 cx=c_pps
 a=jJvPsHQLKLf2UdvVr97r4g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=gLj_fpz3VWSGezboCLsA:9 a=QEXdDO2ut3YA:10
 a=q7aydO1c4wibL4nb3gNS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 0EB831C000F
X-Stat-Signature: 5gnofjxz5gnhnpx3qy7k4njm3zaeoquc
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796315110-154574
X-HE-Meta: U2FsdGVkX1+fIzn3mylzceFkdw3ycvOisczlWD2PpDhZ97rygdmuc9ncSbqEGuL3hujMqh3sjuCE7yhl7qkgqZGI/uSAyWcAtYzb8m2Ju38CQSLB4f6lp1miqfeC8TITpNKFo+AgKiEhNqP5hWifVah1q4k+ho8OVuXbmcQ9J3FfUBvBt2z9lRK8WdajsiC/Wc97+oSS+TDCorcarMBBHzIsh2pW2klsgMjpgHLNisg1aW8gqWn3F1wCPkBE9/FktepLsR1W6wpWa0A4FRZn/DlvuG33CSm00ztIfdr2ccKrj37tTHBd82knU5LeIyHxxzaSJIaUm4YxQv0MCt1JRKQYravZZui2DbaU986cXhGx1tczvtnY0q1Q/ttAFwGQikn3reeQ98lLfOM4Y5jzQRaAfoKIfiFXsSQ4rccMyv6ofY1J5TWlH6dEyJLuEUjo324W6SqBgcFRlH8Se/UHGL5BWHwOWS52RC9RFVN/nARNrNSH7FOSpe9IPfORE7K8mct47OY+Tccz+1mCpSFE19R2mv5iB9xzRzEoA2yQIpvB4xhg0oAlMsk9x/HC44bnTbyEL4vbtSTitRt3CBeHL9ScJOxoR0k5cfU9A5F2pkLu/gRooSwdX3xPaEsShbZnL9saqsC1bmnbwLOdO0ucgGaR8A1zE7mXtEZW2AFbv1Ryh2FIM7e2gjLY8aJ0yc7l3QG5ID9yXJMiDKXPFIfbTV595IeuSfDah6dPtkqwcTEhiE4cz3sqAYN8OI/756aUqZ7wnpvmvAxxzSP+4yVqitUoYsKTejWM7ME+Yyk4up6TK52MqJ6S4yhGqDempWFfzZaT2InNDkBWEkCEjfosqlV3VOiycfeXcPU8WEa1OacgMECFr4652ci4QjRfJG//byIDQ977IQcyIMIxT2KFhWHmv066a0bmF5kk8o18/I/lFvRnJwf23BTPGd6aEwAvzUDCgf0NEJnaB83ABZl
 mz98QV5M
 M8mMxCsOr7t99rr5sr6OJcbHje2WEQ4mxaRO9bPCqdTF1S6/GW73FfHWkproJnaERovVLqSADa/LEo0YjRWB1JfnLPJzmunXflRXkAyShzQsGKULNP8yaq5sTm+XB9yx0XOCKFVYGtNpHUjmWt+wpsd6i2UAwrAyDTWVljq1ozx6vStUYUq4nKG8C1iuZ4DbSD3cceYpc5WYfUVXiLmD5xRutrQikb5LfW0sXn3FWcaxuMiqxm9uxrwXhCJ/OP/ePi+PYtdv/anha/AqhjYqOWoqVIK9kYLZnWyTHuxlCH2xfB7MAv1fCc6WrI+v8hOYLRAGk/EfQhZPomjRdoNikyjCxVsHWi4wEA63zHZaw/QJ6caMf0+YV8JLtM06jyFlQTRSdlagkc3or9QGa6e6Ne1kbWDAOpTyrJNACNa2fb4y3OM1fGFANR0pBdtEsfPP/Z/Kobi564AoyBCmQh87i4U7VNX/PCd6ejZjlgWLWavvSXsHJ+oauwKGoZOo7ZUThKo78ixQws1W0b5kayv+MSCp8VHDatl20hwEz/v8jYZBkKStxi+bAtX8ngM8CMZo6mc7U9/8EFKhrJJlMMuFU444EkLb6jvy+PKCaHqbzd6xCV9l6vhSKD6fMZsFHk+RH4JanrXUDbV8rXJul5IbcoQTNYqZ3llRurHf/6fEACPmcspS5KHiByg0e7hjJsCerEeyMg73BIVRxfHysqMIEVfOiPTaZdc4L2H7cUvU/sOs/QIw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:18=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> > > > > > > > >
> > > > > > > > > I wonder if both problems can be tackled at once if we ha=
ndle this
> > > > > > > > > within the swap cache, and if the implementation would be=
 simpler.
> > > > > > > >
> > > > > > > > Porting this solution to vswap kind of gives you the generi=
c solution
> > > > > > > > that you're interested in.
> > > > > > > >
> > > > > > > > In vswap world, we add a per-swap-cluster array for the bac=
kend. So
> > > > > > > > instead of moving the shadow to the zswap tree during write=
back, we
> > > > > > > > will move the shadow to that array instead (and everything =
else in
> > > > > > > > this patch series stay the same). That is plenty generic - =
it will
> > > > > > > > work for all form of backend transfer mechanisms that rely =
on swap
> > > > > > > > cache as the synchronization point.
> > > > > > > >
> > > > > > > > (I'm not sure if we'll have enough tags in 32 bit systems t=
hough -
> > > > > > > > might have to add a type field for that setup).
> > > > > > > >
> > > > > > > > So basically, this is another reason that you kind of need =
vswap for
> > > > > > > > efficient and sound backend transfer :)
> > > > > > >
> > > > > > > I agree that vswap provides a better place for this, but I ho=
nestly
> > > > > > > don't like shoving the shadow into the zswap entry in the mea=
ntime.
> > > > > > > Would this be cleaner / more generic if it's done within the
> > > > > > > swapcache? We can always move it to vswap later as needed.
> > > > > >
> > > > > > What do you mean by "within the swap cache"? The swap table slo=
t that
> > > > > > used to hold the shadow now carries the swap cache folio, so we=
 can't
> > > > > > really store it there. I guess we can tinker with the folio's f=
ields?
> > > > > > Not sure if that's cleaner though...
> > > > >
> > > > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > > > specifically) until vswap lands. More motivation for landing vswa=
p :P
> > > > >
> > > >
> > > > Yes the virtual_table of vswap would be "prettier" (even though my =
llm
> > > > and I did not find an easy way to use it during writeback @Nhat).
> > > >
> > > > But as Nhat said (and unless someone has a better idea), this is the
> > > > only thing that would change with vswap, so it won't make it easier=
 to
> > > > review.
> > > >
> > > > In addition, this fix then becomes totally un-backportable to stable
> > > > releases (this bug has been present since 5.9).
> > >
> > > I am not sure if this is stable-worthy to be honest. It's a
> > > performance thing and it has been a while, so I don't think that's an
> > > issue. Perhaps it doesn't look much better on top of vswap, but I
> > > think maintaining the shadow when moving a page between swap backends
> > > at least fits better there conceptually.
> >
> > Ok, I still need to go through Chris's answers, but the plan so far is
> > to send patch 1 (I'll try to teach swapcache about writeback as you
> > mentioned earlier)
>
> Not sure if that would be strictly better, it was just an idea, and
> the hope was mainly to get rid of patch 3 -- which I now realize is
> unrelated.

It seems better at first sight, so I'm looking into it.

>
> > on its own and rebase patches 2 and 3 on top of
> > vswap for later.
>
> Thank you, and sorry if my response was disappointing.

Not at all, we are finally making progress!

Thanks again,

Alex

