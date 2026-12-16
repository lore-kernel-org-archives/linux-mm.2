Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6304606A686
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=LQxWf+zI
Received: by kanga.kvack.org (Postfix)
	id EB32B6B05BC; Wed, 16 Dec 2026 04:57:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8A8E6B05BD; Wed, 16 Dec 2026 04:57:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA0EB6B05BE; Wed, 16 Dec 2026 04:57:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B8B5C6B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:57:59 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1A2F11A0939
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:57:59 +0000 (UTC)
X-FDA: 85549395078.23.344C2D0
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf11.hostedemail.com (Postfix) with ESMTP id CCA3940009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:57:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=LQxWf+zI;
	spf=pass (imf11.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415077;
	b=LOGxS53+QQW4B68gFT/Nn5XnofIe0gVYhvJ1JPs1Gf2HB2ErUg8stQtJa6CRXHCNdCFoVv
	XANdPo/RR3KBWYM6yoQyUG3UI/83lE3aQ0FyO1qwzYGncUuKjOXmqc4jiQ4tEYVCCmxOsK
	WP3kd/1Ufp7agxeg3FlcKjCUcZoRmZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ZMJ4Q9G7ZD0Yoa+if1GcEy8XdPuoEVuvEiFupJeQYU=;
	b=Uo59iDQ7euGjxsOSlL1hM8/NHOS5mvfNi8xELs8zLoRHqpQqD0fphAJiPpyBy3w/+a3Vg+
	dhHZI9AXfytesdkL+b0OecJfunh5JIxOjzm2BBjcCmqsdeH6wE3rcgqG6Kr7cqfeZjyG/m
	fxoj1pZBFgRedwXtSiz0RdqD48MuGFs=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=LQxWf+zI;
	spf=pass (imf11.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415076; x=1828951076;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2ZMJ4Q9G7ZD0Yoa+if1GcEy8XdPuoEVuvEiFupJeQYU=;
  b=LQxWf+zIQA96+5kBDYlcmbI9tFgCXLclYnmDDyUnWzfbNYx4XrKNGwie
   D9LX/dwXPuf/7Ekm9lVa0R7pOYniov0eV9GaTE1S5Lju5OJzhmFbtDwii
   Sql2lQB2LolqHTF0qlnqHqpZ48aDJ9aBsLDqzi6ieC/yaLPlGQHYH337t
   BzKIcq0x6XmfXdd0YDh9Z5s91J0ukMc1SENPnon3tRQdBlRLrT6AQ3vDg
   UQ7gRVbGfC6T3Zeyyi0SgrbnF0/SlNEp3z/Y5+o0PVDKUaZiVVARFwo7U
   yGbQyrhtLWoboAw3j9W5Q4OaQNpW8B6VhENISzsh2fJjQVGLB4nO/X+75
   A==;
X-CSE-ConnectionGUID: 37RE8Q85Tl6bn7Y9Mp1pHQ==
X-CSE-MsgGUID: mG5VSwlPRpupUGlj0g8AtQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37192583"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:57:53 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:27513]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 857419f3-51db-4196-b452-67360072fba3; Wed, 16 Dec 2026 09:57:53 +0000 (UTC)
X-Farcaster-Flow-ID: 857419f3-51db-4196-b452-67360072fba3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:57:52 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:57:49 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 04/40] nitro_enclaves: Document multi-NUMA CPU pools
Date: Wed, 16 Dec 2026 09:54:40 +0000
Message-ID: <d00344e4befd788c7ccabbb7467036b62b32b92e.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: 6b51est1epciqtsngaagcjbqcnia9sem
X-Rspam-User:
X-Rspamd-Queue-Id: CCA3940009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797415076-420088
X-HE-Meta: U2FsdGVkX18UamOXtC+Xg6IIxoi7Erzf7PWd9UbmQesvJmVGCoet0daPmFGPUvuz4dmlNV3OXfKYTJdnaO8q1NJfLw1wW1zaby8nEVcSzFAENNEvu0UzNzHCqCUwjWmFQegnYXkNELR8GkH4iItRwv8+kyhA8h4XZ8kVxNB2sqB7dL+lElRS4ZwmVHiQ09B7SwVr7P7/2Yq/n3ufNckvyQTUz4IfNO179nQNcNRJyvKSvCtb76a8bwRFdO0yqHDGkIC4bNsk/EdMI9jpqNnBX4zPAbpxt7xkwGV5fOvYumFjZR3iMuFpDINXvR5uS6R7genSLASTkdnjR4RB4xt8OGIZudjIPLCY2h45UgV2dAOADUjQM7U886246q4/KUqh2tsSSLiLpAV0AU6qjBJn6WVlFzeHWKNqBrzPAPicOkxROOPUYRzqN7U1W6Fl+j+CXuRopibyeCxIxklGYUIUzpfpbTRRpWXXyPgPXk5f8tzQ5thUyWX5osspvYT5QV3FlW5g6ILrGiI6xyRZLeDV/logsgRmwydl3ywbig8sbJ7bdYUHctW5JVO4HzG+yObveY43BXndUKbfPwBUwcDJkGLUNnGJTR2sxbla8GISpzRI8coeWV6U6YcLFOaT+S2lInFLMGsSKAIxqGc6i24uahg1jv7TRgww9oxCcAB0aJTMSf6TLnXiBZYBkfbNF2w7iA4W5StczsEX/fmOUOt1cRl1Q5GwBAG8E0HST+X2Cszf+XTVDHeN25QZMZr3UoBeETDxLcLMEBuCXGcLkVCiEx4A0R0Yh8HdTb4K8Gcwt7HK0ZZOmr5yx7f/Qm+D/8aF1yisBFIwOTI6Gvb9yldkXBnhDxB7N9USZkPGilsg7zYq3YQUmHM3B+fDPUFTt3svzevhc2FvpiENOZwNmKkzfq9SKNBsW4TOv8vEi45lWmwD4sOBvgd5+skzqpjoODD+f7SUJhN2jqkSFaPOJYd
 inqeZe/6
 OgqgVCRB2liZrU6xqgNeNDct7IoCckThACIF1DIHrdtPa55RhhL/2DeNg02z/3lkp7q3LRieMYKX4MEkSwFGIA0tXRTAfdrZlLg79UmNJkohQHE650ZXCqE464fuUaLFmN9nwBaMAmkQZvS2qIMYrH448EEnQ32JrXQzdEBP829WIxQ3+p+6MRed/AY0Y/OAR1su+qpBPm/4poTdnkUxCQK4hZ+GdjId/fnco0ZhqcmUM3pifi32mumnvLckOY6oK2wTF98eTRx/2E4EM4p+DuDh2Ycf4kG2GN3sUBcxknKOATX+VPoTSFZOKeQlsT4oE2WZhhuarHM5EoXSmQ5UzMz3m9bUO0EoztnV/7fX6jIoWFYYFHpJZ3xHvWRztQ57cvOB5z5/IGh9QGPFVn//5vV0Pcy9RXqfRyiSabofbi6fRWNgnXvt/+YuMio95RKjNsl7caW5Eh4xIAsmNb0O4fcoUWUexDUsblQB2ZRxB+PoWbYC3rnE96UHmnNvr1xadTR3JoAhVSeE3xY90aUHMMbgomSvk5pVIS8Hdn5aabiI4jJD/GOYIs3kfmQg/xLYYvbAFchZ3FBvIcAOAM88+oWdVYJD0DBD392pxeOwlFvTgCHlf31CAaHWQJXlRVzNCC7WhdiyiECe9h/a0lorsy2A5OTe8Qr89n+1ReLXpl/TqNQhl4YQvQQo2gZTOMBw0oAaqV+PceOHVzrw7U8hOY43rl+H4tlxenq+QY050HgD6fcowxyRVD4NraAMfDRcrRhZIUroQ0A00mIvM/sPoUz/WjAQsWpyAt34vl515shRfIeOi+5Js8tcz8/91Gs0oQ7mnywLHPsFlypZt+OGqdZUxqvSejmV6JO3SDgwzyOpMZWLZGrkc3a5gVgcqyfT4kJ+tuxJ/VZ8fBTBRVl1lBqlI4g9vBxQDRVh0s8NgjNkamfUiqWC7+vPeRQRO6C2nBwLQHBJUWmgQucm7XSG1PdvKT+cF
 UbLxtHtz
 nTd9c1o/wV4f0gaC9hAEwUXBmcjX48UHLgZeQuJRKhK5GP33R9ON0tItN16W8BQe0tJh+ogXC1no7V+boBvlz/k2QwuK1Z/DjxOvxpdk98dQxkRn9LCKwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin placing enclaves or sandboxes across NUMA nodes needs to know
how the CPU pool, automatic CPU selection and the memory-locality check
interact.

Document those rules in ne_overview.rst, together with the per-node
sysfs directories, and point the cpu_pool ABI file at that section.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 .../sysfs-devices-virtual-misc-nitro_enclaves |  3 ++-
 Documentation/virt/ne_overview.rst            | 27 ++++++++++++++++++-
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
index 596054b75e0cf..c549364353186 100644
--- a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
+++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
@@ -39,7 +39,8 @@ Description:
 		avail does not list.
 
 		A read takes the pool lock, so it can wait for a write to
-		ne_cpus to finish.
+		ne_cpus to finish. For how an enclave is given cores from a
+		particular node, see Documentation/virt/ne_overview.rst.
 
 What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/total
 What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/used
diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index aecd3704acaf5..223ee7fdec51b 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -48,7 +48,7 @@ be aligned 2 MiB / 1 GiB physically contiguous memory regions (or multiple of
 this size e.g. 8 MiB). The memory can be allocated e.g. by using hugetlbfs from
 user space [2][3][7]. The memory size for an enclave needs to be at least
 64 MiB. The enclave memory and CPUs need to be from the same NUMA node,
-unless the CPU pool spans several of them.
+unless the CPU pool spans several of them; see `Multi-NUMA CPU pools`_.
 
 An enclave runs on dedicated cores. CPU 0 and its CPU siblings need to remain
 available for the primary VM. A CPU pool has to be set for NE purposes by an
@@ -99,3 +99,28 @@ enclave process can exit.
 [6] https://www.kernel.org/doc/html/latest/x86/boot.html
 [7] https://www.kernel.org/doc/html/latest/arm64/hugetlbpage.html
 [8] https://www.kernel.org/doc/html/latest/arm64/booting.html
+
+Multi-NUMA CPU pools
+--------------------
+
+The CPU pool may span multiple NUMA nodes. NE_ADD_VCPU with vcpu_id == 0
+takes the first free core in the pool whatever node it sits on, so an
+enclave built that way can end up holding cores on several nodes.
+NE_ADD_ANY_VCPU names the node instead: the kernel takes a free core on
+that node, and fails rather than crossing to another node once that node
+has none left. User space builds an enclave across nodes by asking for
+each node in turn, and sets numa_node to NE_NUMA_ANY when it does not
+care. Both start from a free thread of a core the enclave already holds,
+and only take a new core once there is none.
+
+The node says where cores come from. An enclave built out of a pool that
+spans nodes has no node of its own, so the rule that its memory be on
+that node does not apply to it and its memory can come from any node.
+
+The pool occupancy is readable under
+/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/, and per node under
+its ``node0``, ``node1``, ... subdirectories, one for each node that was
+online when the device was probed. A node the pool holds nothing on
+reads empty rather than being absent. The driver offlines pool threads,
+so ``nodeN/cpulist`` under /sys/devices/system/node stops listing them
+and answers nothing about the pool.
-- 
2.47.1


