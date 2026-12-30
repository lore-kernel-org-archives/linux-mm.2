Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2C65606A68F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGpIV1kF
Received: by kanga.kvack.org (Postfix)
	id 77E716B05B1; Wed, 30 Dec 2026 12:20:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72F0D6B05B2; Wed, 30 Dec 2026 12:20:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F6CD6B05B3; Wed, 30 Dec 2026 12:20:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 87C966B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:20:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 028ABC0167
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:20:47 +0000 (UTC)
X-FDA: 85601314176.02.F45D326
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf09.hostedemail.com (Postfix) with ESMTP id 24360140011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:20:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XGpIV1kF;
	spf=pass (imf09.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798651246;
	b=TboZRp4Klogv8hIJi+B90uBwt3bh1HmIOMTzViTQgtslLt7cqorVMK4fWYLv82ZmK7+OeR
	aIWbg13lO2ueYZbAm4dHSUWXzCsDZVUlmqH2JPr0Cx0KEA0SzzRMTzhezkMcGXpA/QXGwu
	ymAPva4WI/bq6Nj9dcCGXPKrhwM2Tuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798651246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ufXBEDEPJrMKZgwtENa0HcH6W26Dj9/OOIA+/vzAv1c=;
	b=R9d0vYkQadZmEGubBoNLesuf/u5NsNRR/H2iu0oi3SP5wPJO7aAmJaPK0jlI31/Z/AQ/qb
	r8+58anWHGR/vSg5QREbpEELQksZj3f9D5aCItcsDZAWqSaOcVVmyoSqXxQ0KEXzL0wOPT
	6rW+P70IyLYvb2kBoIBnt104D9DW8q0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XGpIV1kF;
	spf=pass (imf09.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso23828405e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651245; x=1799256045; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufXBEDEPJrMKZgwtENa0HcH6W26Dj9/OOIA+/vzAv1c=;
        b=XGpIV1kFiDZ/j9AMw/fZR+d5Vxj1q9sFMhTu4oGeZ2pAxVeN8Dq7uzgRoy9GNy5YO8
         PDAxAx8RXVRPa0/I/U6EOkV7m/ikECcRvZ6lh02eyzqUdLitEhglOCvBuDFPzZ2H37tI
         2pkT5krLInTgLwY+DcOxTNh1KSnVR7/+f0Tka1PKey2gdWhEjCPHdCll2di5F6309C9K
         04N2l1fCwR+EfnE/JInFS2bH8SOpQiEWM0+2SztY9/Ef3HtWlXMVY5X2sjCzgKvQxrwR
         NZM+F1x4LuvLSstblqy+CC2k41dfPOhrav1Ryl/tGvER2j01c/WkvU/cl4+lifW2HLlm
         vPbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651245; x=1799256045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ufXBEDEPJrMKZgwtENa0HcH6W26Dj9/OOIA+/vzAv1c=;
        b=hYe0wEeu9uq/Zyco2w2qQVybb/fiZir9kxYD4co/7tm8gJBu8FmC5/J8C0PH+lmG7W
         Y/YrO/n9g8kCbH2po3IqoTTpR8n0Nxrl223veaX755LA0f3h9Xvv9igH2ME1dbRNAeko
         9jP95T9BTzvMOZm5xzM3e6B5Llo6JJX4ANIS/yBAzDqL+kDfeZsm/HvTMwHGMsAYscaP
         BbZ8/hW+MnWdGDtkbnFOBvWSW7ltenKfvjcDLMujWrQeXRQ9PBcdVy/uSK7OD5vrAo0A
         0PH+G7QluXNVCu+fxpTQwy0B08lWK1KPb2Bs3LcfdgHZ9hyncXM9tbK3YwTzY59MynY+
         qjsw==
X-Forwarded-Encrypted: i=1; AL+hErE2n8oWL7JLtBuKfOwRr9gMAbxQXtxwoosDJqJYBmmImCxijk+9zTye0EukMeVlxzXM2V6j3ou9wA==@kvack.org
X-Gm-Message-State: AB4q+uHePMIkdshsUiWkuENCVt/jQU0zo2ynnsbAiBAtB+k95uGfGizE
	ghOMuM98w2r/Am/fSJksJ7jRdoBlaPjbkn728MxZa3hvfu0lkYfQ5Zad
X-Gm-Gg: AZFdTZdMCqs9Gnr5oGLBE7omSNXbigLsxRkFQRANIr3CDbuuJr7bKXoFsGZBg1qN1Eg
	LyK4Df5TfYG4y4ukvljaOiNiHnR/tKNBUIw2Qov117yJ0xOCOsp6IvfRE+ziY44doC2JlNYYRCb
	B8tuEMrlI7cj9/T6WYhd+Hrvy7boavRbcX6RuHRlNRzhw9Qg3w++86RIPCtKffjDiXqICu1ySRH
	c0RdBj9g3D4ecbppL62KOjHsTfK38q6gQsc0eTEne1VA5ZGQH4Zu/Bm9TnKBsvqqu/54+gE3B3l
	shHer0RBkY+KsQ48oxfbs63LZqiNvhsizKDGgqd6BU28DVQ4KmbPDES3cg8xBGSEpgJu8hX7tMt
	NUG7jEhmDr/dcTIOhRM9BMohzMOGF7jXszQAkDv8d7c+XXGzfM+ugE6t1BAET/fVdA8L8UUgeRb
	5E1ZPFu9NqeDg/dXSXPHnY5/W0mzBgrfHtq4p8sfCTESrH3Yd/zS4SAoLdm6/a1S2K5bzBi+VQl
	qxI9hTuSssi9OiSwyHjyonNc3rv6mDccXhbQIY8IQ01AVuK/a6gGHhpGODFSBW48Gxhp0ytGBm4
	lbOofBVINQv/hrFFyN43TTF1IV4L3tLJ8I0S2HDXpGZxUsPfl9CzfdOpNnjftAih9/0XMcoVUsG
	vDHWx6r74M97IQ24pxeSrIULw
X-Received: by 2002:a05:600c:3d90:b0:4bf:3937:aa3 with SMTP id 5b1f17b1804b1-4bf39370cc4mr147194495e9.13.1798651244772;
        Wed, 30 Dec 2026 09:20:44 -0800 (PST)
Received: from localhost.localdomain ([196.178.143.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm639778415e9.5.2026.12.30.09.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:20:44 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: vbabka@kernel.org,
	liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	baolin.wang@linux.alibaba.com
Cc: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	hughd@google.com,
	linux-mm@kvack.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH 1/1] mm: zswap: allow large swap-in for ranges not present in zswap
Date: Wed, 30 Dec 2026 18:20:14 +0100
Message-ID: <20261230172014.17106-2-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172014.17106-1-mohamedalibouhaouala@gmail.com>
References: <20261230172014.17106-1-mohamedalibouhaouala@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 24360140011
X-Rspam-User:
X-Stat-Signature: b7r9ycuj1j7yhwih15oznzr9c1ncyt3n
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798651245-548778
X-HE-Meta: U2FsdGVkX1/uVTcAIM3ayUIol2QyYgSfH6YRhxHsGAiDGLSn2q0WoDjkWsBIJyBVLQmBYOu6BpOntlNZZ67dtfYfOo7EDEzh97XSLQMqj0g0U29ivCls2D7QorosHt4L6/enApyccGU7dyvs+vYBkdbTLXvbCja9q2M4nXfQrRzoKHRQHlFHVH304V+3Zu8r3LqtnPP/LrQjVddSdlXRIrXhXxlv38A3kvf5TKy3ujAqJgSZFg0OR3wsB7wgkN4ex4IOAea+NZ0t9NE94xZwGyZBlWcdnSudaDg0vDlEPkyQZJkEgXDXWSHrOSy/t/L8ZP3Vew3dUSKup76aKyhbI8n7JT8cggB1K5FhXL4G5rIjQ1RjZOGshsXIphtw1i5EMeCb8PxTJx7R3YRCiS8LN/Tbs0SHX8JGs0y6/U+Mr86nno4VJkdiOF2qGD4PRnlcfskTHCYP2hM6h6pvhFfEKbgmD+QX+vTr6FaSPWziRKfRDKGD/QJ+8ArJ6TY/F3w9TdkD0FdXm2Sn1hifpamp8m+Ykriy7l50zPLgha8zWy8TzO1CqvFG2cG/yLRj7wzvbEAGsIUi1qCkQgu+A1wlmAGdRlSZ5iRiOca07Laft+PsQdw/DvFqAPQe57iaS688nMe/jl1zlaECUIwh/4tfA2upK6emqyWBgqZVWCqFzHXDhzD0dHK9GQhsAi7c67CQAfuXoVM+D+PjtChJwjkufF/+YrQQjsHbbu2nTzkN9wNNRz54QwtFF16zL4aQi51edSUtEIL+A92KntEFeijSprKA/PNXKn8IfhCd0tscAnwzmY4d1MJB5qLaxMQp02VY5PujWBIHNHWxZmWNIax7xJTXxvDtSbm2gG4F5/DpQD7WikKgF/n9DTGgFDQw6w8Av1u+QXpsD7VRzttOS/J1GUTa1uydjAYJU93g7qdJO/2gE3qTyQTvW9iyvvRqYqHJDH0n3bQ4fy1OV30FLUe
 7w2ImCjI
 +1ZRIEs1YOj0hqnlmFA1IpESDunj0KK5XXUAfJgmcdg+ODPbtTzSJ+9w8MtS714mz9ijhWMfDb5XS2Hwq4dSqj2R/uFsDDfKP/3OAESrALdFtSwgfN3dy5ooX7EloWhq3T5Hjvkb8BnG3+mbnR0fcDz4SdFFpPW5FexZ361WE8XimSZIX4zeZf305NQgXjAzKv0KHXuJA0JSJtpqZrFWQ08joXZO6HNfX/ihEOR9petZDDsefjm7j6eMyu8q/nWPCzP6CVyTAl4MQ1GvfKdrdRaM+3rpWtvTCeDVL3aAJwSBIXLBe10mOhepLOn8a7ZYXWtJOXlzl7hC+6eggUyA8P6juXLo/+VvYivDPGi3PZJzNVAjGNO3HjONbxbUGK42KRw9RFI9FX82L3A7jYonnCZUFcUckckX/nBpMzmaaI0UshZu+ppXZUXz0ZMJmdMhFQ8VmaCcdG19YWBl6yQgtnxP2b1DFq4yctl/jdM0cKReQ+VhAFkDtt7ksB5kFbWUs94vC4g1VzsHi+53Y5fRjUzdntbvZKSKDwshZgTTQpstJVyH7Hrfq4pTk9rvKl0BLSRffQRLIO8EGu0nJTHO4OTSPyVAnftltj4EpBK6xNbDYAl3BGiZq7EmYDK8e3yrO4GI7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Both thp_swapin_suitable_orders() and shmem_swap_alloc_folio() use
zswap_never_enabled() to determine whether large swap-in is possible.
Since this condition remains false after zswap has been enabled, even
briefly, large swap-in is conservatively disabled for the remainder
of the boot.

Large swap-in remains disabled even for ranges entirely
backed by the underlying swap device.

Introduce zswap_large_swapin_ok() to check the relevant swap-entry
range and allow large swap-in when no zswap entries are present.
Retain the order-0 fallback when any entry in the range is backed by
zswap, since zswap cannot currently load a large folio.

Note: making the large-folio zswap_load() failure path recoverable
instead of returning -EIO will be addressed in a separate follow-up
patch.

Signed-off-by: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
---
 include/linux/zswap.h |  6 ++++++
 mm/memory.c           | 16 ++++++----------
 mm/shmem.c            |  2 +-
 mm/zswap.c            | 23 +++++++++++++++++++++++
 4 files changed, 36 insertions(+), 11 deletions(-)

diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb6..0d8d33e4b601 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -35,11 +35,17 @@ void zswap_lruvec_state_init(struct lruvec *lruvec);
 void zswap_folio_swapin(struct folio *folio);
 bool zswap_is_enabled(void);
 bool zswap_never_enabled(void);
+bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order);
 bool zswap_is_present(swp_entry_t entry, unsigned int nr);
 #else
 
 struct zswap_lruvec_state {};
 
+static inline bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order)
+{
+	return true;
+}
+
 static inline bool zswap_store(struct folio *folio)
 {
 	return false;
diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..5494c1e322a3 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4910,14 +4910,6 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	if (unlikely(userfaultfd_armed(vma)))
 		return 0;
 
-	/*
-	 * A large swapped out folio could be partially or fully in zswap. We
-	 * lack handling for such cases, so fallback to swapping in order-0
-	 * folio.
-	 */
-	if (!zswap_never_enabled())
-		return 0;
-
 	/*
 	 * Neighbouring slots of a swap file can lie in two extents, and a folio
 	 * is read with one bio. The flag is set in swapon() and stays, so the
@@ -4947,12 +4939,16 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 
 	/*
 	 * For do_swap_page, find the highest order where the aligned range is
-	 * completely swap entries with contiguous swap offsets.
+	 * completely swap entries with contiguous swap offsets. zswap cannot
+	 * serve a large folio, so skip orders whose range has a zswap slot.
 	 */
 	order = highest_order(orders);
 	while (orders) {
 		addr = ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
-		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order))
+		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order) &&
+		    zswap_large_swapin_ok(
+			    softleaf_from_pte(ptep_get(pte + pte_index(addr))),
+			    order))
 			break;
 		order = next_order(&orders, order);
 	}
