Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A891E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mXHK49C6
Received: by kanga.kvack.org (Postfix)
	id 54B896B05C9; Thu,  3 Dec 2026 11:44:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 523516B05CA; Thu,  3 Dec 2026 11:44:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4394D6B05CB; Thu,  3 Dec 2026 11:44:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CE14F6B05C9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2A47D1A07A8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:53 +0000 (UTC)
X-FDA: 85503246066.04.5FEFE32
Received: from mta1.migadu.com (out-192.mta1.migadu.com [95.215.58.192])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2D4E214000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mXHK49C6;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316291;
	b=2kfBLNgt99TM9tM5yAIXiI4YYaRqMbMR+J+h6YfOhL33belv/9I5vFW1OgEoUcqJKLMypO
	V901s2RbQLJ0Um16qTV9BRFNnJS7yvRKksAYWc6s+ImScigVPb6wLkil9xlF3aQ3EgkuwB
	XGJTTtTxwW0OLoCE5akqQNU/lIPXtvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KdJUWxOygD2MGbTKtRoW47T6IHvXEKI7Nqqq0pri8pQ=;
	b=PWgjImYaagXVns0yfsJpQKa+e4cNXjyAMbUFZNhEgE+FApmIvbUhRmdRs9TrsJc4hv/QGu
	HvHSJHTfnDWGfiUFbnxoK/h0zTa9ljGuSfAhC54N2+zUlQ9RjEWtFA4lPiT3mfEwbxF7jx
	igkvnnd5XZmT6z5ny7HxrEtIn4wUsaI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mXHK49C6;
	spf=pass (imf23.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.192 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2aorcgePfeXHZW079XI9aXwyCdh+hQnzzb9RUeZeoBg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316289; v=1; x=1796921089;
 b=mXHK49C6lz02IyZWRGPaPDK4FIfKEl7URCM3t2e385VgeCxUkP0/Fp0V3XItgEsYIyG2qFCT
 TqaGK5L+6QfpnaxmjhMQn1V23N3nXKpALuNLbfDsR70ig1h0gRY9dL2OKgHfJf+CQwLYUuqFHGH
 uyXegGC2Ui1qOYd8r/tSDeSY=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id fb1029d407914554;
	Thu, 03 Dec 2026 16:44:49 +0000
X-Mizu-Trace-ID: fb1029d407914554
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 14/14] mm, swap: skip the overcommit probe when removing xswap
Date: Fri,  4 Dec 2026 00:43:36 +0800
Message-ID: <20261203164336.864691-15-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164336.864691-1-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2D4E214000E
X-Stat-Signature: i1fjjqehwbbpqug4frcfq7gcdfw1e6qb
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796316290-438999
X-HE-Meta: U2FsdGVkX19x0mXP3N/whJnHUEKuhdWrtFOhaAAoYYIBSVvurtctXhzLInvimPZiOEDnmotS/QKYtOc46Gk/UwAEpbXEMNESqx/gPpGYpiIde3+Vr0QqV5f8Q8W2egkucWstA8JV0fnLLHN2dqmulrPmQu5AjGVcEXV35mD6VTokfznfAvpSvvaZ5FjAAUYYlYeFpO6A6AvLGZx/VZDEVDHXWQo8F1IEKgKL3fMp0/3iv/pRJNro1zArB70ZjfHT+QN7AZ/QjNlq561KURRe5sAmznS2fz8LhtKcgF71L9KyQd8GZoCxmGxvHCKGi6iiBoOt9OpJzzhcBkQ3dh+YLGs9I+9f63+6ukglKmsmdH1kJhoxhoUuIBQnn7omJosalKly08ny6q0OrHSMXFu9nyhribb2YhMHS73ysPpPIS//pBHKV65kP7WqBMtRYNBq1ZHcUFkI04W4RrszWjt6ZRvmkgN00oYUMzhWRDQvM+qQPCRI6F+oo6KszXJ+EByE615pZC5jFwzL6kV4q4EP4nvFbdpxENWE+WapDczELGWXA7Fjg6dnQ1WQXbVn2zJGoC+KwaAhUFmyBfpHEBVJ3DnD1jvX+O+pelwLsk/lKFu2IUvK6kZZNdIxLgGGKuYhAKwTZWydk8+tr2wpkSvT+AnBVVze+SH8HxJD5hqrF+mO6HWyFh+Dzlx1+QzsdT9EaUSxJPXK7wgTfEmOROTk83WlnC1CyQI9qLLc0/Rp8vKJtjJ3wNAAfqzGBisT3jLhqZJ+71iBqxRxNKoeOjbJ495+slPfZlU2pJYlNcAPFer/ckfrxS3eTu0mB+6Ww2NCsIZpD6QBx4T0pQk/b5DwTREviSqn2iXltBtbqhrbYyEKk2avNg0Ss19qJqPtTPpJyCFhl00rRz1HEOxLMI1UkYClS2Jq48uM9qXOM3J4GT5vZk5pgOUKMzKRg08cK45TxOnHIOm0LwQNfKDg3FA
 0TF/mshE
 cPJbuW+1k3GvGW+ygS0GpG2GXYEJSTCijJ06GJ0FIm1SYJYXhJjgoBQqUAvR2c0vyH4ki4GgWqMG/Ij/m0IZ6iTT6k0F2RREgKWrP9vjRc1f5uuawjSw9PubHkd8LMqhnyyL+gPBOtL9pIgITJ9IKenpbJgSUPTK4A+Ub+coDV92kw/Lgx1h82WYpWEb6ILfGG7pvpj7gIRHEIZX7oaOMjffgCw/oK5x04K+L7AWshlWXLPjGHebIyHitrmCI+0lC0Le37F1ns+rOzcj6lSb1IemElH3VmH67Sqq39qZF0EeFLyg1vn8HqsO2oJbETJApXtVpazkm0druIQttdd2YmoyNgrAdzPhGyYS9Wwf/OZ7Gx+yYAWSFBvfCW2uBjS+OAdpp5Iw3NPlzuQU5/lkyXdps1pANdSh9uTwWMp7KsWhmFzHM2tcXnRazVoLjmRmmBXStSeEhXkV5g9x2DQqiVQjuk+zgN9+JgPqYUh5fMwivbangDMN+0b9yfIgxuyVc2vMigealwvUPQzo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

swap_info_remove() probes whether Committed_AS still fits under the
commit limit left after the device's pages are subtracted. An xswap
device's pages are its address space, not backing storage, but they
raised the commit limit at creation. A workload can commit into that
headroom, after which the probe refuses to destroy the device.

Skip the probe for xswap until the overcommit accounting for it is
settled. Real swap devices keep the existing protection.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 6c1cfa0d693b..c66b4bbc3af7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3703,10 +3703,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
  */
 static int swap_info_remove(struct swap_info_struct *p)
 {
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else
-		return -ENOMEM;
+	/*
+	 * The device's pages are its address space, not backing storage.
+	 * The commit limit it added may have been committed against, so
+	 * skip the probe until the limit stops counting that space.
+	 */
+	if (!(p->flags & SWP_XSWAP)) {
+		if (!security_vm_enough_memory_mm(current->mm, p->pages))
+			vm_unacct_memory(p->pages);
+		else
+			return -ENOMEM;
+	}
 
 	spin_lock(&p->lock);
 	del_from_avail_list(p, true);
-- 
2.54.0


