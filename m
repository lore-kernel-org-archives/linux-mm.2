Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22545606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNcvdH+3
Received: by kanga.kvack.org (Postfix)
	id 2B7736B05BA; Mon, 14 Dec 2026 05:42:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 295706B05BB; Mon, 14 Dec 2026 05:42:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CD486B05BB; Mon, 14 Dec 2026 05:42:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F181D6B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:42:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5A56DA8891
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:42:15 +0000 (UTC)
X-FDA: 85542249030.11.4E18FB5
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	by imf15.hostedemail.com (Postfix) with ESMTP id 66C47A0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:42:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bNcvdH+3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244933;
	b=mR3/u0yLxN+YECEF9GbFUY0iPDi9FrQLDCy0mE4JRgvZZtLOyKRox9uw9KIbBTPjCj7Jyq
	W5d7dTpFcEcZ0PA0KpuHzGzJJTCpAIqf2i+0R1kaosnv9gIDFRTMSLzBQRGs6R68g6QbiB
	SwaeHnEIdPj/gDQ5syYmJT36WgFKLG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1VILc0I6qd02HZyXPCcZEocPOPOab3ulr9klPQ0wyRU=;
	b=pV7T8BnWj+dKAKJfNIsUEFdkPJGDIMLaZURYIInxLa53NgkZp9BlLVSe3dhfGwvuUOW2Q9
	ag4pnx/MLKWjevz6ceVLmvtbgz7i+GmT8i1VZwguCAVVNQTYjDOWDG01zwtqNSYe90sxTc
	7PX2MjVyvvNQFhJW8UHhhHo+u6Aklb4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bNcvdH+3;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zHdVVY64cCeTxa0xziYPoXO9ICqG0gTqcLrG+rBFz+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244932; v=1; x=1797849732;
 b=bNcvdH+3/V6A/Q0n+Tdqk3sc1/IQ/6GcpDDV0UWYEIpGBSnsDcfwIcGBtqDyBARET4fbeGEh
 L2R9yoa/bE2ubSncQLuYtpv8TG2bEEIiPEhODbSeRc9qiffmNN7vD1MiV/k24rDUq3CvyVpYOG0
 FJTFloxQYZERFbb1KzfvtXVs=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 0b09d35549d53bc1;
	Mon, 14 Dec 2026 10:42:12 +0000
X-Mizu-Trace-ID: 0b09d35549d53bc1
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 3/6] mm/ksm: use the helper scan_should_start_new_cycle()
Date: Mon, 14 Dec 2026 18:41:42 +0800
Message-Id: <20261214104142.403609-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rntwee6fnped7mcpmfm7mr9ae7t63waw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 66C47A0013
X-HE-Tag: 1797244933-736565
X-HE-Meta: U2FsdGVkX18bmcc4FC3TDGnvpEt8BK9XyjfVmAWeqUlZwmDC2R38XePlw8mOPRd36DqJBc2Z+FFnFs0kvlcPIZ/BGqYo+ApjTC8/TtxXTvMu464HU6D26knOyPkf6Dr5qv3UlsGHfUQX6QtIc62CKYEQS/P94b3w3jYilKY7tq7yaWces1yAosRrrT1dJTYnASdguaFHJ/df7+fAaLvDywlYJeWc+SsIETGoQO+cKAgN7r6WLNFZ78KLQ89oCPEHJ8j21U3301J8WswSwEArW90Rrn/sQ3gECEfeOwt2j6wr+xVLa+rnBbGJ6eOpU5DorUhfzE4qyLZpkTLuMOmo3cewwpUDQmfocNGxJahVK1C5eEBtyQAPXTaCOSSMVowZ5Evu/TbJnIHYc1uS031x3c4QVFY9KeNoESu/dC8LcnJkl1PaA0sDGiK5bpxb7ypko5e1yZRDk/NTED1X0ySk3LpBtvOJ1DuGMbq2RUhLll2oUjAfGuu0Zu4tw6/CIBP0aqzpkjex5CLmLS23ATlYu4zLRzQ3H95t+wQHgYIkebov9dEYMNrUWk9l7QAgz1a9rJhft7Ddn1+UzdbKkzsDilUCIaCeq2EQfh7sk8sgfoMFKsu4cygqBSvZZNC4uwfIstYl1ggIT+LJxasGG3Muzl8AqpfyYXXwqQPGyGf22AQCERog6Hn+32LAqcM3g/oSZWPV1XW+DoBXepfMe+ijUMSedSQcct/Y90nhBewLdQPYNPN3DSeAqXEXsfpeUX0wTirEH4bDZ5qyq091zav2Lo5XSkM8SYCFs6RcU5Ux7mjAhrbsLn0VyhpVg8E08jKsvdHcy8Nu2o2u4eALNt/5ve6jgZZB77c0EeEXLpLpoRZ41njyxQfie8gD1liQPXtTe3YJAA3MsHZe7+OdMloUT9VHt0Xc2K0brU/DA8n1HnFosnnS5yUzItZDUunbEheVnuRD0a5BDOtvgtB6Uvj
 f20Vt5UC
 Xte0HZDCtF6RfUnFTQVE7rLQZ8NBhdjDN+TIOMqkaLTiNhjtZz2vH3pjPZX4BpGw5fC45iYepHeh33CbXbaMOLpO1o2UYgmkH7yd1SmqZcVsbi/N3hIIb+yUiOCK0LVYCVtXjLYh6IzoIJx27dFim5xng4MwVl2gjga9RcgL7aHSoE/T5A0mAe5bJtJ4oY/dnS0hJ7hgvq99c7cbo6u6j99UUZFSe63rH46b9mDSKpnx3+Ta+woufBiWlxA45LiARvxomhWTr/Om+82Kb+KcxsM9cACP4w79JZHA5uS452Q7ekrJ75uZ5+0XRDCsBeB18Rlx+hIiGQc/nzVAB6G6yzEwIUN8S5pgnBnAX2zq67J73/Ryd2JdOlS8fEh41s8t6mux6HQgnZB30k77W9TBuSddU2/ns1Ibj7DREZPMqq2GFBLBKxiYvVZnmJVFnJTj3RHDC7TLZpMe7ASM8Rbkx0UuGZlOZhZ1XCbg/mr70wFftX6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Since we already have scan_should_start_new_cycle(), using the helper
makes the loop termination condition clearer and more consistent
without any functional change.

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 4f35a69d65fd..bf8ef2df1d04 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2931,7 +2931,7 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 
 	/* Repeat until we've completed scanning the whole list */
 	mm_slot = ksm_scan.mm_slot;
-	if (mm_slot != &ksm_mm_head)
+	if (!scan_should_start_new_cycle())
 		goto next_mm;
 
 	advisor_stop_scan();
-- 
2.34.1


