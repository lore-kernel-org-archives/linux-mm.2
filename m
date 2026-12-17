Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6FFB606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=S34uXzzf
Received: by kanga.kvack.org (Postfix)
	id EDE1A6B00EF; Thu, 17 Dec 2026 05:49:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8F2F6B05B1; Thu, 17 Dec 2026 05:49:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7E116B05B2; Thu, 17 Dec 2026 05:49:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA83D6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:49:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 30BC480289
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:05 +0000 (UTC)
X-FDA: 85553152650.09.C7B2415
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	by imf18.hostedemail.com (Postfix) with ESMTP id 09A911C0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:49:01 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=S34uXzzf;
	spf=pass (imf18.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797504543;
	b=O6dAGG6YEaZpI+icNt0gjQUdwZQ+g4jkN7pmpY0m4c3ENGH6JEp//Ee22Ic9xTU8ODvl2k
	lHXOjLyfj2Qur8N5ok6nXORepMlcqJ6QJCIUct3LAPuR7fhtbDO4XBPQels5reRDn1verE
	Neg0iAbPRMqRwT4R8G8v7ms/j/pybek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797504543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:references:dkim-signature;
	bh=8ipyj3lxpO43fQgw/60TWVyGTT3pW2bcob4U/xlVxms=;
	b=3BvQmxKOS2XuU9ztK000IMnl/b6n8T8GiRHuKmdCl0czhay076fPxBzq8GFv1jGfzFV2ni
	sSa3UeI6oKQ1lmNzXfE16ydVmQQTWQ440etHm50Flc86wZRWPx+5JD4+5xGRrprpWaQTkO
	b/scrU/AhXwnIsi9OgTWkQz7dpkuqq4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=S34uXzzf;
	spf=pass (imf18.hostedemail.com: domain of arun.george@samsung.com designates 203.254.224.33 as permitted sender) smtp.mailfrom=arun.george@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104858epoutp0347a40c55aec7cfeaec9bc155ef04be92~yBNq_59-j0561305613epoutp03a
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:48:58 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104858epoutp0347a40c55aec7cfeaec9bc155ef04be92~yBNq_59-j0561305613epoutp03a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504538;
	bh=8ipyj3lxpO43fQgw/60TWVyGTT3pW2bcob4U/xlVxms=;
	h=From:To:Cc:Subject:Date:References:From;
	b=S34uXzzfMYW7lSxWuJZcKUzlO8MSaJX176j8mycsUCIDg4gALI7ngl4105qijlfss
	 7QhS3Ej2pvTgQnlg1vyjJE4W2BkGQ+Av46yCjJP2t2Ihr49vzj+GjcFf/gYn2WqpGT
	 vg9rwWgRYQxNumpLAgtTdF7/1oDL8rg9ex3u8HTo=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104858epcas5p199632c31b5ccd3d68b2eb58431b31a23~yBNqnS2ax1608616086epcas5p1V;
	Thu, 17 Dec 2026 10:48:58 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.95]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnZx3BhKz3hhT9; Thu, 17 Dec
	2026 10:48:57 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100644epcas5p49f8e333e0c63471c9a221ef170536290~yAoy5z62H2465524655epcas5p4C;
	Thu, 17 Dec 2026 10:06:44 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100642epsmtip11da747905001a171ebdbfa9a89b06e20~yAoxTxDQs2997529975epsmtip1H;
	Thu, 17 Dec 2026 10:06:42 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM (a
 poison-proof thin-provisioned CXL compressed memory)
