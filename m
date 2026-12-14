Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B2C0606A324
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Moio3WQu
Received: by kanga.kvack.org (Postfix)
	id 9179D6B05D0; Mon, 14 Dec 2026 13:39:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C61B6B05D4; Mon, 14 Dec 2026 13:39:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78EE76B05D3; Mon, 14 Dec 2026 13:39:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07C7D6B05CF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 926AF1604A1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:39 +0000 (UTC)
X-FDA: 85543452078.07.3F18208
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C05D8C0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Moio3WQu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273577;
	b=xfW4Ke21P9qLY8DHELZaLx2gwZ9dFTrvbHO0Rgnnw0lntAbNShyhYQeA1lAf6nL5oKlGj9
	WCywG7PKyB9jtePsUV1xSTBb/1cPNLvnR9DOxPKHKaprKzPaXdgt16VQpCoXMeX8WWTAoi
	LjryInwCpU5CfgmmRHTuZvm1subcApo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eoLgawF6+9TCKCq03cFe5BeOw9mayPIUGtHYhMgFFbs=;
	b=XrykRuaK/fMrTlEK63VMKJqo5a9AMz9Jro68dDIdJ/AXZPIfPcGTRGo/d78lYND/fOymaF
	XNdn6mjGmMAlGjDin7sCQJyPOmWVC8fI8UMrlkjm9GP4CUMBHzGQb/zJVD1hGiNjp422UQ
	49LsnZE15fQCdCg8Jea80tY6beHFZz4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Moio3WQu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EC7A62376;
	Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB121F01569;
	Mon, 14 Dec 2026 18:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273577;
	bh=eoLgawF6+9TCKCq03cFe5BeOw9mayPIUGtHYhMgFFbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Moio3WQujCG5jqwZIQTiq7yMn6XQriRzMXZot31x2zC+yiAJ8YeoCFyWccNhLSrVs
	 nXH4FR4qtZXqwPPkugL2lOV+y4ekG+LUluMARSSOG3+zUIN5AtrdCAds0ADMn8tzzA
	 2jOPWYUx2ImWGDP4K5BpYauT/LIClBFbN+EZhyGIXJI1/Ql9ebx12IdwotlVSGmHTc
	 mEPdDtre4FiIIdvVm1CC+hXSqT/7V+oyaDc9/jbcc1eAMxUA3lVrMyLPg0z8sG5bO/
	 Q8ePJVMzIaeTJXVkY4HSIBPoFxRtpbLBKO1JW8L3vGSE1OQwA0vj67zQrI3IsetmG3
	 2z/dqXZc38EUQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:22 +0100
Subject: [PATCH RFC 09/10] lockdep/selftests: test the page fault wait type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-9-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5448; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mwtuXjxR2cY1oCiXWDtyDKLXGNtECM4d4HsJul8SIZ4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe3YNw4lFI2uslZY91JYcgsWzQY/XwSYXwT/
 20/lJpZWGuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3twAKCRCOsFbVPuyx
 LQ+OD/4s2tRYmWp4ltPFuVulJktjtA6BJmVuLWDF6jAJ3c3HzeVR1V3rhPeYr5p2Qg57Eg4zy5y
 tt6VLWT0iOAuyQqvT/ZrVeLuYRJaq30YVbBxOfIHin9wcW5vWGL9mD/NL6KG+xTeR6wsiMgEjPv
 XPVKfo/jPIh32sn9jKMs8MPcb9IhSf2Qk3LZOZ7LrEDF+5+d4wcLl+iEqf9bo5ei8kdx2HOuGYl
 43/dr6AQmFhMXj2jT2+bObm1m3SYdbj6UWCEdZekZWdwnVlpq66QESJz064f5A7CZjE8QozOryj
 Hq+yhaZaAbeQcPhiasU1mxgCtZP4lJiWdvOA69+ANzIJLnXxahYI++cjydyr2HhKiVE1r9sL2mo
 9x+MbFlmsEL+HezqgSDz2Xozu3RO6Wy6c/j5pkJkYUCtTG95thye4o2eKL5wW+Bn3rriYWCk3UT
 QhqEEZtne9WtoCYuDiLzVWAh2uC1oycLwZKFSbUjok8/NpAULNqy7ezEUNtJnn2cXd5eH/jSU/h
 Vfh/Ho8vooo9AjrDnbvaQMhjQ1f1VQXK0LGzw/N2sCf45UtL7na7aZ62QAymVkFlN7IUJQExrpu
 UGqBwT+0kE01AK6fDE/SSe2ltWD7YrYk1hvAKRTl5/0fZ6y2ivdTJK4wuqkL0vhtS1ps7zQzEM8
 TAKRUMTxDuTppZw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: C05D8C0019
