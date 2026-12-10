Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83220606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=smP0AAOY
Received: by kanga.kvack.org (Postfix)
	id 7B6DE6B0845; Thu, 10 Dec 2026 08:43:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 768156B0847; Thu, 10 Dec 2026 08:43:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 656CE6B0848; Thu, 10 Dec 2026 08:43:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E676F6B0845
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:43:15 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C3EE80719
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:43:08 +0000 (UTC)
X-FDA: 85528189656.20.E99C515
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf22.hostedemail.com (Postfix) with ESMTP id ED676C000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:43:05 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=smP0AAOY;
	spf=pass (imf22.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796910186;
	b=ydv8zdpkn1oBoafzXqDV+4mon+YtUQuAFb2J/XWZIV2HkGFJc47d/9nwYwto8ftuzb6r9u
	STN0fhcqMyCV2oXkrKWwWIGg3Mg9h/4rwc+e+VYRq7Zg6kS0dN1Oj8vqlKD4HY9A0RfJNA
	SRkT9yIomfCDO0XhdPJ8LftS0t0TrtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796910186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=n8smhFIkfup0TY2eNlRLYppUbk55N+1eH0qu8bCEWrc=;
	b=8BPuRu5YNpdy3cfY7TriXBxD6D/DCzVA3ZN04aA6TNQ8PE45uXAzKUVBvxwABUiY7HYCeh
	rnz6t0Gh06SXRJ4HVfWznnTjNO3Io8lQb+3KIDyk/TV01l+VglKHnoy4YliTI6/xAkJmvF
	1pUJGhmoKNUgGAjD2YGAWd/rxj3egDo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=smP0AAOY;
	spf=pass (imf22.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com;
	dmarc=pass (policy=none) header.from=ibm.com
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD5qHB3495102;
	Thu, 10 Dec 2026 13:42:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=n8smhFIkfup0TY2eNlRLYppUbk55N+1eH0qu8bCEW
	rc=; b=smP0AAOY5V8afaynFqyVK9t0j0tvf+MSHInP5tN/eLX1NGeuIjgYMvQbp
	xHAT5epOxxUZi1qkbj55MMA8iHX/B7mFZEJRqO4xiXi+vcMzGkRJrXT3082CWr1f
	u6vCUOJ2Ix3sPPsPdd15Hflc/I/6rmywNkrepFkV3PwSSoSGZkqqcVBascK0hHH+
	O28J9YfZNTf6FiJCCwkJfChbllNdHva7rWeaORpRMtDDTIS0uPnS2erVaYBbEgg+
	Tv/jG7f8EJR/BVC3zJmlaAEGIL39SjHWSJCNdAVqfzvhfepRWYhhZCGXCpVcHXyC
	4dSoHC1euZj/pJAnMsTnsPJP8ktEQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnv89-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:42:46 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9cJhG146039;
	Thu, 10 Dec 2026 13:42:46 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj0rmf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:42:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADgiNw27722346
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:42:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9559558065;
	Thu, 10 Dec 2026 13:42:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADD4458059;
	Thu, 10 Dec 2026 13:42:35 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:42:35 +0000 (GMT)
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
        Ryan Roberts <ryan.roberts@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 0/3] powerpc: Implement cmpxchg128()
Date: Thu, 10 Dec 2026 19:11:46 +0530
Message-ID: <20261210134202.1595683-1-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 9ySta_fUGONObV12Ehv31hFZdqfVvM2E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX0GKqoDFd6N+G
 U8+nSKExfN4qAj69SmlKS84LplCFsneH+lLSutUo48blxnLCfz63OLrF7CtkVzJnE+Yfj7Qx1Qa
 qTI98T3QLDFeMjb0nV2bjf+YIQV4lBlo8zI+NpA0JU0EwOdh2BmR8wUfEsQXMPxKbcNx+APKQnF
 OmbhZQF/e2k6cC9oP5odTfE4jCByasbvLfryCo/E1Md4KqyoxxhLcuq6d2FTdjLNMvGoeOH75Q+
 /SlbUvWEpF7wfI7r2fX9AeMapIGYZHOv+xr5erena0fcqdzWzq7bHlL42GQcOkHCSRVupXCrRnf
 LTntUm4tZy1pRu8JiKw1pIJ7korUTojaJSQCYvIb2cJ4jqGCzHIYp5UNEhPFlAawALt9pSkx+3u
 ldrDBCN2syGPCwaA9ut4Jz5/n9tpDdRAY0KtvtZ9FzuQzXGW32MkEypsO0EpCVumjDevXHW+pcR
 5cC7YBmPpKkiLiP9+kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX/pjghoKtcsxf
 A5o4HafnC318Swb9ydNX4tLQ7apihQJ+O02LrqQEiP+/5zpMgkatAK6YzBbt7yLzmorvCgcAfm+
 6NHTyi/WfnLGQtV2WLC5jffoQyRHLbE=
X-Proofpoint-GUID: yU1R30wmncUjgwmVbnom4Rw8VJM6AbVn
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1aac57 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8
 a=mDV3o1hIAAAA:8 a=So1Eduup0IF1CtLnSYcA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ED676C000C
X-Rspam-User:
X-Stat-Signature: 1kyii54dmy39yap8h7iaiaj9af7z8ibi
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796910185-756632
X-HE-Meta: U2FsdGVkX19e8qSTFFNbs6tTi1aJSTNlczCcOU8N7l+P9OX3zGIkbunU5torPptj9W867x4+cTQ8Uj20TaJ3VT/pTk2xgA1vmAGxkmzdycQgv2G5C9Uw/84G/hUyNK392l08u1akmrRQhccncmJYxf169o868N0YlLTSKg3RPgoEusLtr9mMXyipjXJOA3vq0dN0thGsgdV+p+sZkTKq9hf/VRVOXwoQ3FMtXH4vK+dA+YS/8lIl5qMFTdVkNYLwZ8YNLmNRMBV4MDn5C9CTEF7ETiPb/Wxw6hludN3Nu4l7PLaeUL1uTV8bY+yCLCw0Wy+cyMZZt99swHAoDiiXiqfTg5MzglUkwX+bLuzf5sMqQPYNuqG+A5L1xlq8RvVYuaQhkbVfEXpa7ZRj6+6a3CEPWQZOQjHb3MZ9qkg5MFqqUiLcHcOVRe/C97mkHNtggFDFk/xQbqRNXQvaHCKThV2kmGQ31j8faOPAfSnUXbf3onHosn+zw6bfpcwp3VO+W8G/NL4qSAVTT+NwqEQuSoArOZcHcHqKv3UINeE3+bEkXxlbXJINwsGypg0oj2tacaV1YhtlG+lIjgqRnThVXsw0ed8fVQkBzQRYzTDNleXi9gYGlAeDVxa93GaEyNmZDeUvXn4d0IdG5ufIlsmxxMCtklccMgypX9kjhqDddkd0OI+6f+dlsG62QQkr64rSNQnfsIBuruEiaLeahohnaeKZI0IgqwZgX2fU9rRG2sygBseTohExvixO1vXEmlRiSCl8v6LyO9thFejFrDy5SmDsk3J37Mh7VOrc0aS3Nd0mv8jO2mTp0pT0cUM6LRoUd261Q3Pv3IIo8IAp6Rt1c6EiwSdtUqbv4d2CE+GPOJilrmTbXlcf80AipDXBGyTf1nDyGrJDlAExsJ7rVQOVjRm3vry8HKoIDKIoAlEXjmhCmrw03bueVOQj8BpnyXlskKA9FT/TCo14rt0wrJW
 LSm+hXep
 FRZUJ8ftlIvlewehJgnO9VmxdESLoZ8O4zSS9CunrhvrDuWnzY456MxGMl3+CvEfkDoxB27qzAI0d1gK+dArW+dXpFv6U1iotGOng5PFisn93OjvEnNSmhmXFqNx0eATY1at3LqYi2oOAg+FxTFRtNxgCubTR3jUXR8EFr5o6VSH3JYsdnIbvhCSByzG/ck+Dkg/AKEcvgSzgzbmBjrccopQPthR87QZ5J3bIxMf5OkFmCD3EKoBXtMkjEJQcr8GyQ4Ahoi+I9K7PS5xkA+kScwON3NlhGrvGVrjYDMWycDs1q+UOy8TC8p7AcWbzxAc7mX5S4p+J9PbPlzX4goiTXrx2VnRIYmAxJP6hf11yjxIRvuFryArr5R7yNHNFkBxCNNC+6B3gP7X/FJ3v3a/6LCwUZm3kTEQK3SVYPNA5XULhAmw02OcCUMf7B5wVk7TDig7WOBclLKQEmo7KxKdJa4wQus4JDVvxBnL8QEP8Q7ipJXkhUtzyCLVdGlEGBCTfBe7C3++iRhMUxC86oO14Na5iACehHZb3Fyg0nTiXJd0kKVjp0B2m5xXBb+QSNFszrUjivXTg+GN+p1/quDHsyavWpnjMzj1nH9VaVSL6rRTNl2uGiZnUy4/iZDe5R1Dne6LS0TSVtJPmZQMn9nO3AVJxb1Gxn0yIxwVQRfi1jR1azDb5MVjEcUTY5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds arch_cmpxchg128() and arch_cmpxchg128_local() for
little-endian POWER8 and later, using lqarx/stqcx. This enables
HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE, which gives us:

* SLUB's lockless __update_freelist_fast() path (avoiding slab_lock()).
* kmalloc_nolock(), without which BPF task-local storage creation fails
  with -ENOMEM, and the selftests task_local_data_race and
  struct_ops_assoc (timer subtests) fail. BPF Arena kfuncs were changed
  to be callable from any context. kmalloc_nolock() replaced kvcalloc()
  in the arena allocation paths because kvcalloc() may sleep and take
  ordinary allocator locks, while kmalloc_nolock() can run in NMI or
  non-sleepable contexts.

The lqarx and stqcx. instructions require the 128-bit operand to reside in
a consecutive even/odd register pair. In the Power ISA, the operand uses
big-endian register layout where the most significant and least
significant 64 bits are in the even and odd registers respectively.
Until now this could not be expressed in inline asm without hard
register constraints or local register variables [1].

GCC now supports this through the PTI mode attribute [2,3] for PowerPC
and it will be available in the upcoming GCC 17.0.0 release and has been
backported to 16.2.0, 15.4.0, and 14.5.0. For older GCC releases and Clang
there is a fallback implementation with local register variables. A feature
request to add similar support in Clang has been opened [4].

Additionally, this series enables PPC_HAS_LBARX_LHARX for Power10, which
was previously omitted in the Kconfig.

Changes in v2:
- Leave the exchange from Big-endian to Little-endian in C for better
  code generation
- Switch to using volatile registers in the fallback case to avoid the
  save/restore sequence for non-volatile registers
- Add a comment in Kconfig about compiler versions supporting PTI mode
- Move usage of PTI mode variable into an anonymous union to work
  around an issue with BPF self test failures. GCC uses an internal type
  for PTI mode, which gets included in BTF and breaks BPF program builds
  with Clang.
- Select PPC_HAS_LQARX for Little-endian POWERPC64_CPU as TARGET_CPU
  defaults to power8 in this case
- Add link to Clang feature request for PTI mode

v1: https://lore.kernel.org/linuxppc-dev/20261125174035.1412724-1-nysal@linux.ibm.com

[1] https://github.com/linuxppc/issues/issues/463
[2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
[3] https://gcc.gnu.org/pipermail/gcc-patches/2026-April/712831.html
[4] https://github.com/llvm/llvm-project/issues/246292

Nysal Jan K.A. (3):
  powerpc: Add support for 128-bit cmpxchg
  powerpc: Implement 128-bit cmpxchg fallback
  powerpc: Enable lbarx/lharx for Power10

 arch/powerpc/Kconfig                   |  11 +++
 arch/powerpc/include/asm/cmpxchg.h     | 117 +++++++++++++++++++++++++
 arch/powerpc/platforms/Kconfig.cputype |   5 ++
 3 files changed, 133 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.52.0


