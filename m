Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AE76606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AptYWV5s
Received: by kanga.kvack.org (Postfix)
	id 7D2426B05B7; Sun, 29 Nov 2026 05:36:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75C216B05B8; Sun, 29 Nov 2026 05:36:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6249E6B05B9; Sun, 29 Nov 2026 05:36:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2A3516B05B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:36:00 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A05E9C05F0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:35:59 +0000 (UTC)
X-FDA: 85487801238.21.B907D86
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id C6F3640007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:35:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AptYWV5s;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795948558;
	b=fK5/suX8CCexpbhWDsfC2rRRvqYDXlwFpI7pAhSb6VmJTzwQ4s+u1tZEPPsy5PgIFm8pDc
	qGvlHIzbt8EE1s2rDLvA4z+IDpbMN2gMNxZAWTTU+sz2lWVZP3VFa1M7y48SYKJwCCp920
	NTvcm87zY6LkZuHPHGmwuLBaVkPCNnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795948558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4S4Dnfzkye9US/TrsBmabVW1rq8PX47n0oC90KGwNkQ=;
	b=2wJxVH/DUKgb/hjGCCXIX6yus75CWmN1exaivZpcf40Ya1OqmE96yR3m4/mt3wExUgzlX3
	Za4jdoiSW1cHB5DvZXaaliLbSXNby+R5zITrhewp8pcOtxQm9Jcedw0JCJkmPMwBEmifCr
	9usjRWBDgarGFjsmv3+RswrBJsfninc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AptYWV5s;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A2D34110A;
	Sun, 29 Nov 2026 10:35:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213581F000C1;
	Sun, 29 Nov 2026 10:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948557;
	bh=4S4Dnfzkye9US/TrsBmabVW1rq8PX47n0oC90KGwNkQ=;
	h=From:Date:Subject:To:Cc;
	b=AptYWV5skdso5TqwacBA+MefYm/Uczs45C+XJKC8P6lC9vkJ2g26MrRWofyYPh3aM
	 2HWGyFj/MCaXjZN8c34FNvRuTKcWTVBWmkU0aE+K0aUVkiWbZ7oQ4zAtoYviubgaPs
	 DCKmnFkf5M+lMf2AFatjkTu+YsmnhI/05KUoj1wUJ+C5Oxw97//zyGJv3fc71G4i7X
	 SNK2sedBJQlK7KAkKRnDM1PPeZtrF0iV+PSmByWIp8k97Qg20cPyfQAlo9mcLI6Gc6
	 5S0MIcWzxeYafPDwvtPbk9GtLp+scW3dC1at3165f1bGi+PZsispFXdtKNQ4p55itA
	 mHzS5+MVdA3vA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:35:42 +0100
Subject: [PATCH v2] kfence: use a nofault store to zero the guard page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-kfence_guard_zero-v2-1-d99b004b1671@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6CMBCF4as0s6bGtorKynsYQko7QMW0ZgpEJ
 b27Ke5dvuTP91aISA4jVGwFwsVFFzxUTBYMzKB9j9xZqBjIvSyFkCc+dugNNv2syTYfpMA7q0s
 rxUWd9QEKBk/Czr0281b/dpzbO5opQ7kYXJwCvbfTReTun78ILrhplbIKsTyq9joieXzsAvVQp
 5S+pGtXE8UAAAA=
X-Change-ID: 20261127-kfence_guard_zero-fda6d21938a4
To: Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, 
 Dmitry Vyukov <dvyukov@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 Chris Mason <mason@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3118; i=david@kernel.org;
 h=from:subject:message-id; bh=E58MMXlYjJCeqqgpSXKI0oSq4ioLp4Itvqp6CTPE7Mg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLJ5GJjEg2bfLdqmby0ypazhWPjFmyda+E3XL468fv9WH
 sO3vL4dHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEwk5Cwjw+5QZ4HDdywmll/W
 PCJyonHFmoMaH6Rt/VZt10+zX8dwaAIjwymTV8JeU2dOFj/A0+32sTxj16Z7C3L5E0p/LK52F7f
 kZAcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: C6F3640007