X-Stat-Signature: 1hkdji4stwi5b7rt5qys3bwrb7jc3smn
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797273577-149739
X-HE-Meta: U2FsdGVkX1+Fge1SBvN4bdYN1EBklYTVG50wfGPAbNjdM2nDu5PZDxTe8leshRqWkCRo6D4BCSyfb4XLEIDRvtrE6sJtp7feYXK4ssJpjT8Pd9tVnajV5EejEOx4S4vuucxH5VEwajoP+zYzTBntiSX4YAF5uu/JMP1bYizFNJiDzV9SnkSEFVxCledDYPiPET35oXMvEZhbkANb6HNvh2Pf3OksWETmXwK99I33ur67uXbz0lKqGDctmaR4LRTafUimhTEPy1n1dUS3apyC4SMKIdkzA3uiUuniCuVXhfvgW7VjV6cSck3p05tPUh+pUpwT0KuMYj3Roqq7cEzoDLPP5qSKBNOUopSEdTb6i/lL7cFOhUXIPErdKy0y4Yc0QOpexpOFnqh6fU5R7763HN6B0pV1zm9EnClZSSOwwlAhb1MJd1SQEwZ1LkjxOK21jhRyq+uIeSZFp2rGNh3dZmHf71LMZFm4MWQpiB3QP5kpRKB9UlbDC+py9hdTBamzRSQaJFbO/mocC4IeCJibNgNXlnHedHzQ5yfpeZ3YxMgglmAcmserZHumXfvJU99W0sjgEowAWemljbiOBZNS8Agfp5hEqCo6RzgOKwRjr+kXXrqbib+MyOBse20Q6CKpPpYY0OawD2ZtjuV0kqJZvCfAFCGutGejuD5Qnq5f5szw+tDI3mZ2hoGconkCjs4cWO1gMaCyc0HYaAAw9ZStXsu1Kp9EqIONa8r4TXFiBGg7+soE3Ux142GyI7NNghzun7k8YmUQMfLEhXq9Ps1sev8s06jVFeuRUN0oO2lqJ+xSHyKEKWbgngHA+tobpUsAPKUY/pmNJcSGy1XC0qpUrTCMqa04ytwWXvs2gz5hYhYPsS7ISseNTLzPL4Wg9fCfCocZmQ7EsdUkcNlUdCp+xJaKWwMWA99WH+/U6AdA4VQoNXixYUF8s/cJVjCR6aKyVBNQhh3IrIr8IdXwzQh
 6ZfYNILs
 OygTNRcjJRH/EInQ1skb1+An/Os72TOceaq6oEKXsRF+EX58SAbnnO1qsaVCUokUSsTo679b0ZY9pqwLlEEb+yxHxOBM4Qz9CMwaZJIdDGmEAYb1AnuTjCWMxwSIWhNhMOP9LoEfiVn2teaBUq3yoS0uwBN/UJ8ObInADU/QwOlOsoMqNFF8mYAhwTqkqUkGFZsAkns/i5G8vLAP6rqbPXbkcDAE2YX4801Ov234Q9j2pAJkKffbdLf5w3Hjdt/qTUt9OJ4T7H0G4RnF8iet7BePW0CQbAdWERaUzWJGaluBwAzzzbmKEc9c5V2wr9jOrW4YTZbNfmhtJW7tt2tdaxOn+Q+vxF1eM1M7fLt6Yc1nT9k/7JrNekxS8yP1hya0Pl5rQlU0J01hoE7erw7JI7OAgv8AwqxWjvqa00koyIu1tpqjC2Rafmx4tNCe8JGlfu9C/aNxuliHnynk7gg4JeFVuyw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make sure that a lock marked with lockdep_set_nofault() behaves like a
sleeping lock that doesn't allow page faults:

