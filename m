Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78366606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 08:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHrFktGM
Received: by kanga.kvack.org (Postfix)
	id 3D63A6B05B2; Sun, 29 Nov 2026 03:47:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AD366B05B3; Sun, 29 Nov 2026 03:47:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29DBC6B05B4; Sun, 29 Nov 2026 03:47:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F22CF6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:47:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6AFC316033C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:47:14 +0000 (UTC)
X-FDA: 85487527188.25.AF8B593
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8E12280004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:47:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gHrFktGM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795942032;
	b=Eg1+k40Vja11snGehSFcNU8bxWRw+vfe+OnQ2AAeP/D9M8wvj3HP/2466KIG9Oq6usHx9Q
	sHpOK3A+34dnWMzewBqcEd2BFrQbuKj15SP3jGwwDVA9WSQRaFRRWgfGuJs7gRUSMHuP/A
	/rn4GqedzyyX4MTKbJT5dXp51at49YA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795942032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JXQCGOKoA0JXpRFkaDHMMO9GMStgBejm41NGOMt511s=;
	b=2ztOhDbMeYOl9Jl3wQEwQftrP3DojS6vNJ5cK0ushkn42Zdw/iVD5TV0fE6tkjYM+Sqn7v
	mFChr9wGOSOT4LjwgHox9WakkN+7Ui3xjVo7S8KDiXBYTc27dz1cIDbolBiTwx+tKkPM6E
	RhFcLoSvCP6+wdV1uPpRuJBK8OBqnlk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gHrFktGM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C55343554;
	Sun, 29 Nov 2026 08:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BF261F000C1;
	Sun, 29 Nov 2026 08:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795942031;
	bh=JXQCGOKoA0JXpRFkaDHMMO9GMStgBejm41NGOMt511s=;
	h=From:Date:Subject:To:Cc;
	b=gHrFktGMLhu/aegoV7R9FRyTdhcJph9g1+kdMyYN/AWOFZRtlB8rOjzh8bgbG0Xcr
	 6V1oy9O08ucnkgo9BFNvRlBZk1ihUBL+KMdXs/wp7ur9yxvs88VCgtjZKGE5QpRKmd
	 h3AzdJymGbwjoR+zLyDw8Q3A7rqlMKeMWP+vSEHvjZ6SayXKdz/K/1uQP3EyYK3j+w
	 7I78/sGYxXWIF3bS3ADypA/E4mSmXU4mwxEHU/OujBMqBaYPIytireaOaB9/BMwuqd
	 pDUSYg83KexBHmPQKY9tHXiraCfIwjYsXgdcMAfyBunqFmQK7leyPt/tyRjl5AeQdm
	 1sekeZhB8zJRg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 09:47:02 +0100
Subject: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf91Ak2jVXKUUsdPRjpBaMlWE0
 ruLunybt8KkqBgSrSjyUtPHhES+IvB4mW7idEAihDo03oeTG3M+m3CRJUt28RiZ42HX+H2PijA
 Xuer797Xd3/bs78LLN8G2fQCrWTwXcQAAAA==
