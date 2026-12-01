Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9733606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGDwFkLq
Received: by kanga.kvack.org (Postfix)
	id 68D9A6B05B6; Mon, 30 Nov 2026 20:52:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 616C06B05B7; Mon, 30 Nov 2026 20:52:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DEC26B05B8; Mon, 30 Nov 2026 20:52:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1E45C6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:52:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A45EFC04E3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:58 +0000 (UTC)
X-FDA: 85493740836.28.C676EC6
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf20.hostedemail.com (Postfix) with ESMTP id D48F11C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:56 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IGDwFkLq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089976;
	b=n36ygQAGnd7ycQaMzwbVUX/DhIrEAfmMwrAGor3q6LYDSmsyREs41Sw6JrrcE9tXDPimhp
	w/wJR2QlHJQ/Y3d3Na+sQtZzNPLY/9PGM2tYXrpjEa1Oh/RKfz7VXxRRIjKzjr423c+J8A
	t0r2kc/llt5y8uxjNqFf5Jgl1mqBfVg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
	b=fbatvrJyvekR9xd7ZN3dvSDlPbQueINv7HeEBGOWeqBvErHcOUTm7VoMzwf4f+RBML1t1h
	LLfmN03Bs2dAfw1wlJRVgjATdaV93AsMnautt0uHjynX4eh0BJLcOgsVH326jntiChIQai
	xyUKj/YGIRXEFYYbegQTQFrqN5RJtoo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IGDwFkLq;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so91354155e9.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089975; x=1796694775; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
        b=IGDwFkLqHHTszzuSAOx2vP4hT9+5LgmrEiBI8XcQvqJkO8j1DanUhX2afxyW3q71RN
         pqhhyfnKlSp3cs3cMXDgS/1WM4YwL1T6kZzeGg7Lh3JqpAldwiIPjb+R/Apy3irD++OO
         YYxk4IJyPnnnyA5t8BPiP6/iLM3j8CFW9O2H7eNeoVTjUiHKNs+QRPBx4PI+BZqz27bT
         J0gqtqojq8QL1BIr3sAXW/hM/RyS0zPF/aZN5YZQqf3Mt2WOImZgzVsJnbPPH9mPQPC9
         Q4eNYfxr1AkK18g8qtb+cr43DDxpqewepXa/FMzjR9c9Vh86piL8IMdQHW7cWCoXt7o6
         29MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089975; x=1796694775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMA6Xlbveodyn9bPTTbuu49jg9xCZkI5eW6FA2/lhxI=;
        b=vf4Bbm22hlX5+w/lWUhL2vMBfk3wq7z9qZHy1QtwGjHvdML40BKFptz7cLtKpTQp7Y
         YfG9Ylc7ZuTmkqtjzjHX/EfsIHezbHA7xvaT9IYd9KBzU/8XIKdRS8TZU/F0NN1zNv1/
         iE18hXPR5WwE0tAB0NrqpISOwyZjkGJJXHV6CC1uMbVierDC5kb231tpzSU41B9W723M
         gZippmA0L79btVsnl31voLkuCRRWAnNMxE/Uz8ZtW2lwvZbLIDxxBE9PWuH8Rwe+u8zc
         m/VR2SsweifIVdL2lc16TF8JJdxZfsuRBaoh+FAd7m2eEGIC/OJfiCak6Fgfce7ZE0ak
         hApA==
X-Forwarded-Encrypted: i=1; AL+hErHcmI96iak/mmRYxqF8L5CRVeBZRT2GsFiBGHiIBY7Q1C5t/LoF7fSv8/0wxJt26DvAlqb7163WuQ==@kvack.org
X-Gm-Message-State: APuU4Z/SzRPG3orIVIEEjD2toLjw7amxtnaJ8VBa+tntbksmopSwSx+a
	zRoLAQ08RJlNKLgolrtF43AjwN90VtdEkx91hK9iEXq2lDxXc2EzyLWF
X-Gm-Gg: AZFdTZdCxoAoV716SBXWu/1zgySBhtjw9NT+eA2wuhNVJ3M3JfKTU2lFzsclZS0mm6m
	lce24hE4hfUrmVZ0rUJT8uGh8UAXERRBOmrp5TGinDm6hEhRjh5F3OX7YSdHKDJJ3tH9Bkge9Ya
	oqjJgBrUexsNS44mfxnccvDbIYBmUWOVNZFDZefNBqjj1/gmXFyQmWKpxU/oVUZwhE7hO8DgAct
	WmLtOFrfpPom/br8bDJGIemwIaAiRQ9AMdYQi2NqMfDA9728O99dCOPq+7BGAPldlnkQeQnkKSC
	kaqnkYjt7e/f7OyfUBfxO7QaXvsn/VJwTjz7syLVzGHdcbO+0x9hOGzeGN4eHBCb/b2gvNJAcN7
	cjwygNM7EHDLFhc/FserCFVfvt9+Zyb284HVPShuP8tLUpPcNU4GRj3OX99WYXjxp+ya7VwSMl5
	8j9vX1PtJgItEURop/j+szMuHc3lN5Vq5iNQ9ZSNXlfXD5jSfBuscAnx6oyAokFvze5GRvlHpOw
	tLHThrAIPqCgLqCt/owf4upufeVHqTuj+XKlEeHr14fhKbx/6RuiVfREOTrN/o3DjUUmZ6ltFWh
	/1d+8yegUzPGj8tqYWXOmskny2kYdr+0nPgbFQ==
