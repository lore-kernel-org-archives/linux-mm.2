Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D853606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR+dR3o/
Received: by kanga.kvack.org (Postfix)
	id ACFEE6B05B2; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A80806B05B3; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BCE36B05B4; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 65F426B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:29:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CF5A41A0C9F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:45 +0000 (UTC)
X-FDA: 85580319930.06.ECF2752
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 226F8C0007
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LR+dR3o/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798151384;
	b=MHH8CMgWXwQBJFmTUvhCnB3GxxFqm2LfKHwvB5kxXSCHthPKITWRjDZrDLVVV8Pn6U90p6
	E7w0rq/89AlLzhcQnGK3M+9GS5Q6nFWEfyM+ACNRx0ChJDgBbsfWBbUiZlrxjX5f8lghcX
	gU8E6X75iYnkAsmjbS+HdwWo5Uxyn24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798151384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=;
	b=0zrWeQWle+C/JiJJ8Z/U7Z/vB3Lin4CC8SqtyF0O/xDTNC6Iple8E6lZh3eCoUvfvAvO1j
	zZNB/C+0hkfMhIuTeY0s4T3MvfN4meSSTXEH4CLJCsFOx4UKr7Yop4uBY6Ff1egQRWQNPG
	WLfJ/94lFNmtBiwc6MULeOYJHdM/i0s=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LR+dR3o/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76887446A1;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8883A1F000DB;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151383;
	bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LR+dR3o/b04qqo2cHsROC8j0XVBGWMi8lXlxEl4ui8t0U0Dm8+sBZeX4Q5TkTdqub
	 YK/Ofjl6jKUm+j1uWm28J+kAgU51e9yGa/0LN4SC5RmXm/lKdiI2d8uRtslBgFdIcF
	 xOeMy/g0fGc1O7H6RtrH3rf15oOEArRGa+YNAdH7CPJ/DQR1CXN8fkYq6KYCs/qoMP
	 SeXqUfPYQYXfpe0j6hvZeG4IQ51vHeFvAqyqNaa12Jnh2PeIQbToRg4gZ5kaacBOS8
	 dtnX2CkPvWawiJHcN2fyRXpjiUlLWWb9OBT1s9hTRLAPboZNk8mM+7nfnPDawcWp8Z
	 SbGLdmvuvtn7A==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory reservations
Date: Thu, 24 Dec 2026 17:29:37 -0500
Message-ID: <20261224222938.811248-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ngm3srmxc8fphmksq515bepwyfwcyh3c
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 226F8C0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1798151383-160918
X-HE-Meta: U2FsdGVkX1/2s+GiTDvY0sSpSbGg40cBvVf1ikEEvq5sSTTK7QMye2Qw62MlHUZJccejxM6Rb6ZD44o6gertLioZqryGEkmE4o9OPUQKTv3DLu8LO0DAhJxbtkZQQjAMqkTUHjc10bAqTrSgyveylZeQDAVYYunrX3r8cBsEl4FZKXhRUgJR2OQXp2HfLfTgtIi9o1B2gKey/JCB4J628T9+MmjZUlKJtbuwH8qJpHHE1xQEf7cais6nMjkYgE6BF2tw/t/R0FBzT3StOPzztjHM4/CUXi+JtbU1vznXrxoyOgjVT4L6JDsS5LXcZ2HpvMBymgeoDfIxGUn4D4rB/9abQuWlxv7bleBtAa9puP/sio0EmuEzYM7UQ/1Yh/H6RKrHZjI+aj596TEx6RJOBleZgek/Se4KIafXZDrkDZ1oKS65kFvaMQZeFGIXqd9+eap6kdeorVe+/mIA2Eh3JJJNOtcg+zvPCX9sdIw13r3Xktk9nYyHqW/71Sk2WVx0Yi8UJVejzjJ5puxFelJri3nmJ9Ret6nEGjHKuoX+4BrQM2mpALOu0qojx03dK2PyXUWbwL/QqjGp353p+/cyV0dy735oyt9o3MreFzdt7oQbhDOZJmqUrg/0MlvXo8DvOXnD6B/5SzvXr84uq6uNoSWfahk8KMni6iBVudV73AvUpKqHjUP61mij35xQ+wQJiNKk1X6MbWMfh6uK3O2i42CS58AxyMKkX8uKDDIghPVb8+BLYVnxLw4M58drotsiLGRYlOei9urfrP1FB1byWrgeh4mfrMXf75fSrhBpfcS95o389X1bWlHRICFGfAkUFEKgIqCd5ZzLa56EjFj+JB6YGkB3H+oNy+A9iYfzldSgF0kyZ9q6dQi5VkKv38NuAb4EZCuT6hmxJtMP1uzsDQgDi2icbOq4TjiwPegyme/GOQNvUTd+iW5bhJ4YtSLJyekoiHyIt8KdLr47Oe0
 1AxiekUw
 +0pIluemv+bYMfWH44Xa75tvYrkm0nDNkAhb7nn2ToeiTmVpCt6XXvNxKXMY9wO3okohwXBy0+kYpeQG6IOLoXhaFQ1vu1qgMnv2eO587jIZE2d7murSKMgHG+28exUMOt5Rnb0kf/TbqVxTQkeGUAgK2zUEBPzFQMvbCEIlpahoDL9nFeIqwiZZz//oTQH8xwwi2wTtX2WYiGE0d1Atl+aP/4ohuD9ZMPUgL8cIwp7sVL3jYfp+FAS8jmcCJgDK+prD1gBNe+3i5swaZJkCwXr2QCs0s8R0Wf/vaUFU++U/NT8Wnb1Xhe1NWrKfblMzDyY89uhELcW6ZtqJ5Hz9u26xh+krTWC2db2RGkT+EHjD52aW2wpfigeKJOnSRIlyjoSFQsU2P2nq9+jD/wNdPzOLGSiADMygxvRyoEAyBeI6zXmnj1wvSC4hFQzowu4frS2yiam3qRy/nNke5/DNH7w8HlM1Q1T6GrRvfZsif0A6ZdfLLHl4T3v9PShTAdf724DEhkSih/ys2DAnHoOTy/cezKryapjUarv60VoeVvKeHWk4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

