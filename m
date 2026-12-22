Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CCD8606A681
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrw+A4DO
Received: by kanga.kvack.org (Postfix)
	id 4CAFA6B05C2; Mon, 21 Dec 2026 21:51:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A2AA6B05C4; Mon, 21 Dec 2026 21:51:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 391216B05C5; Mon, 21 Dec 2026 21:51:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 841FC6B05C2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A6E32A01B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:51 +0000 (UTC)
X-FDA: 85570094022.12.FC2F314
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf22.hostedemail.com (Postfix) with ESMTP id D97F5C0006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qrw+A4DO;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907910;
	b=Jig1D0Lx+U6kYbu1XV4TQKizIRMGqpGa6EfXgSkwMv5ht7uNeqanLZw3Kz+fqrd0QAUYon
	YV1KqryTmiSWCmoAClMaYb/UsIYRTuKgeSaUmVUDWEnnj/UqxXMqnhLs1QDaDhkVp8rs9k
	P7qq60JUUN6sjB7f/ndAfu5xQDiVcZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
	b=w9RRWBka2AvWt3QcKhp+nyp8Gs+Wy30zDduNARSr4YhTqxK7Nrb3J9ldRwKvdwRLv5ph+Q
	7fc+1fBWbCinNGxqpLX/VohMMNmXd/Ha1s6p6xbyjd6gCLym/k6/m99zsdvbK2v3Nz77Lo
	1g3F+hhvFmLMO37majqwmhAwy1C6jcA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qrw+A4DO;
	spf=pass (imf22.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so317379b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907909; x=1798512709; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
        b=qrw+A4DO0nVELBaIHqd6NtgeIoDNJ/7DXI9A2X546ZTHWepA0CsXyuFP3wO23JPW+A
         Z3jvyOq/0mLjUtxpg0JyVn9XEm0Nu0thn7GjYXumP6p7CXzMQBT4CrNJirKhgN3x+TXF
         OdGozgG4YUqA3qFxKhixcVB+8u/NcRi4xB7cuYiPNqrUtv/DhzO85J7AYFH1Ol5/Isn3
         Qpq2u7RZKZuqwz9CoSxoTYHv3BDS2LF3Qwuy9dL00HNJtsdYwAb+we+4WLqb10lZAubi
         ZE4p/X1z7tvKk29q1eBm8vIcU8sbDOo58m7zbcy7F3KHcWtKw0eP0HWKjhbAaWmil+Ye
         AiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907909; x=1798512709;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
        b=oMK01OHf3fKAhTuIPohkSfeqj1osD07D7sIz26SkQNFFyP7Wm3M0S4bepq1G6BPYeL
         kH6SBC19IGf7WaE4QU5aXK//PuuNqFThhl+Ny1SKwE0zgk9n3l9RDecP7/RA8QMllt2b
         /tRXA1LBdYkzjo0fDTJxgzNo4htEKIi6ei+Xi4JjobMqwtCaqoooWdmK55elm3jCECE2
         kGn9nh6uvfDpv9qNSLuSdrMOctDdUQHsIdhPJRLwmK6eqEiBpMdmzks2KKmrMYwh52aj
         pyKsqLjW0KZFdkfRBYOjqW6a2Yw+8wCvZYft/6PVEnr1aAKbvHfbxo59PVYYSvwsazEa
         Uc5w==
X-Gm-Message-State: AB4q+uEahpB2TkF8KYZDn5UxMrteKie2E3c0YzXA09uUakPvf1DSVOF1
	25WdZmgvnG3/rYiC6gXlNq28/8Y92nKXyQlzqSHAKLcbLhlJ2u9ig31zS3V3QOqp914=
X-Gm-Gg: AZFdTZfUTlXJOHlE+SSKsqJiVLYzO6Rp2qtgLC4p+pj3zymjE56rB7PL98UPRsaYwQm
	Kr2kFIquP8++p0AZiOg9LVFThassTxYlpRbjD/wHSQLV5pSZahD9UCBfjSVFCCJDmPV4RkDWfs9
	c4BGBO1Xo9YK/YBGgSWAhXpUMaGIWxrBc6lRqSg66xeSEZRD53WLVzyNCFY/EDmqM8u0fDGfHZa
	Oz9vFUSiCrJDKgPcPy/imyEkZN1XOhDqajgj8jt7KZoc1WJNvfQKCqb0lfq0Q6bkkyZ4GTCedvy
	lIa+oddZNI5Ga5/aN7k+glfVOs+Htw2i6dIWiLqmffodei6SiLTxmWhB1+AcF6BIiLPQZJ3lqax
	fCiqdAmfSMRYh08GlDGoLQjRnX1FmbmxPGNXU6O2ilzDj+0NanXlRFUMfIyeTl4XfdtC3/+C4XJ
	QsXGPcUoMpeIVbThE6XAvt/igEGBVxuFjwAh28lHQts7waXLC9Rr7T71BCBaeITxt364r8TbJ6t
	E64W9whgkkyyJQBjLzWak3ldL4rpzTBtXvs6xHS8ExJ3eGT5KehZpeaobzHA+2tHYyvYHLUcHpi
	3HRz/0E6rH+lRZhb53J61lOANlm/aCY9hFQBeCDjw7ay/OroBsvVPb47RqBFUiAtqiv4WiWwtIp
	ktKStWnE=
X-Received: by 2002:a05:6a00:2e95:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f274e02ca8mr555129b3a.38.1797907908621;
        Mon, 21 Dec 2026 18:51:48 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:48 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 07/15] mm/swap: serialize swap publication before removing swapon mutex
