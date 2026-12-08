Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D0B9606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QxFhptNf
Received: by kanga.kvack.org (Postfix)
	id A7E7D6B05B3; Tue,  8 Dec 2026 11:55:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2EBF6B05B4; Tue,  8 Dec 2026 11:55:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91D756B05B5; Tue,  8 Dec 2026 11:55:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 960956B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:55:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10583A6DD1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:55:26 +0000 (UTC)
X-FDA: 85521416652.25.FD18E09
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf14.hostedemail.com (Postfix) with ESMTP id 98113100017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:55:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=QxFhptNf;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf14.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796748923;
	b=x5uoBikdtgalrv/VVCB089lgWNnqiA3kQ0wXo2tq/5DE1hZQrreNTP19mlojk5SObOZR43
	weMNrxw+dRcnU+34afGjn3ZxXVikbyQZ1CG3OyWUlTzdFT7Qn5SZLGllwlAAT6IzPouu0I
	OELqD55L4GF4hUOqy7tMQyHBB0GFzoU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796748923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vW86pZyTJfjOZuFfXyjlsrMoQ/i82C1mmB5LRKGk5nY=;
	b=vLR1wI/XFrULcPH/TYRGe1FNEt1vfF8IUvwbkGUIdzspco6J17dvo7nPHgj+PWpIYMZvxR
	MdyApQwBHqR4bzpPWL+2OWwTp9+fALhOKeWoji1ACdNoDc+0q4OCGa9wmSwkjS//JTfVzN
	RPMmR5PkqEmR1BEqPKNYW1OrolMn86k=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=QxFhptNf;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf14.hostedemail.com: domain of hca@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=hca@linux.ibm.com
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0Fel1154866;
	Tue, 8 Dec 2026 16:55:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=vW86pZyTJfjOZuFfXyjlsrMoQ/i82C
	1mmB5LRKGk5nY=; b=QxFhptNf5dR1qdTGOTzsLRFITTH32KxsKY/NPnhXFbHC1G
	beRYo57O9Jic1j2zB8KEmXekYNdwxwM8v/GGJKp1VUpoged/J81mFaCN7VluopyY
	DdSIoIqqx2cnABn5qJL8yIFrzmx1iB81WPnkMcaI4ZyylU6mLJ1v7+tKuaAfPzSH
	4dyfE3FSDFMaaB/+6ntzdckebmqs+xzbm465U/9ezXgzRCh3Zc4vWjixWTEdfUie
	WCLu5E63HXLcJrD3oLGxbGwv9ieBY9cfHLeShPM2LqkMFWKuFmxwKnG6qDaOKORR
	T6BmONBVewpf4y1WmbGVmBFdgek6dbuRH31RVojw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ubd28-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:55:18 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnNEr113443;
	Tue, 8 Dec 2026 16:55:18 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6h3ub-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:55:18 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8GtHPi32309914
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 16:55:17 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEF1C58062;
	Tue,  8 Dec 2026 16:55:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE9055805A;
	Tue,  8 Dec 2026 16:55:14 +0000 (GMT)
Received: from osiris (unknown [9.111.59.197])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 16:55:14 +0000 (GMT)
Date: Tue, 8 Dec 2026 17:55:12 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 13/15] s390/mm: Batch PTE updates in lazy MMU mode
Message-ID: <20261208165512.150579Ae5-hca@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <277e24d315e55592c367ac0c347d44cac5e429f4.1791365932.git.agordeev@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <277e24d315e55592c367ac0c347d44cac5e429f4.1791365932.git.agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX5bIobbiuM/tc
 DRjqr/8CpoOEN5GGsTxIpte3618ptsOBLu13pmFetU+AsgPQK7QgG+LsD+1pwXPKyc1PZ3xcdnQ
 tse729ODd2dyJOlJmZZUUnFHgr4TRWt76twL2rF8AbvFg608lJcm6ahMMrg1PLVriEmM8VgwGOy
 FJ5v5LRzFQkMar7JKNkstyr3HnYVyaiVXlloAA4rRSdsxpNmqu7/OZpMsJE2N6sdoptFJiAWE63
 vrifv4iYefgGK2MysLO4O6gsNMJqcXVPueFY2AxmGo53bdmdRkZwDvPdJAmcGgEyBI1eMuVUlvV
 21aYcfTwqDsmR11f8216Y1QsqxosRzqTJZn9sMH3rc1J6Udmfvzw7Ky4jI7GYb6VXGjiyqY45I0
 vUYaDBIb2/20ix2hwJ8V8mWrEYmyTm+5JJe4DceY9STU3tV0ERczFML51h6/yphXwWHtVoYTwZF
 9PgGtVqBzXix4QFBQFA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b183677 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=1fE-6PpTYtrCv-zK7hUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: e890XoyfA3M60lJUewDidGWdp8u3EDjV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX5OHPxoy5mkqC
 xA7tfJdFYtKrELM4RWfqsiQY/KRBL/GgmZ1q9amRqLu4optP3Qfvcg95exxX4tRuUitGQuZZLmJ
 cyzhqto9SixSZK0BxvykybFXPlrRMGo=