- it can be taken under a mutex but not under a spinlock
- a mutex and another marked lock can be taken under it
- a lock that needs LD_WAIT_FAULT can be taken under a mutex
- but not under the marked lock, not with another mutex in between and
  not when the marked lock was taken with a trylock
- a trylock of a lock that needs LD_WAIT_FAULT is fine
- marking a lock whose class is registered already works

An rwsem with LD_WAIT_FAULT stands in for mmap_lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/locking-selftest.c | 162 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 162 insertions(+)

diff --git a/lib/locking-selftest.c b/lib/locking-selftest.c
index c3d976c801bb..a84b5b1a3dad 100644
--- a/lib/locking-selftest.c
+++ b/lib/locking-selftest.c
@@ -2643,6 +2643,166 @@ static void wait_context_tests(void)
 	pr_cont("\n");
 }
 
+/*
+ * A lock marked with lockdep_set_nofault() is a sleeping lock: it can be
+ * taken wherever a mutex can and other sleeping locks can be taken under it.
+ * A lock that needs LD_WAIT_FAULT can't. mutex_A is the marked lock, mutex_B
+ * is a plain mutex and rwsem_A stands in for mmap_lock. reset_locks() resets
+ * all three after each test.
+ */
+static void nofault_locks_init(void)
+{
+	lockdep_set_nofault(&mutex_A);
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+}
+
+static void nofault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_nofault(void)
+{
+	nofault_locks_init();
+	lockdep_set_nofault(&mutex_B);
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_in_spinlock(void)
+{
+	nofault_locks_init();
+	spin_lock(&lock_A);
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	spin_unlock(&lock_A);
+}
+
+static void fault_in_mutex(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+}
+
+static void fault_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_mutex_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	mutex_lock(&mutex_B);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_B);
+	mutex_unlock(&mutex_A);
+}
+
+static void fault_in_trylocked_nofault(void)
+{
+	nofault_locks_init();
+	if (mutex_trylock(&mutex_A)) {
+		down_read(&rwsem_A);
+		up_read(&rwsem_A);
+		mutex_unlock(&mutex_A);
+	}
+}
+
+static void fault_trylock_in_nofault(void)
+{
+	nofault_locks_init();
+	mutex_lock(&mutex_A);
+	if (down_read_trylock(&rwsem_A))
+		up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_after_use(void)
+{
+	lockdep_set_wait_type(&rwsem_A, LD_WAIT_FAULT);
+
+	/* Register the class before the lock is marked. */
+	mutex_lock(&mutex_A);
+	mutex_unlock(&mutex_A);
+	lockdep_set_nofault(&mutex_A);
+
+	mutex_lock(&mutex_A);
+	down_read(&rwsem_A);
+	up_read(&rwsem_A);
+	mutex_unlock(&mutex_A);
+}
+
+static void nofault_tests(void)
+{
+	printk("  --------------------------------------------------------------------------\n");
+	printk("  | page fault wait type tests |\n");
+	printk("  --------------------------------------------------------------------------\n");
+
+	print_testname("nofault mutex in mutex");
+	dotest(nofault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("mutex in nofault mutex");
+	dotest(mutex_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in nofault mutex");
+	dotest(nofault_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("nofault mutex in spinlock");
+	dotest(nofault_in_spinlock, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex");
+	dotest(fault_in_mutex, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in nofault mutex");
+	dotest(fault_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex in nofault mutex");
+	dotest(fault_in_mutex_in_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in trylocked nofault mutex");
+	dotest(fault_in_trylocked_nofault, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault trylock in nofault mutex");
+	dotest(fault_trylock_in_nofault, SUCCESS, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+
+	print_testname("fault in mutex marked after use");
+	dotest(nofault_after_use, FAILURE, LOCKTYPE_MUTEX);
+	pr_cont("\n");
+}
+
 static void local_lock_2(void)
 {
 	local_lock(&local_A);	/* IRQ-ON */
@@ -2950,6 +3110,8 @@ void locking_selftest(void)
 	if (IS_ENABLED(CONFIG_PROVE_RAW_LOCK_NESTING))
 		wait_context_tests();
 
+	nofault_tests();
+
 	local_lock_tests();
 
 	print_testname("hardirq_unsafe_softirq_safe");

-- 
2.53.0


