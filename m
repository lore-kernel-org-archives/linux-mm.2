Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53DDC606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RsIYNleR
Received: by kanga.kvack.org (Postfix)
	id 528736B05BA; Thu,  3 Dec 2026 10:36:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D98A6B05BD; Thu,  3 Dec 2026 10:36:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A2426B05BE; Thu,  3 Dec 2026 10:36:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0735E6B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:36:49 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F2889A83D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:36:48 +0000 (UTC)
X-FDA: 85503074496.20.7B95F37
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf06.hostedemail.com (Postfix) with ESMTP id 745FB180005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:36:46 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=RsIYNleR;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf06.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796312206;
	b=V62cmU2JZ/BvinKsIkgApaP7Eq9V6EFM1re0NdQymREEsjT0NxJ/6CIP6LEp1JwrY1//Ib
	2qXPxY21Kn1625luUimzoCDTBl1WSGIeNXg5+Dq43XprmFzJ1XY4rGHEHO0Pv62Vx7eDTv
	igPB6I2H8drke/YFk8LSGaF6XcrzhSA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oM5WrcV7gs0aW3tjeHSBePiMwmpXIAdjS5LZXDYM5qA=;
	b=zb7dPGrk4jzXPVsdJc8DSHlLKOZ0IonMXjPIA2rqbUq5kew9Te9mR8dw+ERib2rQDwordJ
	Gdf4+wq66gsdcRb4a8INW2b8CrqeH3kj+hVlYJO4oMamKY7fhL+OXsAH2FIuCZ3ObiVFYR
	2lF5GaGJ8suFCfPLEFsOwTiZpk6mFrs=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=RsIYNleR;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf06.hostedemail.com: domain of "prvs=079744775e=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=079744775e=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtrGR2196636
	for <linux-mm@kvack.org>; Thu, 3 Dec 2026 07:36:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=oM5WrcV7gs0aW3tjeHSBePiMwmpXIAdjS5LZX
	DYM5qA=; b=RsIYNleRwEKcOlyc2tHtEdqvgJDr980xN3lCWDu0T0wf+EVx+Ewil
	NdLjgvT9ykBGytc14LPTMucoiEOvsQZv/9ngog3LwyLjmUSd23eNFjw6iAYlOzJ1
	lzGrWbBY5hdqVMeOoOySWHMrJYWTCmaNqUBUpXiF7HrqPf4HR0XxOFvSq3i5tapu
	MmhgelGorCBHBiCsfvGFY/n8kfeVvQ+wf8S38brw63d+0UH8L4Um90e0n+csOhVZ
	iv0lIEIhMZHTZqBUnUKDSu5YiTwtE2wGCWHchwGzJR5WO4hnf2yAHii0roEZoi2D
	WdMUwyBWdfs675OkskRF5E5CtIngcXvHw==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jb8t00xv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 03 Dec 2026 07:36:45 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b3dc91781fso6316116a12.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 07:36:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796312203; cv=none;
        d=google.com; s=arc-20260327;
        b=gTLkgdAqPve8TH2T5qEfKrwQSOSWkYhZSLr7dPNvywtDiUqIKQhnTXxJNwDDLYxXLx
         uJXSxALsQe6S7p9e5uALBsSdm2koppYfjeweQ326Ei+HaZI2lJr+QWpxUQNM1tl7cu/a
         L37t/zCcp2EjGckb7puyjO6MkZf71EcfxPfp7XM7kqdccILmzX5AUh/Hv+s1cYQ1zk81
         Wx0lhLBhwDS5oJFlsNFn05EDv2luzHw5GUoCBwzJTqoSrcwI8NV/0WjwXIQYrj5kS3mR
         uwIClK7+cHN4v1iAk6v/vzIoVEcGaMkPww2hywiuN0S+kcj6qLpu1CNhAb9f+r45GIHq
         BF7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=1haxmyBbv/KIe2DMDsvQuySU4RyJ4MfmvvpHcRd9TvQ=;
        fh=YvyFBYQ7YyksENyYhjmlnYmvDnUaV+J175HF7TKJT6Y=;
        b=JWQrzh9HIt8XY89z7paHF2y/SISHBRpSllEw1TTbbL1c9vVhTbFwZ0OW5+nSX25+V9
         Cwxa5Z4BiI4YSvRZbJXlM9DSUJDCFjyNG+Dli4Tna+uuDEBEcNu679Dc3n9sCDYOURDQ
         vJIxZHjb3eFuo0JIQprhgJnqdnlq4zdt5gYPqArId7fdqqKnLx/zCIfwCbhH4W9XjvJo
         5gCzPhdnWWHy2WJvIrK0HzUtU7f9zakxpbEPc+wx6K+zFp+F0qmYz+3tozt15lfvsNF0
         +NGAPiCgb5iZftFJx6r71PY3Nidbcb0UOAlQOIXZ5HX8xukb0cahMVjEuItQXwaV6A0b
         MzTQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312203; x=1796917003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1haxmyBbv/KIe2DMDsvQuySU4RyJ4MfmvvpHcRd9TvQ=;
        b=o4S/o3y7rgCLotl687LUoSEfVSSI01+pYD37oaA8e1ia3adoFv0/n9FKtITvz0KalJ
         6CkAqvQXmvx0MEESqfxZMMFlDLdCbrVindPlgjsFsjkJPgd/uKgV3syQaJR31GyU0HZE
         qGgP50yr5aHNMjNin+Vt8d/+1soBq/GYt32fC3E04sKnjWd4UBByU/ehEdWPrhhGNmum
         F84hKNE44iV1dH+zofRt8kjhSFVg9WLeMAZw8JXQJxIzxqiDjS7qjMlqeSz1HopuLf+a
         kgsNdTx9YGR9APYglm070flwpwpAhHoEwdeGjAxnaiclImloKpabUYk0f+FCltrjJZVh
         bJFA==