Date: Tue, 22 Dec 2026 10:50:47 +0800
Message-ID: <20261222102026.16f384397572-8-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D97F5C0006
X-Rspam-User:
X-Stat-Signature: jfksdi8b75ssezb7k1otsji9zikkwsd5
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797907909-339861
X-HE-Meta: U2FsdGVkX19NspOkHDYc8lGQGhwoXslfvISXwEhh14BImMo7b2Rer4dkOB0kU4NOQMhsmK0vAfHnmCJN2Wpf0f9fZo/y9DpjIxt2KTFZYyJht1ZD5e1fiZ4zqtqk4lnaU4ufDqtKU0Ij/Ci8Pm0E3jpQIkI2wq2O75vM1DnyrbIyzHJed7P0LAeoFLb4LSXsBvRyKQu+ynVwUN8Vy1kEWDwJWcj5fmyfzJu1SGRg+7PZiOxfTZPZ1n3w+hU0bZ8EUffzAPJiNPjvaFF1ffpvUXXrOWDxutPD9xbwdRPCHvcnz/HEDst11BdT64DfZXHjcKmCGCAzOWqwCjM1WsTEn7Bm4agIkDo2JCBXw+2fr1Yl0OMl9w2AbK05Qy9YA7Zy+eHrRYQ8lSSx32nYLyEnqHGet1eoBEtN2kPghPeUOvpi2CuwqQRrBrPuPURQFdlQ0XiKeQBeYzKrpZqJFnk5SL4rT9C/MPguFCaM3d26v1dITS9K8x65/f6BFELZZE5XeYttQp6aDD1E6VPGDLLgd1wsjlxCy6T1K9v3hBgYe7W2CnCQepzzVksMFhRhV5kPYlr5BQB+pCW2wf1ehzwHfM5CjvxgpBfOHClK0obXFmsaA8FfXPOmkPvx57gtn+oyLZhJLI0MDwc66lUQ5PwfBCPPrAOXO3uyWg4Ws0uX9PWjbeBMav3+Uwl5GdKE/8AOEqsQKzYUUV/4VnPN713ZNnsAt13OWUDKkep3OOXNJUgUs3WDN+2wTh66nxZHTI8peSC8MrjIbL8jqMSgaMN6zwC3Zeyunn8Xqo6XIxUZmLhijqwV821xYbQFT7HPwX4YRibs/I+ItEyCUXZh/iuk3wAL2PqBLPmOt1x2fYlw202Dg8vL0NaVzYfYaUBCh+R/VL0uAuDeN1kUEAsNCqVQaSc71uS7PKMbg1mRV+astdp5VmbI7FSG12hvmx87LElKFPV+5c5R339IIP0/DgA
 q4lN5Utf
 GAQGjQ1txuSuBcdMrsGWgmKesCpAF7ITXkj/8qsSRqSjon250sIpmakc7lMp2puc/B3aLf5hgjLA6sLVqBuXVkP9FkRcYw3XHXHUdXXf9HjIRbepgDwV5EliPueJwUKBeYAsChKNQ4W2CykVeNJ37Fb2eQBW5YO43hf0oVc9tI4vj3k72z5di3AXbzz/UD2LogLS9+FzRngfytuS5dRaWU6daJfQPSi2atqGVe8cVo8DCOQiB6BQqM6FraNKCuEjf2A/rNrM6NAZygXG24/r/1lN6LboVyS2Xq5odKD7ig4OvgFxiM08yo8e9On9oXZ5fL1LigH1cNm/Phzwj5MKf0DA4vmtWnuE+jycW/EburHVbh1lM2p3BcvAy6xu/4NvFsjnDwjuQuDJ/QVqjBc3GzzbMz6woHvMxOalPWZ1vjpChXWHz5GVEOQgeqIm2QDKq5+4NjB3xOlFXbqRJUNReNLlK6pXaTSw6rylUbCvSv5nd7x90o7/aLkDjQ5eWGZutunpag+C8psN7x9yr9FNdGw6jB+2hmGbCa1RsPoifq3tpUmNwobIceJV1bGFbNPOrgdMwNW+gFLhA3H8d0YG/RJYTFQZVLIUMqRWcJSUFQxaqN3zaFY84CA1Fqv/lUFhYqkS3R9sq6dNIjtkXlHYU2Wr6eMjUlJ5eTczuDkXvexqQF+6fb79Bw3/qGHeEyOdruT32DghCb2yTK4bHK7lZQAqoyH1D1WsqESu/8aJwZmQ6hJCmiwsB3cq9Q8qSE5BPlUe8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Combine swapon_mutex into swapon_rwsem and serialize swap_file