reserve_mem_kho_revive() reads the start and size of a reservation
through phys_addr_t pointers. The two FDT properties are only
four-byte aligned, even when the reserved memory is page aligned.

With CONFIG_UBSAN_ALIGNMENT=y, a kexec with reserve_mem=12M:4096:oops
reports a misaligned load of start. With reserve_mem=4M:4096:log the
shorter node name changes the layout and the load of size is
misaligned instead.

Read both values with get_unaligned() after checking the property
lengths. Use the local copies for validation, diagnostics and
reservation.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/memblock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/memblock.c b/mm/memblock.c
index 3e356299167c..7728cd5ad2da 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -18,6 +18,7 @@
 #include <linux/memblock.h>
 #include <linux/mutex.h>
 #include <linux/string_helpers.h>
+#include <linux/unaligned.h>
 
 #include <linux/libfdt.h>
 #include <linux/kexec_handover.h>
@@ -2708,6 +2709,7 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 {
 	int err, len_start, len_size, offset;
 	const phys_addr_t *p_start, *p_size;
+	phys_addr_t start, saved_size;
 	const void *fdt;
 
 	fdt = reserve_mem_kho_retrieve_fdt();
@@ -2734,15 +2736,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
-	if (*p_start & (align - 1)) {
+	start = get_unaligned(p_start);
+	saved_size = get_unaligned(p_size);
+	if (start & (align - 1)) {
 		pr_warn("KHO reserve-mem '%s' has wrong alignment (0x%lx, 0x%lx)\n",
-			name, (long)align, (long)*p_start);
+			name, (long)align, (long)start);
 		return false;
 	}
 
-	if (*p_size != size) {
+	if (saved_size != size) {
 		pr_warn("KHO reserve-mem '%s' has wrong size (0x%lx != 0x%lx)\n",
-			name, (long)*p_size, (long)size);
+			name, (long)saved_size, (long)size);
 		return false;
 	}
 
@@ -2750,14 +2754,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 	 * KHO reserves the preserved memory, but that happens later. Handover
 	 * failures can leave it unreserved.
 	 */
-	err = memblock_reserve(*p_start, size);
+	err = memblock_reserve(start, size);
 	if (err) {
 		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
 			name, ERR_PTR(err));
 		return false;
 	}
 
-	reserved_mem_add(*p_start, size, name);
+	reserved_mem_add(start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
 	return true;

