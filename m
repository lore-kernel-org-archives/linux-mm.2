Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93F14606A335
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KvY4EOfx
Received: by kanga.kvack.org (Postfix)
	id CC16D6B07A8; Thu, 10 Dec 2026 08:44:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C73106B0849; Thu, 10 Dec 2026 08:44:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B88C56B084B; Thu, 10 Dec 2026 08:44:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 539F86B07A8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:44:04 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5ABC21A06F2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:44:02 +0000 (UTC)
X-FDA: 85528191924.17.D072C1B
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf31.hostedemail.com (Postfix) with ESMTP id 11BB42000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:43:59 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=KvY4EOfx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf31.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796910240;
	b=HbRtn2RKLpZOvXwaHZd6dOoODGeJ0BLxZiAHxvONtkmQlNnJEBcfd3/m0b1lMIKLhfD4bV
	TxcyFCsjjgd8ZCwgWbHxtnTffONIJMlpP3ISqteWjwYSBIQTvJLvDrhJUdTJXvuoWc5dvg
	qxf+hzsUEctGKNrMqi3in2SOHYP35dU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796910240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PFBOJS35lXm2XT0hpphfcj4OgJl6OGnMQQW0M8mDzHc=;
	b=BMlbG+ohrI0RSU8fEFCxK41YDUkamRTZrTki1ay24WttJKGFwCg7QPsKZu/buoL0dlQdOv
	10lgYCWaY8EmzdjK0GakIh/qhAQN1uq22/YHnNp0Jo2jvjOAhW0Uqzad05HAlkAG05rv7y
	u39O12jp9Ml55wZecPYTG2yJhxKecvc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=KvY4EOfx;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf31.hostedemail.com: domain of nysal@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=nysal@linux.ibm.com
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5XUjM073257;
	Thu, 10 Dec 2026 13:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=PFBOJS35lXm2XT0hp
	phfcj4OgJl6OGnMQQW0M8mDzHc=; b=KvY4EOfxviJBn7TLpq+VQJEP6eFwf7vRm
	H9q+4cDxZzlC+zoSBKQ32f60C0dStui7b/GWNxQ/EtBaQxCyXrInH/Km7449LkLh
	IGfzUvKmo0HHtH+o1ICj9jliG4CtL3wrLjRZtI4TIsN/GEueyo8QjwbIabBgOvs1
	ytkYImos/+6bS4Cl1bSG58Txr2mFXJn1FQJwtcfYcCgOJZiOonMnGc+CtVjl0eVo
	dOwJbqjknaqwsRML+6fgOpbTpQTCz1hqlSsy4ER6X/bIQMklZ8i0ObygNlkXFtM8
	0UcM5rKCG5Ag/VfVfdDh8FIoV+7Pszm93Mq8ECaqT4wWw2fNi6WfA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43hh4c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:43:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACFgtJ1052789;
	Thu, 10 Dec 2026 13:43:38 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6dygp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:43:38 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADhb2A27656894
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:43:37 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5727658062;
	Thu, 10 Dec 2026 13:43:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CD61B58065;
	Thu, 10 Dec 2026 13:43:27 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:43:27 +0000 (GMT)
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
        Kevin Brodsky <kevin.brodsky@arm.com>,
        Yeoreum Yun <yeoreum.yun@arm.com>, Zi Yan <ziy@nvidia.com>,
        Usama Arif <usama.arif@linux.dev>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: [PATCH v2 2/3] powerpc: Implement 128-bit cmpxchg fallback
Date: Thu, 10 Dec 2026 19:11:48 +0530
Message-ID: <20261210134202.1595683-3-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX6mZpeR420UK5
 h46NOTR8CHhNvasGQkxm8yxmjyF0HONbZkjR3+HcB0Be/VWVk0A4t5rfKwb/Lyy3+Tm7b/dmDb4
 ExxRq/74qD5W0mb1hWBnEpCrOi/fE0Rcdji324OYIpoOBTmmsRT897OjM4jMdL63H7cHVto8rrz
 fgHkdP+H9eQpAhqIXTS0LJBuyRonhKg645NzYzCj0iaCIn73IxcAXdfWpREyLplm1aMezDCYuc+
 gpaNMgiXeOrADXgFBus3hyObNnzgU+yWnsvUmDlSm603lUCECa6a7beOR8Fw0kUX0/gQIV5kw1w
 5igCPUo1DIzhcWFNAcuoPldBMhi/vARsYaBpftmpPim2g7ogap8prYkCCaMihBef1Lnac2wxBkK
 DuAaXaFKoO/KMrCmjzPGeRe11GB0npX68TbnXIV60juquwF5qZK/cwR5cvtyzXpbyW0fEq7lWVO
 cOEArp9UnGhmCMondzA==