X-Forwarded-Encrypted: i=1; AL+hErGG0ikZ43dg/PntPbEdSHyn5ioPClEM/Cm4CZ8TrEJIGtFv2Vq4zcQpXdzj+O8g47l/nYE5Zt4CCQ==@kvack.org
X-Gm-Message-State: APuU4Z8oAE3KHjFSBUGSUzZ3gemEbnoPx8u4aRR+ZLNEkjXr9E+tPt40
	Cikol4KsfP/+ZJa2A/dp11zVnQ4rt82AvbKo2ZhGRZPLNCz6Yuszy6B907AT5E5OUGdR+ddLz5j
	zoAtSg80995ULksgwPWnRSgcS2fpttZjmLxHwD17vUaif/a6GA5W11Cn9HP+/E1iRzyeyyIG0eA
	jWIcU12j7KBDmk9Kwxid/3OyMuaw==
X-Gm-Gg: AZFdTZdr7tAl/8vFpyVldmER5PV/xdK5LQ9oBvqInIUVfPnt0gcyBmyRdh/x2dhsa9e
	b+Nyvn7X0Zzf0W9NT6an8ViyjtL+4F9U5rvW3QhG7njc6B1jQWHOnJ7mvlQGUTvsGlmjR69h5x1
	ZSImxmJCT4mOqXElk77jS4kR0qhQHsbkqnu2w20XSyCDIv1Z1KRRbeHqtZfQCcMgYtvtOdXjjRN
	Wnmb+7kWtQd88GXiA==
X-Received: by 2002:aa7:d351:0:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6ba37ea0b91mr23059179a12.27.1796312203266;
        Thu, 03 Dec 2026 07:36:43 -0800 (PST)
X-Received: by 2002:aa7:d351:0:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6ba37ea0b91mr23059141a12.27.1796312202688; Thu, 03 Dec 2026
 07:36:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com> <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
