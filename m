Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00126606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9X75ZmY
Received: by kanga.kvack.org (Postfix)
	id 2387D6B05BF; Thu,  3 Dec 2026 04:28:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20FA06B05C0; Thu,  3 Dec 2026 04:28:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 126456B05C1; Thu,  3 Dec 2026 04:28:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD7826B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:28:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2A8DC805EA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:36 +0000 (UTC)
X-FDA: 85502146632.18.576983E
Received: from mta0.migadu.com (out-50.mta0.migadu.com [91.218.175.50])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3A410140004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:34 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=d9X75ZmY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.50 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290114;
	b=GTkRzBz3QNm6LHvm3TmnhW3u6uuVKhLs1tjcqSon3Fs9m7RiEFXhaHKpWA/JDSzCkvZXnx
	P1N5rKR9RxXnyTIsy4S08x1at2cgJWDkg9uTOnN4qzCG2wQ6zazzd5pPUxPWUnjK/o4g7c
	P0PLx8Taxz4P0hUzUvyENf8kIQvZkv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T64Qoko/SmxZbo6gM/E3hYhZtfznQ5XGhyRKNzP97hE=;
	b=VB4qEH/V6WZjBPQ7Dqih4qlz6I1+y1U1RmmHrCfmuzJto2L7YVz6ZlFTa9tT8nGiiieFMF
	aEVRhLGBy0GEIcgm+a5sEkUveRfcg48o4Zc/551D88+5m/+zrKgZJcqhv1GA0/hjIP0YJA
	ozG8KEsYH5LO97wHVnlds5i+1ktNBoc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=d9X75ZmY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.50 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=E7OhTm7+Z76f3ypxlo80iohrpAYudRRwS77EKZz3fpE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290111; v=1; x=1796894911;
 b=d9X75ZmYQ9Sdt45f3F4L913frr4YKnAVDz4xc8HvRhg4XrUKQZzIg3h6dqbO/StVfqeNG5mr
 pVzlXjJyLE3YffI4bGJm3HV8Lgc8ToOnHAHtz7ANWg0tSf6C9qy/ZzcYAW1M3WCnYpOfnRbs15K
 izKNn/HZ0tgmMvDWhdVB8xLQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cb6ccd09c432507a;
	Thu, 03 Dec 2026 09:28:31 +0000
