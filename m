Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B8C7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ce9JVMhO
Received: by kanga.kvack.org (Postfix)
	id 2CA056B05D3; Wed, 30 Dec 2026 14:46:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 254596B05D4; Wed, 30 Dec 2026 14:46:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F4C56B05D5; Wed, 30 Dec 2026 14:46:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CB94C6B05D3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 05CEFC0163
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:17 +0000 (UTC)
X-FDA: 85601680794.12.E12222C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4EDCF180012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:15 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ce9JVMhO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659975;
	b=5W2M4fh5eH0u/ehtZV0QkGst+apPpgE+g5hNHLAG5TCDgZ6TfLd/I7sOldlaLQx3qtW+p7
	7EXZMItLULR2gHObr12E1GihCFmsfFWgm+g8+sRW1nKFe1zXAHNKr7blElkTUU/K6zXHLu
	Hmk0X4WEjL9LcJAs3Rof8OScTlastBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659975;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jjBjFZXgClyWbb6x5X0hbv0Ow3P+vSuRRpUoBxPnZyU=;
	b=vNGjMmB2a3pzyZ2sz9Fw3IhgsodjvGLZKXCXGSDGhGePTxC3Et7kam2Edeskd0KBGFKkSB
	9QNkqE5AbEh/Lb40oJEVugRuWwwq0zT5B5dOgjfw2Occl5/hmR669OIqUPWnQXbp0Lh7R8
	mg4sycZVDuAyODvxYD2C/ttkCDE9vo0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ce9JVMhO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD88D619F6;
	Wed, 30 Dec 2026 19:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49881F008B3;
	Wed, 30 Dec 2026 19:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659974;
	bh=jjBjFZXgClyWbb6x5X0hbv0Ow3P+vSuRRpUoBxPnZyU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ce9JVMhOLr22aklvPnObdVn3A8Eb9Wgh0Z1CSwa90wXzd0I6pbv+TYpSKlyzRZnGu
	 8zjOwOF+sSv9jANiD1wY3hZt6yGPPS04jYwTOJ37l+0OPQz7zvNeUzOX7t3xD6fZYI
	 41XNE5tZV1BuhYXechefKk+pJPYxRRXhSMmmuIAfD78Q8PqgxtqbanvXf9HtBZO8Kl
	 jqvusI6KdYmW0lAjbnaxET0AAYbGHfWVsUzj131v3K8MIQzjLXNpO8tKE8kL+SEdZk
	 79m5KX9wy06qose2xYN+xWmx7hCWrA0/pZFtxXfrjeH408ithcyYUDNzxB/7np5xCs
	 ryA5YmKlnHEQg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:34 +0200
Subject: [PATCH 20/39] kmsan: remove unused kmsan_poison_memory()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-20-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 43tqh795pfzhdxuybbyyp6dm4pfc69nc
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4EDCF180012
X-HE-Tag: 1798659975-690758
X-HE-Meta: U2FsdGVkX19icjQRECpU+cH0wdOGuM29uuWtyqhTdaVehagc5yhqLPobYDvNmC+S/B8J/AhP+n8zzWq4pPMLfWD8AfMuZG5ntVJI5UCrrKSvpMBqxRpnPZvuO/dSplEP/2zPtiR+oER8EyqULG/f6KXgCQbo6qO2gxj5Qu30n9UcDgWqdc4fVYgrkxLMioxAu1UD76d/asU84HLKdYqcqDTtCXkh+CLbbmzKQ10Hqh8h0u3tlNJyhcsisq062qn33/6mYtds8vC7jfOelkGCqnq6BSXItF8SeSvhD48F1bIMnZ11NmhJaHYBm/PFNJC11kVXHddOmm1I6VTZvxVYLmo5uXJrTDhz/JISFEKm2Mkrd3v7oM7W5Dy5vCarp6gnNGo68cmcLzk59Y+SskQLlT391tj+4gsX2neVzNILNJaEFu97LbMKVWT+2/pBQfX88RwzK6e/kPUofQeQXQM3XxAQeiOF9DNw1bApmdbwD8CwLAUlC6bbkriymjRhanfW7unG2yfjiKNRHUr4bxnqaFWJ9GPPT6d85o17Yu1ppAtbe+/In4AXMjqsySAgPiqsEpQNTFnNiuxp11V+gtVEAbKyeZwrRIAxSZXAZraH+HM26HKw+UdNjhSi9evMBH33MZ2Hw2nx9Qar2Eu8I15UF6/QlOHG2YIFfyzO3AcP/AaeC3rj+JvTI9EzOcS6j7Yv9IssIMekoyW+aIhcwVeOLXN80DlYMgnArcri7TlVFeJ5dDIr28Y4Z25p5qMvt9z3EEzRKW2WFBhB4GbxlKkzOy1anQp8fu5FhSKnExP7KHUHBvMhxLgyCdCqSgvaFi2USk46UO3C84RxI3PBk1LpTRClCyR8CDY4hM0t/aFskPMT2dUGQUgnOWg6KWEfHPkflsUrGX1JGQPRR1kKjLp3vsnUN7AbxQyL67K9NercdrJcBKGQxGEpln28gtSrHvJ0TreUNRwXKd1La3OwjLa
 t+KyVhot
 EvbTgy1IQmw7q4aZb1K6NlIr7+JZuZQ6QW76puDjEqvV76Q4FVegxHOiQglg2xzk3Mtw+Dvva1yB0CaKyeo2uC6Z7s3VG1cbZHcQKU4JP2ij21mmF2D4yxI7cYWaz8W/5N/T5iNuPFmFvjnNaDlURyosqjhxMSRNJDGGcFY/TeCnEfS6C3agcmG7E8kr+QRiWrqyyf05p0+PLdtidT1tRSP9RGbFMkkFAGXa1iprtgmqZmtjvJ/xivftczRBkcgW6WKG/coEkDycBEit9o5sVsyGuLzkpJCV0R2RnBHT5KvHCv0JecD3nd0JrSzUr2wXo8cjlKMCVZ00kxJHUkfjSLd52fQFopL+pG8XkiSOSK0FIB30iy2Vd5szacc1U1FQgy3ToUr9l1CCRLZB5/gPQHDJ9qAeK2GQbIxBRxym7G0PWI5LO36Sw/JQ0stV8Nl3JIscVgPC+d+UC/ESymNskBDDrE6pGVFbNKOtYMsrzWPCjCeqOY/Twm5Te5bCjn0aapECpGgEisdG8PcyANQhYtyFgBb/ALfFMjWuvdbWLoQ0Lv93mgpkhOxG/Z/8yu112XiZl8fqlNK4O4eYyw1h4GaHhEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmsan_poison_memory() has had no in-tree callers since it was introduced
