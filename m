Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1AC7606A334
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBpyE+JJ
Received: by kanga.kvack.org (Postfix)
	id ED07B6B05B5; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5BAB6B05B6; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D462C6B05B7; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A07446B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C92180ABC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:03 +0000 (UTC)
X-FDA: 85550355366.17.234A976
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by imf03.hostedemail.com (Postfix) with ESMTP id 843E120005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=CBpyE+JJ;
	spf=pass (imf03.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437940;
	b=z6dDJEO/sciXrXCG8P0/eUbnkuYhLBdq2f1jPtmqpxvlTaeVHZLkEErXFKGRyUQroRInRQ
	y1dZkwVK8+4m0OwaCijnsVI5XDO2e0uj6Eg1tN/PgC01HlHbd1+ntdjrh+OzmpobNivmzd
	A9mc36Npfok97g4QWaz7H2SZQF3T5Ko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
	b=2E9dzydfI3kop2I4nIPQVdSdgUyEvOlzfwu6AT6GkSgQavUyEdkS04A6qId9rU1BwAUviL
	HZQLijzdRezNvTUtuD+tJvKPAe7wMYide2iXhV98Vkq7OjQ9/D40lKbi84xmtwWPveIaeF
	rXHjayhPUFA8kYchx5p71+jDqZw7ehM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=CBpyE+JJ;
	spf=pass (imf03.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.180.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpLAC831876
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=; b=Oge+dVmj/fxMn0t/
	0qB1QTlsQs9N0hs87e9qBFBxP+9eIPXuM4yoGS2KX04/BqmUXeecQ4IMDEWKh8eJ
	s956wUZ75lP97YPo349ZaA2DjDmZPt1XjDz4LqIU5PAcB/wG8l54Ukqv9vElyOi2
	pPpbhKxjy8LGNeFJOuddvX1Ploe3KfU1AeZQiSP2z26Rz4p7bsBLtcT7b6jdzc4O
	apYeyMp3sNS6jzzoyKz2vI5JEE27dJqwkJf3WZgzqBmkuXcWW2JjbCautbSeodAQ
	7uFRtwhdeGRHVmPytnkpfFz/fEjkY+hHwSa8aOJErr2G7aINTzk863Xa9cLHp7U+
	fliniQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hnsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dbb4655b2eso405935137.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437939; x=1798042739; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=CBpyE+JJuNBeksR6xkNwMwJ6fW+xsijvHKqgojO21b4L1gaJHSOMMTIdJz5tpqaxiw
         Dp3AuQzPq2jbQx2Mk2IVlpOJNygxv3mkGVdNGG4C0gq8DPNIF9DlGGZpAcge1Qobm/uM
         3HVuqk6nVaM5dRK3cOYruGLOMxvgIAc2xtsizbzoqnEeuvgSepDOIUPvOn+76ks7Q7YL
         8qPfolM49dJd97SZ3Cb8P96z/utP1bHMpcLHqkSvJfjPIbjJUQvdd3m/zA1R11afWI2R
         DY5AaVV609CC5PLbMesYqdsbUl2m+L8nyiCDNssY2gxM5mItYPjAE6Bs0G6/46+5LxD/
         3W0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437939; x=1798042739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=SMXBnPpV6GW9RjsGuSgH6OPbwc+PvYWWzp9izWchJq6nKP5Arve1Q2WMh+Ksj8sklr
         t04c3bphH0fTnaEGgVwezvglku1gfSD8u5OHXtBq+8k19QT+TZnIsVP3QhZIIYXXYE/E
         e4Q1XNwT55VFtnqxqFS7TGOYfhwmQVHNJslBnfcRLC6f1LCsitT/qtJgTtVYqQ836GwO
         WwMkPUXeUxT8l6yAB+J74i5V+YVPCAy+jrgG7di0i3Qphy+O7uNY420+q96r7jmZqxUj
         /DQ5EbIfQMNS03LWtgyDrPTbIqYQGb9bQFHOFqCd/wNy3vhLf/ZkAKSJUVj1Yn2yM+vI
         t4ow==
X-Forwarded-Encrypted: i=1; AL+hErHJiB4InuHiMU2a9HeR3eFwZvhQJwSix/GeZ1nwFHbmnUYrNR7czbUF5NrHvZBksaD4R9T0v67oxQ==@kvack.org
X-Gm-Message-State: AB4q+uEXQR//gwxQmGM54ysJl01FGlF1dNUntoyvES/nDmJex8OurW4P
	yxf00N7qKM65Q1g3ihiK8EAt4M6We2MYqb4vrOMQqfIuER15gpEwqk1nAAPA8Qxn33egbNIGyh4
	nVsK+Z3XnqFpNPt0uNufRV3Qk6fHrdAb97H1y2Bx3FXwaANU+gdSegg==
X-Gm-Gg: AZFdTZdyWhd8O4o8X7iaiB9ftzZLVy5MDGTNXZwwQ/fZfEaTyLXwkzLcFKm0bimkRlm
	3QEQeBQrz/gpzfIJRZ/gZIcAW300vudfZslH5PTkyAV2x2zAKWN6HM5JVhdFC+cKVYbnjgLb2Bj
	HTmWgjBidJ1NQMl27o3bAhzQXlDXVCUTyPxuHHawpIINAQxLD+YyOVabrR3Sue7LNyWkbIytmFC
	kxJKCt1Jwlu1v2PBkNIItuFHixuz/q7Tc3CbigF8Rkk3KA1t/rOOgKflfNO6k/rnXu8vce4yk2O
	Cc43tNmY0z4yiw2KtMV8sEEfRGxgd2EsfI8HX2wAUEjVpC4fqeheCKAqf8Lj3/FcImfyC3OON59
	oKruHs8hJJv1TY0Pfbl1388WaxTpXsF3IEkwD3Zr827thn/0Kf2Y1RKo5/KBfx1OmgRh5nKCVkm
	+ZvYYf6YcEr+AyyzdXiw7GfsJqkMlWigwBSn4jY1HZYpElONxPKTM6q5pMxAf7yeYg0IAnLFd1O
	A==
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935989137.30.1797437938744;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935978137.30.1797437938263;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:47 +0100
Subject: [PATCH RFC v2 2/4] devres: use __krealloc_node_track_caller() in
 devm_krealloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-2-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Johan Hovold <johan@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
        David Rientjes <rientjes@google.com>,
        Roman Gushchin <roman.gushchin@linux.dev>, driver-core@lists.linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Peur/1gJpNKK4TDSIcUpCw9FT7ASBdpKjC1bsZP7jZw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnsVRE6RTZ9E5H7ugOdXok8TgxM1wds+DoBj
 lcFMa3AydGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 wz33EACso1aNkkUzNhSNmmwn2Y7Z9LXVBy9Bm6hqaCRl3PD9840gi8JMrl38HxCbhXaUBFem6mB
 yV9fnTi5H6rGAzwKsCZjAIN6ZXxSw2ayRylwYnfHLstXMtEj2fUHmUXLDgKXecp585adh0JRK8P
 iy1/G7TpRBRK2m9jpXMSCPDUToUkUs4e77BlenDTb5tdIfClysdQ3GZ801X14zBB7IDCxQIZTmK
 e3robZZnVEe3HsPzNCb01zJbaVvTVZYkpowQ3YzAsp/tq3xbvu4xlSTmBYTtIagr6lfFahRAPuq
 XMNUBHu2z/8JhuJqLC6S2eAZ7BD7AV1Tfc7yzpnFTgTeSchIG+lHlVt9OkvAia5OexljoAT7PMj
 s839WagsDkB+s76woAFOQQRvnOjpVKcSEQC8+9w8TlfLae92d0KAJi9seWtOSPA+u0W82/efarj
 SzYn5DQsTkZMws2sNNaYuSD/1kZkA5xzHbAHQoGpNEmbRByk322etBTmKkDmi7we9tgn7TGmjln
 iAYcZ8HmOLms126yHqxwvIy/hqx+1UH+a4j3fxHY5Jgcj6CvfjDCIlg+FgDte3XoaXf2E/DDItY
 pAcP0jdnjrsZEGyW0FfKJS0d2yHM/DleTmNnaYY9eM79sRSYqqebI/aK3sdAGAiWCNyWuQDBzCf
 +3kscld4Z0q2q9w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: S9KiIin_7cRV_RgTNDD3KXYB_CGMUUVv
X-Proofpoint-GUID: S9KiIin_7cRV_RgTNDD3KXYB_CGMUUVv
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22b9f3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=F3Vn2yPRvGj57mEZOM4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX8JPD00Vx//Mf
 xk5UgBF/UPX9rbM40f7tN25I+MkD1T2vJ6Of1xRWRy4rogkqD6NL43+8n4TZLOrVDwGmU4bHRTB
 qkYwjP4nZyH3NpEjBVoT4siw8ZXfgIE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX/FgH1zwsvglQ
 SWhWX3AmC6BK3rAZ3Hhfy4C9s61M27ti04hSrnM/Yt+1nt9TKBFn2cGD3YpbL8KbRCyMM+S5Hze
 C4FP+aEBslJqME7f6nUvPtsXKarkXMXPs/4tXeW22yOGMeZnT6Lwd68L9+oDRTGEXA5O7c6QJkr
 An2LWZaklcuPGKamyxkEDpTK4IyaeO7d2C9GYKW/6eegsCfdBZLE+1kRgbMeAFvAPRO+qdLD6e6
 K0EgB1VHqEJiTRDdd6Iav0jfdN2VaJHAkBM/jacuICyEE9LU1UbrWYRXohMCXgsjD6sHmSu/Fze
 nCgDMvWW/KFPbSzE7LrvZn3/Zq+Tgq3W+cbGaC/1QNWmm6McW1Ic3GAcwsmuxt2vs/23kWJshiC
 tYQb132t9e1wmGWa1+y3KzkxHPKSNXNMdYpb9RH77c86mBdjRG8fIf9hVQfSSqIMUOeK0Uc2HuX
 g/84tiZSZnfrPZ0U1pA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 843E120005
X-Rspam-User:
X-Stat-Signature: cozmth5pr5bmc9ecswh3xk3qad1i5qje
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797437940-707433
X-HE-Meta: U2FsdGVkX1/NNn887dChp5ENsX6BJ3YTZvIHpD3827qb0BHMUjXhJhOoIgMWqE34zLYLwxsMAJEVurdjs57dkh9r+ESI3ad79NG07hOcmoXdWPEATweyspg6H7gBwwj6ShE+g+IKI8EkM9gKDf+eJ/RrTwk/QMiibJXNiEMMTyki2DgiPYEBK1juaFn+Jl2YBptLIWYZ4Xu28PJ6k+4FdORFbCtK1halowkR8+KKc0dbppktaEtUFsSyL+WfQQc1GthtAjLC4CYMvixjXVlE4E9cDyGBZYRZ8NMcttq4P7t90cJw5XlbJaFTaimegrVhie5HJr6ic3uFODRFsw3SgKUe1uknQ19OYFq9m6YaIkvEsBz7308frpTtHtaDmCSdMIjPYY92PKOdff+wZt9KIqNGfS5j4vlNJypNdlwi6K/TP5iguDqVLxWNe1FyKuqrNxZo3+sFAUiVdO7/Ep0/r0Fi25tRwyxXvRfRMrAktAT8793P+j4bfK1Zc56qb7DMwO3rKLGYemVtxr8Gpk2Euoj8CiticoHBteRWSX6UTAv8Fuv8zfSgL5dY0ZwcEGBbmT2f24yt1QB268bvQDKHfQhdXF+IbPcIOETFeEiBvCW4lC1CZSn66IOllq3tR6n7pphHRYvCoAKtyDk/rmKYJu7l3whGF1vIkQxwwr/PSN2p3KQcS/hSJlb9BACgpO3IoKk7NSy0nKzoebW+GlJTvCSn6Vs5R8p7wc0EMrl7yPBboi32X1gznQ0ppMk62VZSuQwATR6OgtXPhUvqjWGH8xv6AaRmlP7O1gzENcgAw2inG6RIdw4uGmOfr1wwgG1nMdpCve4JgEwlGDy/VPmBJbGk9sy93bBUmG/SdRB5k6RH5rkMMnw3dNNvCOlzgDBcW8E4GNYeoOxHw4L9l5hi6cv8nJcZJG9kKRJU7gUSTZrzwNtzJLA1fDOjnrGgQ8xr2G/JcrXYJ+KIkQxt4E+
 xRV/8uNC
 mCulP1dEYrJliPe8ur364SalB6n+4ODgzJKxKUB8MCRqHpm+FdkSHWeakVDGJmmXZULC+dU4X+fRpzgwnqpIvCzM3s7P+D9NbfQzVIHKDj8ybcTIN9WtbB7Fp3AiP7YKw3irBKtKY3fbXUT498xBurECwPhWF9okF8IUxMTbCA+wfrHX6QQ/ICZPhLptiPOj49MFwQJRzeoirGeV4ljfHmrVQAW/ek60zXxy7Ih6B5c4S7JpSQx1khSd5tYbFTn7OgCt2mCUeOpmMXOEp2q1b4G+W7YXwWXk5ZseFxEGs3qipceK5PM1f595hK5rKlHEgJRKtcPZu3f3ahtTAx4Zav0SX5lFUtmBeNMVN7bO6bA7/xtvwpLPWxdlXvkK1D3g+eGO5Osz5rmGI8QRPd9W9/Nq76tQRshLLiuza1hY8fBiNhxU0UU+pIZNsOPT0wEPbALlqGdjAIGvqEdV4clymIS4F52DsapGiximGlC1PsaTeS47H3XBme6TmHZvHpbd5TJk485Yg7Pj8/9FoMl1kkFGvkfclyz/GRL7YrDxmiq9sevVAijINu92aeeQg2Y119IcJmZp7oYbck3dNyo6+Hpv/IVykmymJfy5boymYyVeCfu0YgA+2mtZAL/S/zis1sJWtRwWjSwIrbTJjTLc29PJ48vX8APvAxeaPMJWlsg5HQwN5380EE6smQm4CPZfj/pk4n4nwLubrJ6tc03OH3X2uHESYTPNxo2Bc3C1jsyPT6Xqbg3H8V8eUTEQ00LIvmuJnNUPj+rBbkC3qaKSNLzfuUzQNhA2fsPBKoFTZngHAm7LX8nZ010c2qvO/xQaxYGYpSr34NnoQYrG7uQV4Z/NihQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the new requested size fits in the existing allocation,
devm_krealloc() returns the old pointer as is: it doesn't honor
__GFP_ZERO and doesn't update the KASAN and slub_debug bookkeeping, so
accesses beyond the new size go undetected. It also uses ksize() which
unpoisons the whole kmalloc bucket.

Reimplement devm_krealloc() on top of __krealloc_node_track_caller(),
replacing the devres node and freeing the old chunk only if it was moved.

Fixes: f82485722e5d ("devres: provide devm_krealloc()")
Reported-by: Johan Hovold <johan@kernel.org>
Closes: https://lore.kernel.org/all/axK3MOd2_xpJeyMt@hovoldconsulting.com/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/devres.c | 73 +++++++++++++++++++++++----------------------------
 1 file changed, 33 insertions(+), 40 deletions(-)

diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19f97a30571d229629129d25b6d0be..7568a8c97fe897d6a929fae8e9cd2b91e930dca2 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/kasan.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/percpu.h>
@@ -980,8 +981,8 @@ EXPORT_SYMBOL_GPL(devm_kmalloc);
  */
 void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 {
-	size_t total_new_size, total_old_size;
 	struct devres *old_dr, *new_dr;
+	size_t total_new_size;
 	unsigned long flags;
 
 	if (unlikely(!new_size)) {
@@ -999,64 +1000,56 @@ void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 		 */
 		return NULL;
 
-	if (!check_dr_size(new_size, &total_new_size))
-		return NULL;
-
-	total_old_size = ksize(container_of(ptr, struct devres, data));
-	if (total_old_size == 0) {
-		WARN(1, "Pointer doesn't point to dynamically allocated memory.");
+	/*
+	 * Don't round up to the kmalloc bucket size, let the slab allocator
+	 * know the exact size so that it can zero the spare memory and set up
+	 * the KASAN and slub_debug correctly.
+	 */
+	if (unlikely(check_add_overflow(sizeof(struct devres), new_size,
+					&total_new_size)))
 		return NULL;
-	}
 
 	/*
-	 * If new size is smaller or equal to the actual number of bytes
-	 * allocated previously - just return the same pointer.
+	 * Make sure the chunk is ours before letting the slab allocator touch
+	 * it, it may be modified in place.
 	 */
-	if (total_new_size <= total_old_size)
-		return ptr;
+	spin_lock_irqsave(&dev->devres_lock, flags);
+	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
+	spin_unlock_irqrestore(&dev->devres_lock, flags);
+	if (!old_dr) {
+		WARN(1, "Memory chunk not managed or managed by a different device.");
+		return NULL;
+	}
 
 	/*
-	 * Otherwise: allocate new, larger chunk. We need to allocate before
-	 * taking the lock as most probably the caller uses GFP_KERNEL.
-	 * alloc_dr() will call check_dr_size() to reserve extra memory
-	 * for struct devres automatically, so size @new_size user request
-	 * is delivered to it directly as devm_kmalloc() does.
+	 * This never frees the old chunk: if it needs to be moved, it's still
+	 * linked into the devres list and we must replace it first.
 	 */
-	new_dr = alloc_dr(devm_kmalloc_release,
-			  new_size, gfp, dev_to_node(dev));
+	new_dr = __krealloc_node_track_caller(old_dr, total_new_size, gfp,
+					      dev_to_node(dev));
 	if (!new_dr)
 		return NULL;
 
 	devres_set_node_dbginfo(&new_dr->node, "devm_krealloc_release", new_size);
 
+	/* Resized in place, the list links are still valid. */
+	if (kasan_reset_tag(new_dr) == kasan_reset_tag(old_dr))
+		return new_dr->data;
+
 	/*
-	 * The spinlock protects the linked list against concurrent
-	 * modifications but not the resource itself.
+	 * The chunk was moved and its contents copied, including the list
+	 * links, which are stale. Reinitialize them and replace the old node.
 	 */
-	spin_lock_irqsave(&dev->devres_lock, flags);
-
-	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
-	if (!old_dr) {
-		spin_unlock_irqrestore(&dev->devres_lock, flags);
-		free_dr(new_dr);
-		WARN(1, "Memory chunk not managed or managed by a different device.");
-		return NULL;
-	}
+	INIT_LIST_HEAD(&new_dr->node.entry);
 
+	spin_lock_irqsave(&dev->devres_lock, flags);
 	replace_dr(dev, &old_dr->node, &new_dr->node);
-
 	spin_unlock_irqrestore(&dev->devres_lock, flags);
 
 	/*
-	 * We can copy the memory contents after releasing the lock as we're
-	 * no longer modifying the list links.
-	 */
-	memcpy(new_dr->data, old_dr->data,
-	       total_old_size - offsetof(struct devres, data));
-	/*
-	 * Same for releasing the old devres - it's now been removed from the
-	 * list. This is also the reason why we must not use devm_kfree() - the
-	 * links are no longer valid.
+	 * The old devres has now been removed from the list. This is also the
+	 * reason why we must not use devm_kfree() - the links are no longer
+	 * valid.
 	 */
 	free_dr(old_dr);
 

-- 
2.47.3