X-Mizu-Trace-ID: cb6ccd09c432507a
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 06/10] mm/vmalloc: reject an unaligned range in __vunmap_range_noflush()
Date: Thu,  3 Dec 2026 17:27:24 +0800
Message-Id: <20261203092728.157806-7-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 3A410140004
X-Rspamd-Server: rspam12
X-Stat-Signature: ygf7xjjk6jrjsi9r6xsqbwkn3q3xnub8
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796290114-532861
X-HE-Meta: U2FsdGVkX182dCTSi7uHfFv/f5oJRTxkFwfMDwsyUg2/6TAH3KAo6IiA7EV6M/GoLaU/RtEOwYdSLyQT33+UXd4iuZ8iOMu5nAZt9SYg4zAA5saY9N610gGAXM2IASdU1oMzqzlnQFYClRhpk1/7P+4Veomx21d+0pmj4fXw/WvcizYPlZfL1yHfszFM2bYsuGH26w26ivwwGDDXPIrcO0JbEFa2uj91mNzj9gitvxpes+W1JKQizoA5Gnc/hjVLdmXlKMMSgHkCeL+zW22YDWKIdePGoNQAzQpwoSFzpTNVPrQ6SC4NT1pZ9Qhsy/3xQivqflP6ZiBKSg4xbzim6IPFcJgXJz1zB5uhHCWc9RzqLZARPzBRBvnbu6o2z6l1m84Px8dA4RrVS/XqJEixPGHR6i/NmftygoeQi5llI14g68dBmZsKZrT0bEtR1e6LAqjcX1mWoFYauwgvJvTfeOLhrw7lobXuuDSBhvmEEOZRVp96eIqlVhwz0HRdJr1AZdXpWFxl8aF6IXLFy7uWqI4MJu8+xr2xn+wqxjacxIcLNtEw/Wn1E9HqFrj91cNjpsjZUHQV8DOIs6MGoAemFLpodVm91tq3IDCzbflGsQpfwqC46IE7hFxvqnwT2KL4wqdWzqv+q89fhu+MXP/m6tUq8lRLun4efbqHdCkatvF6BHldOU2IqnJzdjqliTcVEaMHw9tl/Q9jEfwImFcol4Q9dKpIMTlLfoCeNBproXPlV+h4vF/lIOl8qHexsFkMBGZJOpVWbijY6axq5ZHvoFh0KBQM6fhft0V2hiZLxJFYBKdKD0hdyrd9IOYg2CEwhxC3Lh1kFr+FU1aCNKFtE43hscoLOu7fZ1dvKFpAI4XFfRtZk2O1wxVLrjYaBhauKYoHupFYEab8IbsHSfvmZHkp0oZs1LGOFqe0xBgTPzx8Vb8Geztov3Zcn46zHsp5N/RWr0GjL4zMr/YY0ta
 70tbHMHT
 oJVAYyhctNHR5PAuvyw5zzkVmQ1MyY6+rdTVjX4OdBfjEyLJUm4hRziFkuCvqkKpd0JOyjVneT9lctIrbpAb3bYqWN3BHnjwoZM23NCro80VFBDIt1Tp/4gurweqtS/KxwnH9admCqnhiuL9iNhEzzipnW9IAXFEKoOO9wyQ3UXVWfc6rAAI62fxw1ayk4ehzvQa+FzUvYYmJZkwJKCgo+tMlPXnDK5bQexrlPw8T7+miAsHFXgOVDNaXHT9m7dX6wGYgtJPPtb2aITitgvvtENarDwvpQfswFyuI7TquBilJYWm6obvarF59/FPredQFu8sgadHGkqn8l6CwXAdlrDWPNMrYxKPjdoV1e+jzx4XvNSfcoZ/6lqvjyiB7Ky4wyFeuy6YMykmRqK/YuoILjvpM0Ym0/5a0rO1u9XKtVyFuCQxAxhHEA30hIimmvFc4ss29FbQ9BPFPT3UVqrXyJlQTCFnOpshaet1x5oRng5tKARL6m/wFkp9brKmSwDPcsB258BnsraiiJJdwfAxqzU6BWkJOOC8lr8DaVJg6N8cW3sI4p71R9U/D/CcmLgiyMnh2FAFgXwPsKFRUudwQy7Ytq+R7kHOQcruvA0busIxViQCpwRpj9PHbfaQyK3GAC0Awbz4UoXzxPVDnpljxWTtnLyjUW3mNIj2WaOcRXoZXaDRpYfMPUSJR+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PTE loop stops only at addr == end. An unaligned end is never
reached, so the loop keeps clearing past the range. An unaligned
start clears the page below the range first. Both are caller bugs,
and the damage is hard to attribute afterwards.

vmap only installs page aligned mappings, so an unaligned unmap
request is never a legitimate teardown. Warn and bail out at the
entry of __vunmap_range_noflush(), before any PTE is cleared.

The adjacent BUG_ON(addr >= end) is converted to the same
WARN_ON_ONCE() + return, since an empty range is a caller bug too.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 081c672f63ee..dcf3ddc0c6c0 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -524,7 +524,13 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end,
 	unsigned long addr = start;
 	pgtbl_mod_mask mask = 0;
 
-	BUG_ON(addr >= end);
+	if (WARN_ON_ONCE(addr >= end))
+		return;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
+		return;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(end)))
+		return;
+
 	pgd = pgd_offset_k(addr);
 	do {
 		next = pgd_addr_end(addr, end);
-- 
2.25.1


