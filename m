Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F1B2606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6JMuhez
Received: by kanga.kvack.org (Postfix)
	id 24D2A6B05B4; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FE676B05B5; Wed, 16 Dec 2026 11:19:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 002766B05B6; Wed, 16 Dec 2026 11:19:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 76AE16B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:19:02 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0E5811C3FB6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:02 +0000 (UTC)
X-FDA: 85550355324.21.B8CE317
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf13.hostedemail.com (Postfix) with ESMTP id 407AF20004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:58 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=b6JMuhez;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf13.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437939;
	b=mDrfqJX4iH+xKhWqX+i8wW5XRgq+fbwDy9/aGaEN4bn+DxV2UGFmIgOAhOI63FTzKcV3M2
	uVO2HYeGOU+EfmPZlGjQjHEWXxYbcOIi5ZTiQ2Tw5IH2kPmuNUDWa+HAiTCnDM30HI/HN2
	Z3FiPuMKbJ+3J0RlReH/QWtt3rG5o70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
	b=a17rz0lZCBecmh3f40uh8zrwOUNlTRIHLgkvFLovrOvCSNXsPPUEwglJCBD4K26B3LnNEw
	kRMU6/CPCJunslA5Mn1BhXA9MfcdHB6Gui9m6GgcipMYd67/zhZr8qs+sFrlB23bpBNEbQ
	1Sy+udTjWdTGYDoBCbQnEJA/OiI5xA8=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=b6JMuhez;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf13.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp6Kp3946863
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=; b=GQ8FnBoQSckA/oUG
	qwsK6FZyYXAIfuOFRKT4OQLpvWfJ/5YSpkzNDIZlSNHCS5g9TqGkxNxY069wTESq
	+WwsD6kZj2GhOigJAdiJ7cPP6N7Y5pjehNWYeUIOXnsFTUY5QnQz7GPjkx1IFb3e
	/gb1R8eNFqvRwUolGBstkZ1W+DMpzLqa7OVnj0oBomRBxbJ31q6mewPmsYU1DAbW
	/L14tWSsTqT/wj0xFN2vxbw8yMjpPcGi9g1agP2bNCaAH+MWIKjOwQER1zBllHHs
	80leFiNqRIljwjcCBc++i8vyFcgA7LzRLJUXQ6EIfAtdlhXHZrOQ/DcciI5D9cBk
	OuECPw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aa0c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:18:57 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc36b97a77so371814137.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437937; x=1798042737; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=b6JMuhezyXivfjE1KtDIw1SMsmxcv9G7/COFup6WSnCe/Zh802qbDTWGyxLrW0QD33
         uR9MoHa3cq0U5yPistGXxsccfgl7swN4cN/X8i9bMllPOdrtAAnY+Tb5MmxfqTzql8eY
         5O6rBdFYE8HVUx400Uv5cLqkoyWYnLhpJQ2Zj+JHZ6NDh+NZtVyYt8saP2p5sxPnn8B5
         mDFh6/Y4RDzGS3+RVJfAS1squJogfvNfcpixD4WS+6nHZDzs4P5v7X2tqxJ38J2KORXd
         kst3a4wU1Z1hJUWika/0OeqYRPnMr5FTpd19ncMT3Fn1CvlWWg0tiODOw+pLaaixsc6K
         TPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437937; x=1798042737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=lQuAEmfHVF4qbSBYElJBL6Oj9OiTixeROruXxPfhq37mP9cOfbmxtyxwQr+Y1Vbjcf
         ht0m9m6BXNNarNUArSWzXj0U7X85pUsvxuoagvOiioyfBMRmVVyKHN08pd5CtMNShIFb
         Q9i7qxwrS13Bx2l+zaCH9h6wVMQ5HPEbDq4by49z1j2JYRiPAkH/Tn6WCN7eXqlbOhhA
         eNv/kfE/zyVM7MBLCOGRm5/0yEP9mYnsWMqhz/VVw9gOtBRh832sTDnTGMQaVCt6beAp
         dUb39S15UETOZLmRWuUsB/iwC9soUt75ULiWMx0JKaEsR88q0eN6p+PCKyUuvyN1DJMU
         cbQw==
