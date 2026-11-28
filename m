Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CA8B606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9EnPSyo
Received: by kanga.kvack.org (Postfix)
	id 484006B05BC; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4346E6B05BA; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3224D6B05BB; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 14C2B6B05B8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 97D69807CB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:03 +0000 (UTC)
X-FDA: 85486052526.27.7E60F2B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id F27EC100006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9EnPSyo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906922;
	b=2/v1qNtCpWl8n2IIEipCZSDye2lE8LZx2z3SnlB7GdieU7sVJ+1TIBoczbYu1TgqKqp55z
	atn3YXEy0FEEJUdaG+o36QiIk51C38eWLkOdjqXRvUzBreq/2nbwwLBz2niMbLG3NToEZW
	vOGwSTYOCxpd+ypaXmvrJVM7msnMxoc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=reAiNa8j2DlSNO0P3PxBUkgyd7/F7pvKjNQN8jQWdhM=;
	b=c3BP0CanzQmOhOHKl/OKBSY/56yaxJmSBnovn8ThAeFEmO16XxTmgBXeTQvRqiEpUGVSHk
	96nK+NiE25Ay/QOdGrsWd+b7Kc4HsFUBO59RNxDhUyIgJK/ucU/mPR73znCyZyhfb4OYw8
	Cu4hEPtK9b6ThHJmeZbcuqskwwFLSTg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9EnPSyo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2833961195;
	Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E631F00893;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906920;
	bh=reAiNa8j2DlSNO0P3PxBUkgyd7/F7pvKjNQN8jQWdhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9EnPSyoyJuMfz8kkNIdYbb79Fl0ZqwLUaeVM704RK4O3MQ19x09Pyv5+r+83t2QO
	 ma3vIYfMKTJSDmskxkqmpaBaghyJi5ieA+fshufg4yb8fHBKeF2AO0T2Rdigv+WKnP
	 wZ9M4k8IhO84s7KYuRIvTd9cMpcE9OnAs9LSLSqJ5JGshY3/ehc3tk4gQfAIhWdPf9
	 RvFFm3Szh8HFBeBv+2dpPwYFSfwugS/BJs+hzxd1tocxfB02FzNFKsRoAeZVEbs35p
	 ZVpwCso4lL+4068rILi9LeBFj6rL802t1dsDajvYpQ9vrDATJWx/0FOK67idM+r+w+
	 6AI97TaD4qXvw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than access monitoring
