Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6951C606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=dEGuDko8
Received: by kanga.kvack.org (Postfix)
	id A06CE6B0785; Thu, 10 Dec 2026 05:34:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 991B76B0786; Thu, 10 Dec 2026 05:34:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A6246B0787; Thu, 10 Dec 2026 05:34:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F6CB6B0785
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:34:14 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EEEE4C0694
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:13 +0000 (UTC)
X-FDA: 85527713586.09.9C9D5A4
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0497A80002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=dEGuDko8;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf30.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796898852;
	b=jSS0DYZuR3inFZnr7GLnO5x6C9IGHWbHCMWehveHwLcmOSC/mRIjqUBMA0ktCUOP4tdHzq
	5yLuMwECgmqiqzs9sXidUVIzjS2flsm+kid6pMTh+BLL/r0QyPENqnSzepb3cj9bYsLzwP
	GERD5kkTN+YB5PSN1Cjf2C4/nT7FiyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796898852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
	b=r6RsZB0o7IyWH3W2HwHqLNFnri02Jfyw85wphtZIPJsf1DsNpFzSRpS0pXw3k7fzgMCiYd
	bg57JEs26UISA5JX1FiZZIZ+RuJSDeJ/CqVdesAspAc2/CQcxntMsBRxbSOdzP9W7bhMBw
	TQ/w6sb/Djou6AeGqtF5PheHfmdX2d0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=dEGuDko8;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf30.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13077795e9.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898851; x=1797503651; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
        b=dEGuDko8z7bHVVXx6FUxzIJ8fQRQ6g9w1i3l1OV2il77UR4fwEN4YswEUIdJAIUfdj
         g3bMnxsMkcMIk4ivVbbAIDjJHIC2fGdrip1n2JeA3Ybj0C17VlBiwEteWHc2si2oSzNe
         /BET53QC6l3ie1zhepgnHMUPM+HxKPMMYhgwqF3lGHWO8kMc4gvMETAQX0VvrVxFuboB
         mMk4I1Hb7j14O+0nrm+oiJU+NmaQACSDMM0ElvEnN5ZI6GIyX3wkRX2beB3ihvw/cn2T
         XyggnvuTq/spcP0DdEWY9C8cg4dbAV8h6G6tiZOp0269HX45HaHsoK+Ttl6C4snHb2CT
         O/Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898851; x=1797503651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/YifLyUam82MbLLXbuHkDPFeSKLCfQxR+gE07lJqkk=;
        b=I29zYCAMVsyfAtPhmL3NZFGYvdSwHAEp151HttKz0YK5HBYyKKje0otMqiQcoYZaf7
         efJBjC/DXWCKIzzYwXWwGENOcghNMgqQ1l5gGcGgJN3HWTS35FI+ziDanqi2NTTIkcYc
         gqQlJEt6kVe6VR09LjkNVzsAqPvcemhYJ2uS+RV2w87k4W3qAQrTX8BBcutr+8Eq5cKJ
         4BH8XlbRpkoVU3ssYlvtvl1Wm36ewWOB6yMbccf0J3POMuMWlQKR5obocFVfCBROfhNx
         eZf5gojoSPsIkdp1pIg/LPRIJXUE6xp0v8DINYRelwRiy8Cmx1g0adkE/IWHrEuDy7lK
         OF0w==
X-Gm-Message-State: APuU4Z/GTUYUoZ9R22VPEiIMsYjTq1QQ9/a422m8mUFFKgt/Bch2vd11
	Pyaf5qZypcydisvXza1HU64F9zKkw2EkxTbyLQf/tY+XvQZHhHhANWVMLKkhZGVMNoY=
X-Gm-Gg: AZFdTZeCD4+nvV3y7w0UorufOG7p8rVVO1rN6C0ZIuzVr0PZwHBdbTV5mHcDsSAiRVJ
	5yPyWg9AyJbj8TcdHjkuansr+P066q6idroKqwDFQBALJ/eWn3CygBEW38jAILUQFSwVCOnIjow
	eUNln7zG/0lefLr57TnxP4d8icqKNm8rDJeZHU30SegEf64o15fV3h3xBIU+oFL4b58Kgkj+5OV
	M20zqr8zXDNnAd96dtCSh/etzrj5LIyrU1BrTV8r80RopRYgxy/imTtpsAR+pAkDG7wc+7tXzfZ
	JUpGtsb7IZu1A24fBMpWWdb5NQBq+/+77B+VF+96VeZOvEqFf1/VqpiJaUCbJAE6rXT2j6hmuQK
	b9pnUMgbGSuAK4jbV7V5AeGLzy/zATyFJzWtZf/VvyVZrbouJsoY78Y78ofloHL1/Afae1cHEcf
	rA7A8B/omsP8Ysfcq6ODeCMiyCyyV3lxsp+0XxYLjcrQxMNXNxDJHqeSxyrkSwTHpi+0Sh8bmwd
	Mfy/WWElIBXJwkaPbTm/a4zpac4C04CiUuSUtgZDGR9yke37e5RXPavgbhgVXerP3l9x3hUM2ZK
	FLN8rcOnSnE2ejFGSm2xAIP0lW+6CoOcsECtTKxezbBLKxQhKs8Hr/KgEsMymPU=
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr104647805e9.34.1796898850615;
        Thu, 10 Dec 2026 02:34:10 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 12:33:58 +0200