Date: Thu, 17 Dec 2026 23:23:39 +0530
Message-Id: <20261217175353.3734845-1-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100644epcas5p49f8e333e0c63471c9a221ef170536290
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100644epcas5p49f8e333e0c63471c9a221ef170536290
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
X-Stat-Signature: 9du9ons5s6unmbuu9ckfj43jbzhbhjsi
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 09A911C0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797504541-73442
X-HE-Meta: U2FsdGVkX1/yiXmk3vdlWxORMYrpkqT0z4IxnwMTq7fcRecInf1QHOD2mUOokRGA7BQlluktsFopzv9he+Cprzt/Ovg6QMUa4HSDH22yLfesJvW+Mx3oXTEVOVN/qNWrH8noTBIH10NACVvktTjTx6AV6q+OsfyCmQVkUAy8N05J3TY1nNcbpbdcos3fEQcVxQnp/QrlLL0Cg1YimFYcUdQi/xHvbesRxeVGhegrqOCXwAIXcNiB4QSBsazR6k8m7FfNxgqRS01VgsqIY0nZZ5quw63rXyx2cBJUpfv16NoH4Ro1e9Im/4pHrIvERnhiUQ6X4ZLgwEdchRzWy2mtoMu/bgE+tIcKD9nK77wNYUeHisGQ4J7AscT8geONpgz/BN/rvZMrT7wwVCvzfvbNqGFE2i0+MdhXfT25VxgYVWDLEAcg5FE9/vVuNY63hUJov3dyfKKamhemYvwSYvEVW5wlGCu67tMPqMBIydaEkWbOdU2HFV+7tZQfPkyRUy44eXm7Uw95VRcniCQeKjW0t+cSdse1eHgwLG7Lhi7kLXM2p1fzLvvWsuIXAPpIlJgBrDGtx/K2ZRApw8W2CuhFHiuhynUQQ1dYm8lxMTx3D3EoKc+GCG98CyO8pkYuADyL1OwgwGziflzunY3GZK6TYIAGst2QBzwkE6IzeJJpbj37drVyI8kHvYCnbJKRPu81na4GUH578kxPLpPJ7k9u9ylrXpPEMI8hUVcEiBOzqDVBzsL/UY5h24l5NJeJHdD+fCYOvVEdvob/O/TtS9+t/yhHvupB2m/M987be7AzJhJEhim2NET4EZldk1M/esbVdfCLK6MBQBadk2cjPsM7WunAdZO1jc7RHb4kzU03fKmAG7IU34Ce/elI5rGAnEjiXreD5o/CgzI/v8brWVHfUhvKoXDCksbJLFxlOt9lqaPZFxZKbg4q1/KS8OZMBjsUGCsBJYk5wCGAOLjdjVW
 acQSNAj7
 etRRS71t/v9pMjGzmkoe0uQ1JsTGT6VSP0wQo8l74+ytwmdn0Cigj6cqbTRPLNclTeoTJLEcv/uaHuEKv+vWSwad9mxb+0Ljfp27HTzAqUdvCqddWOL5u5czMxbTUrEeDBqkVyS2CmzG+2mNcZjyMuMqQe2td6rYSxtLF2wCb1gql94n0yqGswxLj9R9sB1/CFCseU5732jJkvrJN7bwVW1v4jGFjlADL9xYcFAQoN2+z53KdFt952Df0NCuiHRBJGz4mkhY/W74A22TV4zK9HQDCqJn8fl2aH2Ow5gFLJuQj/aKn/PTyj5i7povzSyLxCsL2ZNUi1IjqYUdoMYWeFxuugMj9EMXf6fu4f1yF8eeYNKymXHq04jvohIouOt5t8INV7YekthGX44r3py37PObwOZhRlCOnJt98jFzvv3kc9+KnRDOzcKAwedAAiJjv+9zGTQ13Vl3AETNBzoFZgrPs0u6GZl7yix/h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC series adds a credit-controlled infrastructure in driver layer
for thin-provisioned CXL compressed memory (CRAM) devices. This approach
introduces a device credit based write control for thin-provisioned
memories. This work complements the 'private node' series [1] by Gregory
Price and together they make it possible to access thin-provisioned CXL
compressed memory safely. The purpose of this RFC submission is to
introduce a working solution and to gather the feedback before expanding
it further.

