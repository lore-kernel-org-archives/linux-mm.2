Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89823606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 16:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=csypbLPb
Received: by kanga.kvack.org (Postfix)
	id 8D9476B00EF; Sun, 13 Dec 2026 11:43:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88A9B6B05B1; Sun, 13 Dec 2026 11:43:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 778EA6B05B2; Sun, 13 Dec 2026 11:43:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 52EEA6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:43:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 015411A0105
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:43:17 +0000 (UTC)
X-FDA: 85539530076.24.4C04C1E
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf28.hostedemail.com (Postfix) with ESMTP id 96D3FC000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 16:43:15 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=csypbLPb;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf28.hostedemail.com: domain of pavrampu@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=pavrampu@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797180195;
	b=G7SohQJgzWH464RdlmpeH8wPoWj/JTTTi4ijM4JsQ0tl16zrGFTjKRV/LrbnTlPXb7osug
	EzefXVznza1+6YZdKgiREOHdONl2yZkkeoZajoQIlq1Bic4txqY8lNmWBc88hWjN99R9Bv
	s95qvEEMtQL6a1ScFiDXHijRO8SqnWM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797180195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MR+/2CzTdu1uykbgMnqay8H4pHwd9zzqYwPR1pvK50w=;
	b=agWWdc+vV73HOP0drEy8nfuE4H0G/zUVwnLhcA1F5zzAMhticFYDXOcaerq6xNckGlDWME
	cGuaLH0dy0FyYfGzC9APhaP2ZE29lW4fog1EGv26N0NwWt8em6v8++miAbeFJ80/cg8b+S
	j8H452V+FgKF/V1RkNymDH/TosDto0E=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=csypbLPb;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf28.hostedemail.com: domain of pavrampu@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=pavrampu@linux.ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDAM1952579528;
	Sun, 13 Dec 2026 16:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MR+/2C
	zTdu1uykbgMnqay8H4pHwd9zzqYwPR1pvK50w=; b=csypbLPbhui7iHmScGGU8f
	havTQeue4XB3CFgJldfBjBAg68pBKdyIfBnk0vkBnY9HWUBoKKZ3AHIAnXqJD1lk
	5Ga937PRVzfm/iML0nOHECbymMiaoyzdPA1s7PUZ4frXk4+nlWJupJ0xhG9TSLv3
	pcPSIbzezuPGwZwLvr82HzwwHlamXRHBG2XCo8X9TJGGaVszozCR0au1uauWIUVR
	q2cWVJ/uBEsf2JCAHOv+C+FWoGGs5vZaVXt6/0krry77VJy2tRfEFm60cuEWHWdy
	/wAIDRJiadT4CJyHtobK/Hdpi1rG07q8Mb1HIq2W+AUjBNP7ny8iZFGyyIMB0DHw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm58u5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 16:42:47 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDEYrWK2691584;
	Sun, 13 Dec 2026 16:42:47 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpj2um-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 16:42:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDGgjqr27198066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 16:42:45 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D28F35805E;
	Sun, 13 Dec 2026 16:42:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E5F4658052;
	Sun, 13 Dec 2026 16:42:40 +0000 (GMT)
Received: from li-49acbccc-2994-11b2-a85c-d51b89e344f1.ibm.com.com (unknown [9.69.92.108])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 13 Dec 2026 16:42:40 +0000 (GMT)
From: Pavithra <pavrampu@linux.ibm.com>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org, aneesh.kumar@linux.ibm.com,
        chris@chrisdown.name, david@kernel.org, lance.yang@linux.dev,
        linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
        mpe@ellerman.id.au, muchun.song@linux.dev, pavrampu@linux.ibm.com,
        qi.zheng@linux.dev, ritesh.list@gmail.com, rppt@kernel.org
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Date: Sun, 13 Dec 2026 22:12:36 +0530
Message-ID: <20261213164236.450195-1-pavrampu@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1ecb08 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=Uv9NjG45AAAA:20 a=VnNF1IyMAAAA:8
 a=wu4icef_gurl5NWJQMUA:9 a=zgiPjhLxNE0A:10 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: swxe5sOOOE4kKgvcwSztxwZzxvXKpwfi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2NCBTYWx0ZWRfX8XnLTFb0Oa+8
 MbgVmCw1NdiH7T9LoUtnE2Uq3y13uHX8VnavgbEvwim+rXeBLEmbz8+Xei5MNBh7ozuanf5+Xzc
 Fl2/ia2GKN2bed7Pb3q7ArafImzu2Sg=
X-Proofpoint-GUID: NnNeOjGs3b8Gad7dA9d5fVx21m8obaeH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2NCBTYWx0ZWRfXyqQTRNw/HR89
 jNiuUYeaDXombOp+OEDyqqDzET8cQqC59gisjDCj9aBRdYQLY6alo5uttHS3kIwGEe7LkVGykfP
 vcJ5ePBwdddTTUJ2FkzDamDdsHDzi9O/H8XeBGOxh0eL0p7vRWUnwSFLQ3qBUzsuIQkIDBkHBMm
 bRJVy5thNLbzZg+3v+a8q7ytbXcxlbaB0elRhOfZvvYp3j8rAqlsBLfTm78pp3hg0PkKi/lZyV/
 yLBsGElfuosEJYuNsS9vKIhaWkpbGDUovld7y+gJkq8uEV5JSysFXAtMfFHDpxUi8vOe25+PGJX
 fOqLwa69O2TBlTUHcCTaFHoHbkBCnDAodxOTONH8Z/aapyJXazlqcbA4gt20MER5y8QJTKXj5Fg
 8A5+ENKUcTUmuFp0obH3+jCtqunVB1y7L3lBjqrEvL+D1VM5DOSjwSvedsSmzFMc02sgag6aSyp
 AANe67+LQ3PJ4o7VK/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130064
