Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAE30606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IEQ+GkPm
Received: by kanga.kvack.org (Postfix)
	id E0EFA6B05B2; Thu,  3 Dec 2026 05:50:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC0506B05B3; Thu,  3 Dec 2026 05:50:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C886F6B05B4; Thu,  3 Dec 2026 05:50:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 920626B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:50:07 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 20156160610
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:50:07 +0000 (UTC)
X-FDA: 85502352054.14.0D1BF60
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf21.hostedemail.com (Postfix) with ESMTP id BA52C1C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:50:04 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=IEQ+GkPm;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796295004;
	b=aUbNUsrewJ9p9xk55sElW3w8aKMllK9AFvKI6AsB+AarbK4FF2P2wQmv8xC1q4XP3FAtUP
	tPWfduPvSeFUzVg29aPVSI08tS/02tED3zgce/7DArNspZxLsTxpLXu2P6+zopBbX578j7
	Whf2/mYAOwmt3C9iHvOfLcl7XeqVsUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796295004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp9ikj7djOihGEk=;
	b=geVeTuaEJj8zn5at/DoQyx18GuyDb92uRztAwSAuml/R2URCDvGGwB5hbgH4Jec3UERpMc
	YHCQ1kZNrFNsLM76JYvE7XzRv3dyM0P4H+9TzMdagVe5jUHHM9TshDxxiF1+PiEtAlBWs3
	G2NGU/htkrX2EXYxi36ipL9ILvtkQYg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=IEQ+GkPm;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf21.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYTPe3167680;
	Thu, 3 Dec 2026 10:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=hU8CtQwEfWKgo9IfSBaWw+UEyApSMp
	9ikj7djOihGEk=; b=IEQ+GkPmWQjFjEgTpJzfVaa6TCN6D9tDUMJzIGiUni9/cx
	uwjyPBBW5TDTjJ3ENcQ7bKN679uGkGyd5/6a9JgpoA814tiUtreinJArUa5ZrWTq
	UdxJDDaCsOPyPjjOtAXzvaoAtxpZlU7FCuRJ7oFb0QNOrWHdjW1bQ1fqKuuD5Ifo
	AuJTZE8QyY53ULwIjvNIQycpzgQq4nOefwcnOkq4gxNNtq2fql0bnzdZeH5VzUrs
	QzmHwMcToNU7gliuQ+9vov+sfl93dw59GG6nKbob6vxn/9J3yDGOZBJqaqmAz3zz
	k91zHEwYLfqkHSQIKrTQNBti7fB8CHkixHD8wqHg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp66fnk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:33 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJMTS1784747;
	Thu, 3 Dec 2026 10:49:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0wba-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:49:32 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AnS2f49480068
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:49:28 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 758D72004D;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C2D620043;
	Thu,  3 Dec 2026 10:49:28 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 10:49:27 +0000 (GMT)
Date: Thu, 3 Dec 2026 11:49:25 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Borislav Petkov <bp@alien8.de>,
        Brendan Jackman <brendan.jackman@linux.dev>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        David Hildenbrand <david@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
        Paul Walmsley <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
        Russell King <linux@armlinux.org.uk>,
        Suren Baghdasaryan <surenb@google.com>,
        Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
        Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261203104925.77590A0b-hca@linux.ibm.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: vt1KbqcP_-wWRcRbmHSaQPwmSCeOhlht
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX10QVg05Jce2n
 v8Q89xdeslW8LRxw8BcREEijpiL11QbNUq/B9gMOcigVdOSOSCkLmodRuMjS8yvduA3C3TJ3vCw
 I89tAQhrx17qUHozmyqS/cYepkOm448=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX38rlyWE5i+/d
 vQuNWgnvAvLFsmMZfvE8MleT3cyVFLC4sQfvK9SVmdJbb9bWXxxVxhEaqvzq78ufPN2FXBsjwKU
 bFnviAMwZ5c/W18iBn5A8YiQq5xxP0dP2GIjNAXLnYxE3LbmwzG8JsOwXrikHwapBjydZc1GHqA
 1pvckxorxLu3RSPqkOKl7E6q2mnqZGukz+yfG/908YV7E5voJmXUz6XsWCNnSB3anmLq4ESaos1
 rs7HFhEtvPbaSwBLGT4LNhALI+VVxnCGNT4JKZoFfSbDUbHJWgjCjP0WUSqOfjD9qfTwiGDvEmq
 evqtUD0DSe5eZoiaFwmhhAbX49EHgW9YRa7Pl+9sJPZHpFyiQaIeTeBuyEb6RKQrL9z3jQ3C2Y+
 7OEtoijUKV7qw3inCQGQZfPj6yLJfmfvUuGStH1I8ElnRGwm0X84v3MEVFkxDXorAYhU6ARdAxK
 9QLGTUvG5BPnq2BmZog==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b11493e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=J2XX09t26SrUNmF2IVYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: DjOG5fNf1JHKpWnyPRBCUhqIJ_T83M0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BA52C1C0003