X-Forwarded-Encrypted: i=1; AL+hErFSWLYspQmLhUVBD26SN4NxukqM4N95rleX2sTMvGqymu5BrVYfM04FqXvTRfhgASeQ8+Jk860CTg==@kvack.org
X-Gm-Message-State: AB4q+uGqQNBiWZS/gyIm1wHHo0CfIx2YBkBKMEOmrDWA3a0Fqzqi1Xr/
	cTQ81d8ahVslSTzJ5B01kkt7Z74yRr9OK2Fb/cdEe9H9GDSA0OowVMnY0MYUR9zhi1J/0b3SROF
	WoD0gn2aWb3/qFaPMNuEBKs30aXbN1TOwQiqU+76pIaiMcl6qk4Z9xg==
X-Gm-Gg: AZFdTZc9bYOpjmkMQOSO4HKQU4620EpLUWbcWWXa3clwiRRgrqhfALncsrCuFyp7Wl3
	LZ0qDafYQxuCgiLkMZI/p3bz0a6+sCeump/s+XSTVROMDWvJwZ+PqZwWXy3lZPcSrOr70uoTFCP
	z4JEzWCeYvhYGNxmjEAhFbg9LLN0odWMSzznTufLQMSExRKxPxkWPAu67DJenVCU31ivnopom0N
	R5OJDe56+QBvUksUhuCgeMx+dSfWyhD6P53emM4QOgelrBpgGTf6eWLImaT/XnNajDBoF1hrZ67
	Tv4TrOwx/1fPcQqniI/ko9cJtEZqM9aDTdGvXalmRWqikGwYc9RXrDw7Bcqcivs8BdwRTAIi5D1
	1BvKJ25NxJwsd6nbmi2Uv+mihFWnyRFW85m9ZYNf8vTxB/3JzrjrOcvahwkDRW/7bngGx0LdDyi
	WsjRHsSZf/Oy2XBcL3eAi780g2AS/0Fw9ZklIbKwj4r93XENYQsU+YN59SXM7LTpbXd6A04U55N
	A==
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249371137.16.1797437936762;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249349137.16.1797437936067;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:46 +0100
Subject: [PATCH RFC v2 1/4] mm/slab: provide a krealloc() variant that
 doesn't free the old object
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-1-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3900;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qIpAw9TcUW+3etIcV66zJMNXdPAtRo7M20MUXtaaVik=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGsiueyiP1R1rUOa0iQ/1lJBxHshU3PjvVsKzaVtcNJl08AIr
 4kCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrIrnsAAoJEAWdLsv/NoTD49QP/0Rq
 dHHLicotu+X21+SqdpxBiUiuhL4YIGGdKkMz2B3rMje/HJyhLeBYaQENUKCrAm60s+uiMtFGO1R
 FHS0EXQ+BZ7RIdjHfWyrjjU8gG9HO/B4e9NAJQm+2TN1/AO7+gQZpTzIoZs0tXohP5n4ZZvfAZT
 eR0cXrg9ZqzrUN49JYZWMRlVcdTkEg8vp+JT0ZdKUgDC0vXrAS2FJtAPZHPpGUy5X1d61amJBAu
 pXi8g0B66Dc8jDUmOv+MFZZ+sZF39jPzr2sX5+snRHbzcWrqX6KeBUfhP/8kZXM6r8bkyVfYi6C
 Tay/3VzcttS/VifU94Qcl2ww94vLsnKHjWJiZoMXHj8UdoDv+3DYUFXbus72D8D3WTX+yUk9QPG
 7VQS2FWtPlmytDmBtmTPm+rwEva+LA4sJpw0ysPqG69ibgruHI11xDUkxhkci9Ou22RFoDxY+o+
 nRHdOq/1Chk5FxK0lGOXH4Iqj+nYxwyXYLnjmskvi+q2j7/m+rrJvu4H4IA8KX9clImI8RPTWuF
 B+HAqVTXDVftZjzuMD6qivSgsHKaX7dBNdQaO9NThzL8lhBZUwNjKCxwX0IduVuj59x30MdOIJU
 2/wpB34UEJ8AGPQ8wGjNt0jKfcoP96q4ueYNUfCDDqBHwNUORnz7vXYF9EXecYhu3QojOGxYDjE
 Uv7B4
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22b9f1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=KgPjOkLxddvCJDb3lZwA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 5ZPHn4gPTc1con1tQO67RTtoAX10CdwH
X-Proofpoint-GUID: 5ZPHn4gPTc1con1tQO67RTtoAX10CdwH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX7mYqYlLqCk4F
 ohS20a0ZM7Cn7vSHzXJVOdlGv5DEcO9DIvUjIe+h+vVRSSTv1ZJJNnm9T4wqAs3Hh+T7pOizGDE
 YkK1Zz1SBHTamwGP2GjeAIRIwK1BqaQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX1aaDX0HvI0aU
 z4ZWVYmlfJmZLTF9cGm0NXsVrQyJhUFfa8cQWORZIf+zAWjROuUlqCxBI0sN8zsZkOk5ZFSk9Yx
 EPegOT2Utg07p8of1ZsgDAfiHIotP8q42LoKKwgT8mAOoLisEWjsQm0hWg1D9d3bhBtoveHJzgK
 B9oSOihcUhqzCyYcNjVQvdqlhjTsEKWa0x/F1mZAypmVDTolw0y2Yjnr1bpaVT2UEiCqXmCUe8V
 u9XEAkR5fGy3VL3LAiG3F0mJwzWGyBIPi8uQPGjJAOvJ7SsrUKzmZnFsw7guepHvmiDz1gTNGk8
 LzChu8jYAL6UxPgY1z2ZtKACjRBz7G2ECO5AJ40u5DyRpR8npJmKVFHejitJG8hUxY02oyHPpar
 4JPhiMhskjGQb3++9xghNJgcO3mBtVmYzD6icyXsnE0K9wRo+EtIkTb/YRJ1gFtEaEtkqmQz21r
 IbEbVZctnCZDBiA7Cbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1011 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: y9y3jqqkyu8kabnstzetjj9trmcmwzi8