The advantage of this approach is that it avoids the race between the
control plane and the data plane components for thin-provisioned memories.
FYI, the control plane in this context is the one which monitors the actual
free media capacity and takes some action (Ex: reclaim) when the free
capacity goes below a threshold. The data plane is the one which does
writes (and reads) in controlled way or using CPU-writeable mappings (both
of them in host typically). The disadvantage of the existing approaches is
that the control plane might lose the race with data plane if the write
rate is high. This results in write-over-capacity scenario where the
writes go above the actual media capacity. The device may respond to this
situation by marking those locations as poisoned ones, and reading those
addresses would generate an UECC which is undesirable situation.

The approach used here avoids this scenario by using a credit controlled
interface. An available credit guarantees a safe write with media backing
considering the worst case, and host cannot go ahead if credits are not
available. The credits are provided by the device, or a driver layer on
behalf of it by monitoring the actual free media space in device. More
credits are made available if the workload is compression-friendly and
more physical backing can be made available. This approach together with
the needed software infra to avoid the race conditions ensure that the
host will never get into write over capacity scenarios. Thus it enables
a safe interface for thin-provisioned memory access by avoiding the
device-poison situations. We hope this approach could be used as a template
for further software enablement for these kinds of memory devices.

Gregory's private node work [1] is a prerequisite for this series.
The private nodes provide the isolation required for this region and this
work provides the needed driver infra for safe allocation/writes into this
memory. We have tried to use the same terminology as in private node work
to avoid confusion as much as possible.

This work includes the LLD (Low Level Driver) for CXL compressed memory
as well, though the vendor specific details are omitted as they are not
standardized yet. Anybody can add those commands (minor changes) for
testing in real devices.

We ideally don't want to make any MM changes other than leveraging the
private node infra. But since the current state requires making some MM
changes, we have limited the scenarios in this submitted code
(the driver may support all scenarios, but the links to MM are not enabled
for all).  For example, the evaluation contains only the page demotion
scenario; not user NUMA, NUMA balancing, or writable mappings.  Those
scenarios are safe to use, but we want to limit the MM code changes to
minimum for this submission.

In summary, the host may write a page only after the device has granted
enough credits to back that write. The LLD layer interprets the actual
capacity of the device, translates it into available credits, and manages
the requests from above layers.

Context
=======

A compressed-memory device exposes more capacity to the host than the
actual media capacity it has.  For example, a device with 1 TB of media
and a configured 1:3 compression ratio may expose 3 TB to the host.
The problem with existing approaches is that this works well only while
the workload compresses well enough to achieve the specified (1:3 in
this example) compression ratio.  If the workload is not very compressible
and the host writes more pages than the device can back, the device has
nowhere to store them (writes over capacity) and the device may use
data poisoning of those addresses to handle this situation.

The current methods such as ballooning or 'interrupts on watermarks' try
to react to the media capacity going below a threshold and try
to act on it.  But they (control plane) end up chasing a faster data
plane which they do not have control on.

Definitions used in this cover letter:

  - Actual capacity: the media capacity in the device, for example 1 TB.

  - Thin-provisioned capacity: the capacity exposed to the host, for
    example 3 TB for a configured 1:3 compression ratio.

Credits Infra
==============

The series adds a credit-based admission path between the host and the
device.

  - One available credit means host can safely write a page without
    worrying about the backing and the compression level of the data.

  - One credit covers one host page (thin-provisioned page in this context)
    written safely once.

  - The device grants credits based on its available media.

  - The host takes credits before writing and releases them when the
    corresponding pages are freed.  The device replenishes credits after
    freed pages are trimmed and their backing becomes available.

  - A page written once through a controlled write costs one credit.
    But a writable mapped page may be rewritten to any compression level
    at any time; so the host reserves the credits equal to compression
    ratio (CR) and holds them until the page is freed. Example: for a 1:3
    compressible device, a writable page holds 3 credits. This credit cost
    may be configurable for a workload whose behavior is known and
    deterministic.

  - Credits are held, used, and released by the consumer (host).