diff --git a/mm/shmem.c b/mm/shmem.c
index eba2a22af9a0..d0c4b8c13930 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2324,7 +2324,7 @@ static struct folio *shmem_swap_alloc_folio(struct inode *inode,
 	struct shmem_inode_info *info = SHMEM_I(inode);
 
 	if ((vmf && unlikely(userfaultfd_armed(vmf->vma))) ||
-	     !zswap_never_enabled())
+	    !zswap_large_swapin_ok(entry, order))
 		order = 0;
 
 again:
diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..5a247761febe 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1719,6 +1719,29 @@ bool zswap_is_present(swp_entry_t entry, unsigned int nr)
 	return xa_find(tree, &index, offset + nr - 1, XA_PRESENT);
 }
 
+/**
+ * zswap_large_swapin_ok() - Check whether a large swap-in can bypass zswap.
+ * @entry: Swap entry identifying the first page of the swap-in range.
+ * @order: Allocation order of the swap-in range.
+ *
+ * Returns true if the swap-in can proceed without requiring pages from
+ * zswap. Large swap-ins are allowed when zswap is disabled or when no
+ * pages within the aligned swap-entry range are present in zswap.
+ *
+ * Returns false if any page in the range is present in zswap.
+ */
+bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order)
+{
+	unsigned long nr = 1UL << order;
+
+	if (!order || zswap_never_enabled())
+		return true;
+
+	entry = swp_entry(swp_type(entry), round_down(swp_offset(entry), nr));
+
+	return !zswap_is_present(entry, nr);
+}
+
 /**
  * zswap_load() - load a folio from zswap
  * @folio: folio to load
-- 
2.43.0


