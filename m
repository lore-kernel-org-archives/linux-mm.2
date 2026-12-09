Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30D0D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLrxN6/1
Received: by kanga.kvack.org (Postfix)
	id 316056B05C0; Wed,  9 Dec 2026 13:33:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ED6C6B05C1; Wed,  9 Dec 2026 13:33:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 204246B05C2; Wed,  9 Dec 2026 13:33:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D9AE56B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6D1D01A026D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:12 +0000 (UTC)
X-FDA: 85525291824.29.B024E81
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9A758180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:10 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="qLrxN6/1";
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841190;
	b=n1EDiqr7HjHYepPMSyDkRsvVfjrtv1OXla+ZPRJTXWh2lg4OfSqQ/z2EIN1Y52DmPLwC++
	2961ctvMlJhPEchsSoVEQhDt09QfkrpTRxHPiNF108kOR+PaK9YGdhaRWu+CP2J5NNmhmU
	Ue8xHBlHq4fhNG2Ov6ab2VlenaFLsrI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=47zqIpMfA+T0C+/e9wEI/sk4hPtV3uNS12hUlPbXdAk=;
	b=Yhxwh5h14w1q4Y+XPkgNuGQunK2PiT/0OvLsdX+177FuZBvSUeGljuiHN1AJsx99vHlL54
	RO5Pnke5Dh6c0o2vuhTCzyDxLA4PH4wvaJ9mIL6xCe4QugCVqm6Ifh7ubE5oGqv4R66X3T
	EexFOWczJTvDi+9wDPy3nDITf7fgd9c=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="qLrxN6/1";
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=47zqIpMfA+T0C+/e9wEI/sk4hPtV3uNS12hUlPbXdAk=; b=qLrxN6/1ojxCYcyaW2rRukkw+x
	6BC5/Wcn4AnDgJAZY/lWVa6OUthVzJjM7Gur70LBmoIDhp7DS9wsh6pUbrMomVlnZydv5jp6bCDcB
	DoeGdvGzAGl8mL+KlA8VBLAom7hEmFMrt98NsrHKZFBMTwUtAbX48DaUgz0Db5Ps2Jh34M3MmPuYs
	+xbBhkFSUX4DiXea5R3589EU9N9sqDzyVlOwxwZu8OR0yZgZeed/Oj6I0NcWwbgqi+7ZhYRtVFeGL
	EaCD8b0ZuxltI7P/QhUxlifKwj3R+pb2TjazC+VkfN1KoohrYeCO4oskrOHOL2WQ8XDr3zLCpH6Zi
	DX9NL6JQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTS-0000000CyLc-0xMa;
	Wed, 09 Dec 2026 18:33:06 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 4/5] mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under userfaultfd
Date: Wed,  9 Dec 2026 13:32:27 -0500
Message-ID: <20261209183228.1312235-5-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9A758180010
X-Rspam-User:
X-Stat-Signature: f9cpudrk9obpokbsy4by1s3mou9nkffw
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796841190-479909
X-HE-Meta: U2FsdGVkX19tgqQ3QwF1U4vgu4P7/Y8igIXLa+mFm0RVQfzqTSoZA9VEHIFsYbJrNL912B6g3xEgULTERhiDjCAg62vGJ2B5oNzUNsv86oyL5QjN6hhAJEO8FKbnwZj8ZTrkl4CgACAqFwcXwYZoSFHBw08NGp7PbzwCATeqBnxYY4wihzEweRwIOycZQIKY5FtFsRggKdeVBgGXW9a5kJ3qlixaqRVbu0Zua2vlsMP4HLeg1UixOImH0AcwpBncL9xzyPxXb7d2w9+y0JnUnITQ2DUYdnL6RAAHREmqp9uldhoWojVrBbXPsTohtIfkY6TkXFWCz7iGHcI0DhkJ5xlj8h8broG3oQ8wkIbHwDFb+LXqNJM+4jlkuvgFWms8gaGHDqvzQjjxA5WqegkHJDo+bmEzo2HwE3zcFf4AQy8KHgpEmxmc/WQO2yxTuNmfUwdhQPYImfhdrpyiM9M9fH+kPaBt1vXQVIVMZ/h98rPbGiKeE6lbMzPxpc8YzdDBbE89TE0RZ8OCs5VDkrXU4MlIRHZ3/8/L5lm2wjj+Co6JT9aDzlCdnT0ERBvVF1Tl9CB6wla7mt2YVwxtFRB2+cuOPWIZkbvaLxpc8fV3KQ29wgsGVPwWgu4JpybytgHsvSiHuOqSOrWBw36EqiVey/xB6jCkbaVkRyRHxl94PyFT9zAjkJEjtHD19t1dVon3gsD28yb8+08hC4mLrm8FaCpPgWYcuY8pKPNJeUSsCBNVePRQCSZWi7k4Fnp6CrMjfAGkA4ihSJoCgm3hiiCjQ7Vh2him+g+3ZusUZU4RuQu5ndVk9+588n8jZIgYpADYms4zbEYV5uX6S7NSkPaXjqqcci5d9TecfEFn8eWn9ZTlBI+bPX6CX165XvCEaEIyQQSk9QQa+bwd6BMic0GpB0Ft7pY/TEByOLGc943zB92tdDRxAUPZ/D5nmQy4Wsu5gd3y0uKaazfbilTKVea
 JIK6RV47
 Mqev9WxgWrzdrLrFMNOSIkQKzzbQZ7IfYeAWXEnodn3iwnhNZbRPuSsBJ5A6U8RQQZiXOJisCRIIzTzGp+qxCnN5LgUPhp0hd1VtskjBlNfIh1/Gk+Ip9Rtjob4EguXb6cv3MCuyMHn2Sclzq3cXu8DdkqyZS5ZOQKGN5gV9RPPnKiJW73WEM72SBRN99MgvQ7TSsmofizTkCNiZDbGzB/9wW7r5UpOUQF/dUcH7SX/w9rqzRuaXj5v2n801wTll0AavlqpnXORz8pYAd1qHwr8Ega1upsQmn5imSI+uiRoLzFQhjxbY2QpBWijxcycD05jn+PxoosbQU0LqMWKjfjiRE33HD3Ih2KZoDg4bLwKVsTGB/oG5cRopiyHiWgrACs28+bFldHWF1sU5ETDaOrF+aMYaQx6AM/v1P8RfW/NLmRTO53+z7BB59i1Io7mkWm32clbdHayxPVvg2l5Gd1/6wK0G0OovLA4uXFnN+f9Pf2AQvuCZb4H25JRXsHnRaefKoUPdLUQ/lNvZOLaH+XWZl5a5VfGfBHnY3406IJoLRk4APc5wnwNWEiLeLFOM2gszX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise() falls back to the mmap read lock for any vma registered with
