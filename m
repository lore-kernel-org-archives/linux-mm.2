Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B50FC606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ROiaJ9xu
Received: by kanga.kvack.org (Postfix)
	id A3D126B05B6; Wed, 16 Dec 2026 11:19:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ED226B05B7; Wed, 16 Dec 2026 11:19:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B4946B05B8; Wed, 16 Dec 2026 11:19:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D2B56B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:19:07 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8CFCA8722
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:06 +0000 (UTC)
X-FDA: 85550355492.09.2B95CC8
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf02.hostedemail.com (Postfix) with ESMTP id 440C680017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=ROiaJ9xu;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf02.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437944;
	b=4D07gDLI2PW8MH6sIBRY6duvZpPyoyG2fNTVJYP3dkl1u4MSWed197w6Hg2JMk1spKQryQ
	NeSZiZOscstBcCz3FFlPGdkyeAdldehCyXzHB3H+vMUZwi46pRusHVvJjdChOnz6PIXYGm
	8SqCoXWxtyZhWBmELttJ+Vku1K7f4CI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
	b=NSaN05PVeZalfUBNBu5DMa4PFBEk+jMvKoxCd1IyTy2Bkab5ahHTcgHVbRHa47244dMTEO
	YTYK0mqI/YlMipy+MCb2h7dfOglOMhw6hRCWhf4Rc3CKiRvZWA0xcYLIQvoqCuUlWIjorg
	GusKrRfCa2rRrm38YIKmW4ZmqKm6TtQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=ROiaJ9xu;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf02.hostedemail.com: domain of bartosz.golaszewski@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=bartosz.golaszewski@oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpJCq2594376
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=; b=Qig8XHQx6U9GrGbh
	50dEwxR1ABxzy3uZOxYCsmIfDQPLLhDndyFsvvE/sVzoMqtJolAXernVOfA1ZBCM
	BKurXgInYmRuS0L3vwV+ev/3S4AyoL9vN5B09C+WDGZ56cst1LrQZQiXvvIwuSOF
	Mx5NWMKU+5Mn11jCJ8d9EjhoTfkCo6ltBeiRyeXwoD9/oXeTPNTiKdjWP4IEp8NU
	vLayKY5gWSqUSIAP90RZ5PhK2ubjC0Vzdjc3qPNonb5sdbOpxD0z44774g9gBECu
	li6/6beYeHZfo044u7gXf7IFSjE8rPoQ4OAY+CewdkW5f8VKxi+0lHnNUNOE/4x5
	AoF85w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkb9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:19:02 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db39149cc5so400693137.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437941; x=1798042741; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=ROiaJ9xu3JXtLGQJ3mnDql0ZDjy+/kgSfv6Z0ejvT69jSGcDDwbihCQ9S34LleH7wB
         U0Sl63qyHntHMs231ZE+xBWcoUDRLLHkUHVfC6u0MWFLqQZDVMIR22lUwdQYyx5hD6c6
         hFf2cP/BJ/GEWMxxMDavZ624JihdsI7CedTE5olY/faiTxTHH9DdNbd4V0cxmA9fFRwd
         XDQL89LCqG5PVMbXOxyJoX67ss/i7uw5a0Jc07oXeMizcSrVGo/Dh6Qmiq6UHnZWvIpf
         IK7f6FEV3XdB4GJilEoJOpuhhR5kHAaGiJicBv8rEQ7WFhp1Z9g9OdGZW21n/Nma9HM9
         bu3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437941; x=1798042741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=qe3//zmMxAxmjypq93x9gMOwuFfphvnV7yaUgQYiydwBcOQahC/S66xLxK9kzfn0kP
         FTzzSduj37jpumyaniUcsXlFHRIW9thsbmqK8pp+tOUsM3CM1u3xrPoxmPA86WHbeR8a
         iyfqkDQCWbKan7mPCHSQ9t2X92kEAGtR/FpDlpNqfx52vxjcRwilKdD4/DCAU4+HUyJd
         qeIyKP2gVIzU/rUg6M+yzx+IjEAmzKnpB+GG8EnVD3Wb64eA9VQMW/09RXybWkqnuOOT
         4yEqtIFwqTc1QBJg6lhrOOVSmBYpQzmOARk20sZWlG/+EPQY/T3ozY/pu3kN4RVUzKKT
         hcng==