X-Proofpoint-GUID: MNLLtTCypkuvBQsjJ6m6cabQBV_UCOwK
X-Proofpoint-ORIG-GUID: t-ITay_YqB2EClOIAMt8pwneSR_fS81u
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1aac8c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=gLeGaV_4CWj58lDbmOIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX/tzArzuWmtkT
 wOSG/6CFimg+jIa+P3Px1rVTRYx+uliJMoyMUOBOnCWbTD8vnwU5ZBLzm8+WO81X9D6Xusjwo9K
 pMLBU3PVs3jWDBh5DBCzLLG2bE5/iV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053
X-Stat-Signature: 3msnjhhy39ruqmb538eox7iipdfii89d
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 11BB42000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796910239-589612
X-HE-Meta: U2FsdGVkX1++tvy6IMm9hoAhIzY7WH4Vlyujr6V1DOakaUmPZZXypBEimH9yahe5s5C5TSRn5xtVEQCOsTAHZPVOWivEWd/dQctEKyvcngE6ZwzwfBOycw2iACHuth5bjT9eldAfAa7kVHLGvDNXYacO90SszoF9Nl/BZNHfDUUbrNFN+mnBTho5ocTDRVURjbW9rZ9RYmJ3psDxPI1mlvf46PeDZvbYDtF6QjhpX3mtMtTcYjxzCNcYbxnkrfJT3gLEUHjLgAG3lHsWt/cVWOjSvLKHb2hdcrT3ehKIi2LBkXJY6BXJaqOL4dcgkDYV1NrE9H2u10cygbfz1BEbJ4d9My5si7T+N3vKqhg8HBqHtcmqZZ4RUJEm+Se4vI081cowknlvuwV8L08ckocNKg+lPh2JlH8IuU9F0WOqnFl5OtKR7JbPELvvF7OFhHwKWWBM14aaWoyckkZUmE+cE4+fraXfkI76Ut9hwiYr6Mv9Gkjpb+mhX7J8u+W144GcEHbKyfeoeI0MT1Wj8Y9e12A7VATnYuoI5noKfg/y8WC8pCoihtH7eLZCcOUW4I+Wne6uoHLaVwX3G4jPWGlrT1GV2xVqOwkeDvQVLDkXVz2HdsxFY6B+tMGmegEYkd0eGQbIdNl9C0s4rPSkmwcbRBbZpphZqX7FGaKd8saiwvPiB5HLSM3bJW2LlHSIq2XEOBnboaIN1fdU06Oiu5P0WnVYOIlnleeEvIbxwDM1AI7Hrf8mgh+e1gM3s+lt65z2OwfmETjiV01zzOlgc74LH5ddA4VXl3euLGy59svvqW/ykrE8pcgS3twgp/SypvVTcF3HwCzDFQOL04vYTiu82xSS3uAuFHj7DQ3DJZqmZV8MH37D1Y1KnbdefIt7VtzNhWGMaGOr1Ng2Odp26bv6Qg6lFPicYEs/KqRGuhVXlhEKtQC0cJHlFREcC8HGm1jekiRnGVhyYY1g6qKNYxf
 dz4r6Wq7
 fjq2vHIJcne1kDr+b7bpaIYTvmCiReWucjLNT6Utf297i02Ow+BNwOaTtRMlFlpDcU91so5jWBBG/4tEPeIpOE+53Siyx14Z0yBxcajdnWpMYRDYfRo+WPu1DticxVLFA0onmvnxyYBNlx85R8i8gZe7I8EUbALoebZwnT+Q1SCYlPjoV1dC7v5bv0yNQFWhRr53QTibYtefUgWaYwoxCzQWdWKJUpjeuGidQ0fATXTlkhZyziXZfQMtByWtJjwxkPugv/KHqEAO2WpabL4mn6rI9gyAnWg4h81zV9iaBlsTAP2Vk59IH+0dZFaRvETv51eYj4G9A2DMw8zw4b/SPSwPMRI1WPQPjvXQ9wm49kt3I0lk/UfAMyBFZPu2IHNdb+C8zZ/j6wMM4Hp5YFUKwsCPwftJYwR4DUgmCVpk4HXciTJyneT+k5EBe+4W+RDv7Z1IWkHWprjd90JK/fuk9dahr8BxKkP2i9zmrRiured1b25GEE1Uwz8ojmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compilers that lack support for the PTI mode attribute (such as Clang
and older GCC versions) cannot dynamically allocate consecutive even/odd
register pairs for inline assembly operands. Implement a fallback path
for 128-bit cmpxchg using local register variables:
  - r8/r9: pair for lqarx target (old value read from memory)
  - r10/r11: pair for stqcx. source (new value to store)

