Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48330606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 01:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ti/HOC5U
Received: by kanga.kvack.org (Postfix)
	id 98A6D6B05B0; Tue, 29 Dec 2026 20:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93B906B05B1; Tue, 29 Dec 2026 20:19:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 852166B05B2; Tue, 29 Dec 2026 20:19:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 20AD36B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:19:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7306F120AF1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:19:20 +0000 (UTC)
X-FDA: 85598891280.30.A0A3445
Received: from out-63.mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	by imf24.hostedemail.com (Postfix) with ESMTP id CB1AC180006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:19:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Ti/HOC5U";
	spf=pass (imf24.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798593558;
	b=t/+8rpVSkqE9X3RnZkPrgf9Mg9CfuK8ZVWqN+4tTmM9kH0Apl8Qk0bFhO6PyJDl9LHGt1n
	8nBlF+HIHxh3gCG+vytYKWRngdQJREFUh5q8oWkd0YFasOWYs+mAG++r7++VOMM+u8jcJo
	ZDd910KkkTg+I113sKf2eCCefoje+zU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798593558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=smm1UqxCTUgzYGVXTh8giHIrA5NqyxY+WsTXPUZhgi0=;
	b=NtYznC15CG9VgI5B/25JbC0hoxlSj8PVDIqWF01aTJUTwqlNZ7yH7uvhJviKDn8sKMiuzD
	elS4Vv3tt+l63RcqFShP1mkXmPJK9wpEHrAs7Jc5T2ovg5w/Qshb+4AbquHFm7SPlU0UUG
	Q2zGt/MxXGOso8Rum2MbcikW7n0n6Mk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Ti/HOC5U";
	spf=pass (imf24.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=VT6dgop8dG/xm/QEw9RJz9be+IYmvGoMqU/0+hdrfj0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798593554; v=1; x=1799198354;
 b=Ti/HOC5USUHpg+KD6XQohEp6QR0KlibSzBxQIbz2trksG8lEsXhFMS76DDX/TExB6IPsyVek
 kOGmtIxyUdBlR5T5HVW3GDWcNAYmKQh9OeXoJkRsd5XijHaubPk7CPUw6fAZNWIzrHZrxjXzbAm
 GGLXoGho6LJZiIeD3sorIvSM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 57a05989dae9b3e6;
	Wed, 30 Dec 2026 01:19:10 +0000
X-Mizu-Trace-ID: 57a05989dae9b3e6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 09:19:01 +0800
Message-Id: <20261230011901.1318728-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev> <20261227224653.0c5013ef4c3e02f3748ab255@linux-foundation.org> <20261229153410.abb34894482769f02d9bcef5@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CB1AC180006
X-Rspamd-Server: rspam03
X-Stat-Signature: wnbj7xwrwcoce6w84ig7h7oaoif9onjb
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798593556-701126
X-HE-Meta: U2FsdGVkX183nvlTVWb4x8WO3dhoue7qv1G9JXBoghzBvrgxT27HWN7ObQSeyLbLpnFNqeK0WIizq67GNuX49SMWhSg0DNwbnMaYslFgTGfvn9YWBOGERs1S2B5U8ch7mC/z7j6nr/mWTsgj6qE7yCtcsLQq3wbL7vGTUSFnlTHpOSN5EBiEVfNyaZuZSmsHL19/Ns8RTAxIq2oB7ucK5lPylgEtgcidbs8vxdTmexOrrOj8slxGAXdLK3/lvUP38wPzvHOrjz+slYK2See0V8PXOcBzmrE/h84wTqrrIQUaSuxZWuhjRNva+C2KTqUiK3Cb2Ui5QoBrb879MVrFKwn+0aTdwgUxjztNGbyQTyune2YEhKCl5w9K9+VPa8KgUtXLA4QrMYh36X6xRm0TBlbXoPbLMZXLu2UdYRVNcTUk7Yy0s8hguL0EWpt/kyyoLX9P2vlZi/DUfBqoqJgboFm4QhGVXxrVUC+zR2Xla6miCt+VkGSED0NjuQEghlvt6GCNva/RbTbEPhJPR8Ona2jrZxXzQhU1UEPSsPtIpqGlHQm2KJl/Oy9/QWi+HMoejwcezM/vUtFHFXxnBR1t/yN1fotbxo9YxGC2IaQzLL74k3rtR2BtxfIbW1H2fbVDhj4YOsm3wQOTWX5L/P62QGOZ0Av0zu7Jkq1NOXrfEq4asjAz6pwLcRSs1L6t8RnB7Ci9sN0vnUD6c85zSE1ZTW1pr5CjGYQ5bBWCix8nFWmouIgt4eE0j1pnrMmzn9rGsP88c9EKKFNZi/gAClYDuyCy/ghDdxNo7gwufptvz7TZnt5p6EiuqrznQMdfVYeRocDixcAX6P84/CFOvr3AVvIkVgbRmwYgVtY6Gew6BE3mAbbQy+MLg336Z5NAc4l5/qfc6mrT6EC50pYP9FBRJ4DGDtyA/jC7JW4CxmNnZ9c50WkXLi99Vr1rW8vJ5afDdrFnRIN/JhqWgZWUYc/
 Aloojqrk
 WyuA2oyJMuzbweietSSqJhIdMEMKclySLlQPXq7TKARCq9ZyNtGP5n2wFGF++A5Se5J/g4z0iDlL8Ywck8aCWqc3NVyJG2cbugG/KPdHsRFnEus5AjFnZl/FS/Ji1GTeR+ZbNNxm15kP8Ojh1RHvszrVfpiPDQ32U/+gG3Uom4E0ha3+ODahHrMVQDLAdLSacKCLv3qYZXZp+vK3TBPs87+058D+pPA7h8VBifKQK66z4WjFNwEgiQ3POiHj122FFKidOwcf8KtInXn6bA7Z/wjoTNX9g+jan5jcIvUfhtz6xncm4NxvVWmCom3HxRXDxHHn4+CwEa67prZCqaC67Sp7gwTNjtakTwrpRVZo49Qsw8aqyTfYXpEl/KTuEoCLLvKFLNQq6rc07VvxAVfmevp0DG0TF5ZOE1iSISByhbQxVNcLmxJDxD5NgcsmvMkhEDTUYzN0EXtWZmHmAvAbmGA5NH5KMCMGlliKZKOprZk3a77YtBaKjwyctuLMyKSMZMCFOaXlZgvGgbgNjcWhNPb0v7Cio/jmEfJug1XmnrhweZaED2NhFPPPylw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 15:34:10 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> And boy I agree with myself now!  I've done ~7 rounds on this and every
> damn thing I tried ended up regressing some other case during testing.

Thanks for spending that much time on it. I ran into the same thing.

> Qiliang, am I correct in believing that we've never adequately handled
> this access pattern?  That there's no known previous kernel which did
> this well?

For MADV_SEQUENTIAL, yes, as far as I have tested: it was already slow
on 6.17.

For MADV_HUGEPAGE, no, it worked until 7.2. The 2 GiB walk took 1.42 s
on a 6.17 distro kernel and 0.53 s on the parent of 0b9c0aeba938, with
read_ahead_kb 8192. That part is a regression.

Without madvise(), current mainline does fine: 0.6 to 0.9 s and 514 major
faults, because read-around also covers the pages below the fault.

[...]

> I'm presently trying to find an adequate solution which avoids adding a
> field to the vma to track corner-case readahead mmap access patterns
> and which avoids newly introducing page-table-peeking into readahead.

I tried something after your first mail that needs neither. When the 2 MiB
range above a MADV_HUGEPAGE miss is cached and the one below is not, read
the faulting folio, then the one below it in a separate call, and set
PG_readahead on the lower one. The fault that reaches the marker reads the
next folio down. Misses still count in mmap_miss as they do today, but a
backward walk hardly has any.

The walk then takes 0.38 s with 4 major faults. A mainline run earlier on
the same day and VM took 16.85 s.

It is not free either. With 8 forked processes reading a cached 2 GiB
file at random in a smaller memcg, it reads more than mainline (medians
of 10 runs, 20000 reads per process, measured on an earlier prototype of
the same idea):

  memcg   mainline (MB)   marker (MB)   change
  1536M             928           981    +5.7%
  1792M             729           840   +15.2%
  1920M             547           622   +13.6%

This comes from random misses that happen to have a cached range above
and an uncached one below, until mmap_miss stops them. I can send the
code if it is useful to you.

I have not run your patch yet.

On your first mail: two of the problems on that list are real in v2, so
please don't take it. In the forked random read case with a cold cache
and a 1792M memcg, mainline read 1430 MB on average and 1492 MB at most
over 100 runs, v2 2914 MB and 18604 MB. And with 8 threads walking
backwards, only 211 to 323 of 400 ranges were mapped with a PMD, against
361 to 400 on mainline.

I also have to correct my cover letter. I said that loaders copying large
files out of a mapping hit this. I have since tested memcpy() of a 2 GiB
file in chunks of 1 to 32 MiB, with 1 and 8 threads: mainline takes 0.3 to
0.4 s, because the copy only runs backwards within a chunk while the chunks
themselves move forwards. So far I have seen the slowdown only when a
whole file is walked backwards.

Thanks,
Qiliang