In-Reply-To: <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 16:36:31 +0100
X-Gm-Features: Aa3M54rVF5HCAwQTsCm9FQTydnk8Kbhr3yWI3yCkRHGy5eG-1X6geh6EvnUdl7s
Message-ID: <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Pedro Falcato <pfalcato@suse.de>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=KKvPn1Fo c=1 sm=1 tr=0 ts=6b118c8d cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=JRZsSiBIqqjZBLoJK0AA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-ORIG-GUID: j34932PlrmGSwJ0-k6lH75b0CxXCFSlR
X-Proofpoint-GUID: j34932PlrmGSwJ0-k6lH75b0CxXCFSlR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXzUVxKETG28zI
 qCo0T+BsgkEeub0nD+Aatbd7s7xzVfuKCb7vMMVkmGwhajMJdFr3mc40qwHP2HsFgGE/Bd78w/3
 DQB74EIfADg3C72XYxFRTmdBsJL73ms=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX6v+6tiHOnhmM
 BrCrFHqjRbvuErGnycsh9Fs3mSBG/DJcTJEbvCxcH3Kd5Q+LFEGdGiDMre8mWhZNvxPIpHFSGc4
 25WCpteZyCCe54Zi4WcB6yCVo/d6r3kO6VSfH6+sGzHj7o1Lnj7We6i3o8AYL00G+GN1YgXLB0Y
 OhT4hf5soE1qYXRXkn4lfA8HuuVamsLDdUckWKIY/XWyv+NVXw5tH61mJXMqP+2Ko8yIao6y4Ea
 JWVMWY8dYA1kWl9NsxiZ6MQJ7axFYCMGtE8m2c6+qAAwJz9SqBjIJ4wgNoW0mib6uTGkPQMNpe1
 4upnH+XeIMZmzzr4bPBxi2rRDL62iwx4BYJFGrAwvyG7l3dp7qXJ5mFtS8KRgmNWpZA4u5hvFmZ
 7YErXJBMD7+iFBPBppCPAlGpVU9o/dnAT0yubKwpFPgIxFVMdry1+nJCp3o0iR2Ik+SHI5ugk1z
 s5tL48bTXIm6utTe4Ng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Rspamd-Queue-Id: 745FB180005
X-Stat-Signature: 8citp1nu3ryh1w86pgtda5gduhnnc85k
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796312206-773613
X-HE-Meta: U2FsdGVkX19xy/jmeNPEhfTxDV5yKXIrzc69GdI7j/FNgtcdAV080Yg50Rk41UbcMxW4+J+ttydSgxFtFN7gRBtrMJQSwQ7xTqJp9j6OGkpaQ05qqwzDexoGKhUlEvFyWiZ9lzj7V41fXV+id9SFNY4dxUU+ubzb6mBKSCV27+lsq4xtXM574v6MgPTMTE/YVQIkyUjvd7y1J7MKBJgrNc3fe8JHfvOwsR2n1St/Naq7CcZgv3FNqcvD5jEuyuVhjELrfSie7Nv3dJTsI0fXdK3AbRgXlGq8OqQaE4mUCByPxIEw+pGr6rGRlWbQ/gY5D5y5uqeUUY/Rr0ZSD89j/NhOyGohZBm6MpZH6CjICEjAyy4GJU4l26/j/7stqBwnE9gM9atLh/Ft0aVEcywt5/128hmI/5ix6vHwAqT9+avGQC/KiiosNWElr4X7fG57DvTR+rcdQTRMSWU1LS4KhNdMZt8CD0bcb6joqvOPxnmC6lnwLo1jUGHQaOCLyZZZFMkIDILu6zzXsvArHpoPjtkRpW2zilSU2Lxnu0ZChhzIuQsIF5fTHA+mNXVflRwCe82qVFrEu+y8Mz7V0LAVl15H60es9Z2zJoIV1PDrvH1vMwthbqR/gqagbcA33dr4+wGwLlzx96xovpZC4YUcsuD+1KInjDE22CEwMpyy2G+65Wl7xl36N+yfpP01Qv4xhoUEy7UOm1/6c1W2F7Mm4cX6Ipxt8QkJ5FbSahGmVSsD9WxUPHPnkWmBT8oph1ShyHNB/e07B3B8f3ciJQA1oxuHQp5rM+oN3Aygb8XNNWT682lNF+4K2RFTsiNEGEeNfi+S9XWm/0Hunly6b1fS1JZYQCX8gHj0/bubRSebzdcNCvm1mhtQfbmpu9/FXe9GZ8g5Ct1Ja9wBWYdbTCmXGcgAMTbD4qZDyyMVZvbiLPBP6iYwLS9IfdRPmX3pUvoDxxFGtyOb7Bj2bcXaB8G
 P2wARiA7
 0f60KJ1KBCf0pV2PZ/Cc/6cNXIFNJ+g81U12R+nc6T162b+x81AmLHkZD38swNpUhnKQGexcfDVvWYM22CkSCiyit1tZHkVCQ/MjYqReOP7cgPjiNLClksREfANIdDyd+lq94YCdtyiAmopZU0+nVQsldxlSSUArnmcDLR0L5TqM87qsSuel3jJP1rbnWtBM2hPlsUDy1cpCBJiGhqfIUn+hKJ+1nMAdfi1veGO/jpXGsKMbD6WeiDhl2O2twhXFmk1HGIgSlPCogBZ7CQPyBdxY1PdHK2XeY1VJgWQvWYNFBR+HmKpoOrDCgzGTEy9uV9dTA4uNyEgMyC4KHAdYylUgKxzCtf9tTOVTvF150Gf5yCnyw7zQjcGmnabh4ermyYVfF+IApe3Vg7cSxG1xGAS9EuTDN/JVzxlKAuWxFHS0HomFw1FOIIxj/ynaZFq+hIz1j9MKzP2Bl14LSpICivITHU8whm8CP5pNUvdWsXhyv7d+BAZrSF483MjCXM6CjZx5KO4YfaBWbyJaXBxMn33ow8Amc/ayMEviMJIkj+kOrix23eTa7DhSeviw4WKUayGVAW68T0z2YwVc4PQQNVGD0DGkUcylv6G5a+NpkFandVX5f9hgbNi/PjI5LKJm54stFCSmsR4u9USAUZu2zROXYFxQvJJtMZYFUuEhYkz8Wi8LbD8UZn0fOcBbgtrPOx53gCkouxWEPrqDiOfjEhPs9xuGyLpGhaAKW75I/vKDmxdhkhqstvbPXwyAwYWyjfNRppYHEdkDyJSUQCnpwSglQvh7TpAC+cr5gq2cFAEfgOmADU+RF5/QbGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pedro,

