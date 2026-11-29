Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 915E2606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=OBnfW3VU
Received: by kanga.kvack.org (Postfix)
	id 818206B05B0; Sun, 29 Nov 2026 18:13:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CA196B05B1; Sun, 29 Nov 2026 18:13:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DF056B05B2; Sun, 29 Nov 2026 18:13:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 407356B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:13:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4EEB8160927
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:13:22 +0000 (UTC)
X-FDA: 85489709844.04.15FE779
Received: from outbound.mr.icloud.com (mr-2001a-snip4-11.eps.apple.com [57.103.68.13])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1DC4FA0011
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:13:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=OBnfW3VU;
	dmarc=pass (policy=quarantine) header.from=amir.fyi;
	spf=pass (imf25.hostedemail.com: domain of me@amir.fyi designates 57.103.68.13 as permitted sender) smtp.mailfrom=me@amir.fyi
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795994000;
	b=TKpmhI8NY5NyoANHMy81gZ/CeEkDe0JT3iEyk0kP/H1Cof+HVR62TIVltFtleDHagC+1by
	58SB9uOH8gBYF+uxieztyV2KQzCIohvMhMdVRVzR6FeNAJF5hjtD4crPUafJ/ix5i5VEKK
	Njg8LmfCC6m0rBuBC85XinjTXBgbCqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795994000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PlVDMRYnko6EBqmJVQHi1N6UTXD5bzeKWbBbK/6p7Xw=;
	b=eRfYXvaEvVpdQF2daq0sm0la82/D0uzbFY7UXRECM3vmpZxu3nEOkCD2qbIgndF7FXDxf2
	oqUGtJxLT5KGLUfNIvn/PTnu6RCUdh4LYChIqy+TNGoyJ5u8XCPQ9Ix2oqj5DgNsJq9DVm
	VQ08vlpNNBBgrS1ggYCGxRe9AKCEYxs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amir.fyi header.s=sig1 header.b=OBnfW3VU;
	dmarc=pass (policy=quarantine) header.from=amir.fyi;
	spf=pass (imf25.hostedemail.com: domain of me@amir.fyi designates 57.103.68.13 as permitted sender) smtp.mailfrom=me@amir.fyi
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPS id C896618003E3;
	Sun, 29 Nov 2026 23:13:16 +0000 (UTC)
X-ICL-RepId: 01a22995-8dc1-7c14-a5e6-a7532f958c40
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1795993999; x=1827529999; bh=PlVDMRYnko6EBqmJVQHi1N6UTXD5bzeKWbBbK/6p7Xw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=OBnfW3VUgYhEKfVj4odI4P+YWacImTpXcrrj5Iysc/VQR1zM9AkOzG4x2g8ELbZ3shFledhG5J+grXJChVZ4Kb1jGKeqgP6ygKsSLtCzAP9WPDXuI5mlScOhwH8SIEVJV2l84kgY+2ezo2XbLyQHjPYg2MoXBKunS75QNjfHcWjEJmABpINWu6t7iucIl8Xox6Du+hJV3x3jmWDqTG9WA2GNiyGawPjbNoeg0A/Jv+sgkqNEuoS8Jgb6aB4UElITSgVb/MlA6zptHvfRwIh7xNgFMbrGjpypa+nMsa99yen7hJvX0N71d7PbnwVDpndh3v1xh+MOR4DGpAXqJZeopQ==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPSA id D492218001BF;
	Sun, 29 Nov 2026 23:13:14 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: rppt@kernel.org
Cc: akpm@linux-foundation.org,
	edumazet@kernel.org,
	davem@davemloft.net,
	brauner@kernel.org,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Sun, 29 Nov 2026 23:13:12 +0000
Message-ID: <20261129231312.1442788-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <awgtymEawotNXV8f@kernel.org>
References: <awgtymEawotNXV8f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: L5hJFUsnq3FLU3Bd3ZKKfxkKE5l7olwS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5MiBTYWx0ZWRfX/ihe3HWJ8txA
 ov7mstOVQfOLtS7pneMu1JT+UCqBF9ODVPtUZEv6UWvd5XGJc7QKouDh2x4qn0ZyhUSoNOS97Hu
 rSlLjWKZR/k41cz6L79cGfKq5RTAWa++GtqwT1n7WTFsxMBDu5Iz63dKnr6Fyepbf8l7mYaaAN9
 zHY2SM+AGZa9ifNA0wfoj3FQEBkbuItUsbkeDdmQMY4z3gTGmtP3ReU86PuFtF0kptLEDi3kWB0
 36NExGzPemeSZueXv69JOMPJ3iBNjxu1m7QmBwTsFYxqlsV+CLuOnmVZd6gp0kD224Z+oXdWZX2
 mBvbp06ox3kGi5Gpz2stlgW3oAfQn9S/T9p/qPkUEOHWYT7od6Dj6MJabHbAu0=