userfaultfd since userfaultfd_remove() drops the mmap lock to deliver
UFFD_EVENT_REMOVE.  That only happens when UFFD_FEATURE_EVENT_REMOVE
was requested, and MADV_UNFREE never calls it.

Keep the per-vma lock for MADV_UNFREE, and for MADV_FREE when the
context has no remove event.

With three other threads in mmap() and munmap(), MADV_FREE + MADV_UNFREE
on 64K of a userfaultfd range drops from 33502ns to 1467ns.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/userfaultfd_k.h | 18 ++++++++++++++++++
 mm/madvise.c                  | 26 ++++++++++++++++++++++++--
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 2005d99e14d8d..76c6865857402 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -254,6 +254,19 @@ static inline bool userfaultfd_armed(struct vm_area_struct *vma)
 	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
 
+/*
+ * vma_has_uffd_event_remove() - Check if userfaultfd_remove() sends an event.
+ * @vma: The vma
+ *
+ * Return: true if the context has UFFD_FEATURE_EVENT_REMOVE.
+ */
+static inline bool vma_has_uffd_event_remove(struct vm_area_struct *vma)
+{
+	struct userfaultfd_ctx *uffd_ctx = vma->vm_userfaultfd_ctx.ctx;
+
+	return uffd_ctx && (uffd_ctx->features & UFFD_FEATURE_EVENT_REMOVE);
+}
+
 static inline bool vma_has_uffd_without_event_remap(struct vm_area_struct *vma)
 {
 	struct userfaultfd_ctx *uffd_ctx = vma->vm_userfaultfd_ctx.ctx;
@@ -398,6 +411,11 @@ static inline bool userfaultfd_armed(struct vm_area_struct *vma)
 	return false;
 }
 
+static inline bool vma_has_uffd_event_remove(struct vm_area_struct *vma)
+{
+	return false;
+}
+
 static inline int dup_userfaultfd(struct vm_area_struct *vma,
 				  struct list_head *l)
 {
diff --git a/mm/madvise.c b/mm/madvise.c
index 35f2c7f2693c6..0940f28db71e1 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1730,6 +1730,29 @@ static bool prepares_anon_vma(int behavior)
 	}
 }
 
+/*
+ * uffd_needs_mmap_lock() - Check if a userfaultfd vma needs the mmap lock.
+ * @vma: The vma
+ * @behavior: The madvise behaviour
+ *
+ * Return: true if the vma lock is not sufficient for @behavior.
+ */
+static bool uffd_needs_mmap_lock(struct vm_area_struct *vma, int behavior)
+{
+	if (!userfaultfd_armed(vma))
+		return false;
+
+	switch (behavior) {
+	case MADV_UNFREE:
+		/* Nothing is removed */
+		return false;
+	case MADV_FREE:
+		return vma_has_uffd_event_remove(vma);
+	default:
+		return true;
+	}
+}
+
 /*
  * We have acquired a VMA read lock, is the VMA valid to be madvise'd under VMA
  * read lock only now we have a VMA to examine?
@@ -1743,8 +1766,7 @@ static bool is_vma_lock_sufficient(struct vm_area_struct *vma,
 	/* Remote processes unsupported. */
 	if (current->mm != vma->vm_mm)
 		return false;
-	/* Userfaultfd unsupported. */
-	if (userfaultfd_armed(vma))
+	if (uffd_needs_mmap_lock(vma, madv_behavior->behavior))
 		return false;
 	/*
 	 * anon_vma_prepare() explicitly requires an mmap lock for
-- 
2.47.3


