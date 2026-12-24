Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E23AC606A32A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmFDwyUr
Received: by kanga.kvack.org (Postfix)
	id 1F8586B05B4; Thu, 24 Dec 2026 15:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A91B6B05B5; Thu, 24 Dec 2026 15:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 049E46B05B6; Thu, 24 Dec 2026 15:28:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8BFF46B05B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F2EFB40C1E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
X-FDA: 85580015262.16.512E77E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 629EB20006
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PmFDwyUr;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144130;
	b=sJS/O1CjBlUEjO6GiafTsHBMrj1NcEDKByJhm/8GC78iBJ2rSlFiXlczieFu7/mRmgJVwY
	6aQqPJHvRgGh5m3XKOoAUL1vqCAVuxhQNoB3DJW/b3jxvaTcNEgt8IPvqhLIF9bgF+Pxhz
	HUNVgl33zpJsCNX3fjWmWiSAm3N3MNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3PYz0yNNmhhAh5Mg75LXm9O9fwl87w4DwHuoeV7DEqo=;
	b=AnEMQMo+5a63aCMtkxpIuHqSJzS/uhMJUW0KiVhHSJIcSprHwprmTtsQoNgXBASuf4zH7+
	v862GzAHIF2W7yBFjY/7wMao/yhwJI5vs/ZIfY41wcXJuUt1z8ySsNrNw+gwU5xoQpdHIs
	wN6WS+9lBqPNexd8/UEDrMry1cTZ/pw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PmFDwyUr;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 008E460D45;
	Thu, 24 Dec 2026 20:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CA91F000DC;
	Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144129;
	bh=3PYz0yNNmhhAh5Mg75LXm9O9fwl87w4DwHuoeV7DEqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PmFDwyUrsvf8RnvH2fYef8kxm39pGueywQgralLviUCQ5FfCBc8tdDwEaS4dUnPzw
	 Za5vcP9kMzlTux0VcqtOggZbt1O61Q8+MQzrZxg5wrCOxiJpNzFaQ1Vfmi9i5kp4n3
	 j+MDHyN68ADF5ZWW7OiNQ0EtiqlE+ZZwqOeQexebxX+7jJLslP+9UeM96O4KYQdyCn
	 PjdT26ERyHZdnPduNS3jIh9BL84TIVY0+6GhnQC3ZKCBjSe2m4DWQMpkP50bXX7UzG
	 N6aNKt3U4pvjveqwAgghLL7rYxJkaI23anvf4TcuSHhrC6rudaafGA8arhnlJMw8Ah
	 C1P2Dag5hSPMA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before counting pages