X-Rspam-User:
X-Stat-Signature: kwfiqx3s7c76ynhtdcx8kaa8pytcwzc3
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796295004-220311
X-HE-Meta: U2FsdGVkX19vZ4gtrBwGvotkqf3mSgXMtGRRFT0OiPpHSlJHO3+DT5XxFRNNvbSQNldUybGx592yO4TSVGXURt7ucLRjFrB3HT34L6F140dG8JJiyU1uTXD0827VoeM5pjOjlyqZrfBbMncyaxK3JmNzhN8dhjFPUc3nPFvGzm1jBlnr9ady5pIJqoCZq3JXPYwR1PLsobpNzgcQ++Wqi59UGBwXkgXdEwfXl7Bi62Dbq7VzAc5tz+RaP90ymgrveVB8gpPlXoWRJEksjVHOW0X/cmvaKrTTcMakOshiutJFGOQ2H3dFa1rf5V7dLtkFySwTcjqHUNYkB8Cuwk7Lik0dhlAwywhMYyHN0RHwTAtHX04OKjI84pmnxwOAwNJiq1o2kBqX/D2XnpMFmvA9s0oHIORs/JDkaS0Q5hLh7Vk7gY+I4qk/A3B9oXeyJnwxJnceSINV+3TaQWAVxIaykXIoXfqjHpz6asVhzOvvPtA6yVA8jPrydjhJvF2oRp/iGvk9V36Y8btSoHwn6Hp0BxL2ga/R5eKh2RFXMUMzOvkUSaP+91nY2hTwlp1YGHMHt33slb3DMESScW9rrnyndH31qmFzl0Giq7QRIffJLyVjsgtEHaTqN9YLRhFWEsqeA65DFCSExUgenc/e2olJds4Y2/fwMzQLB0F02/yaTd6wOJRuGKe1t+pT25/e1PbYcO7fUts2S6YC6JjEs8EFNbzOlWbVaj4XbJ/DLbt9zp8Fu0xbGVJTRzFSP2QoVe+MBc2I97jzGO/digA8tx7wOeeQeQNePQZqG8pTZqdmxGudeJ7C21tcJWyj6lmouGgiPZAjUJtqP08mvJ5R8lFSNXUwoNpc3HHEvRX7+qaoZ3s1b3e023YaI8nkLwyr7YBGwUDkNzbii/AyCtn8zkBtJmVu9RFOl8GlMNOOI61MufcASZGOOIpMqBwdOuO2/pLAsjaADMPvPjfif71r8Xh
 iOYVCnsW
 WP44meHP4bbGMya53Kxwgbq98A+YBnAvT6QsKiRIAcOtAaRSKDLMU7vmCQMBA/g/Ag3abrv0mYqfxSYv+DMdzHI4QadGEFNJSfCQr05tA2iz/n62aUeJ2wTbEmbf6QpHrTBRg4hRPtU4EvDIuRPe78wcEzqnIw/JnhKoIaZoJMBNZHiuI2pKO5dUd0nEPYbnKsPVDyx4xfcGxiWCW6nZTS8WQsRBKUqX6t+ZpTMcbmkVcjUmVNTCc2L2y9eTjDY7uwynzD6Aico2O+pltBz35gNuqCc6mljvfy1j0GB6a1++Iujx5lV6rQuR6Ok7vHhgbZZKaJB4diWmDGUR2+BfLN3o45E9yEevJdvpE2+GtoWsWcpPTzFG8a8i5tmrRYxLwyStmDLcQhYLdIOAZwDJrrRYflNkDx/NuFoW+NymFJU+zZnxNHiNUEoFZAED6h29pLePz+E9aQVNzt63YBK01gm0Wofw/S29Rq/wHRO3wIkWlG8xu8zitYJv9NXGGI4gP8RMP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> inittext section writable").
> 
> Remove it.
> 
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/s390/include/asm/set_memory.h | 1 -
>  1 file changed, 1 deletion(-)

I'd rather keep it, since it would be useful for execmem_force_rw(), which
is doing set_memory_nx() + set_memory_rw(), which could be replaced with
set_memory_rwnx().

set_memory*() calls are quite expensive on s390 (I guess that's true for all
architectures). Collapsing calls doesn't seem to be the worst idea.

Something like the below maybe?

diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
index b453dd2d6a8e..580d81324e82 100644
--- a/arch/s390/include/asm/set_memory.h
+++ b/arch/s390/include/asm/set_memory.h
@@ -23,6 +23,7 @@ enum {
 int __set_memory(unsigned long addr, unsigned long numpages, unsigned long flags);
 
 #define set_memory_rox set_memory_rox
+#define set_memory_rwnx set_memory_rwnx
 
 /*
  * Generate two variants of each set_memory() function:
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..0bbdb63a406d 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -100,6 +100,30 @@ static inline int set_memory_rox(unsigned long addr, int numpages)
 }
 #endif
 
+#ifndef set_memory_rwnx
+/**
+ * set_memory_rwnx - make a kernel mapping writable and non-executable
+ * @addr: page aligned start of the kernel virtual address range
+ * @numpages: number of pages in the range
+ *
+ * The mapping is made non-executable before it is made writable so that it is
+ * never writable and executable at the same time. A failure may leave the range
+ * non-executable but not writable.
+ *
+ * Flushes the TLB for the range.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static inline int set_memory_rwnx(unsigned long addr, int numpages)
+{
+	int ret = set_memory_nx(addr, numpages);
+
+	if (ret)
+		return ret;
+	return set_memory_rw(addr, numpages);
+}
+#endif
+
 #ifndef CONFIG_ARCH_HAS_SET_DIRECT_MAP
 /**
  * set_direct_map_invalid_noflush - remove pages from the direct map
diff --git a/mm/execmem.c b/mm/execmem.c
index 349cadd87486..16d795097878 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -118,13 +118,8 @@ static int execmem_force_rw(void *ptr, size_t size)
 {
 	unsigned int nr = PAGE_ALIGN(size) >> PAGE_SHIFT;
 	unsigned long addr = (unsigned long)ptr;
-	int ret;
 
-	ret = set_memory_nx(addr, nr);
-	if (ret)
-		return ret;
-
-	return set_memory_rw(addr, nr);
+	return set_memory_rwnx(addr, nr);
 }
 
 int execmem_restore_rox(void *ptr, size_t size)

