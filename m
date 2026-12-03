Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630AF606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=fM5f4Rv+
Received: by kanga.kvack.org (Postfix)
	id 3F3886B00EF; Thu,  3 Dec 2026 08:05:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CB766B05B1; Thu,  3 Dec 2026 08:05:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E1166B05B3; Thu,  3 Dec 2026 08:05:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 100706B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:05:21 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AC591A815E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:05:15 +0000 (UTC)
X-FDA: 85502692590.05.1B7A63E
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	by imf01.hostedemail.com (Postfix) with ESMTP id 08CA940006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:05:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=fM5f4Rv+;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf01.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.35 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796303113;
	b=V8gymeA/KO6yyfvpBWCsZNPpibnXNCA+C7Z+sokP7tToYi1kZKAGhA4F4osbT6O2KuLcvC
	YJsljsNF+e3mSG2fHAeOq835N3j+abvo2EBmwNVIaOCEi0w/cdXBuuzNigeb+Zd2BdtXAf
	5/JMAIa3Yvbmap1v7JP2W7VGb8LG+HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796303113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vc7fFA6pI1NctJ9CBdi91ZigGFEPfdjraa1o7d+veDQ=;
	b=kPZLzs3DR8CGkOSQprvcQVmzwozZ0fKJFGe2iRATKeSJHZxxV4aRYdf56OtLY2ETHCP7BX
	cMa1l3rfpTjziKsYwlMVy1qdBHk50sTGQ5qkAIQ1ajmCX/49PDpGUZb99mi4H+NyfvQl+G
	gcjAwtp++pMpaRobeTmvq7JWEmfqE20=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=fM5f4Rv+;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf01.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.35 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgFGV23l3z7QqdT;
	Thu, 03 Dec 2026 21:05:06 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303106;
	bh=PfJ/pBtD9hSw90CaY5A1D1XwrwCXGhYfiBmkeJthOUk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=fM5f4Rv+IZ7/az17n4rWtv25wjndDRxP275QnzL6GpTy36SnMHPinULd1O5+5zhGL
	 JVCdzcVC9gcbGhXN2X8HcgOF4mSWKWzbN2vCP4aFS+Tp1eyOGZWcr8WauqROsohxDp
	 CY91J1UvP9iv2snwfAliDOQLl/xJ7D/Mkjhc3NW3/pQV/WSZMrFM+3QiKwAy7Moffm
	 bKw4HvXQpwtgOvb7W54ZiBqvlzx0nh0dcqREKF5Z13lGaNuS6JJNzKoK5JOl1e2n8o
	 J5znD1ADTom4/b/FbjvV5Ge7CvPJ/ytFJKgPG4+r7JpuyG9aTeUePRCtHfsJliCePA
	 SSnrOt7QVknQA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B3D4vjF079321;
	Thu, 3 Dec 2026 21:04:57 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:05:00 +0800 (CST)
