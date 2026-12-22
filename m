Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44553606A33F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 13:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=JJNhbAKi
Received: by kanga.kvack.org (Postfix)
	id 96FBE6B05B2; Tue, 22 Dec 2026 08:22:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 920B56B05B3; Tue, 22 Dec 2026 08:22:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80EA06B05B4; Tue, 22 Dec 2026 08:22:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 49D606B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:22:49 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 41F2941634
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:22:47 +0000 (UTC)
X-FDA: 85571683974.10.4131C2C
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1C09516000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:22:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=JJNhbAKi;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=809b6b34c=doebel@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=809b6b34c=doebel@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797945765;
	b=oXQLyutoORFJH+d8ThjgbsXW2y98h5j/zILaWrXZdb77geOeURAH1h+EbLB0CURjPsOP5i
	+mWhEXnUs1Ylrja71yu2o8fGKFWHYmI2AhLfj9+VMZeTw7rzMaui2Qct/nIQVPCYk6BWF7
	7/SWSG2iAkRfdFMuSOCbsYYtp7YuL2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797945765;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Vtbu9rAx6YQfxjTzk39e4P8gEI9LQ53xLJwCiQnKvXQ=;
	b=tX51CzIiUBOToDmbPWnpUG5pk3+mRWJ1cjj6ysykgL1UBe3pwnFvd5xt7XgcdqTZ6cxfjz
	Pxj4YifiBqlXIVH6ZZs/L5/ogbJ7y9xRqodyNFLwn+TI9rDa39Su9kz1Y1GlDjPROgEmGe
	sUeHAmPF5MHKVCg/WYxsLtL9OI1fWHI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=JJNhbAKi;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=809b6b34c=doebel@amazon.de" designates 35.155.198.111 as permitted sender) smtp.mailfrom="prvs=809b6b34c=doebel@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945765; x=1829481765;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Vtbu9rAx6YQfxjTzk39e4P8gEI9LQ53xLJwCiQnKvXQ=;
  b=JJNhbAKiM95sDAD6ahsJ7mFxZVB+noYjTnxQlsNl/G1Fu/HOBnK5NMM0
   t8KMjFMv75i2g4i7XZ4wdwT8uk91fQvKPIpgt491Km1VxDrdlf62rCVqC
   T270lfGiKL037nb0v2VryHD9AakUWHdFLw71CjU3JtEcB0o49EpEMtQg6
   6sNIDrR9Z3ZwvK5enVS/EhW/cDVXoAHfE1SUQURBSLr5LIqBHqiq2O1Jy
   PI+OXcAq67B0C7HxTcyw2j983gCS4PCO2g9TGWqXJg1b6Fil0TY0nKBpR
   vd1WpQkTtFLmCmg8FrmvhDITHjGPj4PJLnBhtWfN/KoGJvRtnGs+xMv0t
   A==;
X-CSE-ConnectionGUID: peh6QpSBT4uYwBKOH4R8kA==
X-CSE-MsgGUID: Igda5VNiSdmi8EFm/vJa8Q==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37614107"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:22:41 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:30737]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 0d288053-2700-49df-a817-5ee1dadad14b; Tue, 22 Dec 2026 13:22:40 +0000 (UTC)
X-Farcaster-Flow-ID: 0d288053-2700-49df-a817-5ee1dadad14b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:22:40 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:22:38 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Bjoern Doebel
	<doebel@amazon.de>, <linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 6.1.y 0/7] Backport of the pagecache folio refcount limit series to 6.1.y