X-Authority-Info-Out: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b0cb18d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=wr3UKCLlmGLio-K0T5Oz:22 a=0FTeTjWnpOpfqnUf2qkA:9
X-Proofpoint-GUID: L5hJFUsnq3FLU3Bd3ZKKfxkKE5l7olwS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5MiBTYWx0ZWRfX8IGScN72+RF0
 /56nJtuq/WZkfobdnT3GW0HpsQdWRbi5rv6Wjcj/q/ATT8g8tiWO04eZSY+JU2jmS8GIULpH3+p
 giNH7Q6LxYP3mt0fK/zsqhmr0RVzeY4=
X-JNJ: AAAAAAABjq0vkFzlOuGuwWdpD4ljxsTLBWfQRjZTa8Bl9nm9BF1p22WmsYIeLW+A5Vtu0i
 VIYViIqCu06Zn5vW8/AA/w5is8yTlAL5j++AUE7qgYmhWIO6BIwgXjE4s3m8DxMvXlM3O5
 t9Mh/Hm16rACRmEU49RZbht05zxke8Hn7DKP0Yw0mA5r2N/6/HI3+APeDVHIaNUMpGowau
 aL8/boCncZjc8PuXJjSU8BQEKGjeIGBjFzu863wESFbLXnwlzZ3y6vVjHWZxyLqjJBJJ0t
 i3X3lczmp3+5xCKA4UYNcKb1CbYcBAS7YY1ZCfaP+GlJUfcB0zliotjOuOdimQaJROWj3e
 ixlrAjj5TA3qoDEgBxQIlJFsXqvyag3mmqmvsfwrRf2LihQqPVE3ZalxDn5KE+CxFZvs1Q
 V+iTHjyM/EPA8YAPWaqFGJOz4WRVhUsGgQJgqQubp62sfmcFfCvQpOlB9wuEMCRVdYbafr
 4SG3cSyw7rXL2PUouDGf+K/HBZznfy0QQEsQ1ZPPTy6btFlJmJBL2LAh2EO5rBLF+L5ebv
 QnZ/Iq98FVrPNebIBDeIojkIVkMGw95kKOtnYqQWGYI/i10zqNnP27UlyuFHnG8vXgkf9w
 X7SJaUXuK6m3EFUHmD8/qTCy1+paZQKPo9DQF1k6arQNb0S0SZcWG7y4mOK2tQKKtuUwdl
 86Yhwnr30hj8UEKMvo1Kp+N5zSXlZOUMclGkBygOgR5NlXh6N/8egbnlSlLwsLVithEFhj
 TCArgBrkh8VBJY11cvsQ7PhKLb37p6CTmJH0f8Qg9z+aH3SMFYL/V2nZDwjckMAcEszqvI
 aphzPVzisrhT0uwYB8OUEuEXvB/AeFN8IBpDCGNUSLZFKPy67VUWxWyp+8RDJXopJ1Zmmp
 UPzCaz1UGhnHrazzyZsvEs1KcQjOtnxaCjBIqJW9MBYAEVvDvfCIrnRuvgjaayWpYNH+qQ
 PdXdEpv7c0ujbm7srYuCeBM5DKZ4u1iOprWmKd4j9SKAlow12YM0Ey9+5ixtwTyjRQGe0d
 WqKMq+9OBzfd/tvva83Vd2xbRbPNL15C4RDai8AuO5TxGz/WeMc1GvX9Uugy+wR5EuSYsd
 Ee84LrzjepfGWTsAefDPm6/QUyR8sw2h/aMX0xOBAZq+uYTK16nTJOsLPdjO+yHnR/+ZQR
 b3zmudb0VNncEJeXDAsea3GYdTYqtceR6xCWeQkt/wYAmQE+66bPn/NlDcMLKgBhON2MIr
 4ubqqSl0Gt6ikJHg+x4rQ/LnUqo1bKF7GsjKgP1y8hYpx9a3iggfFVeDbzXNxDE=
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1DC4FA0011
X-Rspam-User:
X-Stat-Signature: b4f5kpcukiqo8ybd17d3oyswexfw6787
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795993999-112467
X-HE-Meta: U2FsdGVkX1/ASuLUwcHL9w7MTXbq4nua6Qsjb0Di95kSnxa0Zs0/ixSfXmiauBqot4F0kyX1C/6LTZgSlk7XwcNtT9SQTszyMkOPfPJdq0xn7mDe6a1aXBd2I/FIgrCENkudW5gYxstCJgJCilK4Sz2bDwuYeTtwfJ2p1c+mEIASo/+i+Gp3Si8yfi8AmX6yPR0oJoDhLfHTXZVT4UqZFVX9KutS7mH4bPzU2eJ2R9k00UMsjH+GyIp4v9nUX4Glyk0r539TFyR78k2YuxACcSrKk/VdLHoowrYrvxXat2EUtNVGhIyHjVxPUNtf69RRgWGlkU2D4jqbgOfiLHSxvgFdPBURS63y/sCbwAGCULpYL86AWIO05IGF4rJaYb81B6kX0zj+CmCG4vP4XIasf5ZhQIPs4OEol8NhLYvBv6lVAbo4pj0W6Rs8jOwMSQFjCgC3+KYjXv+9qEedjgODnQqVTa7iYn1+4Gz8LbHKEkuFc9PiSR1BLc7krjDVz7Qdd6FSUSMALlC9L/yo60/kpv21DXaaIW5pflpXDcjIFsapmz0evCMPzbc9P47ouR85M2STaF6HX7FFbti7U4Jr4TXHzzlZ34Qta9MsdbQaEEli4o+uXxrYqx9qlbzGj1TH2mNgwOb338zCJHA2GUip6pGL+pHrkk64VWk+8+V8DZDfkNB/obYi84lWT3ScWlO5WPnLCJq6uGBaQWDf8MKJIH/TdHvOFph83xf4ptzYQpcOLtGAq9LAT74Im3qEhHvupxJerLOYLQaSjf4w8MQnh+UihNJeb6XmgpYZLGnD+e/4P7hTG7IZibaJrrew3yzSm+ZJ4n4NORaHVIVTIRpYH0M85NyXJ9TmFm0ZyydG1GIYstg5gH2HjZeUfHplNTz/iSvisWjlYnsZ5q/peVMVQm52XDlMCV5r/GwdD7AoDN8L9vl9MaARMguOSkqXlXonUXCmkjF28Rg2tLLItfX
 IAWFEt2k
 h/poet3QIhpVlQADWEkrIYgYXVfeSy/tnLSN6EPEObAUzqOZuKfdjR9NLmHYUastLznu4i4d+4zwZh55TOAiCOql2pWDLY+DACe9YlKqsR3ksB4jCdU7Ivz90cc6u/DfIraqJRrfEDZsX/bCevHjSXyDpUkKX0ZzI+5LEazbPRTamC6tz2jZ6ZNu2b7vcaiBqdJPsuqSDjYwK6wERzG3stPYa9nq+dZacLFLrQlgeFql5EKH/3GUeahGF433W2Coj/U8jSfqlfBSyVW5p4a1vCdeDv2+cAst9ybYc43/Zo9tJY0xbduZPXIC67QlRPD0iC6inZLP8g5kkVYo68rrgJWqYGWa0u3/XThfLpm30b82KWmDfaPEUOIwil6DfsDY+L/idWbuOt8XcmS+HZm/J/Y9YIv/4Eg5iiYQvgfM0rN5+hxE8zZ4ykO6qBwPZvttfaFGlTasvRrlGBzSPzXLgdYrrlnHZ8RHfqIr/w5zi0sn80HVFL2z37OCTQAKFDGKuQO4XWCOj5A3Th6guqigBmoudcA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:02:02PM +0200, Mike Rapoport wrote:
> This is hard to read :/

Sorry about that, I will rewrite it in v2.

> So, AFAIU the gist is here is that page allocator fails, let's fallback to
> vmalloc_huge().

The main problem is what happens after the failure. The loop keeps
halving the table below low_limit, but table_perturb passes no shift or
mask, so TCP still uses all 65536 entries. The first connect() then
writes random data past the end of the table. In my test it hit the TCP
established hash and the kernel crashed.

> The large hashes are normally allocated at boot time when memory is not yet
> fragmented, so it's very unlikely that page allocator would fail.

It is rare, but it does happen. hugetlb_init() takes the boot time 2M
pages from the buddy allocator before inet_init() runs, so with a large
hugepages= there may be no order-6 block left. Muchun hit this failure
on a real server, which is why e67b72b90b7e moved table_perturb to
alloc_large_system_hash(). That works on NUMA because hashdist uses
vmalloc, but on a single node system the table is halved instead. On
mainline I could only trigger it with fail_page_alloc. I first saw it
with the out-of-tree ASI patches, where it happened in 3 of 4 boots
with 2 vCPUs.

> AFAIU, we can just drop the alloc_pages_exact() case and keep memblock for
> HASH_EARLY and vmalloc_huge() for the rest.

That would fix this case too, and 64-bit NUMA machines already work this
way. My only concerns are that on x86 tables smaller than 2M would be
mapped with 4K pages instead of the direct map's large pages, and that
32-bit has little vmalloc space, as the comment above HASHDIST_DEFAULT
says.

Either way, I think the loop should not go below low_limit, so that a
failure panics instead of corrupting memory. I can send v2 with that and
whichever vmalloc_huge() change you and Eric prefer.

Thanks,
Amir