Subject: [PATCH v3 2/2] kho: allow disabling KHO at runtime
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v3-2-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=13286;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=SjNlvV28nksHasIiT/bi9gb/X4WDBPU6+pfwRA9zuCw=;
 b=GiIOjER1MRVguK3oryJvxqATd7GVtd+XkemiNwwdw9c9hSh94uuYBJDaeWeiAB+lVgHuaJ0k+
 bf3c4fKnsjiBdMj5qS5yRn84Xs3rwFdox886xSlD0U/P/Lc2yrZl+XJ
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: 5874ccn6nje7supgpmrqqbp7kwgam4p7
X-Rspamd-Queue-Id: 0497A80002
X-HE-Tag: 1796898851-403610
X-HE-Meta: U2FsdGVkX18/QKHC3IPQMbJOSA+AX1+pXr4oU/TtErnzWTcPs5WI7aOifxCwSqZnDzE2WrdG2eTyNEnyb+wPoPqENS1GcPmLgMQvgLwzsho8Y4+wQxvjFvSpGAGyBhihnJff5V29XZdSZDA6QY8ra2Zan8g9BWjL4yhPvY2teUEaet8njh+iYcAoo4G+U+1db9zQgq7H1Ys/ykpUJQqR33Qn75ne4PQH/daE1Fp3nr09yujk9p+6Dh3dW9rS1qFi1gtjIgfqBlJ4I6cbWto1kGEUcVK4dsv0iegwx1HCPCaav43SHwutnlBUexx8e/XbG/Hq3ZJchJN0Ot/qwNYLP5B0Oi1oCPk5OAHZz0RSf6g9Nmz0G0qjljTozjt93bR6HCE+j3N5ndQVjn0g9V31TVGLy+P9uMM7Ra4z5kXF8fjwV4Xryxj0+ZIAaUF6E1QfOXF26EOGozI7HW/PrifNQJbWdbPFH1dlakdvLOT9LUIHK/MrXNrtmqRtKzqCYok2LjXtQh4h57vLG3cODVonU+YbZCnIaQi0XR54uxZcoI5pySLDRv/XwCIb/41XRm7N+CkpqNMQY33zpwntos9YLDzt+TB/EcWhUs6ZiWR2ZZYyooyTXR6ztykRkczZxMK8EiW+54pZ1SnHn44BHvTryTHYMLpChX2ahXrOcUL+eIdEkHlogqcXgUVXDB7Ko/oqW4jsxSnoBKErF5MzvkJlp/2sW0KDGcSGkT/Ty5ZGsovJS8M9NDtsTvtS/VpyX0IDNMDsMSp3IoHZLAjZjnGDn/VwWkT1ncU3NwfiYRY+WbDl586LXnJWPp6ebg49zsuT+9/KBsQk6jPElZib92uLsipGO+u53sSwcEnZoSdCxgYr0ao2cSnZXCKVQ9qicaecHsArLLJP/Y6zV1yWI05NujhTT3VwL/enSWdpHow3rFfy7LMgkhvpWwjU4/rIYngVUJIaTdx3lm2fzzxXOaF
 oiaX1Ifw
 dqRcYWW3K0Rc1D1d4kARHPWmwUt5dUEKaVT14Wb/04yhTQ2h+OK4o9jQFNUimljjVhayc1hBwKu5tw5DhAUKXi9Ku0THn++v9sPWY4l8nOKDM/obkWd2nkkoMoUs/nJROQe8t0yjxKQDBtKa1MZzjsPcCvs1JRJtNez8opoHmN+yEOPdM2oII59FtaNtyuTc23kUYdH0+DRTYgdshAJpFYWt7Oh14HUbiKEZI3f3464C8GW2t5DZ1yMSn+6wKk32abWgHdxoTN3wBWqtiPSSzs+EN/glzUbWdfE8U6aN55efYGs8ZG6BBQZj++OOFN0dWh1mRJAmpYX+UDKe54VMTL2QKXKGiKeaGgfPfFcUOWbB/XQbs2aOs+J3sN/8xEJbnptenm/yqvKacJEULZ0GNLnibjjQWYcfeePhIr6Qi2tJoBEXFFGbpCxfp+9UibmEAAivtLTDX0637c0d70wUC0UStQf1oTNFqbVmiKWowW2tQ20C/F7+rJS7cLx2hpRraTUI192M2tnBnF756celU/2bThjkcpXNxJ/9RcDTWxUGjamGr/uFM4BncGMAEhh8JRcwocLMBDjCquGFZkykS3/QHgYf1mwu9P7YYpx+abSNJiz96r1jsuFI9+Z7CRn0fK+QGJHjCKrgAhO4ijoudZjWkP0lO2nOs/Ae1jfXQE39oDiE1aMYrBADuY36om7H8hFTEGeSXb87DZyB52VgqhHoSH9Jishzh4Lvw5vbr2qp9nFsjiPqyT3foinctBW6olwxPMNu4QLR5pkGfagCAHCXWgWBvAhRtQBFOMfMVAsxKl2Q1OO87o/28LTtzj3khC5skvNldA2F1ijIlGwRpG0kvWMTNuG2whlbJPGqc3/uSk/CEnvTIyXAUI7F7+ErPx3Qg8VoTvYIk7/bcBPQM25Mel6gjCIDMgPHeqoQItVcdtKumnpo8KQV7SBPhODwsGxsqO2UF3XwdbKA9qPSzPsD3fQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