X-Received: by 2002:a05:600c:1d86:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bb88922972mr738326415e9.34.1796089975558;
        Mon, 30 Nov 2026 17:52:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:54 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 06/43] mm/vmstat: Use THREAD_SIZE_MAX for the KSTACK_* counters
Date: Tue,  1 Dec 2026 01:51:38 +0000
Message-ID: <20261201015240.1017259-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D48F11C0008
X-Stat-Signature: ujp54e9bsjjgqfpiiuw9i5yoimj36bzs
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796089976-456855
X-HE-Meta: U2FsdGVkX18sb+xL7wGy1m6KeyDt8l3S9a8SLtQI4csI1mGgP01Wn2ZnebPokIkkAgkCcs6/x0hjkSj8v7036u369B3gNX4JsHJqqFo8kTOyH9A9tl1uSjOTA+Z5A9BnmslWUtdv4mGRJsYqWcHjlE9mb261ZzQj3bZlkdi8h512DRP81NfH8lDcTBNHYAoQ5qGzHkXBuV/PF47256gziq5n/68xbfDSyZwiY5odx9Ux7bv9VhP1+bNOjNkOePEUwIisexzJFo4znfR2Y+iIsb37VuHZhk8W95QKQ4Scknp8yk7cOuwVawcYcvtXYv6+Mg9J8RJxN0eVWpgjDUw4U8rc1av5S1H5aKq8StmzOwS91WSbDh/UY2lTriO7UHIOOYCNHLtVKACuILy2q7jDM8ymdnXa51OHL1t5woPD9nipHTFkZ99YQRQJlCrqzS1wgLzG46ZgoUy7ElbjF3aIQ8BpCJv5Ww2XFw1O1eI8wOdw++NFtsRfBgIz+1TnUgu5gQz8GrkHsFuKvygHvEkohJZMksjHNmA5XGpZXhKlCt5S8381Zk+TCg8OCphpqNcz/XvNwpxLhOil7QFp1vvXiLqNekIT430hxtoj2vr7iV5aZNVlQf8QH4NM1n3D+hKoYDn0S39Nufq6e9C+jzlqcJzRMJZJYQC7USYAdlVk79yeFMeHZVahE8iZMqQxx6VDvkDtqPsvAH14baQa0h3IcUmnwBWW1HVaTzR8/5Yqm5EyP3nnSTWVa7NSEF0n+SdZ2khbjPrvUwiUSJt5ZiSR9I/eyyGc041NTxmdxFpsWHcfPHAlUbh77cc6bIYHDXoS+ykBDCRmiOcdA/XuH7cT8LigD0KUYPtKEri0q7IyTpu9g6ix/hfJBG7cnpG5MnCYZiUl23uvjGR7qN6yNqW2j3PlHGKzg9Xx0CHYxDB52I3oWQ0HrEQLodQ8f8WW8EYZ2OejyN7z4YvZmgRcnD6
 paRIXRzj
 KNHK8O7tR7gK2KHamh3tZ0LycWINv34ybtFdCVuHi7v4/zokWLWeLYVMJpZ/AWkYciSl+RCyPMiRx/0b/77cBIlym1HsOjzHvudYV2+nWEfSc4vo1jsMN4emdZx9xVRU1Q5zkyWYxqmyw0qOZsn034ClQOxA2z1wVA5ErbRakbW1z9gvJNDWczYcE0F9DmHJ6cOhRseyLHN6mIIn+gkSKjgTwfZvcSYHi7WiR3/o1O7yXrCmYaG1XTj7mh0e4AJT9Ic1luMRa4OJp7ZPaDbG0ggI85+XmvQ7CnhVbeAt21JZ99UIcrs/zjAyc0JykkVtzK2YLwDfDpwEwswWuiBuIPldwCuPpFjMJDl7ioDcvY6SBobaS8nO+mIqfVuC+bx9CDuJJxWajSk0lrF7LLq83nNXz/JcZkQyAQVe1fjNnm99CMJrkLfViw8NGsyVbsQ2GIDJtPCERfQeV/nKSJrNRjE13mgYvpuDetxCETrdMad5cOHECBF2j/9fOYNyZcDIylm6yfp+K5UBG2JIKabImy7eHpsJ0E75LJQBAiB4kVecfp6SyhNGmvSUbZX3NQ0q0ufQ66gUtZHf93eOEQlX8zMzsXixRZCHNSwef3GSWBX0ntgHTbMA0R5U8PBklpkgdMdYHtlHTdNOQPdauI6MP5uemueSzwLhhR3l+FOa73+tsgYz9jskHFiFFiLbYscr72DtO7h4JE7U+Mi9UzQIEQwePq7X3KXVfR8i/rb8f8AJAd1sZG3nRai1XACja1ZrZLh10ieKUT3OAl4dVYFpF2POg9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