The amount of host data resident on this credit-controlled device at any
point could therefore be between the actual media capacity and the
host-visible capacity, depending on how well the workload compresses.

        Host write
             |
             v
   +-------------------+    credit granted    +-------------------+
   | credit admission  |---------------------->| write to media    |
   +-------------------+                       +-------------------+
             ^
             | credit replenished
             |
   +-------------------+    media reclaimed   +-------------------+
   | credit pool       |<----------------------| driver free/trim  |
   | = free media      |                       +-------------------+
   +-------------------+                                ^
                                                        |
                                                  MM page free

Challenges
=============================

The main challenges of implementing this approach were:

  1 - Memory devices does not talk the language of credits.
  
  2 - MM integration.

For 1, we used a low level driver layer which interprets the actual media
capacity and translates them into credits.

For 2, Gregory' private nodes came to rescue. We envision that all our
interfaces to MM should go through private node (not all in this version
though).

Integration with private_node
=============================

This work complements Gregory Price's private_node series (v5).
private_node provides isolation and node ownership; the CRAM driver adds
the writable support for thin-provisioned memory on top of it.

The driver hotplugs the region as a private NUMA node and uses the
private_node demotion and writable-allocation hooks. The MM changes in
this submission are mainly limited to the private_node integration needed
for page demotion scenario only. As private_node evolves, we hope it could
accommodate those changes as well.

We will adapt this work to newer private node series (v7 [2] or newer) in
the next iterations.

Scope
=====

This series and its evaluation cover the page-demotion case. It does not
contain private_node or MM wiring for NUMA balancing, user NUMA policy, or
other writable-mapping cases. Those cases need additional MM work as of
today, so they were left out.  We will track private_node developments and
publish the remaining cases on next iterations.

Together, private_node and this credit-controlled CRAM driver allow
thin-provisioned CXL compressed memory to be used safely without going
into writes-over-capacity scenario.  The same credit model should apply
to other thin-provisioned memory as well.

Provisioning modes
==================

A CRAM region may be set up in two ways:

  - Write-controlled: only controlled (demotion) writes are allowed.
    Each page costs one credit.

  - Writeable: CPU-writeable allocations are allowed.  Each writeable page
    holds CR credits for the lifetime of the mapping.
    It could hold both controlled and writable (mixed) allocations as well.
    A per-PFN bitmap records which pages came from writable allocations so
    that a trim releases the correct number of credits. We hope to remove
    this per-PFN bitmap cost for this case in next iterations.

Because writeable pages reserve CR credits, the amount of resident data on
a writable-only (not mixed case) region is limited to the actual media
capacity even though the host-visible capacity is larger. This could be
improved if the workload is deterministic and hence we decide to reserve
lesser credits.

Example
=======

Consider a device with 1 TiB of actual media and a configured 1:3
compression ratio, exposing 3 TiB to the host. Initially the device
grants credits equal to its actual capacity, 1 TiB.

Let's take the write-fenced page-demotion case which uses one credit for
each controlled write. The device (read as LLD on behalf of device)
replenishes credits as it compresses pages and as media becomes available.

Suppose the host has written 1 TiB of pages and half of those writes have
been invalidated, leaving 512 GiB of live data.  If the workload is
compressible close to 1:3, those pages occupy about 171 GiB of media.  The
device still has about 1 TiB - 171 GiB = 853 GiB worth of credits even
after 1 TiB of writes.

Host-visible thin-provisioned capacity: 3 TiB
+------------+------------+----------------------------------------------+
| live 512G  | freed 512G | never written 2T                             |
+------------+------------+----------------------------------------------+

Actual media capacity: 1 TiB
+----+--------------------+
|used|                    |
+----+--------------------+
  ^           ^
  live        free media / available credits
  ~171 GiB    ~853 GiB

Notes for testing
=================

The exact vendor mailbox commands are not included in this submission
because they are not standardized yet. They are implemented behind a
small set of vendor operations.  The series includes a test vendor driver
that imitates a real device and exercises credit admission, replenishment,
trimming, and teardown without real hardware. A small added layer can
provide the same operations with the actual commands, while functional
testing can use the test driver.