in commit f80be4571b19b ("kmsan: add KMSAN runtime core").

KMSAN uses kmsan_internal_poison_memory() directly. Remove the unused
wrapper, export, declaration and !KMSAN stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/kmsan-checks.h | 16 ----------------
 mm/kmsan/hooks.c             | 21 ++-------------------
 2 files changed, 2 insertions(+), 35 deletions(-)

diff --git a/include/linux/kmsan-checks.h b/include/linux/kmsan-checks.h
index e1082dc40abc2..557c3c848cc93 100644
--- a/include/linux/kmsan-checks.h
+++ b/include/linux/kmsan-checks.h
@@ -14,18 +14,6 @@
 
 #ifdef CONFIG_KMSAN
 
-/**
- * kmsan_poison_memory() - Mark the memory range as uninitialized.
- * @address: address to start with.
- * @size:    size of buffer to poison.
- * @flags:   GFP flags for allocations done by this function.
- *
- * Until other data is written to this range, KMSAN will treat it as
- * uninitialized. Error reports for this memory will reference the call site of
- * kmsan_poison_memory() as origin.
- */
-void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
-
 /**
  * kmsan_unpoison_memory() -  Mark the memory range as initialized.
  * @address: address to start with.
@@ -74,10 +62,6 @@ void kmsan_memmove(void *to, const void *from, size_t to_copy);
 
 #else
 
-static inline void kmsan_poison_memory(const void *address, size_t size,
-				       gfp_t flags)
-{
-}
 static inline void kmsan_unpoison_memory(const void *address, size_t size)
 {
 }
diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index a706666db0973..278f0f909df79 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -380,25 +380,8 @@ void kmsan_handle_dma_sg(struct scatterlist *sg, int nents,
 /* Functions from kmsan-checks.h follow. */
 
 /*
- * To create an origin, kmsan_poison_memory() unwinds the stacks and stores it
- * into the stack depot. This may cause deadlocks if done from within KMSAN
- * runtime, therefore we bail out if kmsan_in_runtime().
- */
-void kmsan_poison_memory(const void *address, size_t size, gfp_t flags)
-{
-	if (!kmsan_enabled || kmsan_in_runtime())
-		return;
-	kmsan_enter_runtime();
-	/* The users may want to poison/unpoison random memory. */
-	kmsan_internal_poison_memory((void *)address, size, flags,
-				     KMSAN_POISON_NOCHECK);
-	kmsan_leave_runtime();
-}
-EXPORT_SYMBOL(kmsan_poison_memory);
-
-/*
- * Unlike kmsan_poison_memory(), this function can be used from within KMSAN
- * runtime, because it does not trigger allocations or call instrumented code.
+ * This function can be used from within KMSAN runtime, because it does not
+ * trigger allocations or call instrumented code.
  */
 void kmsan_unpoison_memory(const void *address, size_t size)
 {

-- 
2.53.0