X-Change-ID: 20261129-hmm_secretmem-383cc374615b
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Hagen Paul Pfeifer <hagen@jauu.net>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, 
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=david@kernel.org;
 h=from:subject:message-id; bh=nKr7ua0F3bzyGpp06jnn06Ie860xLlEbQr4fivrE7go=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5n3Xa+jKdV3Y2nzZnbXTEkke3mfy0mLvznrL0VO9pO
 ftu2p2IjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaSP5vhfxTzjJ1GTj2+jw9M
 FdzIvLWB71NB2oS9ezrmZiSa8IWsv8DIsC23WHDHmkmfneqv3JiqqXSy2yvRbfLpJRtrVmyfl7N
 gAzMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 8E12280004
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hu8pi66suaqp4dxdbp3cskjdu1q6not3
X-HE-Tag: 1795942032-663043
X-HE-Meta: U2FsdGVkX1+XEk3BoimmDV15OqxvDDcOKm0A0Pbs2u+djD9Tt2rmjwXEiKR1gLON7jp4dP3F0UZjDzfL9SIEo/vI332oprWn22zMluV7dGpUmIC/SQ20a6O3OQPKyZ8Hrp/ArS6wOoTpMW3UJFfCKfmcnYg3EA29YYdBuXlREYSOCmGVcT/cW8AKGG1pJePBX9L9BpULHbNE8BXWDHqwDcKcBCKZBwzpMQWJ8m81GavaCtHrQ0NMBU4jNhr1yuOiTgkUO+vgUupVSqQLy6jeNq3JJyJMhxKFTSjyYcNiCUF9X604XVOaySYuIwQExJOLTbXySIuaS2UHDE3fvmkzElzyIRr12VKFX0XhCE0JXBcOKCq80o6J2O9CutZXly/amsI4bM/ZbhJ53+ZM3bshXuYDR8tbQ1/CUjZsWysyhGwGZ9mJQ/c6kkgifrIrHjq+Mfx1jcyhzoo3UouGWQIKtQ3dQC3Jv6lvIk5at52+jMnlXY/Kii8r1NS+vPE8lqiPYkQR5qKX/C675v26JZ1LQAGS+3A8GvhwYKb3pzoXmoMSDBsLDDzreKQ+s7Irr2HWjpOfE5pYqVJ5vvsWUKhyKnufSobPAdL3N+6XlEtNaPwqoZ7V5fKu0FvlL6zYAqpfONzhsEpjPXOsb/dZDb+TBWpSKvVOGKZ05M7QWz4KStc+mjVoNI+Sb7GuO2cT22e7t8XGB1TEd5hM+hbSsyZSI9ckcnGcZU/LGcvgTBS1uu7jzJGnMzaMjb9iWNnapNo+L4nHVIDSk7a6pceP0EvyQJhwS/jIlGkZr6o3bd3nvY8LgE2TS/M5qzU85Sb49XfMohyeI+LbsnBXyKtj+Aq7Db8saawcVgTUJlN4OajHqb4VTlWWbIbxJgwZSwmByRN5DR5YEX2a5E/7ly7AlkSy2k3SQg/AxwK9GtfhgVCOv7G4wXYFCc0THnIJ+2o9txfZKnz85hWZSTYmHidTwDs
 1umi9ZKx
 TgQuoUFmhnV+s82q1nggWraNUBVKXVWC/0Ck9jb2Ds8GQXBZna6TRp4lTFIu4gI+TfPpen5H6XNPN4wvzq65Dr2Bt9GWNcNJJQWylxlaluK7T/2bmr5YP9RRf9qQ+gUjPCd+sG1UjEkXHqxy/5K3cl+Y5UPEEx01PIU/IvnAtv2launQc6ycILOUPL5LpNueTPaieWZzXcbzpcyWF4cGMC4eftqAuT84yx448RRdz5T/meXRBsqlKKOy/hnzqh1jVx1/etQzwLg/T8TuNwCKo+zux5ztlzEKAyvjKN5a/SYQVfN5eKYCHDJd0CwU9t+0deNGtkIjBL/XnYBCTyEtF0PlhMXeQt2UORmoIRIn/tzHXWNSYzp3c3lrCaOnepm+lV2+HSbEWKIO4ebawNQqko2skoYhtjyZ9mszK4Brske4RVQlrefzwcGnS6TqmAwuzJ0jaQNHQOep7b7tKuduM23nm5U/Bv1WooNyYNoP9j6scQsUtEkRFsw5mP2ogaCYoF9HSU5XTQHbADe0DXQpu7s5Oe/u+e1yDK5KZTB8/j6MUu64=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

secretmem folios are removed from the directmap. GUP refuses secretmem
VMAs for that reason, but hmm_range_fault() hands out secretmem folios
to drivers.

Consequently, drivers that are not aware of this might access these
folios through the directmap, resulting in a kernel page fault. For
example, the rxe ODP code accesses the folios through kmap_local_page()
when copying data or performing atomic operations on a memory region.

Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
GUP does.

This has low urgency, as it requires registering secretmem with a driver
that uses hmm_range_fault(), such as rxe ODP.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
On top of akpm/mm-unstable.
---
 mm/hmm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 6b9def3c06879..12e2033604d27 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -28,6 +28,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memory_hotplug.h>
+#include <linux/secretmem.h>
 
 #include "internal.h"
 
@@ -598,7 +599,7 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 
 	if (!vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT) &&
 	    !vma_test_single_mask(vma, VMA_SHADOW_STACK) &&
-	    vma_test(vma, VMA_READ_BIT))
+	    !vma_is_secretmem(vma) && vma_test(vma, VMA_READ_BIT))
 		return 0;
 
 	/*
@@ -611,6 +612,9 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	 *
 	 * Devices must not gain ordinary write access to shadow stacks.
 	 *
+	 * secretmem folios have no directmap and drivers are not aware of
+	 * that; refuse such mappings, just like GUP does.
+	 *
 	 * If a fault is requested for an unsupported range then it is a hard
 	 * failure.
 	 */

---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261129-hmm_secretmem-383cc374615b

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