X-Forwarded-Encrypted: i=1; AL+hErFov0oyLVCax2MSb51QtPyzvnD4Dh6TORckdVaqPSeDuS0XAetOC/k+lxj+exS5A9TVswikK8s+zw==@kvack.org
X-Gm-Message-State: AB4q+uHKRcW4Fsjo4vg6WaJJg1Bq4B895gAkUzQdUbD6unv3epmzISKe
	E7AuKj1Yg1FAQb4rW3BA95/IMFIxga6rHmGQNjVQS96vhIxocoH/boeih+fYKjfpOeh24cFMrGA
	+TtsVSylgMOqZr4tBcZP/YeT6gIVvDJ0XTt/UbnMZNYK2mdqmJoKhmw==
X-Gm-Gg: AZFdTZfvpWCcNipi0wyPpWqcxH0gZrucT2cMFE6ob5q5uV5axIZ55cYBhFLpt/Ahcax
	8UVwDa1AvUhUBjaaFwHn4I9fw2VPfTuBiEZrD3JANJZFcXuWLta/P9zD7raso+5HJmHXwuzJkcU
	xxEmk7m8tvUGXJLQZD1FLP5/tmArF33bq9FIm/k922LsIaQm1iAO4eBea4HOFIljv+g3jjtH/dV
	H4EcVv6j9s8XQZhk+3FhhtWx2IgAx1LarNgXBqtLlvVRKRhVNg7gNTClRdyX//VKT/LXirSk9OW
	YiWGZLy7/cDypgNiKqyja1gluFGmpqdjIcLc7vYh+yQiikWCVQnU2zJm+cfXio5IKfi5t4/OKfI
	dq7Ta8hHuQfaiVFvG14mJwEW3a9sjCOVRJ0ExZH32F+B5YspUT1sVJxyVRU6QIkq6civAdfiZkO
	6YnLvxxnQ3ljx0xBngkIFxJobf+ecwObWJLWCvBYWnKe1lbcvkKL0pHvv6nOlW4MxyYfk13OA/l
	Q==
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301220137.25.1797437941460;
        Wed, 16 Dec 2026 08:19:01 -0800 (PST)
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301205137.25.1797437940973;
        Wed, 16 Dec 2026 08:19:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:48 +0100
Subject: [PATCH RFC v2 3/4] mm/slab: add a kunit test for
 __krealloc_node_track_caller()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-3-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4370;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=EssKlV7F7Za6/Hm23S/IjAHniN0NAEh+jZXp+s788BA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnshMzGTMg8Nl8uLGNjO2vVS6bT/5/RtSvva
 uGODU/6e0eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 w7w6D/9ClQTMkpQM7O54LMMkDlTJya6SOjqSW90GvoPSjEz+IDfrHaxV740zIbx5KIu58KrulFk
 s3WgVUPqCNdVr2G+01vZNIcVvX7vNT+HJJQwdnlSlWAt7Wl3GTMymMS7uXqPuw+be3TTruH1lPI
 7XxNrwiu3o7Qlr5H6t9XXHKp4HoZQTcpBYkR1z0pe53b/WNmIYGhV9QSsgM9hA0+v8qqfxa4fQO
 BW0JcnrKTPbIUwufnltBrXhTpU8S820FxeGYSp804mjLTf89x/T8fcl4Rjn9NnZo38mRbjHUlG3
 qvXWbejITc6XtlV9Xu/4i+xgob9OHMJ4ACiRyzkp/TL6wLNv1y5QsM0qSldxsNtE/5N2yuo4olh
 m7X+wIPoN22CeuPrzlTBmTs57qU1yA20jShRxeCmsmemgGdMkP/kDfz771dvdtNzREl+ppzf538
 4BZgUmzf8aBylZ8I/fIw113Y/qqQs1UpC2XKbSva0ZhA1Md8qHHfY8SWBuym8DLHK/ohzgEftmo
 wnPCiJ9wx+2YkOoI8VpURBT2Nwgf8Tr3TJ+RVKxOEyQO0KAVyl9rhUjyWDTxz1dnpYYYrFf86FB
 +aK7U8srBnBnA30dxQdTaugS2g2lLY7+cM5pnmV8YBypYLK9pd8WR5lhzYwvlbuka9EOHacsx7+
 mWxTOulPvRnezFQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: t2gkYxkiniZq-0UIJDVE0JeTAK0Rl0bi