Evaluation
==========

The page-demotion case was evaluated with MLC and TaoBench in a
write-fenced configuration on a real compression enabled CXL hardware,
against a system with the following memory configuration:

  available: 2 nodes (0-1)
  node 0 size: 17085 MB   (system DDR, all CPUs)
  node 1 size: 58112 MB   (CRAM private node, 20 GB backing media)
  node distances:
    node   0   1
      0:  10  14
      1:  14  10

The CRAM region is provisioned at a 3:1 ratio: the device compresses
against 20 GB of media and could expose up to 60 GB.  It advertises
about 58 GB, holding the difference for the metadata the device needs
to track overcommitted pages.  The workload's anonymous pages were
demoted to this node under the credit-controlled write fence, and the
system ran with no swap configured.

Incompressible working set
==========================

With incompressible data the device cannot overcommit, and the
admission gate must not place more than the physical backing can
hold.  An MLC loaded-latency run with a 30 GB working set, sized to
what the 17 GB of DRAM (node 0) plus this device's media can physically
hold:

  ./mlc --loaded_latency -j0 -c0 -b1g -k1-15 -W5 -r

  Inject  Latency Bandwidth
  Delay   (ns)    MB/sec
  ==========================
   00000  310.97   10729.9
   00002  485.00   25207.7
   00008  447.71   29220.4
   00015  402.66   27928.1
   00050  418.43   28251.8
   00100  408.38   26906.1
   00200  385.63   24263.4
   00300  377.17   20859.9
   00400  365.96   16901.0
   00500  356.86   14346.1
   00700  361.24   12390.9
   01000  357.12    8205.0
   01300  348.97    8356.6
   01700  343.38    7154.4
   02500  327.01    5571.9
   03500  327.77    4172.8
   05000  326.97    3013.9
   09000  309.34    1912.0
   20000  291.39    1094.8

Highly Compressible working set
==============================

The same system was then driven with a highly compressible pattern file
and a 60 GB working set, which exceeds what the DRAM plus this device's
media can hold and is serviceable only through overcommit:

  ./mlc --loaded_latency -j0 -c0 -b1g -k1-30 -W5 -r \
        -M/mlc_patterns.txt

  Inject  Latency Bandwidth
  Delay   (ns)    MB/sec
  ==========================
   00000  239.84    3472.5
   00002  368.72    3545.9
   00008  336.18    3483.5
   00015  337.09    3508.4
   00050  336.49    3451.7
   00100  336.56    3522.6
   00200  336.96    3481.0
   00300  335.17    3444.5
   00400  335.06    3477.2
   00500  332.77    3382.5
   00700  337.67    3462.6
   01000  335.23    3358.1
   01300  335.84    3306.3
   01700  334.93    3267.7
   02500  337.00    3224.0
   03500  337.87    3099.0
   05000  337.81    2818.7
   09000  330.13    2423.8
   20000  311.64    1428.2

We note the bandwidth difference in highly compressible workload case
which could probably due to the device handling of compression.

Measured residency under overcommit
===================================

A capacity-validation run of the compressible workload recorded the
per-node memory state at the steady point:

                          Node 0          Node 1
                 --------------- ---------------
  MemTotal                17085.83        58112.00
  MemFree                   274.32         8058.59
  AnonPages               14026.51        50049.50

About 50 GB of workload data was simultaneously resident on the device
which is roughly 2.5x the 20 GB of physical backing media and 86% of
the advertised capacity (thin provisioned) with no OOM kills. The run
required about 64 GB of anonymous memory in total, nearly four times
the 17 GB of DRAM on the host; the credit-controlled device absorbed
the 50 GB difference on its 20 GB of media.

TaoBench
========

