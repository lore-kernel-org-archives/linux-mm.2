Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF0CA606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 15:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp
Received: by kanga.kvack.org (Postfix)
	id 95E796B05B2; Thu, 31 Dec 2026 10:58:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BA656B05B3; Thu, 31 Dec 2026 10:58:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75AA26B05B4; Thu, 31 Dec 2026 10:58:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32D226B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:58:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 926A8A88B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:58:14 +0000 (UTC)
X-FDA: 85604734908.05.49832D2
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	by imf09.hostedemail.com (Postfix) with ESMTP id EB4E4140005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=182542f471=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=182542f471=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1798732692;
	b=1/0CBPTs8vy3kMQdsEM6vXtDf20erfGVFGOPH1sRp1oiVErT2x6VD7mDPyiNhwAuN+qP5P
	eOatEkyViuI112BN41faiuDubd7D/iTmcgzBhwqe4293dUm73nzGiIyAipWl+ieiBMMnId
	qFJZgpEWQ9EwFP3VFBYKoDQyCGDHWjQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798732692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCclhQuCE=;
	b=yaeX0mWtCf5rJVUV77xBSSLVLfVWxklvl0PHjydzv49OLb7rxRCV6WHFNDnbg/q3ugMFO6
	yY9CxAGwtWzfCkoNurjwgqJ1FcFufyo3K5xurQto4D4Ey7yTfjlhiMJ71gwk7SeaxzpTcn
	xIHcaj7dEKyW2t5RsFC6z23wpayB9Zc=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp;
	dmarc=pass (policy=reject) header.from=meta.com;
	spf=pass (imf09.hostedemail.com: domain of "prvs=182542f471=alexghiti@meta.com" designates 67.231.153.30 as permitted sender) smtp.mailfrom="prvs=182542f471=alexghiti@meta.com";
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}")
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BVChhFd3762086
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:58:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCc
	lhQuCE=; b=hVUjJbZpIXTAxS77PpyarLPT8t+TPdhywKlAVmUsLGyP27sHVV9sZ
	IO3jTpEIUv3+i0pYBByURSp4j/9cXH/6fggiQkJABR6syETgBtaI3TGy/HiOpcUV
	FfQbnJ500zIjIedzdpBpoYXOStmzgR6PkzDeCMzAelQPii7GFYAfIAp38tTwITfa
	eEDtlPzAjm0XsxzuyLQQuFrppfJxLVyBiN+qe8xmVxEYCN6JVKSJv1WtdD1dbu4S
	BEaB6IlBuwFs2cRrL1YeQWMgYpYC//rdNLxo94TPREtIvpGzCkR8ITscX3YNU4yb
	62NhVKKPKKPHclhuk2G1fy+q7MzMhqtxQ==
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jvpemysun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5ab1e0971fso5173066b.3
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732689; cv=none;
        d=google.com; s=arc-20260327;
        b=PM1+NJYZEjYJsHMVl2XtrCg3a8widzOkjE6hb4N1JYYi6Fib2fRUpxtmVgnxstxPbW
         aE0fRp55jx6cZXcLyTIveZFEtr4iaBSl2WW3+x82wZTIfytHFzJO09KJ69PXl0/gstJk
         P+0FTIhyTcdr8vXCQS/jXOJYwLCGirzY6+jo17odCvEkaeiuaWaPVWnvX+HKC6W4gH5B
         HrBL2SBj6pDlIPvv2v4esnWpyTBTW70tcfVtZqZ17T4BKr6xNArHkT0E7vqUuJwIzOv7
         6PMNB+nJR1QUYBbFcREfry05MVrA5+YthtZcH+nC1i3NzHNnAGP6OTb/oB8xtjJpWEcg
         msUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        fh=XoFm9qAIE/ZU53+lD78CdKBGPnaRIct8Pgtj21icjhw=;
        b=in/zQdXUMCHOh35/Z4U/HdwKwWHL2Kt0FpElBqenwK09vTXYvAg7ls4JvTaEgcUiDg
         uv9YsD1IWGCMT3w1WFWeb89fIkMSOOIY5/mLnx/feMh8YfYalTV+Dhm2uotW6UfGbm7k
         ZlVOHyXglT73IbkDOivgiYlqiCutvmJOD3VOYPmr4hnsDKYRUy4fZMM3zoZllfkH5UmH
         8WpgIdfVduG0FuowwKKmn6N/i33A/8egHHR6WCNLRGwBKPWqI7xD1xyXcdrGJkMxnfkz
         rlYfTTiRTruZCuccHFsItbJFxbCw2CXqne+APnFqAZ2sB+Pk/ovK8eN3CKMmR9f9/LkT
         ZV1w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732689; x=1799337489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        b=Q9igwgTGjRQP2hs7jwA40TqWtNl/yz106HPADXV4Tj3U1DQoVZ/R6JvwoHFau7EVUK
         H/4A3bEzeIhIGK67XxbfqhO1cZWmVPqp4sRo/P+OGZt0JqfcgzZi17C58OpbPyNIjHnL
         TcWz8Zwi7aEYj6UjGisSJTSuO6XqWOoVy2uvFgpETni9unS4rAeJSr9pqhS62fgfI9I0
         HwNjapkbcBz8ELOfnb3IblBY/hYVp8vuFZjyiH65cPK+S8PvnvVuq/x5FndU1999lMfn
         wriklLAGa7x1lk451yogwOpSZXB6B+njL8k/269eKvGPoMB8LEvJi2qEyFdT+pNaO6ja
         sIhQ==
