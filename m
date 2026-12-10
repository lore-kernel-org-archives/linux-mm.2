Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 632DF606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PUGl5aZ/
Received: by kanga.kvack.org (Postfix)
	id 8EABB6B063E; Wed,  9 Dec 2026 21:43:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C3276B063F; Wed,  9 Dec 2026 21:43:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FF2E6B0640; Wed,  9 Dec 2026 21:43:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 641536B063E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:43:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EF173A8176
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:43:31 +0000 (UTC)
X-FDA: 85526527422.15.5176B93
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id BDEB520008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:43:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PUGl5aZ/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870610;
	b=jGS920O3EP/mThcJk9UCWyzwtfcK9W/n1GyNkC/PKJxk8x0LZhfH52esYasjD2jBYXwtdB
	KXM9uIq5WYaYx5EHmCbJoEawZOGUR/3SH8eAEEpwE5zHvySqZ+9/2JzFjEVAfIWH3GagVP
	Tm2ArebM4P3OUceP0UjF6UwVyI30lj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L/6PJ5C3+mhyWBx2FWaQ3OEcoodmUjDbW0QKAOVRkKU=;
	b=MCJCMyEu91LBlltpYHejXPWXLMuqKeH75vRMyert9KGnpCbXXCx9CR0iMv5jHpdShObzvx
	aeR23xrxvz+hFEezneUkEGKeuxRpBgQ18RyGw1anT+8RW+URVMgdPjAzNUSJNZA1xoJOQd
	cXY/5ByQreumqp6fTkUZYv5m4kjktF4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PUGl5aZ/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.49 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yNeAxiO2UdQ6Znkoul6FpZJAIv2KRvJLRMhITgRMJQU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870608; v=1; x=1797475408;
 b=PUGl5aZ/NyrJMICr8LLF5XSeT0Cqm4aA+kB6TJhiHbFUUKBiolv3GIL34ZzEA1ODfsn4PfSF
 wCrgRVa9jQiprtcwKfH+et6y26NDGH59z89Fp3M8mxbpOltdFzGETJZfrfXYl7f9AffCZ+raRPJ
 NuI/yCIZpSQcp/DtHPPkCDEM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f38101f2f8d447ff;
	Thu, 10 Dec 2026 02:43:28 +0000
X-Mizu-Trace-ID: f38101f2f8d447ff
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] selftests: cgroup: fix unsigned comparison in the 50M
 charge checks
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:43:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <3A5B0C30-DE3B-46A7-AE43-6574D31EC8F7@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: sqm9nmchkukwpz7y1dzdt44xn9sygg9t
X-Rspamd-Queue-Id: BDEB520008
X-HE-Tag: 1796870609-698922
X-HE-Meta: U2FsdGVkX1/bDhoaeWZvouNs1o1WBh9dhPOBX3RFDV+FKYwHNFyNhiCwAs8PaCO86OJrRXQYPnw82MwVAFGZGCSeBQJ67d8o/Q59/xmofxDGuuqUbOPLTlnisLMvNoIlI20me3XhCLJvEJsUiUqulwpd7tx/1mnD1KjjiP1LpgNfkcn9q8YrOXHdyC5XaA75LWM1nxBsICkDHlSZ+hb3jaK9dc0npINvr7eYPXwwos/GQRi+zoVb15zKVfc/FxXFARa9ITbkvMKYJo86+f/naX5cuO1QLz3pW500RbSUeOw0aR1ooCF5DXfPFWIPEIApUOqt4nX8qxxUlBikQsEsAZC92miYVc74047X1AzAlz2Qu0o+0hDQHU+kWHx168dDIx+jyidrJVYmP+ZaG/lf/rRmRrXJgY487QUh2HFOo1To/7fHMy4JYM2/VLnofaP6JPcClsQ1DWiM2qV3jJfRyWF/c/YI7DJ8cqAunb289kZwgRysjpmESWlG+iX6AHo7VYzShMs5pguK4PxqRBAC+KoacOXJpbWoTvi+NaWdsTXO89ZCFbhL2Dly9aZoAgZfe0GIZvj/9VV+9HtZXRgIAxAD99Cu6L/RnDAvr92g3yhvLoIWx2wzf/4q4P1eQIAa/085YLLzrMNRhItK3A6S8R8Nj4gXLsTicW+Mmfm4IM695IFIblAG4X4v583tH5o0XKE1aEAVYk1JmD+g7JiS8oOQ2PCyHT1xi9K3oD07eKnnnAIYCtRk4ZR1Yche8rlNlf4H2fO8K5/s9ZX2vIsJHR5k9xh/3Z6U19lO9Aqcq6y+2+MZE8/6D/V5IROoHl9+YSIYCFIRSkHSHtY3KNJqz4Y2WmYueHliulHJQZwyVhqV0GoFjlsE94axFjHHd8r09tTl5JbK3y9kXKAIRnz264cNc9Y0FKc86trrnK2gnTXRr//Zb/4uBl6yy5fFi/7Cm1G38Qz7jJz/13E2KDv
 wRKqJngU
 +01OLte/0WT7ygXNs//Y8yWP2gxoiK9pljGDOqAK2CVnOt684ZXcsiGhRdptq6g8NLS+EOGAn0GHaYENBZehhNrT70NUDEzf7PbjcHxnkrgHw80i5AAC0zPwpKdC/dWmIAqqBrmctumuHOWDt7rkd8GoekLSQHcSikBf4coRJxgl/tpdT5WGfZJsbiwdVtNZwtQgV/s/h91NM1PLkAGz5bPtwhKEDjoWtBCQVLNPa6jJ784nmYKI5EKmFMcbcTvNJQkrjlJU8K3nNcbtxKtNvLSZuYckfYXrQMw042s1eSL4nSyIKYsvdCdodutsjBudGmkhOnpFqtoCnzp+CzBPy0/dq3SZgf1R8vGbc9Ld75N68MYbeynAQcujGCKMqL7B9kCJ0C+7hOz4bOoDuhI2YrAIviJL9lRRK8N+fP5Szo53M3SIjb6VRzubj83U4vWULG4MfHKjehEirqYrpeyVWGIRvNNTYT3XbwqPH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
> 
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
> signed long value returned by cg_read_long() against size, which is a
> size_t. The usual arithmetic conversions turn the comparison into an
> unsigned one, so a failed read (cg_read_long() returns -1) is promoted
> to ULONG_MAX and the "current < size" check is bypassed. The test then
> compares the charge against an invalid value and fails for the wrong
> reason.
> 
> Keep the comparison signed so a read error takes the cleanup path.
> 
> Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


