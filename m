Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D128D60A2600
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=God9b/fj
Received: by kanga.kvack.org (Postfix)
	id B9CC96B05B2; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD8236B05B3; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9786D6B05B4; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 379826B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:38:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A2E84A0C16
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:03 +0000 (UTC)
X-FDA: 85601357646.20.FCAE924
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0E7F41C0012
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="God9b/fj";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652282;
	b=vXN75W9S1sgxmCsAeS9wVtPfbWanBH78lA9OWwZzrkOFNl4gR+k8Cxc3jTbQnRWw+2HAau
	GbNAl0UlIWV9ey/wSvT5eTwQ9WYshphwmSkOfSkNlcJpB4kklMt1mMLnSxnuqSIT3ea+zM
	g9KISAJBqjVTwSXcdWlh3KyFS9p9gzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1FdN/OJzMqXJAvs3JpuDssrD5sLawRwCN3iG9XhIEGo=;
	b=6KYFyvt8LvO+C2J8IqOWylZeiLirO858odbaDA+Tff/jq5oHWUEsVj33bPhqQSW/QpiXyL
	Z2EWdEhSPUz+MessWSH9rmMpRkfJPHragcXdFXuFySFiLJdX3UCc12g16cCofVQoggAUHB
	4nzdScB2lVOatE3jMgIZ9BQiuRQqtt0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="God9b/fj";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93761619AB;
	Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EAD1F000CE;
	Wed, 30 Dec 2026 17:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652281;
	bh=1FdN/OJzMqXJAvs3JpuDssrD5sLawRwCN3iG9XhIEGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=God9b/fj31PKYGvmXo61HZOUh5lLhYAEMcKE9PSKjYgSG7ICFLXCLFDpHp5phiuJN
	 7AHhRw0Pb/ylAaFSogSMfoZ9kHwZdCwwlFWeV3Q2CzX0eorM5eNLOmb9dM3Mcy4qKf
	 hfw/qWqj4axmIwUX10KYynm3rB8pxKhgQkhWG+hUUEIoYOD4hFPgSjCcrd/x3vQgZ6
	 3NVdQyPRyrkt0GyG8xV1KWOYQIcyeYXN7Y+qF99ff/SvienVPpaJFD9njJzEExceVO
	 JC2uLZXMLn0+MC1jE0uhpz99eRHx70yjs0QreEcaDrN1sLHXVIsEJOdJC01FelGrZD
	 7fR14voVKTF5g==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 2/4] kho: account restored vmalloc pages in NR_VMALLOC
Date: Wed, 30 Dec 2026 12:37:54 -0500
Message-ID: <20261230173756.3150552-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: br5xmjda4g4bmfkipoxtempm6r11pssi
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0E7F41C0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1798652281-963543
X-HE-Meta: U2FsdGVkX1/DkhF5b+x5A5WkbpoBc+JErJov5YWl2HaqcSdkz/fUjXYmOVKPPV+nRMYKumXVUThXBuQD6UABVkqXV49CykEkbOmeMc7CVnFsxIoBLwe1XAQVGwjuZuNuop2dk5PRYkmTztcTOL0CGbjKnKDrw3vXuHHIU8suKmgGfXRgwEPvixBVszKUnZFv1qFV40dG8pJJa3Twsczhpa8s5pruuJh+a07WyGgRlap8IlzEgNM6cgZSFIgr91qeVkkzWKjB1xzYJC+rXu5knTFb0WsfGoUS3kHnnF+upEon89OEmRGbx64frruYYdkMAXdCZAH+R291j6MiCyMqH3+/kPdy5Wh6++APy2oP9ynyRsyjAGaDJbyY2/cjxC9xIMRV2/HrXyrQQPSINZVnKjbnFqiDYTrpEw5ER4yeOJvMa9qmf5n80dzPnhu7PoxKGLGWHlV9IXS6ztFbSI+VGzvqa2ExliRYrWopbgPTezl5XgsPjCOY/rq0RTPKT0WjZJqJ0TjYB9AMtHElK/+DBEqTF50RoJ5saIOSAI+8Xm8dXQnb6HQelywXKXQEwL3w3tVuSkvZIqPzb5p2l634nFZEJ3M1QgfU/lV/uLQ3+afMGxZwZDhGY/KkOulgiHF/L4azf9fR/yDtpzg7JA4CdylVy+TDZK1C+NFm8OiDlfk8uEl3X2lGhgiFsAYGc77lnnCyQABYEkJlLA8sjzeXJeSMK10mr5eKKbJJs1oQ/fm52QHs17RFWVQWcfvv60n3BVmzHec2mh6BTIFp0zFVdRhCp82eDbHSRd2/fJ+MSMO/ZV3QvSEC4++YYRSSEVMTTltOVpA09GI0y52mT41EQgKJ47s/T/eNk6TCMMUXAQdFSpi5Fvvp5IzOP0qxW1obg7DgKMIgpsaICIRbJg/2IkY+XN9+TNcDDmbhVBhJLjZDdUac+8idf/NbHE7Bs1F7LEK2UxlqzLVv88MeUoX
 n5QifqEE
 Uc/Wy/eJ8i/cGhFBWS5SCnUnxc1srwB6X8LcUtNro+fU4hYZJx/9eH8ENiN8hy8JcB9Rxc01iiCCG8U7q1LBdiTkQaidfJIHmM3iZF0o7DNxa2urgaaxsuUu3ZY0j1CsVqS+fglD4p/mR7sS/NMeFokv/jjt38yewxY15J2Q6bOrr2GBdJ52XqyNkyjz1noHZRfxIhujYVkvlmSa0Qe2alZjdYTP52vI99g2QIuFuCXCMLI/Xj8Iq6eaUewB7Uy5er7AWBs+qMWQ7rOwhQEsPNGF04H302+ah5SbCrD1Mic77VHWsIo6YtWNL3e4I90zBTUn0jQXpskw9GqNeI8b6TIN1tcu0efxgRd45tp473DOBDOuqWhQUyRPjooQ9N9uQswY0ByIG38O5oyVYMjoUAGKxnPofkA9EgYL8WZaSFOJFAcNY0Eucs75eQciWjj5dDqbv8ZL1EAwCRl0KWeI5Cf2kqS4UaPV56v3MSTN7DvWGS4rHqshNU33/l18GC8xT1yj2tY5i0rcVao0Va2JlkLt4oPcbd0AX7OvU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Restoring a vmalloc area bypasses the allocator that charges
NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
vfree() eventually subtracts them, the counter stays too low even after
the area is gone.

Charge each contiguous block of pages once on its first page, after the
mapping succeeds and before publishing the vm_struct. This leaves the
failure paths with no charge to undo.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index f185cf24f7d9..c19700b0b485 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -30,6 +30,7 @@
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
+#include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
 
@@ -1561,6 +1562,10 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 	if (err)
 		goto err_free_vm_area;
 
+	/* Balance vm_area_free_pages() when the restored mapping is freed. */
+	for (unsigned long i = 0; i < total_pages; i += contig_pages)
+		mod_lruvec_page_state(pages[i], NR_VMALLOC, contig_pages);
+
 	area->nr_pages = total_pages;
 	area->pages = pages;
 