X-Forwarded-Encrypted: i=1; AL+hErHAuXrb9ssOqQTV7Qu2SYNDPlNu+pi9f43YMG/BgxJzC16xM7Guvno1VJfPSDA5+Nqe7PwtIByL9Q==@kvack.org
X-Gm-Message-State: AB4q+uHcmwL3L+E4CA5E5P/xXZOsLWrj3pFeNP/8ya15glqVTPMw8LCE
	i0h5GQy4uGXr59B3z6ZHTrnLIrnVCbgZbGx7JzlFwtPlvLUhR0F+/ta/i0efZWOUaqQACc9Km1O
	TjPQFDFdqbyJek2zasGNxa3psAkHQibj5AsQsEqFJQn50zwctgCRHHBV+8D2mL9HPQ6nFaHKx8Y
	wzQyDvPonJL45/FrJZ5hiCkhOvog==
X-Gm-Gg: AZFdTZeG9oIB+gPTsf7C47ipxNwhENZ+mLZgpfiqiv1kHMdGSitli48BWLcAqvDI/hm
	ctVfYtAsf+SvkkCBywNfU9N2jSqM6I8R+0Y+7mL3NDODiYqOG3tmcpHn0LF+IX4c7C11+2Z5anJ
	gpRVN0JlKLLnyq1USeBqbvjybIcBOCC7i+S6G3aT196P3wYsv//7yK0VeE8oaNjhUgCrdvvYdi6
	0tT2zPUlfQYr9FqMV0nu9uWfrZw
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id 4fb4d7f45d1cf-6d2fef25f75mr15398356a12.15.1798732689532;
        Thu, 31 Dec 2026 07:58:09 -0800 (PST)
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6d2fef25f75mr15398336a12.15.1798732689140; Thu, 31 Dec 2026
 07:58:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
 <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com> <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 31 Dec 2026 16:57:57 +0100
X-Gm-Features: Aa3M54qvvqbFyldPlZsoszNSuNFDCFeLqFafzZQqp5fjoSVRewNhmfUwJ5I5LAs
Message-ID: <CAEmasaUKAkV4R1VSfoC2qjzrqmwj-ZVhv+bSbaW=pVbvprgdCA@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Joanne Koong <joannelkoong@gmail.com>,
        =?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
        Hao Jia <jiahao.kernel@gmail.com>,
        "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
        Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX4GIjOuT7rz/Y
 SOShF6N3WGpIlNWgKl8cp39ikLnX1k3L7tYe+SJnhmL5+n44ZZKum/3xHWHuZepdAJUSa+WCwIm
 reBKu8v2ozlPPUe8+n/vYrLeQ6pRZbQ=
X-Proofpoint-ORIG-GUID: KS7pNlZsFhuJGzPTd4_zHuXcEL5y1AKq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX8T2fqgSGNI+C
 qHH8MOjUfXD9FBA5gTWs5drxSOG3OssXNlufWoF04EzYCUFr5+z+Tb7GTc+RP1+WgAyFfPB1oM1
 s6nFgHcb6cm07ZsOfbZ/SVLg4OTY5WZyHBIMBFVyRGbCvt/qEi2sQ7kxqt17YePEGj+ZPdjpao2
 kgf6fqmUmxiUrsDvWiTDD+SU7fob7TqRm+A1xnqeV95y0yjnNDRK92TBkkQf2cE8syRfknGDzrA
 0I4/TOLK5P8O1bCQijI/izRRGgsqowrYxbvKR+ExtMBrhq3M+8dz5p8qOubd64tekVLTyYsIuGK
 TXne91jqG6lJ37cZ1meHR/H8vkakNiix5wewejRDymH1BhVSEFNzdVSeyurp288wRR+1PQpmaex
 MFQC7aQb101/Jdmyr+1MOeacx/FNfXqcUVOOBv/+XzMXXyeq9IQml/VhDC4EaneN4NHiB5vHMK6
 cyE3F6J7UlV+yNvJS9A==
