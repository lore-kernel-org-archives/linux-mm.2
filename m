Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF3CB606A338
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4SZ+8SP
Received: by kanga.kvack.org (Postfix)
	id 0E77E6B05B6; Thu, 24 Dec 2026 15:28:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 099646B05B7; Thu, 24 Dec 2026 15:28:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA2C06B05B8; Thu, 24 Dec 2026 15:28:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C2CDB6B05B6
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:55 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 39B7B140C2B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:55 +0000 (UTC)
X-FDA: 85580015430.11.082FE20
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id A4942120006
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W4SZ+8SP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144133;
	b=jR3XdN7SRdNyMoD2Y514Krb87aC4e4JkgC7fcj1sk8QPX/Rcu3Gng6wtJCpjZaHXt37zqf
	e2690JACmW6qOdKb4QTiTQmeLjRgwcVXWtTEuI45hyFVEMY53V/fyDbRdrko/BeQPY87Ls
	d3ui+rDLtnRXXJG1gRKAo0hDxw/Er+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z4NQDMdBZu/d+SnnxQTgP+hRn4fmOXk1C3hwrOwIrMY=;
	b=al3tkHENEOmwR94VWdrP04WEkd3e1HcTYvJHOxiRWWIO3uOTT/+hgb6ebW3/jdvS/agup4
	Qlzr27RIMKKPuEjhPsDj2CrP00Bm9mI7wS5L5SOKB0sbFj/kVlQuBhkVo7cRUb0S3BvFp7
	B2FeXP91KVzG2li50NL+gAwSLj1ccj0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W4SZ+8SP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E50760E78;
	Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833071F000E8;
	Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144133;
	bh=Z4NQDMdBZu/d+SnnxQTgP+hRn4fmOXk1C3hwrOwIrMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4SZ+8SPw7de2rdob3SEKPs6rD5XQf/u59D7g92VkbrRz8Z/NyeCTr2z6t0yQXS1X
	 yFwBHctCkvOw4p1623rmODZ01P4rxV+PYG6lDDhAvxb5OpFA931Ki3a3qMhJRi/8pp
	 KgQnS8j+Y4lQw1Od2oP5C8dS3oxdarm8/rIe+HMSvbvNbwpZwpeT+y5WfkpW4D9Zug
	 Qm1rHgLgb66k8K0Wxe34B+TDED2/OLH3i7M/ZHE55HKwAw3lDNL5DbVz0HdUJtxwuv
	 912RzoAoSwF8Av4ofidljWygH3MS3kZPRcXkNsVRGWIKLqCjF3VfpPUcAVh29zwFuC
	 50TCyrWCvd1Yg==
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
Subject: [PATCH v1 6/7] x86/boot: validate kho bootmem before choosing a KASLR slot
Date: Thu, 24 Dec 2026 15:28:38 -0500
Message-ID: <20261224202839.438231-7-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9nrz9saujwcozk8fcjkks1rfiefoobhe
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A4942120006
X-HE-Tag: 1798144133-707409
X-HE-Meta: U2FsdGVkX1/Lkb8wqz6JQqSm5MtT9JrD7ZGU/AHDnk/a8BZdkuIoHtIy3AKdVFyn/vHQMk+gp5nEbSkTr62FWb0iZQUrkf4sfGLMZikMUUl4tOprJ3Q2Wt1qU7SW/NVrA5UyGtEbCRmRVQ4ZWDZAAW1WYmYi15R1E652CbrtEKxy0pNhFfmvuMm1+FXqyh/TFbu/ngOfZyeNfoiSXtj2jjLmtKiKwkhs9vfvk7bgsdAfDnUfEBpMzsYrHLCuliOmiojaxWzaYMtaTApNkyyzMWou2WO3e8lPHlNXHmLPfOWbqSKCOJhkMShQzjnFvJZxvPi2aKr5vcBFyL92o0KLya/ClZR4rPAdAKdinUR4xJ4d7JnG1P5wOaDO5iHUfWzD/urYEYrCaQgmtu+mdFbgsP/3Bo2+XVh7Dh3rBQOWM0NZMTxOaORDx3owg4wwHDimBP5UshoVcxZVlEMUEORTbc7wVEecRUVP6eLCByGuV+X6pTR1MQGireP1nnw/9/gm0zwefEMJuj5vTGdcNaWjtC7NKJhH7LBPP1dCRxH3cORW8WdEFIztYXBSWYzFuo7AZAFWBZks2iP+LOoAnc437qA6VKRxedkis4wPRM9lynex3YoOTsBJgN2ZYdYACMdlWa4ElGvk+hlpouxmy4SlmRi3uPZBYMXPC2HwqdROBSq5RJi2H919MbV/em0XjzR/T13ptNVS1tlXsPDPIYyJSUAPdoeyanJgNyaAOzNAVNcJhLEbh/eMXv2SlpuNrcO2LXvQlmlAxLN5aL08SsU1JPekCDDd5NazAvK6Y6gRATsXoMjXuKWMr4WjlCyri5VRoAP/FF0yVcDkV/mgt/jeLl9qrgevYhinsxgHioSB56lUUklGCWLXmTYNdC60LD8uuDmGlus3816+1DftnC6a2Izndd32ZjeNb8Y8TVdFv72p70kY/KxPyNxjhX4yUUCHmbCEJrXAKodqiCkDkyi
 olq2k6lv
 p4Shl3QMuWQ1/mBl7XYqNzZySPEtjB4UryXyhJq8o2ZguWtmEfzSMwcVAiVw6yhDBcg2Tl1cKfUZAxbuHXntMMbW0GSnL/HtObIuU+Pc61+umrYKDUthgDlRff5rUJYwI4sLC+jB9N9vips08a7bhVzGhF3aXg/2ygxYCggTJclYU1SMU3Q2BGkA7KSFYTQT9lunoBPhPxsNLa0h0PAx9M0kt/AgQWFtFKj1HqYxYzaiJKMJeD5ZwIe4H9ofAUyzv+8he6xZjcKWX1hC+wlfMNVPq2ErOdRXDZMAAjNvSv8PndzaWgL7ns/YCz+FYRY7wNPlkfj1NThsumB6HtmtidfdXlJ8/HylgIaComjsgD+PBhLXCaMlJ+++VNL8jsiaZGotuTzjV7IrLXfj22ZPtUGz8z+AflAjSmpRsB6GLASiSNB3Udlj0Ijy2YyGdioSgQp8ANrhl3oBQ2nQpkQymfwyKBCgUvVjTeZADtzjiNW6tsqt2NRzDkmSPbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a kho setup record is present but its bootmem length yields no
