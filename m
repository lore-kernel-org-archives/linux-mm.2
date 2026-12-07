Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F8E9606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=agvQDlLy
Received: by kanga.kvack.org (Postfix)
	id DCB9A6B05BC; Mon,  7 Dec 2026 08:38:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA4686B05BD; Mon,  7 Dec 2026 08:38:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6C0C6B05BE; Mon,  7 Dec 2026 08:38:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0D2836B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:23 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 351851A08DE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:23 +0000 (UTC)
X-FDA: 85517291286.06.1F49B97
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf17.hostedemail.com (Postfix) with ESMTP id 640634000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=agvQDlLy;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.50) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650701;
	b=nVMr/tchtsUejKp77wx8x6B4kguNZuyeuOgdWPjz+GkuDRfvzB2et74/umD9VaCxxYV9R0
	pwEs5/OzWv7uyARRFWtMKtkPMwjdUelf1YrOXR7t9K+vXp9MaOTqctUN4cwkmBwJw/5/g3
	urMFPksYTkqWwYSh1yCS2BjW8lVYhJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
	b=rIok71cej6vnVX9PyPe6kFv1Iz3oFYR2pbHVzabAv+bTKyP5bo9W+NnPGSzwCWnrdwTH8Q
	+4+mYGhW1LB/LeySGZOA3kF7fLrwhcQv66e1b5GjVf6UPZlb5zD/bbRjC7JujOX1/hPnxm
	1XoUdzD2rDGciTN9kbKZneUtADrsbgE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=agvQDlLy;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.50) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so24874915e9.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650700; x=1797255500; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
        b=agvQDlLyUcGKjacw5BNGyRmLBla+42A575WQOQcFw8kbP4C6JnPmp6SWkkaIe3MFXQ
         9QVtAlyjyX6XKx5jWXwTaqNsnU0XfSHLfLseP6044/ZTewN5qXSIMXR/yaNRQPk6ldTn
         J41zuzA4zTYqxLx210vrKcDbGDqtulh2n1R8KMFkJgaJh63BIDkLjoqNJexLSwrPWvD/
         OO75HTmdpmbOM+0HaGZR6oGIfD+jnye43mqvmIpkAkmGZTo3KbUfaSFAiAag5cLkmqbl
         ZUAqbvYm1+MEUQrWNfeZCGuTEcdHvaLIEeo4a+DXOq1ub2iMPkgUl6RelzCKrrl1qTzd
         /aFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650700; x=1797255500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
        b=rxQOR2bFbwjfVqFcRiQzd4BGg0mvJYu/lmyMd1PWT2UvyB7vKs4spM4GAR9/edECVg
         JONGsnTXYUnrnZ6pPorVwurbegz4nQbVSYd9uTWiJdGP31SN8irLWImPCN6Lr5LP3Xke
         qu/ufY4Y/M1tdUG8DV1k2DIwle7omxNbmffYxRL5K/HynQIiYHfihjXoBKK0s21dNyR5
         aSEe6bvYxCgQkbcEMEMnSVmRnZH6TCRW6Gb2Q/oSKXyOSVW4u2/Z+1NJ1bCFbrP6T7vB
         gfqZp6Hz1ZflfJgOO3VQCdBDC7ploLntXasgNfgZtnZOm8L2nwJPCjDzd/16bvZCrMD/
         lOrA==
X-Forwarded-Encrypted: i=1; AL+hErGCC28PpuDrsRwXU7RYsSZrKn1Nt+9hYCgHDoEeBqIZWnyeXpC0gT7RLxDzpcii0o5xFok8mKGGrg==@kvack.org
X-Gm-Message-State: APuU4Z9n0ZCSv1jKj0tv+boTnTu/Wbxucr88t5AuiLNwMkdObfRiyX82
	naKz9YOaJCeZYlL4InBPUUAwBhMQiwO0jc9+XUBOfxoEOvzTITOWIZLx34X8QhpRo50=
X-Gm-Gg: AZFdTZeojw/9GHs0tg+wCbCYPCUN21KpZz5llBQtFjmTlD81CpcIlrkVkF7hZebcNVP
	vQJLokVuaKCaIR7CWWrV/xDZ/wbaooW/5ZvR176U8Q0Vn/pYmK33faeYhFVYMHnCoCpfBOtpUt0
	kbBk7T4zV/1kfRzdv22qjw1+cMEo2c0cJ65w7bB7vtglAXHOfcEIjjzrZWYrQFPHXvIms608OxA
	b1iRjl3Oy3dd2P+3K7TLP4IDKmB1x/yKuliqoye6CUO00uT4CP/v0Jr1wavg13B35II/0XPu4Nl
	+eMzzMFARVow8U/q5b+8C01xvYIOMeyKoklF3RCS9FTS94H8XNgc0F81NTcmhjTe8uwIPnRPCWz
	LUP81H8fStq14KxYYWyF3qvVphdbxEXRQIQz9SDwnPnz8YKUCFd5XliUIaZIGkaKz2erIvEJky4
	8dgQGy+E372yjaUq+V1K0NXsT9HY1kEsUY8+I/DtjVW/2DNk3qIcj9E1tyLJ0tmDmL8cpm0BMIE
	+zuDuKS5dIrXLbRtpqoDOO43ySi1lAczYVrbbWwAIA1jLSL+Td3y8RsYmh6qf+GPnQ4VZ8zpG84
	dpUWRCOkiWJjktnJTC0t3dzXfLjChxY=
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bbeb8c9d32mr211666325e9.12.1796650700081;
        Mon, 07 Dec 2026 05:38:20 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:19 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner tracking
