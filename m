Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 845D0606A6AD
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AkcW3Lyf
Received: by kanga.kvack.org (Postfix)
	id B5FDF6B05B4; Tue, 22 Dec 2026 11:11:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E296B05B5; Tue, 22 Dec 2026 11:11:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FF956B05B6; Tue, 22 Dec 2026 11:11:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7BEE06B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F22721418F7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:16 +0000 (UTC)
X-FDA: 85572108552.01.5C06C31
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf19.hostedemail.com (Postfix) with ESMTP id 16EC21A0006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=AkcW3Lyf;
	spf=pass (imf19.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955875;
	b=0kAce1DfhUpt9rcS0ZLozPisjUeZoz1nVJ6uEOgwO/v/w9BWSJfwstrdEuEbaU4NZQZ3zQ
	Nx1QQWN1YSpd0Da0ooxWd/zpkvH8NFni8aK2i+uxgTKCgBD5nUljpkSV/fvDkj4eDpEbnz
	vudDo2cSHrZ4LxGHjk4rwLiyp1YI0e0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nxe6VnyxCmkbcjog4mltERVjTQsP5hKpRp36HnCrusQ=;
	b=kre+lsjAYHkN55RIQL/wSGs4LrE4I6//nWf+fojL0sBX2++zoFv1SR2+osEKukf1WECOyv
	o74/W+VfSnbU7P96I7iWsUg1JhEt7OKSB8CMrlup/ea3HqyjoOgFqDSbtVlGruBpnV4mXD
	eqSS0rG57dJMlDa+qwCM7BimqD2BKrM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=AkcW3Lyf;
	spf=pass (imf19.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 47D8715A1;
	Tue, 22 Dec 2026 08:11:11 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 948C13F628;
	Tue, 22 Dec 2026 08:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955873; bh=+1UDjW7id6fg0hayFTckjIbkGyHcuOJ2fDC5pM0SVl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AkcW3Lyfz+se1J0YR2FEQKjinGFknwW9FwmHAiBCmFOK5r8cTbI7U3d5bRTkbuH8P
	 h9BsGiTlkjS1yKUB2IzdxJljk5nPHHSEloFchP5ITGPj1iR1M+K5+qV1aoGS2zjtuo
	 AoLNXxe6C7ZR9h+Zt0y1jOwRwazuXiozwbuOIjIY=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] mm: kmemleak: stop the scan thread with scan_mutex held
Date: Tue, 22 Dec 2026 16:10:55 +0000
Message-ID: <20261222161059.2390225-5-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 16EC21A0006
X-Rspam-User:
X-Stat-Signature: 3izdyii4jxhofeq7gti8x4s5znusrj1x
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797955874-127358
X-HE-Meta: U2FsdGVkX1+S+EgMf08HBsRDpoxA+QoNRbnIzggPEK7KiCwpqi8yYq13YeX9aAxE3xssgppQlCNMItoxI1lp1rs6VdR2wn5dkwr8/Em0OLP6HbH2247VLBBEqzqjqwz/lECKP1iWl0eYisOJQuIQRK8b2Fx3tZdvHcS6vQfPSxliVOiUjBhBccmuhvFzpCF9dhaXJjTijdwAYSvqUDTZXoeG8EDeSNs4t9c/ceI6FKIuMd/R0B4eG0AM9miZWx/EisAcd94dSKmKMDQNdxsgJchBX2bgf1FlMPLcNg6ScKYUKTiqrp/bTybSl6jDveSeSva25KB+mhLvHu4BOp0j6MSR8zoSRw7YvjNZf83dAKdbfkZMaj5KX7yvzPtJuSp3t8ojwTQjIrD+MRn2irQns7gVCN311j2tymdSpsslibYtez2PDuYitYNbuv+HUEiAGiHKKiZpenL7WDVwNgJMVMZHWI+ASZG8S9cAOEy0JdmgGyRxusbEIoQdFjFk+WwjJ63HVb3Sw+fjLxAeIcWn1iJhvPxC4zyi3djLjCAoobMZ5K1vmiMkfs7AiypMhBartNqxKey28TCF8AX1j7CWMWWUw+F0UE+2eg2L8pscVObHrMVgX06XSyRFUoEkVqkR2jwvjFq1HaXBbJUuLbqX1Jjq0nUvyJ7E3Ar2XxyZVJsEsBaQwFlLiZOYxxxuwfKPnz33+Qd+1g3NiLkKb5PBV0plCMDfPe8wjVFeWLqDgY3wlTIP3ktkRNr4bFnPSNfI48dE6wdCmerZeCP+CR3pVf01Hjl+AY8+vE1YmG38VJ+/GRxIZmcnc3z8NXzRzRrswLvyXMMiBrPLJqKLLNx/qoCQreYWbYVxElsPoM/aSe3o3DZesT8gjZX4I9v7twaIYlUBXGpvOIvDgQneQI8dwsKghOHcwTUkvXQmHfNi7nzXOqGabTTCc2MMakdxrmK4X57AqLINd/gWnf8aARJ
 TR7PTzRE
 RMaSzqsWDqTm3a06JNJ/LQsZqk+Wy4BXSPXYJnXpA0XSzYgb6U/528HaMQIGEHWKM1qPVoZXKCO+X7VMkE3Ms/1HdlSAuobjZQ7eZ/cLv7exkSFEdkKsktTY3QcdsEzu81wIOEzSwd/6qEHHxQVFj801trPvgFw6u+/U+ZPMw1dk++1r0xKy4fK/UMyAY+jwr3dGbGm/ICytgw+OBvBrLiYKfCcMQRLq9CFKPWG0lMR1YqWozXNxvBxHpHy32nHtlgoV3hEYHQ9bXSe8kRhEuSueFwBVejyf1XpMFZK7nAb2ttib8xmnEIt3HAIKvEsK2HWTBy/QpKyiPFv2RvknzaEsv0ouySlX6yRXOixdFBVYXl0moNJ4o4gHtz74jXpQmFSpDd7t+f77RcwFq3+RizyV+cXsYUmY/JtlfB4AHxBJbbH9TavwSNZ6+/9oZ7PndfaVDs123agxqfwah1a4IMCoDxP/MCLrqKaqU2+n78cNOrtz94E1oQElcN8nsUxn/w9lPkhqAG+BYDZdHUaSvRRSj3/EyjEcKIyIr2nuGGPjgfo7LHl709oebV+ow/GslcgypOxy0QokVi26DqEzK7n7zgkdXKmtZ/iy7mTlHkB8YqNCn2QyHNaTl8EitMoIMNBSD+roDhf/7kEo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmemleak_do_cleanup() stops the scan thread before taking scan_mutex. A
concurrent "scan=off" or "scan=N" write can stop the same thread,
calling kthread_stop() twice on it. The second call can use the
task_struct after its last reference has been dropped. A "scan=on" or
"scan=N" write that passed its kmemleak_enabled check before the disable
can also start a new thread after the old one has been stopped, which
then keeps scanning with free tracking stopped. So can
kmemleak_late_init(), as it checks kmemleak_error before taking
scan_mutex.

Take scan_mutex before stopping the scan thread and do not start a new
one once kmemleak_enabled is cleared. This relies on the scan thread
waiting for scan_mutex interruptibly, see commit "mm: kmemleak: do not
block the scan thread on scan_mutex", otherwise it would deadlock.

Fixes: 5f369f374ba4 ("mm: kmemleak: do not acquire scan_mutex in kmemleak_do_cleanup()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c33597ea-2b64-4f63-88e2-d70a5fa0dd28
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 62fb469ac941..d04372931f3a 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -2289,7 +2289,7 @@ static int kmemleak_scan_thread(void *arg)
  */
 static void start_scan_thread(void)
 {
-	if (scan_thread)
+	if (scan_thread || !READ_ONCE(kmemleak_enabled))
 		return;
 	scan_thread = kthread_run(kmemleak_scan_thread, NULL, "kmemleak");
 	if (IS_ERR(scan_thread)) {
@@ -2299,7 +2299,8 @@ static void start_scan_thread(void)
 }
 
 /*
- * Stop the automatic memory scanning thread.
+ * Stop the automatic memory scanning thread. This function must be called
+ * with the scan_mutex held.
  */
 static void stop_scan_thread(void)
 {
@@ -2604,9 +2605,9 @@ static void __kmemleak_do_cleanup(void)
  */
 static void kmemleak_do_cleanup(struct work_struct *work)
 {
+	mutex_lock(&scan_mutex);
 	stop_scan_thread();
 
-	mutex_lock(&scan_mutex);
 	/*
 	 * Once it is made sure that kmemleak_scan has stopped, it is safe to no
 	 * longer track object freeing. Ordering of the scan thread stopping and

