Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA4E3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bCB06giY
Received: by kanga.kvack.org (Postfix)
	id F34156B05C2; Tue,  8 Dec 2026 01:10:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE49F6B05C3; Tue,  8 Dec 2026 01:10:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E22196B05C4; Tue,  8 Dec 2026 01:10:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C2FD56B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:10:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AFBF9C08FD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:10:24 +0000 (UTC)
X-FDA: 85519791168.02.0F50755
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	by imf25.hostedemail.com (Postfix) with ESMTP id 721ABA000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:10:22 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bCB06giY;
	spf=pass (imf25.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796710223;
	b=WDFesCpILVnXtkO+FPpwpliogfY6mHLPtDcwai+BMr7q4c0CaHCMUl2YNr/aamBlwO2kpr
	OCc4Z/ZTcHXDXONEPHmZxlg09FyvT6C+VGRBRBfHyLzIr7Dr22zO84WuKzBAoTSM9rG8eA
	VZLQ2p2ehM+bTsVWO1EY2QxN2RdFk7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hjIbe/IJBTDdllFkLAuq4Twn1wzUpNQlpheTW/AMTaY=;
	b=A+DFfvzdf+9W/i+LKkGQhJo8PqqfHFfsZuYK+8uSsCJU6XG9VJJaB3lFSKYa3eQhuhugaz
	KypdtN4oe9YsvERUoZ9My8vMcUJs2/mtifX5aYXSmbYQGAbAhm4KVLk1wXL9b6wmLrygRW
	tYgHTevVMXWYcOZhzIHXjkUoYjeltKM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bCB06giY;
	spf=pass (imf25.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Qa/55PsUxB1Jg35zrocwbvkbxvLRPr5kO8INFdjGCN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796710220; v=1; x=1797315020;
 b=bCB06giYUMrY3KhxCyyw7TXj3FQ1EZSf/IR/bHj6yYlcFUbwMwQ9AG+2aEqh5gV3/Ew7bHrT
 OlAiZYazP1XoO+Y5KBQIpZL9Zj5FhWZeyc2SJXhAgIDU/xQQR2OInyR77mpQLeyJ2MwI1bhlLMH
 SAWdCpN1is/Y0QaPJBGNlrZI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6fa1d2b0d674cab1;
	Tue, 08 Dec 2026 06:10:19 +0000
X-Mizu-Trace-ID: 6fa1d2b0d674cab1
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Date: Tue, 8 Dec 2026 14:10:03 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Hillf Danton <hillf.zj@alibaba-inc.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 linux-mm@kvack.org,
 Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <36BEBEA8-284C-47FF-B7F8-25856CE74395@linux.dev>
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 721ABA000A
X-Rspam-User:
X-Stat-Signature: 578cztzhbdzgatns9soyt3ibzb57xbxo
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796710222-979888
X-HE-Meta: U2FsdGVkX18wpYBhG341r3TZOnjgKtCTtx2SDR9dpS/3xLiLswD5/R5J8ZjfFYVCYCDDWAGHgv6znRU3AiegmGTkSZE87k2Qtko6ljD4OjtQ06RdYIOTchGXcYjpIAHBIwUKuWzfpStJkJ8+lUMQmMnMjIC0E6oLbBG+KU/u25pMepCAlfNZW71F5h9vJn+FovbONj6mD0u+ygQjJt7WaIBY9peDHOpMQNpD95tsj1KLaMWORBR4pQW+JXdsqw8IJbDsVksAFgo9Q1/5UWbTBsL++Q2cG9grE+FkFOujcubGfFOuu7jijpihhVA9b3gVgddTaZwETMtK37egJVC/U8eOEkKhs1Q+Oe6eRVh2SaDxxgySUbMidV4MuyFiPZD9kmrVgOPry7oWdzMJeYCammgKMaH3/Tcqy9vWzJWbnKf9lVOm45fGdGyk3anfju6b41++YpFdzslO/facu1cUimJJtUvMBMoae2VRYxjPry9VWYNa92aS0m7An4hnlHtwoTLU1SRufuNO1z6L3ccH3YJPo20Nrk71+zsKte4f36QMPionjfxSO+81VlPYXDsyw7YAguZdqlsX25fSCRHA6bFmQY+ViC6VxHP1nTKZk5490SsWGFWCe+k8FsoPbHIYRg8sXvCCpHm4MdZf//5Lzu6B/Qq38Lahu9lVH3lUqyFn9DTjcffUNYgqKbNOvZQtxcHgtTCmNzJKQGUO9EhLVVQ41tZ3LAvKF2PzJtveP9r2gUSFZ9LbCx12wokMwoHr6tFjtjcP03V+cijWoJhYFcxAwgCSM52aSbhxIhSQHn4F+feEcji1dZowrpdlN0448yuAjiJ4/e3MBlkzb7SpYu+6h4LTcR+zdY8N37eOX9Kj6fBm9B4/ltBkmoUUPrcvuZUgifIkzCv4mHA00GIpvUCbRKlsm/Y1N39D0FkERW9QT7mD5L/lAm4+NjtEognvSM3YlVO29pjxXzb5Cke
 EeNbtXgf
 hLIJ8LAnyV+YO5UAOkr1S0CEMOxy2pemE/7Kzm/jnPOTCd5LSHekR8MeThJ6xgk541mekYSEBpmbkmIg7TkeU2Eo7C3wzTPe20kSqp+7zxmVOzAt9QF78xuwLy9CliL8Y0bPt7YcAmCUKZrwRa1DkabyYodntb+vFIMWpHYnpr+GKsZ8GusDQD7Nrz8C+LXu656YWlaTBPadkXfzZvLfa5C66s7W+svP6ARIzT9KaIPhgtv4Fb6T9XGUOC6BvTEOLCdguGuB6ul9JqSzCNhsOQ0r2MlnK4qcNiqIVk0jLXCDrhH2Fuq+C/nN3RPC5qBFQaC/jZdutDtXijhvjnfo+lrrvo8ibSeeyRwmkmnssMZwmDb8Rioz1k3m8JBtc+hxfHFOjy5mJ42P1quFoNy4d39ym2Ek2nvxa8e1l4T5FoN8rvOZRMfukFG+MUsMVoyTeJNcGW2HxJYA9Dr1R6pfCQTznmCGHlJKilVaCk68lu5K3MNG/5gnTJdRxEZkJv+uck/sLJhdCT1KxSRvUveCHMfgDU+3bNrDJkgkGfi8Qwpz6NHd3V/q+h9bj3WPZAswT5URyyJkxw9klNWauoUo1F8pjUldcuuimYME8Fsi6ow1w4BBIQQt6ePtJ51f8Kgf07jxrw/Z55NUY3WsYHIVQ7X6Ajg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 12:43, Hongfu Li <hongfu.li@linux.dev> wrote:
> 
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
> breaks out of the allocation loop: the post-loop metadata update still
> runs, so i_size is grown to offset + len and ctime is bumped even though
> that part of the range was never allocated. Faulting in the unbacked
> range afterwards can fail with SIGBUS under memory pressure while the
> file claims to be allocated.
> 
> Take the error path instead, leaving the metadata update to the case
> where the loop ran to completion.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