X-Proofpoint-ORIG-GUID: NrYC87xiuIeGUDmyvIkdu8b6hiuACifm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080058
X-Rspamd-Queue-Id: 98113100017
X-Stat-Signature: w8onpcndkq4qepuoq3cnnjaon7k6m359
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796748923-800580
X-HE-Meta: U2FsdGVkX19t32vbKm1CjCFQ/a7TipO6h0JKcvT/SgF3Xe98/guY3ZK/LZQGJ8hySP0aoMJ0AMLjaut1x4t+maODsc4YgO7w0uFfWlu99KgIQbyTECfqQJd8jZE/25Dg0WDF2TmIIUWmBZ0OuL+2f13vM/v5v9B+Y+hmhEckLTbQNrw7SyjKH+zRX3ReZd23Ai8bjFeNfG55dm7Es0N1n+ILcznND6de6wyW75pV1a0XgUP6ynU/YNghrUMK6f/d3RZRIlC4A3zurNsej0yNUOjl3naaT8diyJF2YgnHv9VLe9d3Hz2PP3poAzFdl7E/TxpaGSyqcarYJWQKhJ3ytGZOynY2j4jtAx+SXxnzhLB1rSLVWXXLGf1StyvJSWoWVRLfLA+ElU5n2/GLcKqhJM+60PCzjuBvRprnt0Up6VZOs1t1XED9KdkpVGh7cn7e4GMyJWvr6kJdtHUvpNSW4RdVGpdJAFk3Qz7+xn/a1AKWnfQHuPboxdBwDMaMS4TlYc05nMGot5I8pzSQhdsm2p8Yx9vCMyN3rs8QFPYjByoGO+IWk7b2zrAoahppg5mPp7FX2QVYV43zRw9iXvXo/BHUHg3dI6NW9LajSvioYqCceT24/UP4usdmcq9VbDIRcy2okRzoyZ0yR8EkZLa+Lrj8tAID392fPKfXIXTNId7k5vTMycg1lqjrBxPV99NHPBe+7MxCu3mRb5A36FYkACjt2a6JMJTB+kFnOnQLcdp4U6qEY55NpYFadHajhp6QwlDSebJNcBGs2zcZDBG+QJdGweXFuAqAo7cSQOzLMcxBA9tJTPnFauLkBKvvvhATiUnXUZwzn/vHIzzjDbIK38AGvI6eqjaEbEy0n18uH7ete0czpEDDgxjbEt7dwGiF1g2pIMPvCKCVN3cJcXgmfCwGnVNz4taVFLVg4sKAddwEC0gGp/qx/RWwkrCqgJ9FN7ylnZ6cLckdV+atTVK
 D42GFb4P
 iOgAfLX3rQI4FEOl/0tg+o3n8gGfVl7Ux20SDfQWjCiEY0RWK6nIrkpSCu50LQpK0jbKLioUarFbH+IkyDc0bpn0FaK1dBYrRfQX+G6I0fOGxNDS6RjjwR4RX5+6toY0F/hwLR/bbJ2ZbK/1r5Suy76XrbMtbk0r7O/OP6rlKkGlBVKu/n2T06EULsY/CsF19GfV8PG88DgfTfoTCnVyWG7uOv54ez8ZkAGrQv1aDRR1kXAZ0S8CpIrcKidj3yq87twFHckNanPA1gtHFd0ZZ/AuRzUsWJBWGRNIGFcj6h3U5AyN0UYbI40yfCXecE6ArUrS0Z9BYIl0/vdyeD8vKF7IvCyWX9lCZDRopBC4GHL2P/U1x5EfnpBT0rSBwH76bgWCfL4MgPwbH2vXBAFk6i1RhRybEy5ti34Zi01L5+R6tiGeiNnV5tcnCQKPT0yIIBGrkARApEvFNK/uCbkMmYx98ZVMy3AVM+ScW7wRBxa4E4y028g0qJeArIcRqGbKD+gPVWk+oRUNDYmBQaEywG5WYwYCkbGAKpqh/hEXqyEuu7y1D6PD14aRMfP8J5060wVuG4aoDXtIZeDgmeDeQw/4GJHxg9PrP/oTSh29NsLylRzeo0k153DlSEZCy+2mTUYyP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 07, 2026 at 01:41:56PM +0200, Alexander Gordeev wrote:
