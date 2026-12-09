Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33A8B606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PHMyH+GC
Received: by kanga.kvack.org (Postfix)
	id 09DA16B00EF; Tue,  8 Dec 2026 21:19:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 074DA6B05B1; Tue,  8 Dec 2026 21:19:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFB0A6B05B2; Tue,  8 Dec 2026 21:19:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CB0CB6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:19:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 52FF7A0289
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:19:39 +0000 (UTC)
X-FDA: 85522838478.24.623C67C
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1340940009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:19:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PHMyH+GC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796782777;
	b=PvHG2AHHzexor2gaz3x/LKX3XOKcv9XKYZup6J7V8oP5DL6URd11/wXuk2maa2L9r0QAAD
	phvDl4xHjaBedZsegC5eT66mJt9OkmjoY/FPE8EO/nriQQGsNeP/pqLVYkta65iKeDGssm
	Xnq2aqU8rxJP4wXu/G4G1NqgBy4Ehek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796782777;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oHxt+/iMdb4TYd4fSGWgYyAFKwKaiC0Av0yn0A8mvR0=;
	b=jRleGHpIWcUEmHw9oillNwUHUYsbddMjwFZGDDm1DP6LfSah0bjNJ/zwuxPZWfcZhP3Av1
	DspThw7IseNuSRHIPUMEqjb1mBKKkhXyHADWulatDpjSi38RIKMWMmOoMtzUAA8GUAQRCl
	A+2zo+ZDg2ijLiTgTohdRUxohhQGwTY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PHMyH+GC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BVtQs93H9/P1Lp3ZGJngEROqFx1mP8dSsz4cMi8dMvc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782775; v=1; x=1797387575;
 b=PHMyH+GCFvUPa4ZHLbN5woJWXoS4IgM+IW9DsdAq05TJ2jXukEEBSvwx6Z6vgKKPiasUjm1q
 oyeq9dmg5AbqfmMcpHuijxRSpm146qqe7SGnka0CY2sco5OChPNicF8ZZXHXywk8JHZRo147Hx7
 DcdMIw04qfUl2xRPrAbpbtfM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 94ca10c5ce7f3c9c;
	Wed, 09 Dec 2026 02:19:35 +0000
X-Mizu-Trace-ID: 94ca10c5ce7f3c9c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:20 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <C4CC9B4A-5EB0-486C-B8CA-8B82EFB3112B@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8zk3oietwfz58fici9dfgk7yfc5897fg
X-Rspamd-Queue-Id: 1340940009
X-HE-Tag: 1796782776-292772
X-HE-Meta: U2FsdGVkX18RuWm2Ytxbtg+Gu9Y4q56WNZ9amNYDxKF4kCvOqC7ISUn6v4R/c21fB5ggGBjtTBivBbmxSUmSuTUdxP27QVNwKn34V4Wft5an0LXXy6gz3waeshOgosL4CTehqFbiqnObQFUB6+3u2kAn2vkV91ki97XoKXntjmdEpzzWCv8cCafdL2Eq3sTSOQP7AFFTHxq62xprfEuZgME3oQYXW0hRlhl+VnIEJMJtruOytaGPlruZh56j11EDVMSkcC0cgsKYrFalCEn5wSCct/gJGmdwDa5M1DbUd4M4vfyp7DupI1dTlwQEVtdHJuxCJXOWfS/3q0NfAFkZPw9lI50mpkn037J2Yb3B9rcVPKYkkYunwu5js499CJFnXhEHHQ7e4a7L3c1ynwBxvjQ994IoDOY9CM2O1Vtl5nUmKfD1DUv5yQt4YcIGgK3ggEBQ2MtnoCd9CviWKKJvHgfQPOAkbF86uz9WoqyJsRWAk6E6VqeeQDod6WAfmJaeDXTNFVohMZ4OrgctNUg3fCLFVUG035PdFoNPBoAUPIoUCXQrJHAKSIa4f+iCAaW0uh/bD0HRH2JtcJ56H0Ta0ACzWeKh+/LQATOj92uOZ85IEdqpv8A6xgIEjMLt9Zve+XHlGwPCvB80A7uW5CG3wB179W6lPokCyUoPGS3AAyOUHP4GCmomusCAkd0o/E7CDDoIM7fm+xi8657+ky5ZTVRvsaMTtMYMTK+cYB2A7pLCSpOBSGjDMqBNHSKUZy9lfwkY7rxO4XbZgGEpXNIc2Tbb1e8TQw8UG0Vpm20ivXD+zXSmmFJAlBXuYJfzy1wxpGX/aKUFHYQKctvkeYf3QKmfrJKsrMBlOcyaJ+14IP1fpwVFJ+XAwB/9kUejjdpknD3UuOyubv8TW1vR27+e/Hjy5doyBfrz4bjwBh+igHvZSNV9Tok4t7CNfBxWQpnl7kwKWKhH1v6iN3NAzCi
 /7MUby/a
 plXC5/hZ0mquGEhTsPxyKUbXCWTjucdrY1Yj6WDDimX2fiOYjtDmUAq2YIMq7IvNN3TYC9hcxg4CtbbSFONj+96mHjVGGkTy+oT3pDQe4c6ZskEyMVkpWXfrR0aBZ+lnYLm5A+YqBrTJ08Kx5Sp+z4CjA6h/O2v3yNiKhdeCfmfPSgfpCgDWvtxm00P3ooe0aFV5PCEp45TQcLRjji4K9LcrorGNE/v66i9PGb9VIv/xHMO0pzt9JLOzeUZBsPBpCFjmssopg4OhBXqe0g3nP8K7mUeACjXU6lv3486GtCKP7b2sVlYNm8RxXD/8zXXYsdQ+Xc0IcVGzv1IZqH3mIOUilkwuSBmE6Fwd6FWFRiGxAUBOHNxzrrwosCx+m+IsiqM/GbQ8flvPB2t9+9gB1kCjsMgmV5GOfzClYVMQASYu4RIYMdXjfdIazeTuoxaQJTnVRBCsWBcf8rMFUSbm50LA65fNf+i6JG011hD6vokMRX4rJJpodvC/jrlVTZ6dbNpoCnbNc4dGqSjAIFL0dF4tiBmyRxynDDWzMDVauz2Ky8a7FHv61T+B7NUvpawF2L1uO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 06:25, Yosry Ahmed <yosry@kernel.org> wrote:
> 
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