X-Proofpoint-GUID: KS7pNlZsFhuJGzPTd4_zHuXcEL5y1AKq
X-Authority-Analysis: v=2.4 cv=PImaavqC c=1 sm=1 tr=0 ts=6b367b92 cx=c_pps
 a=jJvPsHQLKLf2UdvVr97r4g==:117 a=FF_vu5OE-_R-ZEyj:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_78whYxrdx1mplLwxq1U:22 a=VwQbUJbxAAAA:8 a=qJXvwJvqix9kEBbCDKkA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EB4E4140005
X-Stat-Signature: ke8dyg9dormnr6j7ji5etzwo7z7cuy6a
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798732691-696002
X-HE-Meta: U2FsdGVkX18XzeGDe1Wk2NxwqCTrLqQnW56wycrpyrd69V7WhmF6GziRRf2QjncwWywduuwT0nPfDPX92sBBRgOa5Y0WYlgv/ZBgZQhVB2AlKPml+8TZkl9UOawsNXebRERxLJSJjl20qYRxuIydvUmu9aiVliwOSYfGGc23xMkDCldSt5ha7WJKLqSBjsao2YrYhplWZTiIVYsghpdgthfsGVjyGG/oluYvhPBeM/UpThg+hxhrepNCFREMhtW6BQO3hGlXuVfG7UwuLfN7BW1Vh5y8qbfmkCb7IuaBJfQWZ5s07UJF9D5reP8MrPZ3Cal22VI8oL1aA1MO0A6I0FDvecGyKVqXjIP9WmyHruvVkYcwOzaxiC8LSTeUfgY0+wHyj08mqV4LH4qc18XvmGNYCPawQoqY0vk5KEWDm7j+JEgXez+X5lUSbJsx0c9MCyGJ3llDHOPMC0Kj96AL0BcQ/i6WcMs+wY5xq+/wP7YLpzPBWnynUSJiS3OAX6xWBOt+r0af1L2D38iHlb+Bbg0u8u2b/heXZhMmRyS4kRg0TtmDWkRnjyjGMEd/WQ2OPKbb6AlIR49GLg5S/5GAHxOH3hwE/gsj8Nlq5wGPrSsQHwWui1pa4wlIKZ3SBP0igu+LKIMX+xt2lxB/i85RW4bdHU7lLkfdKH/Nu2r1K0/EafhTK1ftJM2/mIka0GL30JSxSw0jJ6xbyO82gnVUQnMCy6bv6a0uZaFqH5IM17zEtb6xH1w/zsocAMMgznvWBCKOhXWMTWX1hD01C9gNNXxLvlU7AexmcYCdj8oD8QK4CjAMAKgQUn6rfcjzOi4z1Qbv7KsZEP/nOxUUClrHRfso5syMbl99Q3/E9koqZ/76CZ0Po7DPyKe83kCvD+2SgRAfErHoVK9TyB/ocH1bHSujVZlagIPCEphsn0XOZ+YHvZ70qmnT5H/R01iOl+vsD7H8nzaiULCfx4biK4z
 Av980RLO
 HRLY2qfS34+/Zya/jmcUTO9iZAUTZjPDO/4dHkwKRjEE7ANuE7qtIwDLIPMX89O0+fo8vzeyNVaN8I/Z26IwgCreKo5iQt+knEBmVZOUnntOMsNBufxEJHzC9qBHUzS4PogNek7IaANxtFlG6l2CDDDsOalQbCwDMCWQc2clxO8sJ6fApADxEpmv1/WDBw+wIkEs4oFDQS1q0IkXWDX3QUWRMI2+Qc/36qD2gqjoF/JRGAf4SUmdpSgcuiq34pl5DmX4e7rlizHixuu3eHj86A0Y8195YDze41Bn7Ne4ZCJYDE/1AqDmupFYENQ5T9ecbGyn5V5lEqgrEufiN8mMXxCJ+AcH4d2XnUwk1jKcrX8hlx2YwvI34YgE7H4CFpGixEr5fyUdYNjl4T7v4Nbetu0xibIW1fFCgjwYKENHM14ZC94igULvW7P8wCmthl3a1X6yEeZOjIcBb7NWI8j66ulXROm20amPB4ib94V9NhZW8Ia2etZJfkFL+IgsTdV7m5kTRIIlJGnoq68v8JVYh2pvjUpITjIVrTRyj2ZfWdAK2rlemj0bvFmxwYj+xdZt9dWlBqeoC2CkzcqAb0+e1w1o1P0I4gcxpUQx0fxMqi3qGD6UTB9HHgVoo/CH1wEkXBYixs11GhpFhWoAsXUfCXyeZC6HvGdHlggqzj5NDjkLeRyfVtVmARtfiLpxUU40Z5VbBuEt4uh1wEAx0n/WSqntZQX28RU5/twh/M8hk9+E/ULmS0hLSsl8BiRRXCsSbdnFGp6WHeOpwE+W6SVHOb7D4nZuHZqkQpcCvJ6iauvss6yIgo8nPEPUfna/8NElKnp14fKAb+WTN31sQR4M7sjTQwBtoeJDsa489vBN0R00AjE+B89V3TKn4FQwkryD8IJVAZDW8vPCY/rk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yosry,