> Make use of the IPTE instruction's "Additional Entries" field to
> invalidate multiple PTEs in one go while in lazy MMU mode. This
> is the mode in which many memory-management system calls (like
> mremap(), mprotect(), etc.) update memory attributes.
...
> Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
> ---
>  arch/s390/Kconfig               |   1 +
>  arch/s390/include/asm/lowcore.h |   3 +-
>  arch/s390/include/asm/pgtable.h | 163 ++++++++++--
>  arch/s390/mm/Makefile           |   2 +-
>  arch/s390/mm/lazy_mmu.c         | 430 ++++++++++++++++++++++++++++++++
>  arch/s390/mm/pgtable.c          |   8 +-
>  6 files changed, 583 insertions(+), 24 deletions(-)
>  create mode 100644 arch/s390/mm/lazy_mmu.c

...

> +static void __ipte_range_set_pte(struct ipte_range *range, hw_pte_t *ptep, pte_t pte)
> +{
> +	unsigned int idx = ptep - range->base_pte;
> +
> +	lockdep_assert_preemption_disabled();
> +	range->cache[idx] = pte;

This should probably also do the clearing of _PAGE_UNUSED, like
__set_pte() is doing. The more i run into this, the more I think we
should remove this conditional clearing from set_pte() again.

> +static int __init lazy_mmu_init(void)
> +{
> +	if (!test_facility(13))
> +		return 0;
> +
> +	return cpuhp_setup_state(CPUHP_BP_PREPARE_DYN, "s390/lazy_mmu:online",
> +				 lazy_mmu_cpu_online, lazy_mmu_cpu_offline);
> +}

This should probably only return negative errnos, and translate a
positive number (registered hotplug number) into zero, like it is done
elsewhere too.

FWIW, I think you can get rid of the local_bh_disable() /
local_bh_enable() pairs with _something_ like this:

diff --git a/arch/s390/mm/lazy_mmu.c b/arch/s390/mm/lazy_mmu.c
index 8c1a62f23736..97a0014f163e 100644
--- a/arch/s390/mm/lazy_mmu.c
+++ b/arch/s390/mm/lazy_mmu.c
@@ -89,9 +89,7 @@ static void enter_ipte_norange(void)
 		return;
 
 	range = get_cpu_var(ipte_range);
-	local_bh_disable();
 	get_lowcore()->lazy_mmu_count++;
-	local_bh_enable();
 }
 
 static void enter_ipte_range(struct mm_struct *mm,
@@ -103,11 +101,9 @@ static void enter_ipte_range(struct mm_struct *mm,
 		return;
 
 	range = get_cpu_var(ipte_range);
-	local_bh_disable();
-	get_lowcore()->lazy_mmu_count++;
 
 	if (mm_is_protected(mm)) {
-		local_bh_enable();
+		get_lowcore()->lazy_mmu_count++;
 		return;
 	}
 
@@ -116,7 +112,12 @@ static void enter_ipte_range(struct mm_struct *mm,
 	range->base_end = end;
 	range->base_pte = pte;
 
-	local_bh_enable();
+	/*
+	 * Interrupts may access PTEs while in lazy mmu mode.
+	 * Fully initialize range before lazy_mmu_count makes it visible.
+	 */
+	barrier();
+	get_lowcore()->lazy_mmu_count++;
 }
 
 static void leave_ipte_range(void)
@@ -132,7 +133,6 @@ static void leave_ipte_range(void)
 
 	lockdep_assert_preemption_disabled();
 	range = this_cpu_read(ipte_range);
-	local_bh_disable();
 
 	if (!range->mm)
 		goto norange;
@@ -163,15 +163,18 @@ static void leave_ipte_range(void)
 	range->end_pte = NULL;
 
 done:
+	/* Make range invisible before invalidating, see enter_ipte_range(). */
+	get_lowcore()->lazy_mmu_count--;
+	barrier();
 	range->mm = NULL;
 	range->base_addr = 0;
 	range->base_end = 0;
 	range->base_pte = NULL;
+	goto out;
 
 norange:
 	get_lowcore()->lazy_mmu_count--;
-	local_bh_enable();
-
+out:
 	put_cpu_var(ipte_range);
 }
 