entries, process_kho_entries() treats the handover as absent. Physical
KASLR then falls back to the EFI or E820 memory map.

Neither map distinguishes kho-preserved pages from ordinary RAM. The
decompressor could therefore overwrite preserved pages with the kernel
image before the receiving kernel validates the handover.

This is defensive hardening against silent memory corruption. The
in-tree kho loader needs usable bootmem to load the kernel, so a
successful load should never produce an empty bootmem array.

The decompressor reads the array directly from SETUP_KEXEC_KHO,
before the kernel checks the kho FDT version. Check the setup record
size and the bootmem array address and length before reading any
entries. Keep the loaded address if either check fails.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 79294b375d75..32179980b308 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -780,7 +780,12 @@ static bool process_kho_entries(unsigned long minimum, unsigned long image_size)
 	ptr = (struct setup_data *)(unsigned long)boot_params_ptr->hdr.setup_data;
 	while (ptr) {
 		if (ptr->type == SETUP_KEXEC_KHO) {
+			if (ptr->len < sizeof(*kho))
+				return true;
 			kho = (struct kho_data *)(unsigned long)ptr->data;
+			/* Do not fall back to unrestricted placement on bad data. */
+			if (!kho_bootmem_valid(kho->bootmem_addr, kho->bootmem_size))
+				return true;
 			kho_bootmem = (void *)(unsigned long)kho->bootmem_addr;
 			nr_areas = kho->bootmem_size / sizeof(*kho_bootmem);
 			break;