On Wed, Dec 30, 2026 at 4:50=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> >   I'm wondering if synchronous writeback in the store path is the
> > right thing to do:
> >
> >   - it adds latency in the reclaim path
> >   - it cannot guarantee the number of entries being written back which
> > leads to a lot of rejected stores (LRU inversion)
> >   - it only makes room for the current store, so usage stays at the
> > limit and every following store pays again
> >
> >   In addition, global limit handling is not synchronous: it starts a
> > worker when the pool is full which writes back until the pool
> >   reaches 90% usage.
> >
> >   I tried a solution that triggers an asynchronous worker in
> > zswap_store() either at global limit thresholds (global-like) or at
> > 90%
> >   usage down to 75% (early start), here are the results on some
> > synthetic workload:
> >
> >   0% THP                     v2     global-like   early start
> >     stores at limit         226k         695k           562
> >     rejected stores         100k         695k           562
> >     time at limit          26.3s           0s            0s
> >     alloc mean            10.0ms        5.6ms         5.9ms
> >     reads/s                 2956         3550          3474
> >     pages bypassing zswap   2.7%          16%            0%
> >     zswap peak              128M         128M          119M
> >
> >   30% THP                    v2     global-like   early start
> >     stores at limit         171k         482k             0
> >     rejected stores        82.4k         482k             0
> >     time at limit          20.6s           0s            0s
> >     alloc mean             7.9ms        4.2ms         4.4ms
> >     reads/s                 2935         3233          3202
> >     pages bypassing zswap   4.0%          17%            0%
> >     zswap peak              129M         129M          117M
> >
> >   100% THP                   v2     global-like   early start
> >     stores at limit        30.4k        19.5k           105
> >     rejected stores        27.2k        19.5k           105
> >     time at limit           1.1s           0s            0s
> >     alloc mean             1.5ms        1.6ms         2.1ms
> >     reads/s                 4124         4007          4056
> >     pages bypassing zswap    79%          53%            1%
> >     zswap peak              129M         129M          128M
> >
> >   Both worker versions have better allocation latency (except with
> > 100% THP) and better or similar throughput, but only the early start
> > has almost no LRU inversion.
> >
> >   What do you think?
>
> I thought about unifying writeback due to the limit a few times, but I
> wasn't quite sure this is what we want to do, mainly for two reasons:
>
> 1. The global limit requires a single global work for writeback, how
> do you handle that for the memcg limit? Do you spawn a worker for
> every store that hits the limit? or for every memcg? It seems like we
> can end up queuing a lot of async work and I am not sure what the
> ramifications are. Maybe it's fine, maybe we'll need a dedicated
> workqueue, I didn't look into it.
>
> One idea I had is to keep the single global work, and have it handle
> both global and memcg limits. It will need to either iterate all
> memcgs to find the ones that need writeback, or we'd add a list of
> memcgs that hit their limits?

In my implementation, each memcg has a single work item, queued on the
zswap-shrink workqueue like the global one. That could be improved if
needed I guess.

>
> 2. Synchronous writeback is the right thing to do for the store that
> hits the limit, right? If we fully rely on background writeback, then
> any store hitting the limit gets rejected, which also causes an LRU
> inversion.
>

In the results I shared, we can see that synchronous writeback rejects
most 4K pages, only the background purge prevents this.

> Aside from that, I don't mind the early start part, I actually also
> thought about using the same acceptance threshold mechanism for the
> memcg limit. But the overlap with what the shrinker does is getting
> larger, isn't the shrinker more-or-less doing proactive (or "early
> start" writeback)?  Maybe we should improve the shrinker and turn it
> on by default instead of relying on handling the limit in the store
> path?
>
> (I haven't played around with the shrinker myself, but some numbers I
> have seen on the list make me wonder if it always does the right
> thing)

Good point! I'm working on fixing some issues with the shrinker which
prevent its internal deployment [1][2]. We may also need to improve
the shrinker so that it handles the memory.zswap.max limit. However, I
don't know if some workloads might suffer from the shrinker
writebacks, we'll need some time to check that.

Thanks,

Alex

[1] https://lore.kernel.org/r/20260928081900.4187482-1-alex@ghiti.fr
[2] https://lore.kernel.org/r/20261209081416.1152860-1-alex@ghiti.fr