THREAD_SIZE depends on PAGE_SIZE when boot-time page size selection is
used, so it is not a compile-time constant and cannot be used in C
preprocessor conditionals.

Test THREAD_SIZE_MAX instead in the #if directives that decide which
KSTACK_nK vm event items exist, in vm_event_item.h, vmstat_text[] in
mm/vmstat.c, and kstack_histogram() in kernel/exit.c. With a smaller
runtime THREAD_SIZE, the counters for sizes above it are still defined
but simply never incremented.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit bf0856284bb664002b756e3785d35aa050d766c9)
---
 include/linux/vm_event_item.h | 14 +++++++-------
 kernel/exit.c                 | 14 +++++++-------
 mm/vmstat.c                   | 14 +++++++-------
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/include/linux/vm_event_item.h b/include/linux/vm_event_item.h
index 2628ccda076a..d1bca28052ef 100644
--- a/include/linux/vm_event_item.h
+++ b/include/linux/vm_event_item.h
@@ -153,25 +153,25 @@ enum vm_event_item { PGPGIN, PGPGOUT, PSWPIN, PSWPOUT,
 #endif
 #ifdef CONFIG_DEBUG_STACK_USAGE
 		KSTACK_1K,
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 		KSTACK_2K,
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 		KSTACK_4K,
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 		KSTACK_8K,
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 		KSTACK_16K,
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 		KSTACK_32K,
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 		KSTACK_64K,
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 		KSTACK_REST,
 #endif
 #endif /* CONFIG_DEBUG_STACK_USAGE */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..a8453363d1fd 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -813,31 +813,31 @@ static inline void kstack_histogram(unsigned long used_stack)
 #ifdef CONFIG_VM_EVENT_COUNTERS
 	if (used_stack <= 1024)
 		count_vm_event(KSTACK_1K);
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 	else if (used_stack <= 2048)
 		count_vm_event(KSTACK_2K);
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 	else if (used_stack <= 4096)
 		count_vm_event(KSTACK_4K);
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 	else if (used_stack <= 8192)
 		count_vm_event(KSTACK_8K);
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 	else if (used_stack <= 16384)
 		count_vm_event(KSTACK_16K);
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 	else if (used_stack <= 32768)
 		count_vm_event(KSTACK_32K);
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 	else if (used_stack <= 65536)
 		count_vm_event(KSTACK_64K);
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 	else
 		count_vm_event(KSTACK_REST);
 #endif
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..248ab936410c 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1481,25 +1481,25 @@ const char * const vmstat_text[] = {
 #endif
 #ifdef CONFIG_DEBUG_STACK_USAGE
 	[I(KSTACK_1K)]				= "kstack_1k",
-#if THREAD_SIZE > 1024
+#if THREAD_SIZE_MAX > 1024
 	[I(KSTACK_2K)]				= "kstack_2k",
 #endif
-#if THREAD_SIZE > 2048
+#if THREAD_SIZE_MAX > 2048
 	[I(KSTACK_4K)]				= "kstack_4k",
 #endif
-#if THREAD_SIZE > 4096
+#if THREAD_SIZE_MAX > 4096
 	[I(KSTACK_8K)]				= "kstack_8k",
 #endif
-#if THREAD_SIZE > 8192
+#if THREAD_SIZE_MAX > 8192
 	[I(KSTACK_16K)]				= "kstack_16k",
 #endif
-#if THREAD_SIZE > 16384
+#if THREAD_SIZE_MAX > 16384
 	[I(KSTACK_32K)]				= "kstack_32k",
 #endif
-#if THREAD_SIZE > 32768
+#if THREAD_SIZE_MAX > 32768
 	[I(KSTACK_64K)]				= "kstack_64k",
 #endif
-#if THREAD_SIZE > 65536
+#if THREAD_SIZE_MAX > 65536
 	[I(KSTACK_REST)]			= "kstack_rest",
 #endif
 #endif /* CONFIG_DEBUG_STACK_USAGE */