publication, reference resurrection, and the writable transition in one
swapon_rwsem writer section via __swap_device_enable_locked().

Before:
- /proc/swaps held swapon_mutex from swap_start() to swap_stop().
- swapon() published si->swap_file under swapon_mutex, while
  swap_device_enable() separately acquired swapon_rwsem (write).
- swapoff() cleared p->swap_file under both swapon_mutex and
  swapon_rwsem (write).

After:
- swapon() sets si->swap_file, resurrects si->users, and marks the
  device writable in that order inside a single swapon_rwsem writer
  section.
- /proc/swaps holds percpu_down_read(&swapon_rwsem) across iteration and
  skips descriptors with NULL si->swap_file.
- swapoff() clears p->swap_file under swapon_rwsem (write) before
  closing the file: any /proc/swaps reader that observed swap_file
  completes before the writer can clear it, and any later reader skips
  the entry.
- Users that do not take swapon_rwsem continue to rely on the live
  percpu_ref (si->users), which swapoff() kills and drains via
  synchronize_rcu() + wait_for_completion() before tearing down state.

Suggested-by: Kunwu Chan <kunwu.chan@linux.dev>
Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 41 ++++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 8b32734af98a..538e073509ca 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -142,9 +142,6 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
 
 static struct kmem_cache *swap_table_cachep;
 
-/* Protects si->swap_file for /proc/swaps usage */
-static DEFINE_MUTEX(swapon_mutex);
-
 static DECLARE_WAIT_QUEUE_HEAD(proc_poll_wait);
 /* Activity counter to indicate that a swapon or swapoff has occurred */
 static atomic_t proc_poll_event = ATOMIC_INIT(0);