The released pages are subtracted from totalcma_pages. After a KHO boot,
CMA areas managed by mm/cma.c may have been placed inside bootmem; the
MAX_PAGE_ORDER chunks intersecting them are skipped, since free buddies
may span both.

Disabling is serialized with a mutex that is held until the bootmem areas
are released, and reading the attribute takes it as well, so that neither
a concurrent write of 0 nor a read reports KHO disabled before the release
has finished.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 187 ++++++++++++++++++++++--
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 5 files changed, 198 insertions(+), 12 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..3342b6e2ee126
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,12 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a2098fdc83bed..37d7ad3aea773 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3018,10 +3018,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c75..3f82b0fa15734 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14794,10 +14794,11 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412d..6845db223391f 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -17,16 +17,20 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
 #include <linux/memblock.h>
+#include <linux/mutex.h>
 #include <linux/page-isolation.h>
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 
@@ -66,15 +70,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -831,14 +835,14 @@ static void __init bootmem_size_update(void)
 	}
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -1858,16 +1862,28 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 			err);
 
 	return err;
 }
 
-static int __init kho_cma_area_intersects(struct cma *cma, void *data)
+struct kho_phys_range {
+	phys_addr_t start;
+	phys_addr_t size;
+};
+
+static int kho_cma_area_intersects(struct cma *cma, void *data)
+{
+	struct kho_phys_range *range = data;
+
+	return cma_intersects(cma, range->start,
+			      range->start + range->size - 1);
+}
+
+static bool kho_intersects_cma_area(phys_addr_t start, phys_addr_t size)
 {
-	phys_addr_t start = *(phys_addr_t *)data;
+	struct kho_phys_range range = { .start = start, .size = size };
 
-	return cma_intersects(cma, start,
-			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+	return cma_for_each_area(kho_cma_area_intersects, &range);
 }
 
 static void __init kho_account_incoming_bootmem(void)
 {
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
@@ -1876,19 +1892,19 @@ static void __init kho_account_incoming_bootmem(void)
 		unsigned long pfn;
 
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages) {
 			struct page *page = pfn_to_page(pfn);
-			phys_addr_t start = PFN_PHYS(pfn);
 
 			if (!is_migrate_cma_page(page))
 				continue;
 			/*
 			 * A KHO boot can reserve CMA areas inside bootmem, and
 			 * those are already counted as part of their CMA area.
 			 */
-			if (cma_for_each_area(kho_cma_area_intersects, &start))
+			if (kho_intersects_cma_area(PFN_PHYS(pfn),
+						    pageblock_nr_pages << PAGE_SHIFT))
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
 			totalcma_pages += pageblock_nr_pages;
 		}
@@ -2203,5 +2219,156 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 	else
 		ret = kho_bootmem_walk_bottom_up(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+static DEFINE_MUTEX(kho_disable_lock);
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled.
+ */
+static int kho_disable(void)
+{
+	unsigned long released = 0;
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Held across the release of the bootmem areas, so that a concurrent
+	 * disable or a read of the enabled attribute only completes once the
+	 * bootmem areas are fully released.
+	 */
+	guard(mutex)(&kho_disable_lock);
+
+	if (!kho_enable)
+		return 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+		unsigned long pfn, run = start;
+
+		/*
+		 * After a KHO boot, CMA areas managed by mm/cma.c may have
+		 * been placed inside bootmem. Leave alone the MAX_PAGE_ORDER
+		 * chunks they intersect, as free buddies may span both.
+		 */
+		for (pfn = start; pfn < end; pfn += MAX_ORDER_NR_PAGES) {
+			if (!kho_intersects_cma_area(PFN_PHYS(pfn),
+						     PFN_PHYS(MAX_ORDER_NR_PAGES)))
+				continue;
+			released += release_cma_pageblocks(run, pfn);
+			run = pfn + MAX_ORDER_NR_PAGES;
+		}
+		released += release_cma_pageblocks(run, end);
+	}
+	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
+
+	pr_info("disabled, released %lu pages from %u bootmem areas\n",
+		released, cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	/* Do not report KHO as disabled while bootmem is being released. */
+	guard(mutex)(&kho_disable_lock);
+
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kho_debugfs.c b/kernel/liveupdate/kho_debugfs.c
index 7bc5ccf325da8..08234ca0042ed 100644
--- a/kernel/liveupdate/kho_debugfs.c
+++ b/kernel/liveupdate/kho_debugfs.c
@@ -81,20 +81,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1