X-Rspamd-Queue-Id: 407AF20004
X-HE-Tag: 1797437938-173690
X-HE-Meta: U2FsdGVkX1+gHbs5jUk8V/kxJmzgH8wUvzYSTZocHYHEKsPh1Qxbn5SesdhDXeJ/HaXeNgRFLGaWHyLNAk/2CY2acy0d6mFAPafPwcWnRlsSTTOw8B3oJUD/NaL/5SvgMNMcu+EUpGJqf8e45gOHSA/d+d+iu1Pkr2WA92VUc3j1wtFsH/vQoIA/1B1FlA3YOWjs+Gm5vMauqEDxSpxDxchJGIl4QKDQN62hrq7ROwMEFGuyzMmGE/+Zu5OajZAZ5rtQAqlHv2ELu/1i0PUGaHxr0n9QDapMVaQGdtSWyusx/piUy20/4KPYXnh4kyS4HbV4sZ5jD9S/euqvU0aicXl4PpqNhozd9oKT4QQjilW6Pw2W2XsbegZ1zGW7iunxlZZip8wYnK0m2UiXI/i1V1EToNSjDgdnYeHsvUur0RcwVmi0wrY4kq4VbkIhV8jpIUh7K9JEjOrXp9tH1F5xGokQ0y0JkEsTXgosM6rWd/2f/ogsE/7sZHBo+w9TefdELGK6DF1BSmeoAspiaBKLSVSKfvjp4ZbyPdhK+lW4S27P7ZxTdzQLEmq4SQt2CMIl5xXNnjMhsLhI5Kpa2MQ2PdBqvyoywBkAlta5hgeHn0MM3XiodlZ/Jl9xycuEhuMFaElamTeV2moaTUBcRjEF5W7tqvZRO3uvzqHOB7yIIHoe1gOjw5mFWx9GD3ngQjDKRAVpOFE+n7xdRQHQ3zjz40k18UeeFW8xFQdX9W0QgEmjf/z0r7RttNHb3XJ1vox12G6x6Gam+GwBuMS9bj5QF/Hv9BKu37kuEk5ShAT6Jnii5NZhY88LUzfDFQ5MmhFA15Pb9mKRl3MjqXLy34N7UjSEn7rycTnXLqvLRVQfmhlAIBwwpQhvfD2/WQDQx3xGVHVBUIpWNG07t59CKUHLJq0DeNOhoE+iAOCuqWQdhTXDYO7ENZlfipPUXuKYlT05WrwivxfMJcJmIecEBiN
 e4nBbAdV
 WbrJXevQcDaRkBtjjxuTqDVsMibKKURCUPNVitjnjVGmZMRqnZBWUSK4tF5klAa4tpacMGMLIa4FjZS6qErhIRzCURFFecFrG3hpLNXlmwAUNLfoDK0tcNhxVXuMCw2qq7ikJCsMePCMeSuHcRYwBrDTI2RnccXUTjoUFHL5ghPYP1WYtljUilvRVsbqeinDsWCAdvsLLS6P7R4QhGEcJzSD2QaHHMilxe4j8rdMBL84GSw2WlqNdm7D5SVJrG4Ddjt9vLAONiJ4D9WYupfNTIHfR3VjBewosoBCo7PQvMsNkJ4q4pPwTVb6Ie3NogS+YrZUkfpNf4kQP3Jvgwm9QEvhQO728UIIcsrZST7hlW1+6IePA30sNUBtJ5WobKXjT5D/HEey90Fv+3DQRYf+afnw8UI9Zw6pwzYEuImle0es9a7m6/DFOgQLgq2iXM1ULXIs7gniLq2sWNtVN930WkJAYTdjv2vNwxeG3WSnyxZ1yWMS6X47cFizhlTTHI1Jsu615c27+DE3uJG5W7OWD9j5JtGWSp/jC+OBrPRzvw/ZlWE/RU2xJOmuvxrN3cqjo7JaVSLJ+lGwbOxiEVajCpuKa1ltnr6yMtLlycAlnOtU9odrB7pLC5qvZ1PkWV4qySMCxlySjXBVFgbBnivB+0ONbyQKMtAqDxILve4iCmmKIw1vom15Jg3nQAayj84uFVAXDK/9I/1Sw3a4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_krealloc() embeds the devres list node in the same allocation as the