On Thu, Dec 3, 2026 at 4:08=E2=80=AFPM Pedro Falcato <pfalcato@suse.de> wro=
te:
>
> >
> On Thu, Dec 03, 2026 at 03:53:08PM +0100, Alexandre Ghiti wrote:
> > Hi Shakeel,
> >
> > On Wed, Dec 2, 2026 at 7:04=E2=80=AFPM Shakeel Butt <shakeel.butt@linux=
.dev> wrote:
> > >
> > > >
> > > On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > > > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP =
splits
> > > > the PMD and zaps the PTEs of the range. The THP itself is not freed=
: it
> > > > stays allocated and charged as a whole, now partially mapped, until=
 the
> > > > deferred split shrinker splits it under memory pressure. Until then=
 the
> > > > process has lost the PMD mapping, and the TLB reach that comes with=
 it, for
> > > > no memory benefit.
> > >
> > > Isn't the actual problem higher and unexpected memory usage? Applicat=
ion or the
> > > malloc implementations do madvise(MADV_DONTNEED) to release memory an=
d expect at
> > > least decrease in RSS. Why not fix the cgroup memory usage as well by
> > > synchronously break the THP as well. See
> > > https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.c=
om/
> > >
> > >
> >
> > The memcg charge is not the problem I'm facing (though it exists!). My
> > issue is that the allocator leaves many partially mapped THPs, even
> > when that memory may be reused soon after (which userspace can't
> > easily know), and the TLB benefit  goes away.
>
> I would say doing a madvise() *at all* is silly; at least every time a ra=
nge
> is free.

It doesn't happen every time, it only happens after some threshold
that needs adjustment.

>
> >
> > If the allocator stops purging hugepages that are only partly free,
> > the THPs stay intact (along with the TLB benefit) but RSS grows
> > noticeably, which is also unacceptable.
> >
> > So what I'm looking for is a way for userspace to tell the kernel
> > which parts of a THP are free, so that the kernel can reclaim that
> > internal fragmentation when the memory is actually needed.
> >
> > But since David says MADV_DONTNEED means zap, I'll try something else.
>
> MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
> idea (from Kiryl IIRC) on my post-LPC list that splitting off these
> hints onto a separate tree (freeing us from VMA splitting) could be a
> good idea.
>

I thought about using MADV_NOHUGEPAGE indeed (and all the other
madvise flags)...The hint tree sounds like a nice idea indeed.

> Either way, you still pay the system call, which still sucks.
>
> *Something something *transparent* huge pages*
> (I didn't have time lately to work on this :/)
>
>
> --
> Pedro

Thanks for your comments!

Alex