An application-level validation ran TaoBench in standalone mode with
a 40 GB key-value working set bound to the DRAM (node 0 ~17GB), about
2.4x that node's capacity, so the overflow is serviced by the CRAM node
through demotion under the write fence:

  python3 benchpress_cli.py run tao_bench_standalone -i \
    '{"bind_mem": 0, "bind_cpu": 1, "memsize": 40, "test_time": 300,
      "clients_per_thread": 100, "set_get_ratio": "1:9"}'

  Type       Avg latency   p50       p95       p99
             (ms)         (ms)      (ms)      (ms)
  ------------------------------------------------
  Sets          6.48        5.63     14.08     22.27
  Gets          6.01        5.31     12.86     19.97
  Totals        6.05        5.34     12.99     20.22

Series organization
===================

The series is organized into the following groups:

  1-2: CRAM core driver, region detection, and private-node hotplug.

  3-4: Credit-based admission, replenishment, rate limiting, and the
    free-page capacity check.

  5-6: Trim support through the mm free-page reporting code.

  7: A test vendor driver.

  8-9: Write-fenced page demotion and the MM hooks that account for
    private-node writable allocations.

  10-14: Minor feature additions to make this functional.

[1] https://lore.kernel.org/linux-mm/20260720193431.3841992-1-gourry@gourry.net/

[2] https://lore.kernel.org/linux-cxl/20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net/T/#t

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>

Arun George, Vikash Kumar (14):
  cxl/cram: introduce CRAM core driver and add detection
  cxl/cram: hotplug the region as a private NUMA node
  cxl/cram: add credit pool for thin-provisioned memory
  cxl/cram: use credits for private-node demotion admission
  cxl/cram: add trim batching to the vendor interface
  cxl/cram: trim freed pages through page reporting
  cxl/cram: add a simulated test cram vendor driver
  mm: enable private-node wralloc placements
  cxl/cram: enable credit controlled wralloc placements in cram
  mm: write-fence anon demotion onto private nodes
  mm: gate demotion target selection on node availability
  cxl/cram: introduce rate-limiter for cram credit pool
  cxl/cram: trigger replenish on credit exhaustion
  mm: pin watermarks to zero on private nodes with controlled capacity

 drivers/cxl/Kconfig          |   2 +
 drivers/cxl/Makefile         |   3 +
 drivers/cxl/core/region.c    |  53 +++
 drivers/cxl/cram/Kconfig     |  40 ++
 drivers/cxl/cram/Makefile    |   7 +
 drivers/cxl/cram/cram.c      | 272 +++++++++++
 drivers/cxl/cram/cram.h      | 118 +++++
 drivers/cxl/cram/cram_test.c | 141 ++++++
 drivers/cxl/cram/credit.c    | 471 ++++++++++++++++++
 drivers/cxl/cram/node.c      | 891 +++++++++++++++++++++++++++++++++++
 drivers/cxl/cram/vendor.c    | 250 ++++++++++
 include/cxl/cram_vendor.h    |  81 ++++
 include/linux/mem_credits.h  | 174 +++++++
 include/linux/mm.h           |  15 +
 include/linux/node_private.h | 198 ++++++++
 mm/internal.h                |  65 +++
 mm/memory.c                  |  23 +-
 mm/mempolicy.c               |  47 +-
 mm/migrate.c                 |  17 +-
 mm/mprotect.c                |  14 +-
 mm/page_alloc.c              |  80 +++-
 mm/vmscan.c                  | 105 +++++
 22 files changed, 3056 insertions(+), 11 deletions(-)
 create mode 100644 drivers/cxl/cram/Kconfig
 create mode 100644 drivers/cxl/cram/Makefile
 create mode 100644 drivers/cxl/cram/cram.c
 create mode 100644 drivers/cxl/cram/cram.h
 create mode 100644 drivers/cxl/cram/cram_test.c
 create mode 100644 drivers/cxl/cram/credit.c
 create mode 100644 drivers/cxl/cram/node.c
 create mode 100644 drivers/cxl/cram/vendor.c
 create mode 100644 include/cxl/cram_vendor.h
 create mode 100644 include/linux/mem_credits.h

base-commit: 7bfa2c23ea73de9585cddf2d78a18adcf692635d

