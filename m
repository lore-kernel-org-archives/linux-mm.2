Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E18F606A68C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JQCEXThG
Received: by kanga.kvack.org (Postfix)
	id 9665A6B0648; Wed,  9 Dec 2026 21:46:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 917206B0649; Wed,  9 Dec 2026 21:46:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DF256B064A; Wed,  9 Dec 2026 21:46:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F8E16B0648
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:46:19 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9E71E8060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:46:18 +0000 (UTC)
X-FDA: 85526534436.25.45E9997
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	by imf06.hostedemail.com (Postfix) with ESMTP id 973C818000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:46:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JQCEXThG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.197 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870777;
	b=cmjBX3OhUBu8Q85CvZyy/lJWfeQY4Vcry9F8vc3RdRsVFOaaQcOnzZQH5O5gDM/2a+YFkd
	Lw0Ra06M7g2vcI5T1yQSofs/8m2UENczPky1vwAoIiJzugF1CgjhQWAARd5sAHD4fZ4+8l
	vpC2GSawLXUwNFqCY1rfY3BH6+2BrIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870777;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TywTenPDN3J1W0PFE6/Yd7R4NZR5RY2GKmZH3CqICBA=;
	b=pzd5bO2ARwpe3RH3+xRl/iEDJ7bYE60rIQcTt36SmubpXH3xTFASM9SiuEmjPJbo+q03j4
	WD3liCAcwz6LTFA7HSPBpTLEcQnO6/n8hrchudH51oEB1L8/kWm2i4Rfucpte4RLjs5aee
	v4UU8kD1LacgPZwcqnRD0kbwOjiKDgM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JQCEXThG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.197 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TywTenPDN3J1W0PFE6/Yd7R4NZR5RY2GKmZH3CqICBA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870775; v=1; x=1797475575;
 b=JQCEXThGeVsLkJC3RwGJa8jiiSAWPBVahC761URPAPs/ED6BN/FbYxP1/uN0B27Zr/sRP2QG
 x8wffjexXCOWaYpoMo+y+PqT8f2cs5HlUYBAz/cyIasmrTsLdxuDWpHUafGtxIFgr1yGqZtXGlD
 1+KP7rKZNx5MGZPhhjf9rghE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0c7e93e6afb7a318;
	Thu, 10 Dec 2026 02:46:14 +0000
X-Mizu-Trace-ID: 0c7e93e6afb7a318
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 4/4] selftests: cgroup: don't report success when socket()
 fails in tcp_client()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:45:28 +0800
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
Content-Transfer-Encoding: quoted-printable
Message-Id: <65F09175-3AE9-46F0-A8F9-CD05043402E8@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: cpru7s6fe7uot4wzki4gh18q73bxgqwz
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 973C818000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796870776-456381
X-HE-Meta: U2FsdGVkX1+/Q1FiZRpwfcvs+5OlJwEklFVPwGiQWkUTlHLD8fQpoXXIBLYLdLkCY3My8o3FmDG+x7A4noqL9qsByAJvQHmTxgXl/F+CJCMvWKaemjZFAN2DirXh5drsT8NLMIDwCgB8hYGO8wR+6So7E3WEyKjkU11WTiiUH56iMr62jpRuubLYOksmKmgQueIxuJ4TzEWLbz/ktrP+8U2x0qOF7FpokzK+vtDMhgLiTXN8IEUlLOutqFci+M/ln95/BPrVW3vXl88/Et8+rccfHN7MTkIUonV2rpgkG5zYHAZGpsMUnOLYgrVtUJyWcTf32fRCtdvA4ryJJA/LPzTGvIHccEda0ELFmIFR6E43q9zrlcNIBAYdp90zicY4cLpRPnn/EGRRJX/LehrtvRnXoZcSAZEhVmCuVMnZqvSF7zIboqIuZr7MLrTzNsWCzS9lh63jgEnVc4IAEy6rlr6e/tgEm/IgPNnMUUNtBHiuc92KEEIyL8UONkyaVSPuRnT48ftITruozvzMcEfn9qXcTfyQikEPZRmRiM8OXpiQdEI4uA4C0aErGys1Y9rm+cZFNT5dpyKwZWZVXol5/6iVkP9E4ZBSJrMMUVsQCTdSTvve2LYih1HzlhDBAVALsM8jGiQYt08F6GibhpVetHXIol0XAG6EJpnSPNY2msvCe3Bp6FHcABT+hSezOIiU9sEOPmNyk1Jkxa0f37deGTMbdaKJsw6pYP2LAnzouKSSop+kJUdsg9CcPiQDdYg2r6S9ALQnK4FngzfBv+b4SrMPFToTBCrffVxMuHfQd02174ZDbbTYICzTQUh84Ecg+luKOhWeXqBbNaeBi1AyXpDmglevuMi+9CMMHsbjNwR8RZ/d9hicRiqr0rZAxlG3EXCKHUfGTK7i6qOZoDaNsWJotQu4jmAuTB7Sl33mouJs6lU9UxwY8IxUFxMvMUhL1S8ylZIJjy7F0b8T8tu
 pX2ifHdg
 d6WiYbrV3RU9v6B/tQpZfQ0/vdTGJ1NjYBBOmgqg7jqPcrubGc5YnNkBOqm70cSn+WVv9DEDD7SOOFs7Wf779wLsppW2FCc8U5zCXlgilk9lQGHX27SEoXWKXzOXi+l0d5Ochl9uYp+wiZ/F1Gxr0afCW7XHc+Xn6ZoOQjS7PVp8Xe4KJiWTGrsO5QWrmo1skISob+Qexk3bXkyv8uoxOx2JDoz0KTC7yREal9jwLl6GO5Ko/4XvAVyKy1+7geI7Egzu/UYAiwdlR+DN/u+DIWlDEhgKcmH1C1PZ01xM2L9kGiIdrt9akVOZ3up24T21OrHYXy9TMBeL1VRo1POo13JVWbwQiWcpEk2XXAnoP5fkUgNev3sS49+cPpzgsgYKZPZxh8TxUMzrZP2w+4hZeW9qr2hU6I7ujMh1wD7ol4XAE1fRTmMU+036Oe+aO1MF+8JLDk33M2SLyeb+BzRz04ybHD5j1KWJFgMq+E36rqw9CsyKLwzIV+kfyu+uZANBQhIhRv1y1ERWgoVltQerNzBnf1UpMMrC6A4txqV23vgKWWPlnjsy66x7wHGIZKxvEC7ux
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
> tcp_client() continues with socket(). If socket() then fails, the
> function jumps to free_ainfo and returns that value, so a failed
> connection attempt is reported as KSFT_PASS. test_memcg_sock() then
> trusts the result and calls waitpid() on a server that is still =
blocked
> in accept(), which hangs the test indefinitely.
>=20
> Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
> socket() failure is no longer reported as success.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