X-Zmail-TransId: 2afc6b1168fcc43-7381f
X-Mailer: Zmail v1.0
Message-ID: <20261203210500708QD9yUchjymzUYrMrgY3Fk@zte.com.cn>
In-Reply-To: <33de2bce-50bc-4855-83e4-6f3c6704c43f@arm.com>
References: 20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn,33de2bce-50bc-4855-83e4-6f3c6704c43f@arm.com
Date: Thu, 3 Dec 2026 21:05:00 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <dev.jain@arm.com>
Cc: <akpm@linux-foundation.org>, <urezki@gmail.com>, <linux-mm@kvack.org>,
        <baoquan.he@linux.dev>, <zhang.run@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbW0vdm1hbGxvYzogc2tpcCBjbGVhcmluZyBwYWdlIGFycmF5IGluIHZmcmVlKCk=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3D4vjF079321
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 21:05:06 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116902.000/4jgFGV23l3z7QqdT
X-Stat-Signature: 6ohicao8rupunksjmqdbnnjeaowq4cnb
X-Rspamd-Queue-Id: 08CA940006
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,CTE_8BIT_MISMATCH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796303111-956456
X-HE-Meta: U2FsdGVkX19s8n7LCqKO+KO5h4JIHD8AU6f+rkk7anT9yYSslZFjwrEUIpF9kAL2SndciSh8S+NoTGKZFdWl9yKQFsBQYCSPljgRv75xbPM3T/WgBu/wG8neLNp9R9HFOBwrW4GvgI797mC7tXnx0PfvF5wUZLp1sr96WyiME+d6LCtO3IMPb0Tx2YQ6Q/Cn5NNCmm06w0hmo3JVze6zEVfSJiWpFp/h2QnMxSlKl6dCsttep4FYK7lgy4ADYj3dHK5h3Sgu1SmE5o+uFLv6XmhIvSHKi34OXR2ltAIwCnijAJOb46/FfCwF6PMI+yfiaUxT1onJrwQHgUda1VzhgoKsbIz/NRttWSMJtDpDBvOHqlpVUY2kmBnx8sZT17LP5XQjFHQKqGwJjsaboC7rB1ZEtHNL8u1qokscQTU/b4/q/K9efjpr8vxGPqPAhauff91rqIgVJ5tOdWn1qvODht083c4KNANVafzVTLEIeON4neIdiwC4EcmCDwmunfJMpjlnj3c4gCDa/2Rnco4MQLVSm1hOys94pH+gRafzsv+/t6Z4DyCezC79+peoOzqubE/Rlt5wBtcdOTiR7JMHAip+0C8YUCjui7FjVjTwVzOSGweCKJl6m0BjqmxuJvaDiEwrkxFg5lfTS42msIO48Bu30mE+GZWSazvmn9UUfsr0pI6Fhh69BZ9d+v7lX4CAu7hfpkl/1DujUCXHNxoZhr7pJTlnrTdxakMe7Gqk72PTznISSNzGeg3JAMu5+IPClh9tmfoHdLsnr0xDe4pnJ1kC0e0qQNy7PGYfrM19SGOIfvs5s46f+oxRha0wHQZSq/aRRYpq7ypLAfQJs8SN+KlX5EHevEjFADN+nCH8TOW05U3pqsvn1cB3KLAldsX/TrNpZmWlBj98uC6RpbDC4So0AMDOsPGCiAFNMSdehbCK89/HlWs3F/2G+aeOi5BysuWffrZqGZp+PsairbR
 ldlUNGci
 ffQsLUIJw2X7Vir+Rtc0abgqoDYIZ9SWhFd8WHWsVvu+HplW9cm76Y85QkUi9uMarz2Un5rIKAXiD09yJwxdv6lU46NZ6O9/KzHoGre9n0wZbo9oM/6+CKhapAhJM7rWc99Hixlb7z7oWhiji96dlsxR1El8iEUzPjPawhdKhPn4MJxl++pQCqDE1r7l47/vo5sJPn5wEOUgr6BhXDZ4PR0SSV6Ry10ODalyUhPcti1ErOp1DBjKemyuZClF6L3T79XogJWS4xOIRtd1S2NFrP7+0nd+f4Q4ot4wZBpOnGmQPJKoHsmctTre0eH7vu9SrZZi0Nb8L+qsxEUT18yO2U0n+NalS+HvzKK7OJuC6o4jdfCnzV+bTFseLRYTWBa7gNW6HYIP4CN+y9AB/XiAGZwOyXMcPNdZTp+yUUA7HX2OYqLaxnA5Y7Tq2bUHhxvtnssW7gvJuWuR4xzGkDTD0sDfDPe+296cTCUP1rxFbattv9xZgLTuAtcNGhXvt3Vp2rArYU77f833TGESaju4vfCvayHtI5JmkrskE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On 03/12/26 2:25 pm, hu.shengming@zte.com.cn wrote:
> > From: Shengming Hu <hu.shengming@zte.com.cn>
> > 
> > vm_area_free_pages() clears freed entries in vm->pages[].
> > This is needed by vrealloc() shrink, which retains the array,
> > but not by vfree(), which immediately releases it with kvfree().
> > 
> > Add a clear_pages parameter to skip clearing when the page
> > array will be freed. Pass false from vfree() and true
> > from vrealloc() shrink.
> > 
> > On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> > unnecessary writes when freeing a 1 GiB vmalloc allocation.
> > 
> You could run test_vmalloc.c and check whether you get an
> improvement. I expect you get it because that benchmark is
> very sensitive.

Thanks for the suggestion. I ran test_vmalloc.c.

The vfree time is reduced by about 2%, corresponding to
roughly 1.5-1.7% of the entire fix_size_alloc_test loop.

Test setup: x86-64 KVM guest, 8 vCPUs, 4 GiB RAM,
running next-20261123. The test used a 1 GiB allocation
with 50 loops and 10 repetitions.

A two-boot A/B comparison was too noisy (3-5% variation).
Instead, I used a temporary debugfs knob (not part of the
patch) to switch clearing at runtime and ran five ABAB
pairs within a single boot, after one warm-up run.

The following numbers are averages over five runs for
each setting. Each run consisted of 10 repeats × 50 loops.

                             clear=1     clear=0     delta
vfree, per call              7.394 ms    7.240 ms    -2.1%
vmalloc, per call            3.444 ms    3.417 ms    -0.8%
per repeat (avg)             541.9 ms    532.8 ms    -1.7%

All five clear=1 runs were slower than all five clear=0
runs, confirming a consistent improvement.

--
With Best Regards,
Shengming

