Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 445F6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx
Received: by kanga.kvack.org (Postfix)
	id 6A8CD6B07B1; Thu, 10 Dec 2026 08:44:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 680076B07B6; Thu, 10 Dec 2026 08:44:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 595B76B07BC; Thu, 10 Dec 2026 08:44:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 01F636B07B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:44:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B73498070E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:44:14 +0000 (UTC)
X-FDA: 85528192428.14.B9BA26D
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6FCEF40009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:44:12 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=g7vj9FUx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf01.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796910252;
	b=b0eFw+K3pLay8/mYYXNm1+eOmVkW+wpHGmgF8KgUzzHJpVVU4UNBpEh8yuqpI3e9s0G/rw
	Zm1yfGjN56El3MDIhiF7Wo65brEGd2GCHDK21NlaST89iJfkcwrNVg0mANv3QU5xsR2OWG
	JGk8qW6vEjpBTUTEWC55Sq7KLJMsNm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796910252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B7NFduOiaEfdaHmPWc5GotFpSmKKX5/daxKfbWyjKKU=;
	b=nr5fzBOgkF5vfIpToy3tfNAv2dNUsDYq8ttWr745awrmBxNyMFkdpYZLynO1FqBwESdb6J
	LWzoA0XTM05b4U3txbdOvuLiWnJ7PZKMXsQvI9TeziZawJWPNIpOrwQqxfcto4gutj3ngU
	rtGaTZV3ZK7ncA2Cez4J/mUK9f+2Cnw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=g7vj9FUx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf01.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADYW6N3495317;
	Thu, 10 Dec 2026 13:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=B7NFduOiaEfdaHmPW
	c5GotFpSmKKX5/daxKfbWyjKKU=; b=g7vj9FUxEY6PCx620dVT4h0n42GvZBeSG
	fLBsaHgnsAbYLUwztz2dt5NHcjNyyZD72wa81wCg2mgfesRr+UPTOUgtcryBBEfO
	G8gIrbEow0ADM2SW4H9EIWOmeC9PmYyPnSQMUq1ozVSLMwJXTsFlr/tjFxuEx+Uf
	dg3S9pzeyKcYIr6hZb1GUjGhQOsb/MQY51OxhPCKTRwFwB7W0fIfjFR7PXIoVXjv
	Gziytde41kQHmCIVXmPEFRfGugCG5ehsNRSbU9vDoIEiRKjmsZZ7rES4mu7suUxT
	4op8qCIFV2Q0daKzPWoKTUn2eeyYcMIilaf/DVwq2MzAlynnPhf9w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78unek3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABvsRJ1803881;
	Thu, 10 Dec 2026 13:44:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6se24-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADh5iZ31064602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:43:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10D1858063;
	Thu, 10 Dec 2026 13:43:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 710F858058;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        "Nysal Jan K.A." <nysal@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>, SJ Park <sj@kernel.org>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 3/3] powerpc: Enable lbarx/lharx for Power10
Date: Thu, 10 Dec 2026 19:11:49 +0530
Message-ID: <20261210134202.1595683-4-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9A2jXDh8UkiJ
 kwEeICb6XkBGX2c61HQDIwbiLUfa3U4Zz7aR3zoPE/K3+Tl7R05t9vweJcZ1qFujl99DWxgaunv
 zKBTuigWts/PfwR2uYkGroOmi4kEOgNs00AaKiEQ3huphJi35UdIQgObqthvP78DjYs9JtWm5jt
 j9gghm/PLQTJfPWASD4x9xLtRDDERZlV4xPzdM/j7ButqrV+ZBCh4UxIX3Dgw2tonexuqqfKCld
 +8p6F/dEA7kSXvvnSVutytrUh6xfSWS0QSKDCLlmrGio/h3U1fCW2Ra0+JJM6EDR1qlC7GhIiHw
 mWsI73/qyzN3BjvXw0v9N+9lY72GNhaFb9/0a3spS0VHj0iQKFlyggNn7lVyr/GgdMD2K/e1oCa
 jaaYmn++31CIW76Ko5UcyqvUGqXeEIrTzT1nfc+mPP8YOSEHx+iQNZUfXtNlmuZtRZKEIZsMQdG
 tCSXQxI53ojXeOWHcrg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1aaca2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Evex6xRZPpu2fT-j4YAA:9
X-Proofpoint-GUID: wd9pczMeuf-nTI-LQFU0Yx1ahecIutwK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9Yx2HBODEtr4
 tha6N0xrYILW9yq3c1TnxtGaaLlTFTntMOJGNeW7HeCk1Qx9ADGw9Kex6Ogr6XlByttA61SXgkx
 S0pya7n5WGNNha5qpNZeaK5eYhFc6mo=
