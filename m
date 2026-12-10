Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F352606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=SzYcFzys
Received: by kanga.kvack.org (Postfix)
	id B8E226B0781; Thu, 10 Dec 2026 05:34:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B65446B0783; Thu, 10 Dec 2026 05:34:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A54756B0784; Thu, 10 Dec 2026 05:34:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 783736B0781
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:34:09 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1471480690
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:09 +0000 (UTC)
X-FDA: 85527713418.23.6B77CC9
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1C2A080002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=SzYcFzys;
	spf=pass (imf30.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796898847;
	b=6XrFlQzIoQ5rIda3JWbhF+P1rVMy6ljX7l8ZMhtvtJZmplE4hgOkZYqPvN1VHyKPnMZY0z
	W/D72sk8+es7f1LJzyOF8ukYWamm84/3zcE3AybQEz+whvCuqT30ilQItRt8u70EjuzmdZ
	dfBv0u6MNRCSl4393Hf48Krvn+fuoK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796898847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
	b=gFTd7MTzpGjcpVnAp+gsFw20un82bzZTU9I9AkXLQMSEkLpllCvas1HSX5vOmpSCmKzent
	yfkzkZKUCEWMVwUwPMPjkrxQ/FAxlv5L2e4L1E7XHVyrDHHeOghrYnMVAmOcDzLUMMv4E7
	Ov28YL9pAb4nH58ePMZthmYGqi3l2Go=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=SzYcFzys;
	spf=pass (imf30.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso287725f8f.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898846; x=1797503646; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=SzYcFzyswBB/aMaH1XrbR/49yTdF4O/1K5PfXihBmdXqTlaaU211uRkxzd89gh3vO5
         eXpnzq1YkE6ijH1b+Pp3kdmnBIdtYNY+E2gzmRvL5ydLE9BavQHkhtjbytb0bKtGy+ys
         11NpGBrk0gWw+97KUkYe6IkBBFmL26/PEGb3nDNSOs/cyyNHAdaiaUdszmUF5Xp26Rip
         Uk4vwbv4Dsq77H9b519MdDEsRF80HwIQ3r7HNmTKM22Io9uzHRaqKpZXJHXlbrqNp/UR
         ikcsb5ICQrcj9JhNOLW/1XD5QTbeBcrdaVu0TcAmiIxQxyTpU0LHI4tx1I158BKCo2m2
         S7WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898846; x=1797503646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=TE/8/naqCHL0fDTi9N9zXXTn4b0ILZ52mVDGzXRljD/upDmgF7Mi17xYBNB04t2LnN
         6pX+U8Kwkngb6Gp4itpmzR/fhkDO/izZ2p3Z1NtuF9r5WjiPBebXOnB4uwCzSn2WfVVN
         KF7Yo73YLF+mG8qIZlXzZZMPdztQqSHgVjaSR8TmGI/s2K+E8zbABTvsEcv4lgKQvphL
         sUDZeI0rrR0AmPTZEclKaDBSaFCLXYIJ34jLtZkfTDNGwRMvwmn6ZbhA8jvVvF7BzcaJ
         zZlFNEd6MlJQvRbRX09it3pNrD1qlOaZUANRfgtr4erRqfFu4A8BdZAd4syVEykaFnZT
         +0kQ==
X-Gm-Message-State: AB4q+uH0TIgqW+swpo17x2dSqqGXSr1NNAMGun646EIoQqvQ1uuCDURy
	l5FQbr7S3JvuCejhswHH8OAShPZBTiHnYF4VDWOgIATznI+SZT8GNxWDYSfALhXA0rA=
X-Gm-Gg: AZFdTZd1t/tbUtPdF9y1ddVKfIK2ZJrJCmBFz2PYtuoxEJyfiG/jxUhmdgiE039L8sw
	I9CKMiyNVqPhkn92RIlukKHe373MyENMwF1fHAfF76Ot9tyCRCzYpbS0+b12CaNuiWXL7jXq4eO
	5N7MgEkiHLOceqE7xEvdo5AGon5aqJWAO4zigpY2LC4XC2/Q461IPW+W7RPnbfEOFMnpaFXNUry
	A2vV/cnfQZWnIHTtgViW5D7S47kFOORy7nWXEcm3OF0g6PwpRNU5vKZwYvR4YJr2fzd3ZKygtz/
	At+PNoUoAc6e7L6qckDOf/0TNQ6efBSuhR5D7KNKKr/cv7Zu+DvccOvzRBzpqNxhlHRZxgZqrpL
	HRc4flOfjWWOh+wgurov7NKjgSBlSTSXJWxw55rQYbFInllr2pJtOglGDhn8SdEkU79P7iPwEPq
	rBH8re2SuCen5CgrqF1IfdG1NRVr5O/5Y4JUjXgF6+FlS+qC0g9eCG/e2a70ZfKzZrsVdwSujIF
	Y8zEZC/3q1E4AinyjS5cQzpNE9hvlN/MuFzqHya20w/9UecnB1wiWieZNRVhXc3dE50GwImfmGI
	1JMvFv+xN1yKSIkUR9L+mXUQIkmaUh4WfwuG95HFsjArw63HCvzKPGmeHa/YwP4v
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10278918f8f.31.1796898845503;
        Thu, 10 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:04 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v3 0/2] kho: allow disabling at runtime
Date: Thu, 10 Dec 2026 12:33:56 +0200
Message-Id: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6DIBBA0auQWTsNgoHGVe/RuECY1klVDFhTY
 7h7Uw/Q7V+8f0CmxJShFQck2jhznKEVuhLgBzc/CTlAK0BJZWolLb6GiOk9rzwRBs6uHwlr1Tj
 S2gUjLVQClkQP/pzqvasEDJzXmPZzsqlf/e9tCiUaH6619Lqxxt6y38fRhf7i4wRdKeULoD/i+
 7kAAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=3046;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=U66GKINqm3MWomX2U6srA7nQgWnJtFJ+fDSP183JqJw=;
 b=9gf4aRP1pWMzvJJ2G5EATxXXhD59g8k40SPwX8kZfWJ3QZowX/I0zm1JqAHvNlvlbY3aeltWX
 eyD4Ey9yQX9AeW9B6rYjDdQqqARXxrgBJR+WDx1PuUzJwEb/u56lyfO
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Stat-Signature: ikkuynbnifu9ejjbbrcg9cr1ty43rm7z
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1C2A080002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796898846-186671
X-HE-Meta: U2FsdGVkX1/JnIl1Pt641Q8YRo8N+Wvhx2IfAxCz6nnBS33eP9CFJ3jvipkibJqvf20wil0MmD75A9SEnmT1mwm1BCxptq2raaPUEpCtTZ2qDpgItO/xeQMhcKALKeJLjwHcivNymUgaAv4usw4mjzy5+9ffV68d7bXeqrHh3eozH7wwOIeLGa7ci72kr95/dfnw0xDyko70/oDpjq1e74kBd8IdcTGRGehZ50vIYnV5lNLCswzfTfZZNPpaKoqr10gxtIOPL0Gc4JPerKcD/ctN22l7rH0nOUZnzknq3rt2SGf8f7AEkr08l3B9aCocep3dTSqpuoYBTqUbNBjLcTBPnKSdPEhYKESYS9FGjvQgZfBqXxKy9iUTb7ASFDz2Lfc2oZ16jR2d/b4fYlWka9R0EAPaHmrCDpg5fHI9LSjbzpRFIXpFyGx4mQo4Y6AzotQcWfFaEvq+N5IO8v1SSuOx/760bdr+1o9DmGDalj/9JKszYfFalXgD7znfVfIkpY8DSZ7cgdbVVoOrBzdo6XR0AtE51oL5WRdbMfeaPXjDeXTCwbwB0jBvsN96ad/uGLaDX1AvGR0+Uqtaxz+Oxmlh7aMUxcTXwG85sYjDPGP1EtXWHlTP3dK3bilLTSXpVfwtsTrIxLSDP2x0sw1ZmLahmQEnyCYj1DYJ24snjONRDAOzQQnThNukiLO9Tt48Ot7c+y6jQg46TnLEDlq9iFAGchOQxbFNhguwpzzRuDnuUmgLHoCm3vY5Bh04Fua1wAUZZ+nlVVwT3VSMi+2xIkM04v8oB7QMORoAyilQPT9KegM6Uw+nojYQIyWjvGX/QEqVhbefuLPPJrjQzjIlagGCyqjzc7uIrbb1NhINF1h2VwJCkDrNYlr0f79PTOvJCCixnrXnIxY/zT93Yw38zpOOwib/ZXWCKH44fxyNMpOSFcpkqrILFxEWij3IL8UPyXBiGoa1YTU0EkLpAXa
 ZHkBlnN2
 3gnem8qWLaZ9/tOdjkC7ynN/MiVwX2TPq/3z99oERml4MgmhH2qkBmAKdXED40CDAEKQEqWB5PrHdBB6biYyG5+BMH6uaPOf22l/0vVgRPcPVa9SQkG/F4O70PzdTOaLQ1E4mEx1L9FO12t/fwOUmEnJR1UanuDdshuhHzoixH5p4GTAXn/+z/WLZL7LSVHy5v92fC5eWbGNi2KihnzXaEFX00/vXrZJB8mNNd8i3/GyRhGTBOJcID42TsumCWNlGGlDT+NSotSYXN7O/3Dty/gObw8xAEKvIhNKjuHlZCLPqliQc2V2EoWqumjspiVbzpIZ5pzs8jpCssmFhCSYt0OBEajzEG27JKaOJL+Hxn1bSHUn9o5dxJXp5Ki0+qQtmJFRkG74atMXUd6BbhakDaxhZg3ccNqBaJgu2EYkKIbMkqvnKcGI2AfNaVazAB1A4e6QeCOpw8dOkHdHzcE8eoPnPiLSj+Cyn7fmQoZK8wLWqp4jGjeD7eykY5d/g0nZyHRDkl+8gtwMjuQGb7daFZEdprSpWZfjssRfQ9t7vDj2t7AxftaKOcbNQ/x1CtuvFh7AYSVTqOy16y5eHUOmkjVxufFP9nDNwaU298bUA8u+zD3VV5TlZFVGu/D/qJ9HJ5ye3Mp5AQG95fx7sQaDHQXb9NW59/SPZFsUqP/ac0DoVg/MTa1tvDWsq+mR4jrXqFdG5KRLs+WYdwDVe011GYLU8Iy014HjXPNlI4K8JxGEtprM2U7c5sYezdoThrb9i1o5JrTyi5cTxLdU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add release_cma_pageblocks()
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 187 ++++++++++++++++++++++--
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   2 +
 mm/page_alloc.c                                 |  92 ++++++++++++
 8 files changed, 298 insertions(+), 15 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>