X-Stat-Signature: qwoguyi35y4guycpdfswzcxewp69x3c4
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 96D3FC000D
X-HE-Tag: 1797180195-91198
X-HE-Meta: U2FsdGVkX1+U3k54mhLgNGUVSqbUrbJS/9Vjnkc/9tos7ie4KNdIgYXzeT77rKaDvSqM49B4m8ZmOEEzmT0e0ZjQdorwpok19leIdP7rh6/uU3FpXBHfpvzzbLvHu/ccRSq/mEoPLyz3IHVNTXAgBFN1AnNpjwlueYhIXmmxU3ku9eg9Ry5Cs3vm3No0fwph3OSIo7OBUIUU0pGqE2SbZd/PlW9uyfuaMo/4mvolsaNuGk6eE2IUBQyv9Qnq9V66AoPFTMZX1kVTaq+R66zpVThYARSwSRwaQ75y0UYOwF/x8tOJ0pBMvPKA8SAhxJef1gm4TjYc0Z4ADfeKubROTI6WLy+MmOf6XHaZUZDYqgXc/8N+1tUcIIbj+CN7NTzttRVrJZZrrcybgiTS9Fx5sk0tlU+NAiKm0pUtrFRa/2mZVwh+bIQ5aZGkG1FBnF4EN0KsasRqphJiDmEuhjb+4+H+QdcE/k+yJEkLmRfoxdQ/ewsWuHfQ4ana4lokH7M8yFVuuHuGukv03/TxRGrRKipdS6cFON76EMBZUEYuHnbfVfdrUETUcSKG+ERlXbSpbmRLLmOFtQCyl1zww+Zv2g327zZbqkcK0pa3TdcKdV1Kmgw1pCO/teO2CWqYsUQIz41ySDVR4glkznum3e8pwHK4RlQhXTHaNH48UH23oZInCRY0c3F+vWVmZrot8naC0lkzzNUmQeQfXzXD5m1UUhY2jga4j7Q5pMK/yy12gKVY62Dps8ME5VnoJGHWlZSlGlpYLP1WrYbUv5kJfdntxDgVaD4xQdEp+nMSm9tLYyRxCRKwbcjSXuRpC9LyxwzZaUqcL5muS+ujpjqZQ8yhLnPZEC634b/ahmcSqrh7SfU2rf/fhNFUlQu0MoOZhcUrLiNBro6sGw/7Es9hQqyp9SHjVnzdOUuykAuzyeEf/84HDby0MzvicWaBr0GALryLqgdCBk3+ctWJa0F8WH5
 84LQD/M/
 jsFwZGZ8TiIelTIVfcyL/g8qtoOa/q90VHDpATNBn453fzUo72h/S8s9CEDwgapnP6BtOkEe8ZRi9H9qycNH8se8/3h6XMWVJU57sDyMDdMT3CbLuTKq6J6lBX/W4KQaXxEv8K86A5kLa77ydln4ybaEKiJ2yqCkgYqdgLqBC0TBNUJTqKH+JGYwMKmAOm4dc5OkeMOooIUv4HV+ia+DgLzKN27fncc1LWOj6lElK0VLUupw3HRLqLR6c6yrGkc0dLnZr43L6OsXw5dFge8d0XKhiTwpqdKfGWEBa2JkoKb+HS71cw1sc7aS7BRraXDUo9naHUTxyBycI+k6jBzpwjrPa8EvylMky6tFj23LHgaRuiM6jB53lPYhDiGTq5PKGSpFX0M/BvVekuUdCSTw2QN5PwpZ8OKS0H/U4mrTstOozyqsWf6MbrduZzxIdcEwLp9jZNV6qaOOC1E6uo8uPa2CvqEa6RpP3eIYN3QoXFY4mV52LtF3C4gG6B6bYnOyQaLLr9Py6vDdvdygOQBVSMatQ2HgzvwRdqVd0ezyLdot8+FIDM9pT3L7ls9PIT4xB2a4Xll53O6b7t1KfIYXY4bz3Ny0Ybw/Er/JfUU31Yp+DsMc27vtIF0BBbFLVgcn2Dvs+dmbsGx4jmr29ZMlHeeI+eEn8pMQmOHHMha1DGRmTfCf+SLQKW8xs7x0myJQ/S9pXqvRhqACOyBA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on P10 and P11 (ppc64le)

Test configurations validated:
  Page sizes : 64K, 2MB hugepage, 1GB hugepage
  LMB: 256MB, 1GB, 4GB

Test suites run:
  - LTP hugetlb tests
  - mm selftests (tools/testing/selftests/mm)
  - ndctl test suite via avocado (--map=mem and --map=dev,
    2MB and 1GB alignment)
    https://github.com/avocado-framework-tests/avocado-misc-tests/blob/master/memory/ndctl.py
  - Memory savings validation with 1GB alignment
  - Hash mode basic pmem tests
  - memory dlpar

No issues observed. Thanks for the patches.

Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>

