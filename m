Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F2BD60A6F69
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNEhWglx
Received: by kanga.kvack.org (Postfix)
	id B0AAF6B05B9; Wed,  9 Dec 2026 14:27:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A952D6B05BA; Wed,  9 Dec 2026 14:27:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AA746B05BB; Wed,  9 Dec 2026 14:27:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BCB316B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:27:00 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1917C1404DC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:27:00 +0000 (UTC)
X-FDA: 85525427400.10.35A9C4A
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5953B40005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MNEhWglx;
	spf=pass (imf27.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844418;
	b=TxEKl0ZM6WDElQfr5PSyPxmMvULBbDk83nIFgTVvAEI+3pGD4bHMqf0ioUsXJRlZCILMcq
	pnPJLYHetQgCI0xpKuZ6G+XOzYhBkuNquFu9OXS0Y/MWzVP8hSIFoP6Dpn1CBgGfJrBzIN
	SvrxdeverfPAREjfwLNAoWnj5NsFsSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
	b=WbHtuhoVUMaSlqT+jQXDb9Ocn/SI6MsEWMuRr/6Pg+NSdA1iF9MfHrUhdISm3gy3AP2h6D
	99W7m7h/WbvtjHMKqfgEc4fT/uxRImgTyzxnAm5HkbwtdDTzwpqf2f0WjTBm4UmbtNpKY3
	1y85v6izeHZmIqfIvnHVFpsiSe2Bzu8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MNEhWglx;
	spf=pass (imf27.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so962461f8f.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 11:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
        b=MNEhWglxL2kOF5bFfQTqju+akPvh4PNegFEbTRYwmzRJ6xjchStDCGtOsykeIiynPf
         +99n1ET4mY6cL2aN6rSvP6t1RQn21qyJZomJwR/KoppdUyEQv7hKSkUHno0CdQAZfPhO
         fFHZTvxpd3m009rYjv3aLZyGBCAJa/855VFaNFuD9Vzub+bjBTif9E+XT9ooH0wLYWb5
         GxiJ+4Bz2UiCJD0m/biMGMh95EyBaB+jjVgF+6sbFO4BDQEMUbnFi9KLH/0AjHQ57RyU
         Gphj/y+9Zeq5LmtgxHrplzAC6mmW/wgLChEcWZVc2Ttgx8tI1FdoJ4TmAFiuInLp3DLH
         PPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
        b=Qf814KjXBC5CoOCYUblRE3srz4Ve/0ge8dsN4I+8rCJzjJqQUq+ApMsMPweDKixQ4z
         q9qz7xCLViEc/ehpOrcjygvCGRNTq3ScaSWGHgRp1JHKAXRv08LOrytHV2uWo2Qe+EZU
         vM6WSPxLSIKi5Xupaoj7EdM2q8bJbkr2PJ6tvy69wBsC95rpogylFGF95912m9uB19zs
         5o/0gl/xAwvn/+7nsvQX9b+kb2n5aU25NcICtvJ6jbMKRug8RQnvnyJCiRF7ad89x7fF
         u5OaG23lTpZ3W0RXdIwgazeHySxUc9J7++4BQosM52eEmjGGx4ATwxr6PRHdY52pvxEP
         Rkow==
X-Forwarded-Encrypted: i=1; AL+hErGUplHA6kaViX+iYXdkrKpHeLCx1Y/QOORZqIDmDa4fZ/KayZ9epBb3lWsu//K8a7KTKX8Qgy+2sg==@kvack.org
X-Gm-Message-State: AB4q+uEEqMX+55rPUGUCjmFREFpyyUDRQGBEhdUzPXI+DaUUp8LyUOCb
	V4tFjkWdrxUb+1R0y0G6S0c8huDevJRl3VO9LSky8q/ps4D0+ygqzMev
X-Gm-Gg: AZFdTZeHflOucqZU+Au3QcztCAWY2dwnuPP6YFw/Ae35VuKWId6mRUv6n3ynKtjD2c0
	c1fomGuQ5ClsxDXn7kpfD5bVo1+xFeIz0s+eqWFv0ITyjNliD7DiZtQdJIRj0K7sExhUjhkQLHH
	EG1GdWpUyRsQdVVijHl079l3rBYoziHHc3EezFiUFq78OX36EzQSLU3uO2QIiEe4HXKhIwJF1Wv
	5fm1BhSwj7xIZ7aVyryzgg3SzCxGT6s7ttM9Z/bs474P6igxWz6Z9RmzuE7i0YkVEUZtpUdmMEZ
	uiagXO/qRMtDYY3mxBgq4ktRtUkgblgxR5qF6G7auchhtmUCz3kFNnqjKMNGRBglDgmiEjjJ2h/
	6Ii9FONqlRizFFHAStmAz6Eoh9EJdAv5Pzt0/D8Jqzz5WXrYJDkArPK4LzpFG00+lDshqX5gzY1
	1zhJ3OWBofUoZ+yP52/iPmR2r5nN0jwLs+r7610mb6M9MYP8eM603U3KQAQIqJRkw2kZvjbAt9L
	ygUBFbusf62qbk3Ok9dgtorBSeHQTVU1Zr1aoxbAvSKWmqw180NZAGJu8GPUoAmxnh3VXZVZudN
	6/dWGtllV64Zg0kVOj6+NeGpeAPzTrgmrz1WnsdDGyv7JxNp8us7pPHi
X-Received: by 2002:a05:6000:288f:b0:4a5:ebcc:2260 with SMTP id ffacd0b85a97d-4e0496ecf48mr7163944f8f.29.1796844416730;
        Wed, 09 Dec 2026 11:26:56 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm8392313f8f.2.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:56 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Wed,  9 Dec 2026 19:25:45 +0000
Message-ID: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5953B40005
X-Rspamd-Server: rspam03
X-Stat-Signature: 4uukibqaw4kz5h8j9neqx5357kpkd9hc
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796844418-511953
X-HE-Meta: U2FsdGVkX18q4MYuhJmrvDLWJpvY+pf39FdkopFxpcgoA8OCHmx2iUOZhAMAO9mlhj6q9J7WKsS9ve5WyusnUxjiSCHcbfq5PLCm17S1WUE0+At6qqgZZZahnX2KgWBxFCOpBNYkRdASzPGFCkij7UGavQRXW7RImtAEqUh6LArhcxTJoSxQ6OTtTVAsoagSfLasVDI+G1stqLFHCs6LAv6l5orQqKP9bhlSbym1P6sxrNgfiqEYzjq9G98QVLaAzlZMBwkOazhWZFbZKr2TOv7aN6uzdb5eBnRiBu3LBKzZacsCPXwAZ5uBShSK3XgGIkBMTQ0iAi/hXFC88vceCxPH4BFMp5PxXKqUbydZqB1IfMSWiD8DWfC1q3pbQ2Qtg6waB1wP7u2jzw0TBMJOW0MfA4UFlWaIw4uj8hs1KX0VWKNovXXxkNEI3oE/sd1rTzQcGIvzsSWvd0X4HULzZx0gZM2GPMkazH3dpB9nmWtAhLAdGiq7MuOerdwsGcURFYVFF++z4xYMJESGexihnMR/AbqJ7SBxa8jLbBrQ9FR1E5dnXAw6otzL8oX75fBLPqRNnrekossJJ1RmtFHCKY8Iv3dTimrThOcHofALCt8HJN+6bLujIPJHHVy3hp2/pGXS+lb5SzqfekRT0LV5BS9uOT4iXd4OOL12WCsJWE1Yxv3QJ9MbBywTTxebixrahJ/p86JBv3vB7YoWUPQ2ZtFvRNU90ir0TL2C/P1XzSyqvePyRj4Bi51FcUnWGzLV3Da473xoPQ8lNxp2hSRiaza/vXf+XLgyrIMDNz48/OiyJaRK4HjlOCs57Q96zEdb6jMe2QYE6J9jL7O1sML8Qz2CEHIuZDyXIsAqLdsptklWBljogV82uqrmGobtGTAME/aRm+1rMUmU862yia/CAwiOlsGxeu6YBQiLWtM4GrY9fc4SHcSUChUgwXwC1TzfRP9aBSb6k2EEYx3KZVs
 9b+ZYvw8
 E6ft8X8LQKyNInJOBiCOC20irbT+tFge3dpPSUdr1iClpD2QRpcooe+xNBjGOLt0knBVp7xaM1J4TxRnFdPLv9LtqSvF0+z7SyQNOod2/NoTQor3WLMufE2PvkH3EkYBN5rG24dOXPJv31kgwA1iewnP0Cx8+V+Sg+Ac9l2m4pJM06LskC/1Po5JeORH72p61TEuS6YHoA1q7s/CdTeXezNgRsZUNADG7cPd6t0kITz0RmClZB9RP4LNmiGRXx3WzUuu+GAZVjWS2NuAP7zmclgSbkERQSt9NzqzedxPRBglRuimWZQJ8uqpK7ACwgn63OZ6RY2jyzSJ0J4IwMM9WeECyxoeDFHSmK6tp02b4MMTbEAKMM4J34DBPOn3oBh3zCr+LtyHifjsbPQL4q2MP19xfmJ/RWYQswU2BiOzfjcOcJraW9QqAfmU8Mlaa1M8IuuNgj8uj+JDR/cHMsc+1Rilw734TtRoP25aIxRuqxao2t0w/l7rBGyRmNRHV0HPl5gv0cmVWc80CmbJL8V1ucQWWPppwYKfsZYcA+Ham49QkcvxJH7SrhIYwwZNuFSgZlo0XVsqDRJjCy47EUVInrygTfBNzKDkfhyOgcDNhznHmOFk2Vqd/L8SrOnp+LiOKfrt1H6PPTER6MwWa75FESXYeZW0iqdPJ+cNQsWb19NjsQCo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On the hugetlb series you asked what the real impact of the TLB issue
is [1], and the 'aging_flush' half was deferred until there is more
data [2].  You also mentioned that similar reports mostly came from
small test workloads on large systems.  What I measured on an ordinary
laptop is such a case too, but with THP "small" means up to ~1 GiB
here.

TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
translations stay in the CPU TLB and the accessed bit is not set
again.  A one-line change that flushes the CPU TLB for THP brings it
back to ~12.7 MB, inside the test's range.  On this machine up to
~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
secondary MMU TLBs [3], so as far as I can read the code it would not
change this.

Setup: i7-14700HX (8 P-cores + 12 E-cores, no SMT), 31 GiB, distro
kernel 7.3.6-11-omarchy (Arch based), unless noted.  The P-core STLB
(CPUID leaf 0x18) has 1024 entries for 4K/2M pages plus 1024 for
4K/1G, so it can cover up to 8 MiB of 4 KiB pages or 2 GiB of 2 MiB
pages.  VM runs: virtme-ng, 4 vCPUs, 4 GiB, damon/for-next
1ae6517ac9f7.


damon-tests masim-record.sh
===========================

Run as in the test, stairs_30secs pattern only (expected WSS ~10 MB),
damo 3.4.8, perf 7.3.7.  Median WSS in MB:

                                     THP madvise     THP always
    range accepted by the test       9 - 11          7 - 13
    bare metal, distro kernel        9.99 / 10.06    0.00 / 0.01
    VM, damon/for-next               10.02 / 10.06   0.01 / 0.01
    VM, damon/for-next + change      10.15 / 10.06   12.80 / 12.69

The change (to confirm the cause, not a proposal):

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..41e912b68478 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -114,7 +114,7 @@ void damon_pmdp_mkold(pmd_t *pmd, struct vm_area_struct *vma, unsigned long addr
 		return;
 
 	if (likely(pmd_present(pmdval)))
-		young |= pmdp_test_and_clear_young(vma, addr, pmd);
+		young |= pmdp_clear_flush_young(vma, addr, pmd);
 	young |= mmu_notifier_clear_young(vma->vm_mm, addr, addr + HPAGE_PMD_SIZE);
 	if (young)
 		folio_set_young(folio);

On x86, pmdp_clear_flush_young() flushes the range when the entry was
young.


How much hot memory can hide in the TLB
=======================================

On bare metal, a test program keeps writing one byte in every 4 KiB
page of N MiB in a loop, pinned to a P-core (one pass over 1 GiB takes
~4 ms).  DAMON vaddr monitors it via sysfs with sample 100 ms, aggr
2 s and min 1000 regions, so the right answer is 20/20 everywhere.
Size-weighted average nr_accesses:

    size      4 KiB pages    THP
    1 MiB     0/20
    4 MiB     0/20
    16 MiB    18/20
    64 MiB    19/20
    1 GiB     19/20          0/20
    2 GiB                    18/20
    4 GiB                    17/20
    8 GiB                    18/20

Both blind ranges are below the STLB reach given above (8 MiB and
2 GiB).  The 18/20 from 2 GiB on shows the THP path itself works.

I did not run the flush check on this program, but I counted its
completed page walks (perf stat -p, user only, 10 s, without DAMON;
sum of dtlb_load_misses.walk_completed and
dtlb_store_misses.walk_completed):

    size      pages    page walks in 10 s
    4 MiB     4 KiB    1,752
    16 MiB    4 KiB    ~1.2 billion
    1 GiB     THP      657 / 2,137 / 575 / 653         (4 runs)
    2 GiB     THP      2.00M / 2.02M / 0.80M / 1.98M   (same 4 runs)

That is one to four walks per page per 10 s in the blind cases, and at
least ~8 per page per 100 ms (DAMON's sampling interval) in the others.


Cost to the workload
====================

VM, stairs pattern, THP always.  masim's own accesses/msec, two
alternating runs each, DAMON via sysfs with default intervals (5 ms
sample, 100 ms aggr):

    kernel            DAMON     accesses/msec
    without change    off       138872 / 133147
    without change    on        140251 / 139911
    with change       off       140566 / 140760
    with change       on        138909 / 139884

DAMON with the flush vs DAMON without it is about -0.5%, while the
runs without DAMON alone varied by up to ~6%.  So it is below the noise
here, but this is the easy case: masim is single threaded, only ~10 MB
is hot, and it is a VM.

Reclaim already does this flush for THP (folio_referenced_one() uses
pmdp_clear_flush_young_notify()), though much less often.


Not tested
==========

- the other patterns of masim-record.sh with THP 'always'
  (zigzag_30secs, and the hugetlb '2mb' one)
- 4 KiB pages and hugetlb: neither ptep_clear_flush_young() (on x86)
  nor damon_hugetlb_mkold() flushes
- paddr and the DAMOS young filter, which also use damon_pmdp_mkold()
- other architectures and real workloads


Questions
=========

SJ, is this what 93dd611 means by "On some systems, enabling THP makes
the error rate of masim test too big"?  I get 0 MB both on bare metal
and in the VM, so a wider range would not help.  If the tlb_flush
preparation action you suggested in [1] happens, maybe the THP case
could come back as a test for it.

Krishna, are you still working on aging_flush?  Do you think the CPU
TLB case belongs there, or is it a separate thing?  I am happy to rerun
these tests on anything you post.

I can share the test scripts.

[1] https://lore.kernel.org/20260830180411.103772-1-sj@kernel.org
[2] https://lore.kernel.org/20260908135156.97481-1-sj@kernel.org
[3] https://lore.kernel.org/20260830051407.50008-5-kiyer@crusoe.ai

Thanks,
Guilherme