@@ -3164,9 +3161,9 @@ static int setup_swap_extents(struct swap_info_struct *sis,
  * Mark a fully initialized swap device writable and expose it to the
  * allocator. si->users must already be live.
  */
-static void swap_device_enable(struct swap_info_struct *si)
+static void __swap_device_enable_locked(struct swap_info_struct *si)
 {
-	percpu_down_write(&swapon_rwsem);
+	lockdep_assert_held_write(&swapon_rwsem);
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3176,11 +3173,16 @@ static void swap_device_enable(struct swap_info_struct *si)
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	percpu_up_write(&swapon_rwsem);
-
 	add_to_avail_list(si);
 }
 
+static void swap_device_enable(struct swap_info_struct *si)
+{
+	percpu_down_write(&swapon_rwsem);
+	__swap_device_enable_locked(si);
+	percpu_up_write(&swapon_rwsem);
+}
+
 static int swap_device_disable(struct address_space *mapping,
 			       struct swap_info_struct **swap_info)
 {
@@ -3340,7 +3342,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	if (!(p->flags & SWP_SOLIDSTATE))
 		atomic_dec(&nr_rotate_swap);
 
-	mutex_lock(&swapon_mutex);
 	percpu_down_write(&swapon_rwsem);
 	spin_lock(&p->lock);
 	drain_mmlist();
@@ -3355,7 +3356,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	percpu_up_write(&swapon_rwsem);
 	arch_swap_invalidate_area(p->type);
 	zswap_swapoff(p->type);
-	mutex_unlock(&swapon_mutex);
 	kfree(p->global_cluster);
 	p->global_cluster = NULL;
 	free_swap_cluster_info(cluster_info, maxpages);
@@ -3400,20 +3400,18 @@ static __poll_t swaps_poll(struct file *file, poll_table *wait)
 	return EPOLLIN | EPOLLRDNORM;
 }
 
-/* iterator */
 static void *swap_start(struct seq_file *swap, loff_t *pos)
 {
 	struct swap_info_struct *si;
-	int type;
 	loff_t l = *pos;
 
-	mutex_lock(&swapon_mutex);
+	percpu_down_read(&swapon_rwsem);
 
 	if (!l)
 		return SEQ_START_TOKEN;
 
-	for (type = 0; (si = swap_type_to_info(type)); type++) {
-		if (!(si->swap_file))
+	for_each_swap_dev(si) {
+		if (!si->swap_file)
 			continue;
 		if (!--l)
 			return si;
@@ -3434,7 +3432,7 @@ static void *swap_next(struct seq_file *swap, void *v, loff_t *pos)
 
 	++(*pos);
 	for (; (si = swap_type_to_info(type)); type++) {
-		if (!(si->swap_file))
+		if (!si->swap_file)
 			continue;
 		return si;
 	}
@@ -3444,7 +3442,7 @@ static void *swap_next(struct seq_file *swap, void *v, loff_t *pos)
 
 static void swap_stop(struct seq_file *swap, void *v)
 {
-	mutex_unlock(&swapon_mutex);
+	percpu_up_read(&swapon_rwsem);
 }
 
 static int swap_show(struct seq_file *swap, void *v)
@@ -3560,8 +3558,8 @@ static struct swap_info_struct *alloc_swap_info(void)
 		defer = p;
 		p = swap_info[type];
 		/*
-		 * Do not memset this entry: a racing procfs swap_next()
-		 * would be relying on p->type to remain valid.
+		 * Keep p->type and p->users intact. swapon() will resurrect
+		 * the existing percpu_ref before enabling the device.
 		 */
 	}
 	p->swap_extent_root = RB_ROOT;
@@ -3956,7 +3954,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		goto free_swap_zswap;
 	}
 
-	mutex_lock(&swapon_mutex);
 	prio = DEF_SWAP_PRIO;
 	if (swap_flags & SWAP_FLAG_PREFER)
 		prio = swap_flags & SWAP_FLAG_PRIO_MASK;
@@ -3968,11 +3965,14 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->prio = prio;
 	si->list.prio = -si->prio;
 	si->avail_list.prio = -si->prio;
+	/* Publish the file, live reference and writable state together. */
+	percpu_down_write(&swapon_rwsem);
 	si->swap_file = swap_file;
 
 	/* Make the reference live before exposing the writable device. */
 	percpu_ref_resurrect(&si->users);
-	swap_device_enable(si);
+	__swap_device_enable_locked(si);
+	percpu_up_write(&swapon_rwsem);
 
 	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
@@ -3982,7 +3982,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		(si->flags & SWP_AREA_DISCARD) ? "s" : "",
 		(si->flags & SWP_PAGE_DISCARD) ? "c" : "");
 
-	mutex_unlock(&swapon_mutex);
 	atomic_inc(&proc_poll_event);
 	wake_up_interruptible(&proc_poll_wait);
 


