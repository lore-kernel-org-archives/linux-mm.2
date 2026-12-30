Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 761F4606A69F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbpuF70z
Received: by kanga.kvack.org (Postfix)
	id 260606B05B3; Wed, 30 Dec 2026 13:53:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 209C26B05B4; Wed, 30 Dec 2026 13:53:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F8DE6B05B5; Wed, 30 Dec 2026 13:53:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D61496B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:53:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B0C481A0714
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:32 +0000 (UTC)
X-FDA: 85601547864.24.834369A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1C698C000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbpuF70z;
	spf=pass (imf28.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798656811;
	b=thJguz8IFyGN8zKEuepuqFqeW6zTeN7Baju77PjM20RLGshmSwRb3ZCMvlggqtqvnow78W
	vIxCUdfgRQ16cRCAaxezZxRMEI9B7uz8Z1hlD+PpuaUH0aMJkcUKplJ+5UJ6Q/yOO6FQ+g
	YwHOhiiIzPQRC1Cb46C0mnSIW6eEcEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798656811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=707tBqM0DpB4pe77FAtKTQFS7/M6YPQD1aDuDrU9YMc=;
	b=URNMkheGllVurzpNEytKLPsqEWo3HHKSq6arrGJqVODkAqy6bO8x18x4P73nB63/CKEODt
	MEsHrxAB6fj09t8mgp60L1LZ4dVX+FEj3N1MOOsPKxYqVJuDPzpRRPN1JcXzLlmo7VWB2W
	9jOrZUpVIAjXbRB1X4l6j+Zvj3kWg4A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dbpuF70z;
	spf=pass (imf28.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A99DF60D5D;
	Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D151F000DB;
	Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656810;
	bh=707tBqM0DpB4pe77FAtKTQFS7/M6YPQD1aDuDrU9YMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbpuF70zcxKXyt6sN+PJ8HVA/Gt25CVgDet7y5xDHHhk78kwkBvZde6X5HZa60x7s
	 m7st4v0YlITF/7JkdcOb4noealRHx/6yyyE7+uv7EuwcJ35ZCRJOsVihsjUYWn9Hai
	 kth9FxG+h3aUZcIf4Koi1HkN3/iPA2RMcAOc+FeEpz5U7OIc9wf4i0m1ZCfXqhh9Me
	 1K2PnebU/Iow1GNt6JxQnprWZ3+8ls1A9OYNGFjwK9TwfIaWnLSki8pRctaLntxMuY
	 pHVrTiJpPL0WgMA8A29eDvgDO9x6oXXdJXA09bwKZgKYxCrMnkv3mOj4ILGMD4aPhB
	 0/cBa54Y+DlCg==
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
Subject: [PATCH v2 2/3] mm/memblock: use get_unaligned() for kho memory reservations
Date: Wed, 30 Dec 2026 13:53:24 -0500
Message-ID: <20261230185325.3308678-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1C698C000B
X-Rspam-User:
X-Stat-Signature: 4kzj6nktj4y83xafjw6ktw15detfqsf4
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798656810-897788
X-HE-Meta: U2FsdGVkX1805dQ+8zrkj/k/e7GE+rFsWcOH1W+l4WKmHrPeN7PnysnuEFQHTwPCxabHnQjoEMnk8qhw+oPKQ333+QosjF8socqb6Y/uc5DZGkfKrkgITglypQcso9wSa84ogJHjkpwuvtDfqopA/+JCCoawgRVLj8KyQ+Rkh/cH45v8+hnMKS0Gcr62UK4tODTqHP1nOD5u6vLrpC+/DBb/9uGBP5YodO8ksis8zexhJ+iSdehUlClZuZ8nOVBN7wqEdoYBttlFEAKVeomelPhDxTtnLJxSDnq9kqtuwH8yP7Vg1+or4GAfM5daA8WMve7zv+lNLxAPGGR98vH5t1PvEFBkoW3n+hYmhC7r1U8loUWHBC5Mgfjc8euV+pdtevlZSQf3QbPlGiSXTQS+IPYkAnmOvJ91WF76eysTyXWRcXjhPCaHnkdYxzVegq93yufz6hjFEIVlZ1aMNLsUowHZXkAbf+Fwn2Nz0kiG+SkRjFBdTCIaQx40BpOvHJrjQLgpiraYg5rKIH9WjfO63jKQO1APk9MYOcUX0fHhN34j2F9yEVS5xIUsNghDTaVWieLtHrhLWdqxBn4eqXt7IJS2wbXpMRpWx+uLWbapKWDc8S1jdz2GuWyNhwbUOIenydNUlO0hQDQFZHusc2I25HMZ31ZWmeCClKqYE9myzRi6uR1eVgqIEpxw0VTrTJex4tWhfRjbP0ssz11mPJuFUacwY8kRaPbXIkZUJ9Na3kHAopsa3xQC+33xGDzScG/Z4Mqa3tiLJZd+P5srgrZEajUraYDXZV0tNuotBqffAj2flPpUjOYxMvVOlagvtoUGZzwojEfaabdsvsLUQ23JIwa023HckCAewiZCzUCnk0fyI296hnmy0irHRmmHWEuLnVa0lKFsJBEchSs+M1Z/pVbg0CATU8jOtERdQsuEhRWt4T1DFeOw3u1WskoYtX2fTIHVyN+KEc9sE5u6N8x
 lbeHcVx+
 0kuSC8hsVitjCSJhCK9G4VI5GHz69I5BN69Y+JA7NcAZuxPyLwalrYp9eOeWgRxLHNpGSb0R04rLlSu2pBO35bPV+NwqN9bj+ZRyVRjK/7WxW8eZ+qqqZDaPN+KqbJkvftUPtsmeTT7kwo6UPqodSbJ4dGux+4QaVL2UBm3mg1a5WTC6fUOPVwiRyGjR1jfQmO/OjONnAbQn/gFsvKYrsHM4I8BkWbyNJK629vEDs/WKzVU9MA5PPHXhRnwGQdvjONmNT9nWOZuNdNcMO0l/YoyvAYxKvhtTxEub0EBFZzcWDleWwIXHeHvYY/pnEyM4ke3cuLv1RPb+cGoIgrDzNjBSiU5TS7MVEtBGfcR8Khu2x00YyBQq9qUC6yiTNvwIX5R0R/3jlZAldgFDOsdYX9Udrdc1liDLMB+X0ymZO3/ImwN+icxMylh1lHxM3eb9xGQ/mDsvaaRgpTWXTQnpAT4fUPRYDyRb8otRP7Oo9Br3zS3NJulnF/5/5G3tcFZsOeh/xOFDT4cnTIW2Tb6tNmi1jLSK+r89AmbJY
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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