Date: Sat, 28 Nov 2026 15:01:51 -0800
Message-ID: <20261128230153.590355-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128230153.590355-1-sj@kernel.org>
References: <20261128230153.590355-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: F27EC100006
X-Stat-Signature: s9fqhkcq77jbchpzymdnjj4guyhferys
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795906921-841826
X-HE-Meta: U2FsdGVkX19Tz7f6ACs78W2HIvpya8UFBbyYTUGpb4iS9zxZJNt6lJXMB30FiYPaysIhzQzyFf7d+SZp1eV72jH3meznWrhllHKaA15dyL2XK4kScKmxTONezHpIX7a7qwM5WHNdQCB0udFfwwgPC3KO85/WATocF1NNMyJ5/2cG2M6xlB4yVCZWIBq7seYSgLjtBhrjvWhsBh/JR4zQGxFVCix2ngXyaWNnC7XzJkrTHaUdLpS2C+pMr95zEi3b8ZhS5LNww+t9gJkEyhBYPfkjJi38HOKy2cJ3ySXiaAFjW/fezXfC8aRQ/J5y/YLK3Cu1h30tDkVTPZ1cel6miMIB5WHHlaSs6wx9fqrDqxXCl12rhnfyM4HtS9zvTbvKozg0Jlasn9yKayDVnwAXgg/QsonGh4k3ZoGJ55d5Lsc2utOvhs4IHIph5Ufvs8mn7TSJQfMKK5WBprApUAVxvtNpqNZw3xVxfNn0uiIhfGIMvncH9ZFXSTst/Pi140Eycbfgy62j502vIokeXd0mgU1VM1B9RejyS2WlWOG50c7+rqtOSFJTXPiJ3sk4Its9eoRbvVybZ1mUic0PR2K5/xTJHv9xdR6HH+fT5yM/tfZVq6HyART3sEp1OmiS5RwiN+9FnIYDgsYiTb7YrCaKa1lkPOExiCGV5nNPzP0OehpjzPgy+yYkdRZlEVTYJp7uSEMkwXztp6N5jAYeBsr1Cj7xPbFs2kio5xzogl6z4RnCsgP2JFGzwOAP651Z/+PR0zO4Ji83NS8sTiDujPUvue0oEyCSuF3rlwTxMGjUKEwJ5YcKB9UIC7Nw/zmf6jQbXOV4bJq7MQ5WQ91Yn3/5jJOv7OSQ9MhkmO/DEroeODCm9QNli0OyfYsFExgkeOumDOf6jDsHk2vx9Ub8O+OTXh5WQsGqrpEQPJDQFl8ZQuGcKhzJz131l/KWtgH4c/yThys3QEslkeDPguLHfHI
 0nlEdVOC
 4qyTCUE/ebgxUTaqrWJq41UD6/0gQFsY0gzbLD7nv4hizBakql89z923xHvX0XCdAiNFHyolXf0nw/NFEEl2YnNL5hgt8gz7GbScMwCDnchavYkAD0c9eNXD3avmVapdYFvZqHsmNIZOv8330uQgEKmnyewrTH543eNf4/QVyUGliiK/eXihI5xYSHskX29L2+xOZGfajRyg4w/t1zW+twj36qGs/QGpflTSc39oZ4EGPjUQNet8Ziluy+a/6dljmqhlaYAdBqT81PhxsW2mRmdTxug3DaTOFAZzyOaK7yIwc88nwzZO8Bn9ygXJIOwDBr0h/CQWcOc84RNRJkDr3glVeuPhWT/Fgal6ryd5BZdFomJvJwz+fTCABXsmSJbKlMmkAJMBUnEvExU/or5wbamZJ4x1pEs55AWwmFI9wvMeznJV6LP4E+Q2EsC1RplrSGy6tOVpMEo+bt4Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON was initially introduced as a data access monitoring tool.  It has
been extended for access-aware system operations with DAMOS.  Recently
it has further extended for general data attributes monitoring and
attributes aware operations.  The Kconfig documentation is still
introducing DAMON as a data access monitoring framework.  Update the
documentation.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index a33f21c56347..651b4fd1a844 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -1,13 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-menu "Data Access Monitoring"
+menu "Data access/attribute monitoring and operation"
 
 config DAMON
-	bool "DAMON: Data Access Monitoring Framework"
+	bool "Build DAMON core"
 	help
-	  This builds a framework that allows kernel subsystems to monitor
-	  access frequency of each memory region. The information can be useful
-	  for performance-centric DRAM level memory management.
+	  This builds the core of DAMON, which allows efficient data
+	  access/attribute monitoring and operations.
 
 	  See https://www.kernel.org/doc/html/latest/mm/damon/index.html for
 	  more information.
@@ -36,22 +35,22 @@ config DAMON_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_VADDR
-	bool "Data access monitoring operations for virtual address spaces"
+	bool "DAMON operation set for virtual address spaces"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that work for virtual address spaces.
+	  This builds the default DAMON operation set that works for virtual
+	  address spaces.
 
 config DAMON_PADDR
-	bool "Data access monitoring operations for the physical address space"
+	bool "DAMON operation set for the physical address space"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that works for the physical address space.
+	  This builds the default DAMON operation set that works for the
+	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
 	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
@@ -83,7 +82,7 @@ config DAMON_SYSFS
 	default DAMON
 	help
 	  This builds the sysfs interface for DAMON.  The user space can use
-	  the interface for arbitrary data access monitoring.
+	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
 	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
-- 
2.47.3