With this fallback in place, remove the compiler dependency for
selecting HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE on
supported CPUs.

Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
---
 arch/powerpc/Kconfig               |  4 +--
 arch/powerpc/include/asm/cmpxchg.h | 39 ++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index fc6350c733d2..87f433a098ff 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -220,7 +220,7 @@ config PPC
 	select GENERIC_PCI_IOMAP		if PCI
 	select GENERIC_SMP_IDLE_THREAD
 	select HAS_IOPORT			if PCI
-	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
+	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
 	select HAVE_ARCH_AUDITSYSCALL
 	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
 	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
@@ -241,7 +241,7 @@ config PPC
 	select HAVE_ARCH_SECCOMP_FILTER
 	select HAVE_ARCH_TRACEHOOK
 	select HAVE_ASM_MODVERSIONS
-	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
+	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_C_RECORDMCOUNT
 	select HAVE_DEBUG_KMEMLEAK
diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
index f57478ccdfff..1b7e5b95754f 100644
--- a/arch/powerpc/include/asm/cmpxchg.h
+++ b/arch/powerpc/include/asm/cmpxchg.h
@@ -627,6 +627,7 @@ union __u128_halves {
 	};
 };
 
+#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
 #define __CMPXCHG128(name, entry_mb, exit_mb)			\
 static __always_inline u128					\
 __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
@@ -674,6 +675,44 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
 	};							\
 	return retval.full;					\
 }
+#else
+#define __CMPXCHG128(name, entry_mb, exit_mb)			\
+static __always_inline u128					\
+__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
+{								\
+	union __u128_halves r, o = { .full = (old) },		\
+			       n = { .full = (new) };		\
+	register u64 ret_hi asm("r8");				\
+	register u64 ret_lo asm("r9");				\
+	register u64 tmp_hi asm("r10");				\
+	register u64 tmp_lo asm("r11");				\
+								\
+	__asm__ __volatile__ (					\
+	entry_mb						\
+"1:     lqarx   %[ret_hi],0,%[ptr]\n"				\
+"       xor     %[tmp_lo],%[ret_lo],%[old_lo]\n"		\
+"       xor     %[tmp_hi],%[ret_hi],%[old_hi]\n"		\
+"       or.     %[tmp_hi],%[tmp_hi],%[tmp_lo]\n"		\
+"       bne-    2f\n"						\
+"       mr      %[tmp_lo],%[new_lo]\n"				\
+"       mr      %[tmp_hi],%[new_hi]\n"				\
+"       stqcx.  %[tmp_hi],0,%[ptr]\n"				\
+"       bne-    1b\n"						\
+	exit_mb							\
+"2:\n"								\
+	: [ret_lo] "=&r" (ret_lo), [ret_hi] "=&r" (ret_hi),	\
+	  [tmp_lo] "=&r" (tmp_lo), [tmp_hi] "=&r" (tmp_hi),	\
+	  "+m" (*p)						\
+	: [ptr] "r" (p),					\
+	  [old_lo] "r" (o.low), [old_hi] "r" (o.high),		\
+	  [new_lo] "r" (n.low), [new_hi] "r" (n.high)		\
+	: "cc", "memory");					\
+								\
+	r.low  = ret_lo;					\
+	r.high = ret_hi;					\
+	return r.full;						\
+}
+#endif
 
 __CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
 __CMPXCHG128(_local, ,)
-- 
2.52.0