Date: Thu, 24 Dec 2026 15:28:36 -0500
Message-ID: <20261224202839.438231-5-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 629EB20006
X-Rspam-User:
X-Stat-Signature: 1mjhbuywpqxqh9y1ijn9giku46b3f3do
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798144130-980673
X-HE-Meta: U2FsdGVkX1/Rv2SsRJxs96vhIzk+sAROubPsrCDtOnOZJUEXyg4lYQcU0JEnZsdByBL7YXkMgKQmwFWS5Ff5NqKk1VP6wYnTimdPdboAPeMNhFF0JFHzMZZqma7LwPJ+S6GfGdIF1Tr+4BHSHNOMNsC8ZfEBOaQyp86ZW57DmnP0a3jSLr9Og/bBAJ4nHJOoqPBNCrsiZXG03BLli8V7bg+yA0e/nFJwKMJI2sHzNDmtzFkberyYrvZUBN6kgwo8YasVib8gXl6MR0PFnwKyMOon5S7Tbr4lf65Y0qfByIJ/EO9Y1XuUWMQhKmU+r0gqH/nXlAqp1z+HPUZJA/25rq2jln8u5scsPYBDTcGZB9w0odmf3ppUp+Cs2pvg7+bXs76w0/QlX4N6p2Ch9ad4rCEB19+kM9jalGzg2dHUuMOqawNbjeOMWmy4rK1ltLEzoBDU1ppC2UMPFfLvqiT4YyNWWSLNugNUdXqWKeivyP0SX7RlnvWOUDIyJDzR11JrUb4X9j0GvlxutbFOcIfcxrhD4vCB+ZyXswb5++BTSZnbvFj9JjmFiC49oOHmb62ToBGJ/vYOAHlyzT+qnlz9UZAKFfuAxwPI46Jg+HKN+lr+w901u+FIKj5f0rh+ammAUPVo7HasxG0wozO0hQbQKASl1iQymCQsV7rKE15iEv0/r7QSDipB5KwrxziEENIg6lmWZf9gpYthj0fjwK1aXTek6XtLZLGVv68Tajtt+tBhAoROTOMcPAtmEnQ9DtEpyCyPtZSjWY3R6bV7JTas+iQPZBBD2mRTxhwrq+H90oXuwXuha3TVKzXb6Ny+skQr8v6efhgrLGsjr8TNj7QywyCDbQoXKe92g3KVHZxu0c+0d6Bvu711l7edFhLwF7J3PadcUYEImN+2kebIkBAM5vsQAg07O19fBqZVILLqgxM+yK9NhJRZPnyOwiqxCaKNPQ+tC3nqgthWU5N3F4U
 sm0af/5R
 sz6pjd+LeupHg1dvzf/xFfREZ1LwCUsyHvj8XJ6aEvF0luwYVOjjcKFKg36O6s6YqfIKUlb5J6Y8jpYQKDZpYE30cWdbFzoZQUvDU6+RWrZ2k3L0T1dEEZ2Cg5sE9jrU8MHTz3dOOnQ1gtqv8L+D0K9Q6RK4BXYfThQ7zcVujUNDxAWh171J+C7X9sRRUX/kGXk+4hCNkrk0oX4CRdme91TNgBKGZ11qhW0oSDEvFTd9oQsP78XPaLJkjs2mhAyZQShJdIkgYDjF2c6t0snJ9QRaWKrg4pjFEzuQelErfv0Ir4xBldfuGFpsJPFZOQny3aNSgBdi1ZbzdyawxTxg6bwVYtf3M5qQ5zWjzc6Gxxi+gwbY17kq4nZg4m7PCa8o5NKuGndQVV8Ed9iG3tpsDmyBThRwKcLHf/6+pR95nYXPiW4u/u91a6gW6htXExBauqJBTPhmjDBj77R3R38nFLHcdGmyrfOeFObsCU+X/lScUM17APp0Yo7dkTpSpQealIYUA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__early_ioremap() converts the rounded mapping size to an unsigned int
page count before checking whether it fits in a fixmap slot. On a
64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
one page truncates to one page. The caller receives a non-NULL pointer
but only the first page is mapped.

Check the original byte count against the space left in the slot after
accounting for the offset into the first page. This bounds both the
addition used to round up the mapping size and the resulting page count.
Reuse the same slot limit as copy_from_early_mem().

Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/early_ioremap.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index 6215b90dfef3..5c257aa1a1f7 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -76,6 +76,8 @@ static inline void __init __late_clear_fixmap(enum fixed_addresses idx)
 }
 #endif
 
+#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
+
 static void __iomem *prev_map[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long prev_size[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long slot_virt[FIX_BTMAPS_SLOTS] __initdata;
@@ -136,20 +138,15 @@ __early_ioremap(resource_size_t phys_addr, unsigned long size, pgprot_t prot)
 	if (WARN_ON(!size || last_addr < phys_addr))
 		return NULL;
 
-	prev_size[slot] = size;
-	/*
-	 * Mappings have to be page-aligned
-	 */
+	/* Check the slot limit before rounding up or narrowing the page count. */
 	offset = offset_in_page(phys_addr);
-	phys_addr &= PAGE_MASK;
-	size = PAGE_ALIGN(last_addr + 1) - phys_addr;
+	if (WARN_ON(size > MAX_MAP_CHUNK - offset))
+		return NULL;
 
-	/*
-	 * Mappings have to fit in the FIX_BTMAP area.
-	 */
+	prev_size[slot] = size;
+	phys_addr &= PAGE_MASK;
+	size = PAGE_ALIGN(offset + size);
 	nrpages = size >> PAGE_SHIFT;
-	if (WARN_ON(nrpages > NR_FIX_BTMAPS))
-		return NULL;
 
 	early_ioremap_dbg("%s(%pa, %08lx) [%d] => %08lx + %08lx\n",
 			  __func__, &phys_addr, size, slot, slot_virt[slot], offset);
@@ -255,8 +252,6 @@ early_memremap_prot(resource_size_t phys_addr, unsigned long size,
 }
 #endif
 
-#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
-
 /*
  * If no empty slot, handle that and return -ENOMEM.
  */