X-Proofpoint-ORIG-GUID: t2gkYxkiniZq-0UIJDVE0JeTAK0Rl0bi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX1n7LyZ7rOusm
 5SjrorCMM4Xuo3HrqMb6jKGOr40UdoYLKxjq9QbGNOnV+aVuCZ2S3qdCg8IKn2VFp/MSSGonTZK
 +xeJ3yof1j9QVfCaLJ13oq0Lxw2qhLU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX2+/zslvLY6g7
 4tMxDi/Bv/AgNsnpBO27qzfY3kHPd+zz1FQrV3MenT8OFpzKkHEumARkjv5G3mu20M88ZZBw3bJ
 ev3JriVYXly+qkZChS71J4jCKXutT7ZJ1VNrKhC5IFeKzQzdrY8VI97LLcqMsrsl4YIA22TFBU/
 1IUCAwNwQIMcW0PHTYh+OyIx4NUVxNBm3O3uFYF3Smj7srmHI9caZIYNp0yBV/lblD7CDwTzbJK
 uaVkKr29k/AnXrSKcB/xnjfKBeXuqv8yfur+cCHiltqdPRA7xdSzlQ/r16UbaCkk6d3ddaI7esO
 KyWRT3MFt8ODFqkRN0nOXUqUvCJyMw9iPOBNxSOwGn0WIo43s+GaiXI34pirbgEmlrv2UX8Ln9u
 hZfVmSGkhquZ/P4vn3bdQvyAkcepTer2b3rNHmwdT8VxXvFAiTlewrF6T+7imRF/ULpuxg+/b87
 hIG0IcniCsf/HfgAlag==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22b9f7 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LlLb6eOFeSOHNm_2BWUA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064
X-Rspamd-Queue-Id: 440C680017
X-Stat-Signature: d48fgg36f7sywx96a4sf1tgddf7qzys9
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797437944-293184
X-HE-Meta: U2FsdGVkX1/hw+dDpipiLlUiOTpSKrmkv2yzJ2Z6keMDaev/9NaDuhggd5oZlqAgJGJHAw+/WmghA5PYL0/LoMnCUGbEtl9UhJT/vltYTZwUGgHQNXUNZ0c1pTRCoi7k1JwovOoLyI3dgrHE5x0Db8TgL5tek3NHR/mnPJI6Bd4Z5nttqgFHR2ZMkn2UBp9L0+nf1guyV9khGZP2w/JA+YEXmzfBkNxnMCd7NTnu7YzT9zDiVpdYCDGwZoOBt71vSAA42ZUU5IH53nQ8ZANG9K1jbRCqK92QFUpdy25lrsz7bAAT/d9DVy29uzBINXS8lF9/szotI3fdTpAuAUuQ/m+xA9xVEQm4/UPkLsI5GkcZbac8Vh91rbq4sQLaYW/w6oCrG3c8/I4Nqsm1UCruLkhdPNqBTxJt4P5CLGhm/b1+4z6jCRvpUtOWtzIYq295NTytvTCzeRGquaVzQukC0eA4atDFtMqtOSqOObeXUS6e38YC9GG+RA4LNR1yImoqcKY4ovFwLNMupqV8ATZO5b1WQnNlTuMH4XOPWaJziKQiqICDZwhpSumEPtgoxZvVc5ZADdwwzUknq3lPtnvXK4WqgtN+CWtvUW37RjRTR7KW08eyUaEyjUGvrev1OFpdBUnbZ2riRJ0sDFlrQH0LpMtTwEFDa+hvgy7upkbqNH8WfwosLhpCFYgUV+8Ecoe+KpSDZDudsbxLR2DbW2oVDbvnS7oTa8jNLaMJiGWuvPLcalyeoGMod4R9zRqJ6dOEfSeOWN3hnIAPauej/e3Z6UL4sdgXIckjK5fQ/Ui6t+Tm/Kij5z4urX3yyvIiISKD+hd/mNNmbaaZmLZyLQ2umlWYa7dX67lu6r5MqqEskddBIoO9bjCvGWhMGQDAKB+I2igEKJf8RgnIHhd9dDTyYwnTqHW39QkFeOmVhj4FaIi0Us+0GYULydQwbgX1RD4JKPy+fI5aXu+cpuvfxE3
 r7rZi9S7
 z5Y3uLdG1KDQgzJLiPAHyeYn36Zxniwr6RQoCaSlz/IWo+WP2i4eqadznEqQJrvhBWrU0+sMS6ZfeqFTr2lZ+daBzoGJxtdA9Bt1sy6AorvqzCx7BMFynio1ljKy1oG+q2WuK0kArBYj41RGslOkLNFSp+M6f/VhFOPZ77cS9FObGPn7QtewWA/hQ3HzBuzAhsjIHIDEncgZEq+MvWEcZ5Bt/78cSsuCdm4ORIMfkcqIQ0BwlUMytJ1NtFot4d/XkuCzktgK7LPwBZC+uxkBLOEWZpIequfsLrJTo2wTUQ6ZP2WeAF7j7n14yGF64OFBKm15upk5MB4Sp5lGvUUCi87t959jxsU8uzENqxK6TTW4NRQsoMtW3XYL0n7JMILbc/BUX9cvuam3z7CHuKmYVtU79zc7BikR6U2bwSleYD+zyjRBAk1if56aR+VDDTFXHaaRlyZoFSJ8pgbs5XI+qS/ZZluWRR+d1Cp+tQjg6SGf7UHsfzCmRcItRvEGcS0XUZLx9wxS5GhSILCvQfYN62VMIS+5OQOdSGKVmrp5SVpuW8/kmweuk68oi1swuQCWRMz34LaPq4taVlk4YTEGqY0c6roIkUYEM3LjxMEPRy/FRXNizGt9BjerCoF6S6G+DPFIa+JepVWSYhhiLlXDhcEoLtid/UTrvIKn/a7FC9HgHQDrLN8N9yfEsTgyWZ1cdsPHeobEi2vSsn0fifE+6QfcTxxcLrQjUU9S74ueCKJo6f+QsxFhHRd4ikvonALw8S+L2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export __krealloc_node_track_caller() (for kunit only) and test the