X-Stat-Signature: 9kig4fkzxjcphx8u1etapw897zru9dxh
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795948557-165062
X-HE-Meta: U2FsdGVkX1+8vRVZjMhEE1ZtTODI2KDir4ydjFdFSZRoHAb7EodCvLrFKkdiPbNt+LtzkZdfxI6rsfyG/WLg830VrW19TBRRsAZWRf81llrcQ+zf6gF60MRXvEwQlUd/AhbtAh7itmnVNR8OCuMQPXxilUs1UXPyLKI50IhEgpKM7r6os1OB36VwIQuuwPVr8LCyQ6jRoRA0LXYKNPOvwwH18RGUdQDTG06PNO/Z3IkPxAJrcq9RmbGRia4/NszqS8pwYG2ZM/qrXrE7z9qXE/CTsT1IBGVWLGUO1Ydm0QXLRwdgsOlxYipcd3yQBu5HM7mEZbpOfYXJfgVGLQq5PfKzF6F/r33Jlw31adTKigV8nuQEERbXyjYrS1RGKdMwnVadwtrahZ/BsmSds5FXQqF+4c6Z0zzgeLmBS3P5cB4nr8IpC1hklW8kzLn/7CLQ4xZn6J4WAp2AowTkjFD+ca5uxC0B8a7DhOIrlP1XUd57IYWStNzaRAKsIImpiIB9/mdmG4OuEAllHz9oqlTJ0ozqFb2ZsNlx8lqUnxz6GY7s0cS9DwloJCVLs6J/81qLa3JF/dPwl3ZEjvlWZ/NdFF8FTd++XCk3GiT7H0JgtbtaMYH/K+k4RNX7xux7OC6IwqVy51WadTlK8iAkdsQfc+oXuoM71W6OxlUeoOoJZK0CMrL8SITxpxkBBccdqrqN6PLnlxqX1/h6RCiMaxLkuObxdvJG2f+4IP6BylwZod3MdL/7AcSsxx90hmVSaLZOjGkXTRRDiHqa5ER26sVSQoB+w5RR2eh6PlD75vmVwbtrEhQuNt3emkLjybpj7vzlhiWOFFfUffaplC/d2Clf9BgYf1BlTm3NE5M/zw6ckJcIL2TlLe9ScptM/+MJhTo1f/HTJQ5t3rr655CnmEIQhTTHXLhu8C4Fgp2PuwYC88l1EWyDzQD32wkDQvebiyYmrhNJShqLRP8jT+3Nyxx
 ry3YNxVZ
 fIP6ip00k9Z9LXmh7q7tv7Zn4FdgfoPacFDTrnS6Xv1Nysz78VnA0cmlQRUMMPXRv0bsTfgrhXUwAPgd+XCIW67XsEv1ugREgAH+xHHW4koke+exB4IQmDc1zjNTtXF0YIXwbfF01CfIY61T+mRjKBIZjLOYrN7n7m7BijXHt5XbvsFE3o/XtO3Hsrd0OuYXyoKeWIptitOn0rxFY603POwnoqtJ0IMOF7aprwqx8fTJCNAZPqyHoCH33abi0gBjDdMGP2C9P8ulyd2ZpZPQmTpr2CeAlw2bK4FcrfaKKeNV+P2p7y05dQGOtSVyOPjm4dkMHUESHKXM8HACw62TS7PcetdQ0LH88ewUsRBaSxl9gqevDcihzlSkJN378lX8cjeqvpXtcJsL9LEgsen+OY9lZJng4smyw25A6NuiCkiH2jcDwDvmxLVTdl35ppHHdS0iuX4Seg33QkEL8gMC6Aym9WFxWgkegbY06yTzbC2kU+e6ZI4U8NFGIJhOL3lpemCJSqfOO0DcUwN1FRzQsjvOtwC4YVohDOEO6X9nxfLMiKu+MQyMmVFZhj+0jUguqOHLE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

After an out-of-bounds report, freeing the reported object can deadlock
on its own meta->lock with interrupts disabled, or trigger a false
out-of-bounds report on a neighbouring object.

With kfence.fault=oops, this can happen more reliably, without races.

kfence_guarded_free() zeroes the guard page that meta->unprotected_page
points at while holding meta->lock, assuming that the page is
unprotected. However, the page might still be protected:

 - kfence_handle_page_fault() calls kfence_unprotect() only after
   dropping the lock, so a concurrent free is possible.

 - With kfence.fault=oops, kfence_handle_fault() calls BUG(), so we
   never get to kfence_unprotect().

 - If both neighbours of a guard page recorded it, freeing the first one
   protects it again.

The store then faults, and kfence_handle_page_fault() either tries to
take the meta->lock we are holding, or reports a bogus out-of-bounds
access on the other neighbour.

Let's fix it by zeroing the page with copy_to_kernel_nofault(), so that
a store to a protected page simply fails. All architectures that
support KFENCE try exception fixups before they call
kfence_handle_page_fault().

Skipping the zeroing is fine: either the other neighbour zeroed the page
before protecting it, or it was never unprotected.

Fixes: 94868a1e127b ("kfence: zero guard page after out-of-bounds access")
Fixes: da735962d05c ("kfence: add kfence.fault parameter")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Acked-by: Marco Elver <elver@google.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Changes in v2:
- Dropped the TODO from code and description
- Picked up tag (thanks!)
- Link to v1: https://patch.msgid.link/20261127-kfence_guard_zero-v1-1-cb33d3ee653b@kernel.org
---
 mm/kfence/core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/kfence/core.c b/mm/kfence/core.c
index bae787fd9baf7..08010c672635c 100644
--- a/mm/kfence/core.c
+++ b/mm/kfence/core.c
@@ -33,6 +33,7 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/uaccess.h>
 
 #include <asm/kfence.h>
 
@@ -553,7 +554,13 @@ static void kfence_guarded_free(void *addr, struct kfence_metadata *meta, bool z
 
 	/* Restore page protection if there was an OOB access. */
 	if (meta->unprotected_page) {
-		memzero_explicit((void *)ALIGN_DOWN(meta->unprotected_page, PAGE_SIZE), PAGE_SIZE);
+		/*
+		 * The fault handler may not have unprotected the page, or
+		 * freeing a neighbouring object may have re-protected it. Don't
+		 * fault, otherwise we can deadlock on meta->lock.
+		 */
+		copy_to_kernel_nofault((void *)ALIGN_DOWN(meta->unprotected_page, PAGE_SIZE),
+				       page_address(ZERO_PAGE(0)), PAGE_SIZE);
 		kfence_protect(meta->unprotected_page);
 		meta->unprotected_page = 0;
 	}

---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261127-kfence_guard_zero-fda6d21938a4

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