Date: Mon,  7 Dec 2026 13:38:02 +0000
Message-ID: <20261207133807.3175503-6-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 640634000F
X-Rspamd-Server: rspam03
X-Stat-Signature: n44a1epth95baacnc3nx1h51onkn7hbu
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650701-144088
X-HE-Meta: U2FsdGVkX1/m8kWwc+/A7pRH8MSdG0F3I3obG6aFwAI0LLrxCw12oh7SbfE0moeBefPkXgJ7Zut8He3BMgTzP/b7DFq7PwtEke2H5juYZ0adjQ5jj+KYAtltInGV+rpt9aTKH1Tdashif/IMDF4z21ZWzhkevxs/4vxK2QLW2cfEGoDtylSc+VkhCZNgSu7pmXju/WIbzrV9nUULmy2MNHmSMRHt5xG3ypgUZU5Vy8eVxZKPhYe2ljfaomtdDcmu48QfPF3X3B7+qld2mrrCUMjrLBfb4sOC9SPVVq5xEruei/wIU4CnJW5OGXNrc4Zim7+2kQiDz2MC6YYgwZN2gIxa7vJ6ofwd73WASrfVgeaDIisMFm7vWAqcIO5JJDdOzwIIDtMNJW+1UuWiurzXRKmm5tmU9COqz2C/nJh7mRWgDIUNnEoiRTKKLs099rhIzo8/1uTQHbT0C/t/pKONdLMpP6jxO6Lc9rVw0aor//uEeXQtb0wIZUZodVvJDFfpPnHm9V4jy3MSMt1evrKK1RgTp4AdkDvxH8V2vn1030RjYxDljHfE+zbEU/+SfJtusV+ZUQJlUR7dJNUwh4Elo1sHYUJQdoCNCw67/l/zeWzfTopc8/FnfJpnlOEz6kil/7geys0cso1KgrnSzBXBmkzBsLN101xEeh7JJClOl1S7ywZIhoLMyHrwwFMvLuF51i04UMAn/snyjL5Z3YWra0LsSUyM+HV7CNcN7BdqtcgsjRq4h5MVCJkR4O+ypgjrFC6WK/u1PIJl/jv/KT8jh1WWcW90jVK0CYj5O4GeOL5/wThxfIPGivEvOjpDbkig1eef9xfnYl8TBhIBvzrZE4VRtmpCSsyWnu1n4C/eZpHJ6a/s52MhH4kcR+8JflpbPRLZ5ZVTuiSG2kdhXQhzUUYKsAGbOVT3NM3EkFlGtzmhP9BOztzA14/CtGMG23hL/jCS3qyvvfGbqi48Tns
 9vXLNF16
 Ay16k+IJw6vBq6KIsOPB3u5YkghHBusDMwrocRe8/FjKDOxAThCbHAaof074y9+WnkDEUnzox1K9mAtseovGg/nYSkEcUfAJYwPYlB1XY5TP6CyGZ6gHMlImgsQ8Tpp0orJWzDta8xaE4txhpPxOHkXrJO/XHIZ+vvM4i8QFuAVlJWNoZtjXxa3NKPZpigteFHiyBG6lqcYt26NUXQ7bevNjKdmFt+5CsYmMs+PCfD175xrOmUc5PIgQA9CyLx84gFtbBtgaKAlFZ+Yl0UwF/t4ahPGvNQ2NJmgIoFzv0rmSMM32LamFYmJbyjV6lrm1VMWhiwj79I6QOQEBou4g19Ww5ejpfX1uKbnpxFqYfkfwd7YwEItezni3m4w0a8J14TBE3/0OL2nTGjUcy+IjkvwHh/0bbdXd9I3dh70vfebMoVwPvUrXiihbHywhsMNFCYS5VrKED+NlkU/k7UzS0en8A7j7nhnDEAS7t9nnucqmFlrUI7bq+oYMXMkP02ljJb8jpHwrJyiPT2+41UKHPQUWhOWwURcCSzNYUhNhIteE0ruek9OIqVE6cU7iRN+NTQe/IhW6zI7VI9GvB7MuF/uPVN7gfw6bqgpdHHE5chJCbNMnw1eErJ2rFFnbdilRSgMUAD6XjlJ/FAtI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

SLUB owner tracking stores allocation and free stacks as persistent stack
depot handles. Compressed frames must be decompressed before use, so
__kmem_obj_info() and the alloc_traces and free_traces debugfs files
cannot use stack_depot_fetch().

Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
limit and debugfs formatting unchanged. Continue
to copy or print no frames when the fetch returns zero.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/slub.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 5c33d1247060..2c4ab16c0fbb 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8335,12 +8335,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 #ifdef CONFIG_STACKDEPOT
 	{
 		depot_stack_handle_t handle;
-		unsigned long *entries;
+		unsigned long entries[TRACK_ADDRS_COUNT];
 		unsigned int nr_entries;
 
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_stack[i] = (void *)entries[i];
 		}
@@ -8348,7 +8348,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10038,12 +10038,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 #ifdef CONFIG_STACKDEPOT
 		{
 			depot_stack_handle_t handle;
-			unsigned long *entries;
+			unsigned long entries[TRACK_ADDRS_COUNT];
 			unsigned int nr_entries, j;
 
 			handle = READ_ONCE(l->handle);
 			if (handle) {
-				nr_entries = stack_depot_fetch(handle, &entries);
+				nr_entries =
+					stack_depot_fetch_into(handle, entries,
+							       ARRAY_SIZE(entries));
 				seq_puts(seq, "\n");
 				for (j = 0; j < nr_entries; j++)
 					seq_printf(seq, "        %pS\n", (void *)entries[j]);
-- 
2.43.0