in-place and moving cases, checking that the old object is still
allocated and intact after the move.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 lib/tests/slub_kunit.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++
 mm/slub.c              |  2 ++
 2 files changed, 77 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4cc603854b48f28b885bac25a86b09..c0464fbf33f33e7df4d2b688e368fb784d1de614 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,79 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_krealloc_track_caller_no_free(struct kunit *test)
+{
+	u8 *p, *q;
+	int i;
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_krealloc_nofree", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER|SLAB_RED_ZONE|
+				SLAB_POISON|SLAB_CONSISTENCY_CHECKS);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 48));
+	memset(p, 0xff, 48);
+
+	kasan_disable_current();
+	OPTIMIZER_HIDE_VAR(p);
+
+	/* Shrink: must be done in place, same rules as krealloc(). */
+	q = __krealloc_node_track_caller(p, 40, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 40; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	/* Grow within the same 64B kmalloc object: also done in place. */
+	q = __krealloc_node_track_caller(p, 56, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 40; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	memset(p, 0xff, 56);
+
+	/* Grow into a bigger 128B object: the object must be moved... */
+	q = __krealloc_node_track_caller(p, 112, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_ASSERT_NOT_NULL(test, q);
+	KUNIT_EXPECT_PTR_NE(test, q, p);
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0xff);
+	for (i = 56; i < 112; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0);
+
+	/*
+	 * ... but the old one must still be allocated and left untouched (it
+	 * would have been poisoned if it had been freed).
+	 */
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	/*
+	 * Freeing the old object is the caller's job. If it's already been
+	 * freed, the consistency checks would report a double free.
+	 */
+	kfree(p);
+	kfree(q);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	kasan_enable_current();
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +590,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_krealloc_track_caller_no_free),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -535,3 +609,4 @@ kunit_test_suite(test_suite);
 
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/mm/slub.c b/mm/slub.c
index 3cb720e1b312bcef380ec345929a30a4a97dc78f..cccb768f986634f36c4be2f5f10bd2628ffa35a0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -38,6 +38,7 @@
 #include <linux/memory.h>
 #include <linux/math64.h>
 #include <linux/fault-inject.h>
+#include <kunit/visibility.h>
 #include <linux/kmemleak.h>
 #include <linux/stacktrace.h>
 #include <linux/prefetch.h>
@@ -7178,6 +7179,7 @@ void *__krealloc_node_track_caller_noprof(const void *p,
 	return __do_krealloc(p, new_size, 1, flags, nid,
 			     PASS_TOKEN_PARAM(token), caller);
 }
+EXPORT_SYMBOL_IF_KUNIT(__krealloc_node_track_caller_noprof);
 
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {

-- 
2.47.3