Date: Tue, 22 Dec 2026 13:22:18 +0000
Message-ID: <20261222132225.1175764-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: 1C09516000F
X-Stat-Signature: iscm4r1om34uxwm5ai4rheo354c8f913
X-Rspam-User:
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797945764-588283
X-HE-Meta: U2FsdGVkX19/78e2t/t42LhhSqEsmsPAU7sVfe5Hj/jSwP8EMEkTpOb7/F3gbAKw7S6j20pEChNekTYOh1+68/SE6+8wqSR89NRyNoIVAwQOtsOJCtMMdQaVY0kEzj7V96sX+V57mxNlw3aZNR0Ndt1Hddh2JI9p6UnepqTRRVFey+f8kcoan1svYw53BWFnxhjfazQ1oWZOX1ilZrnqA2YI4anS6Ym9W39jvhqESJSamYVSUKlkNC83XS2AY2P6odTMHybeswmImLe6c1uFBt04Kb0JYgOeYGv4/ViYccZRSFZNTueqeDGFMiKzvoa2r4b883sGXzx8xwE3MCvhnz2W5n4njwCC/JaGxiLFHy9FJ9Wk6eiywGanzzq3iYUycTdf5HLdgB+BrhYESV7a8qxI+/PcREbDYTd6tEncxBhcldVQbQO2R2yXIe7m12X3YZtmNfRXrOfqKfzZ4cBEZx7bRzLJq+K3vMBSxNPj7j0RiiZU5c4gyJ6lqzGeAVebk3mJMM5h9hEavqOBH1taxFteZWV1BLlUVFkkiTYYN/Y5AtwBJ8GHwh+lptc5vfj4Gm6EDmP/g6vA3dGv+PsrmwIuxuSXq6t0Tti9FDSzFOSw0UTIKFeYTvkfGFSj5Z581uWYH9EhF3RUq05A6+goWd3ko/fnuvlBRHlzxpMeeGVobeLJUEuYXBU77bKEgwe/8Fpq2AsZokEQ1nKVZ1X4aP6YeI6gWHgh0fuwmV5iDzC1TeuVll+7vqGcVHrII3n1o0wVQBGrFSLjiRl8fXBBf16ezoLm6LlLVWbat6DNY1DLmcxSrGeL0Ma6fP5PilfEU01/urBnSs0od+au6n+7sbReyeGbJ8QK99E1UPv4LOPKmcss2dunvpV8ij50VAtpVTA04RtUnXX6tQCEbwRd46rR8TU5JOFaBhFPhwpYK0cJTdutN6zbYXIqDfmWI1lSkFvBBrHcFJdNuzi0cLP
 s9USl15k
 i9uSF3JgGtAUhuM7dK64cV88CGRSNhqGH2uKIrhxsFUVk19WMS88uqfOLm9zDaI2zeOwHF9+orL1+wQD2eaNP5DWSrkMcV7QNpa6X7gzsb8ELZnaYEk/ZW+5sgR5V/OxHun5RDv/lf+dkLPtMDrO20ieNqxRp/JbKf29MAepQgjoxyS0sMNyeBmkVqJd+x6JgqBdnSauw6D4BdoSrFYrSw3D+3Ghv8bDrFgwZsgyvFRcUjvY0N6NB1o4GbusFMiu/hyT0xbmZWIxnCnNLr2hUWXVkicMEnryJGjQScYOPDbT9juhpcwvV8dKstXXC9LLq0CulaxMdaiODqkNsWE9//DdUTPDfW98SIHU4z3eTQiGulneATl4WFkYbNm1a5TVZYo3QljBHhRXHH3zZwHziB1Og6hV/XfG+Vg8UC6Njug/EOeaNEpqoVyzVDyGCKEtEQFEO8J2qwr2Wgrcn5llvIIUUUOmpYpljOfsxrZ6kTkbH5gyTWA3ieghnXqKSCN0XDPKyqbdVEs2hl72cVMgbC2RiBfY6yS+aFBP1uIiAcn1HNze4CtWFl0PMF6lT/npeCTnerB7O/fNKmxTnwxiFTnGNA9XwojbTWj/sYIkN6GouL9agt0jp/wzHQQTCWJ0680AiXAzTjheJZ2GQUQTQJGX+PoXoOAR5bfh5wQasmfzEOkj4Hs4jIYon2pXNAXxg8rL8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this backports the remaining pieces of the pagecache folio/page refcount