payload. If krealloc() moves the object, it frees the old one while it's
still linked into the device's devres list, so devres can't use it and
open-codes the reallocation instead, getting __GFP_ZERO, KASAN and
slub_debug handling wrong.

Expose __do_krealloc() as __krealloc_node_track_caller() which returns
the new object without freeing the old one, leaving that to the caller,
and pass the caller address explicitly so that allocations are attributed
correctly.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/slab.h |  8 ++++++++
 mm/slub.c            | 20 +++++++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index ad645967a3eea2121ef462a73de16fc45a9de1ca..bf8255ff1991ec33bf9e523ccff62518922da9a5 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -587,6 +587,14 @@ void *krealloc_node_align(const void *p, size_t new_size, unsigned long align, g
 #define krealloc_node_align(p, new_size, align, flags, nid) \
 	alloc_hooks(krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(new_size, __kmalloc_token(new_size)), align, flags, nid))
 #define krealloc_node(_o, _s, _f, _n)	krealloc_node_align(_o, _s, 1, _f, _n)
+
+void * __must_check __krealloc_node_track_caller_noprof(const void *p,
+				DECL_TOKEN_PARAMS(new_size, token), gfp_t flags,
+				int nid, unsigned long caller) __realloc_size(2);
+#define __krealloc_node_track_caller(_p, _size, _flags, _node)		\
+	alloc_hooks(__krealloc_node_track_caller_noprof(_p,		\
+		PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)),	\
+		_flags, _node, _RET_IP_))
 #define krealloc(...)			krealloc_node(__VA_ARGS__, NUMA_NO_NODE)
 
 void kfree(const void *objp);
diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8d172fc914ee43841752113959940cd899..3cb720e1b312bcef380ec345929a30a4a97dc78f 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7064,7 +7064,8 @@ void kfree_nolock(const void *object)
 EXPORT_SYMBOL_GPL(kfree_nolock);
 
 static __always_inline __realloc_size(2) void *
-__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags, int nid, kmalloc_token_t token)
+__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
+	      int nid, kmalloc_token_t token, unsigned long caller)
 {
 	void *ret;
 	size_t ks = 0;
@@ -7136,7 +7137,8 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	return (void *)p;
 
 alloc_new:
-	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
+	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token),
+						 flags, nid, caller);
 	if (ret && p) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
@@ -7157,7 +7159,7 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 		return ZERO_SIZE_PTR;
 	}
 
-	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token));
+	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token), _RET_IP_);
 	if (ret && kasan_reset_tag(p) != kasan_reset_tag(ret))
 		kfree(p);
 
@@ -7165,6 +7167,18 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 }
 EXPORT_SYMBOL(krealloc_node_align_noprof);
 
+void *__krealloc_node_track_caller_noprof(const void *p,
+					  DECL_TOKEN_PARAMS(new_size, token),
+					  gfp_t flags, int nid,
+					  unsigned long caller)
+{
+	if (WARN_ON_ONCE(!new_size))
+		return NULL;
+
+	return __do_krealloc(p, new_size, 1, flags, nid,
+			     PASS_TOKEN_PARAM(token), caller);
+}
+
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {
 	/*

-- 
2.47.3