X-Proofpoint-ORIG-GUID: rvwexTzwcqUHQND6s-7OlTnZF-C6IBSP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qn7bp17zb98ekhu6bf9a8mojic1rn5w1
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6FCEF40009
X-HE-Tag: 1796910252-966836
X-HE-Meta: U2FsdGVkX183tG+B1/FjixMVRLe8WTD4PjFru3+nTlxFi7iUw6pkN3f9JSW9MCqaIJBh70lMa3cB1J+ymXLO+IuDdPkp4i0yGYZB/+q5tcI24hgtrarwRwd8npmTOQ9SDk8s1Pxot1xprtgPnpHdPJC+kgnUtRdatSQQr32gm0Bh3b6FfreJ6Uwxdgm3oD2ysUw3SmVLGSGH+7wClcSwub+A6PC8FyczayuO4LfpzSyTM6fmV1dK+5MRJpF3quF5/8iFRMRsXvdQFqIfClpUsQuCsdve1Of8+mbB1x8FW7/4pXmzMsdaAE7tdvR+DWupwJquzUEImboAvmOLs74oK+EPuVDx6oMDTW1GYuZNgsE1qNEc5FVitAot0L7yNmdws/fBdvAbfUt/gmDhxuffB95OHK6C8YG9Y8H30ZQM+AVjgon/t7Rc4G7TaDhWaIwbCeE9k8pMLLiX9/rFAyKbwr+HxqwiqdmrgvgZztpkysZC4+/C7mydZq3FCLTXpW5Q6trytBxJCHm1xCLiJiKd6w1eLXwBLWpVZEEr2qHPZVL75L85GLAMDwx8Z3cbI0u1UUvsWOwQpnX0/FCFyhcxP/iU4x2gDjwxATamjVuVwC+cInk5HsSzOn0Eg30XXuDJlq0EsmBbpMiQ5U/2z/3OsO+vFJiYrvQEma22iqswG5r9jq6pDr7NJmBFxcZT4ehxzOv5ZiyVhW94/lOGbW+tVSq6b1vVxHPQXiMqP7wYyh85dSjiYTwVMERKKah+vJr00oYx3nkJfcx2wvLn4VOahJVN5ApqO49cgHZua22FvJZa1MuR5GlFd/rzFD2TGWy+llMSIKBfbUtWpSW1G4h0/EAD5Sywni7cycz1HMvDI5mmFaESvv/Q9sFpdeqn6VfuQhNzvfFsOW7AGNPsoC/anN+fdDMntudvPbb6zfYgbcRdbD43vkv1MWIypeeFm1LADbZnjVlkgdQHI3EMGjK
 IbYq0keS
 4boiZ8P+eRYnmGh0KretqzajgjQn285GmRAPiLuKV5krJKqcBw3F3D6+A8J/K4vX8CJxtaFVAnUmy0TOAvQ2aQYEcn9Z9bEwjUl600HUEtGJd7ajJo88XD+RITSRistdwpECH7ni9yvZsLzzvIXD62U/yIJQhJd5tZ3VngtjllAVG14jMGPAw2h/YGHU1xQ1uGQvVMeW5UYttAqqmOkytM1J4zYmfnYZLnpfj7/1O56KXvWWfJIuMvA/F+OSLuIK9iFJgWhr8Sq9so+UJ1JhOypV2R4u9A/P/yAkKpWdtcAYIDE2J0iqarUbKgvyWa+HvRQMFh3BFdDVTqA1eN7ZyWzw+m72DGwBeXGoJG9XN2Jklrhxw9xjsty9Imc1CJ8nrKrslIFMtEeMrsRUOlLssEmcKmjUQmsG+JGKMHnr1yYhqlw+ChLxxa3K25qRgK/z49sOgc5XETaz6Vs8cqixrxZrvCGNSV2ti+XwNwePjf4500fwI3DHxl3NNS4ZGwrlodAzeTTyps7rQkNqteKznoc06AoDaw1Bhx0OWWqaa80oCdC1lLimeI5ck+u/3tW/aKRfDyUcSeaYDZbZDxQ01Fn8Wt0e0zK8dSI/lQhu/ZrpqDsKSXAMEjNnRow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Byte (lbarx/stbcx.) and half word (lharx/sthcx.) atomic instructions
were introduced in Power ISA 2.06 and are implemented on POWER7 and
later CPUs. Select PPC_HAS_LBARX_LHARX for Power10 as well.

Fixes: 4b2a9315f20d ("powerpc/64s: POWER10 CPU Kconfig build option")
Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f9b5e22dba36..a99264ccb2e0 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -179,6 +179,7 @@ config POWER10_CPU
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_HAVE_PREFIXED_SUPPORT
 	select PPC_HAVE_PCREL_SUPPORT
+	select PPC_HAS_LBARX_LHARX
 	select PPC_HAS_LQARX
 
 config E5500_CPU
-- 
2.52.0