limit series (David Hildenbrand) to linux-6.1.y, completing the series
for this tree. 6.1.y already carries commit 317bd7d28b24 ("mm/mmu_gather:
flush pending references early before the folio limit", released in
6.1.195) and commit c818150bf00b ("mm/huge_memory: flush dirty file PMDs
before removing rmap", released in 6.1.196), and 6.1.196 also released
commit 1024f1207161 ("net: splice: Drop unused @pipe") and commit
ee511454c59ba ("net: skbuff: limit folio refcount when splicing from
sockets").

The series prevents folio refcount (and mapcount) overflows with large
pagecache folios. The missing pieces for 6.1.y are the mapping/GUP/splice
mm legs, the skb copy/rearrange/splice-in legs, and the TCP follow-up:

  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags
  net: skbuff: limit folio refcount when splicing pages into skbs
  tcp: fall back to a copy at the folio refcount limit

Patch 7 is the follow-up fix for the TCP sendpage path (upstream commit
165445225ae26 ("tcp: fall back to a copy at the folio refcount limit"),
Fixes: the splice-in patch). It is not in a released stable tree yet,
but the stable maintainers have already queued it for the newer stable
trees. Without it, kernel_sendpage() users such as nvme-tcp see
-EFAULT in the middle of a PDU when a page reaches the limit. On 6.1
the refusal surfaces in tcp_sendpage_locked(), which falls back to the
copy path via sock_no_sendpage_locked() - the same fallback it already
uses when the device lacks scatter-gather. Zerocopy TLS offload still
gets the error, as upstream.

The net patches follow the rollback convention of the linux-6.12.y
backport of the copying patch (commit 79d03890b210a, "net: skbuff:
limit folio refcount when copying skb frag references", released in
v6.12.123): plain try_get_page() acquisition with plain-release
rollbacks (__skb_frag_unref(..., false)) - the extra references do not
own page-pool recycling, so they must not be released through the
pp_recycle path.

User-visible differences from upstream on this tree:

  - a refused splice() surfaces as -EAGAIN instead of -EFAULT,
    because generic_file_splice_read() converts the read_iter's
    -EFAULT into -EAGAIN here (patch 2);
  - the hugetlb follow_hugetlb_page()/follow_huge_pmd_pte()/
    follow_huge_pud() WARN_ON_ONCE()s on try_grab_*() failure are
    dropped: the limit makes that failure reachable from userspace,
    and the error paths stay (patch 3);
  - the splice-in refusal is routed through tcp_build_frag() and
    unix_stream_sendpage() instead of skb_splice_from_iter() (patch 6);
  - the TCP copy fallback lives in tcp_sendpage_locked() instead of
    tcp_sendmsg_locked() (patch 7).

Testing: every commit compiles warning-free on its own with
CONFIG_WERROR. The same adaptations are carried by the Amazon Linux
6.1 tree (an older base carrying an earlier revision of these
patches), where the series was boot-tested under QEMU: driving a
folio's refcount towards the limit gets capped at
FOLIO_REF_COUNT_LIMIT (SIGBUS plus the ratelimited "reached refcount
limit" warning). The skb copy/rearrange paths were exercised under
load; no reference-count regression was observed there, though those
runs stayed on the healthy-refcount path and did not hit the new
rollback paths at the limit.

Chris Mason (1):
  tcp: fall back to a copy at the folio refcount limit

David Hildenbrand (Arm) (6):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags
  net: skbuff: limit folio refcount when splicing pages into skbs

 fs/fuse/dev.c          |  4 +-
 include/linux/mm.h     | 88 +++++++++++++++++++++++++++++++++++-------
 include/linux/skbuff.h | 42 ++++++++++++++++++++
 lib/iov_iter.c         |  5 ++-
 mm/filemap.c           |  2 +
 mm/gup.c               | 11 +++++-
 mm/huge_memory.c       | 10 +++++
 mm/hugetlb.c           | 12 +++---
 mm/memory.c            | 32 ++++++++++++++-
 mm/migrate.c           | 13 +++++++
 mm/userfaultfd.c       |  4 ++
 mm/util.c              | 27 +++++++++++++
 net/core/skbuff.c      | 74 +++++++++++++++++++++++------------
 net/ipv4/tcp.c         | 16 +++++++-
 net/unix/af_unix.c     |  7 +++-
 15 files changed, 295 insertions(+), 52 deletions(-)


base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.50.1


