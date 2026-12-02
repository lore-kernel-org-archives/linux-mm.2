Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E99AE606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgOEW4YO
Received: by kanga.kvack.org (Postfix)
	id 199FD6B0639; Wed,  2 Dec 2026 11:46:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14B6F6B063D; Wed,  2 Dec 2026 11:46:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 061A16B0673; Wed,  2 Dec 2026 11:46:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA9576B0639
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:46:20 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 87CCEA7EFC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:46:19 +0000 (UTC)
X-FDA: 85499620878.28.2B65CB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id E6F4940008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:46:17 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LgOEW4YO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229978;
	b=f1PMxeY9h+CQNdr52CPK/dlIHQGU3nErABQuFv9PMIjjyUD9+FE8iZCo4nuWupSPilCi01
	xo2YQvObdlrnFyMpDM9dSBg5+TnrCriQwMiXqJFLBvPS+gLDUHwy5jIAu5c24nL1W+me24
	ThhrNOCW8NEcOg2ou6BsqGiApIP7b9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YAVmu6ggyaeCz7UFaAwbdbxu4K36OnKYCZ5HPKCwav8=;
	b=plXiF9Pu7SK9nccs+r/aIFSKwIHBZjxULdt6FkWNp3tWoJs3d6+UoFGdfq4i/dL6gaxgsM
	UkQC4+euhyYeNDFV7P+lLdjEto2BdcIiuuIDypzWN8XfJeGN7+pdE4Wp+l1bHQLfmwcXe0
	b0KCnT9chyqp1TqjJbdR0iU4BK9OEmk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LgOEW4YO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29EF343227;
	Wed,  2 Dec 2026 16:46:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE691F000C1;
	Wed,  2 Dec 2026 16:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229977;
	bh=YAVmu6ggyaeCz7UFaAwbdbxu4K36OnKYCZ5HPKCwav8=;
	h=From:To:Cc:Subject:Date;
	b=LgOEW4YO6tz0nN+UJomMasLgc4So5pLf6o6WjvWOEn0RQd4t8An8So+A9naK0YSFA
	 vBXw0T/OoSDvd/me9jZj/MOk4nwTaxwbfPf1rdueK5gQn/2ohMz+wVMpUNo0VlSCXZ
	 34+z+SJ4jfl7IJw5xQUOmtI1JQ+M1mD3puhBBpeJ1AZ2IJUUkUu3D8hx72OBVJKMzs
	 OY8/QRMvqW/T1QxFyUIBFmTlmvKoGCTOIt7VAfhgJpklt0Fc/BwtZKhGWquVjbXEIl
	 GlMpgRzqNrFiSDwI9gEsbAfwK/moTS30GNbYXAiB7dhzEZvMDF5A2X0JRxSfFk26pN
	 MbkGFeefnGUoA==
From: Mike Rapoport <rppt@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/fake-numa: fix leak of the distance table copy on errors
Date: Wed,  2 Dec 2026 18:46:11 +0200
Message-ID: <20261202164612.1573222-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E6F4940008
X-Stat-Signature: obotaqmocjp1o1qaog3fn66imp3pdhth
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796229977-81417
X-HE-Meta: U2FsdGVkX19M9oCF4brxL30N2eM2wG9nfjyuttlOjBnBrLOZw5UINsPI0tMQWwDgAuB9d/EPtW+iN81gEggGpHqNsooaoc5mEsD0r0FCXVTR8IXpXz+N00GIxKVUu3HFde8vF/2BvX6ZJpry2QVTc+7p8WPc8K8d3ES8kbvaanDFLeb+SsikVwrzfaNaHTLqPMQtdwB0wOc0uzSUg3JP/B5t76AOSfADnaSQ9YlTU0Q+DwS0SKDtxa0A4BHTT1n2BOb0CzCnS5Mhf5szNNCzXtVN32gRfloleurPVZAhk7CEn+i/gM2qqLa1gTYmgfLxHlYGAswmrJZXvu7RWFyfdl3to16pcRsMn8vAzAs7H/MABdCIiQffoc13FhvVf0FfKb90lT+vA/8UjuBmRHgavLadgf0c+0l1SdOcQZ+bhh3GAuA+DqC+Ttakr9u15DwLtmJkcLpIyagtn1V6ndXuieZl9n7Dq4F5ENL/cuBEyJSUyo39ZyeqSPzVYzvcMLKa54DEdF4t8lfRpxSvkQawHlwRKPhPVHmafboniHLjDir8APqrSXLcoQUCEzT0XJev5He0O2FSpenhitDDO7Puk+DCnbAJ907voRyURqT4swwHYOkfMzC8B5n2lcRGFOWdGE2DUBHPt81iM1azWErM+JYtWTurz9gVZe79Gebzf7/NDwOJKrTjUcv2tvP4/7KiCKakozYZCVYqlQ7Vp1NFdcJgZl5oo7JXVS4IZD41r5guWU59CyhR1Mo5RmhaJAdN1BxBNvjsAEgrcHgqZFILWbLcDMj8QM3CHOGzsMqO1Kn14T5dnK5+ttytI9/aQhFSHXocRxTIXiC0K82BseviI+bvqhnzXfT5sLjRudVj6nzD7RDC43gsoqwZUcajT+R9Fcg4J0qsgb9u8YzK9C5o/bcm9Tptm+ZVOcZDxsGKtfmSn/URtJ/TSYvbLY8uNewmaNpDdWqWd1Le1wHn1k8
 sqv1kOrz
 91sjYSLlj0wx+8BNV9FyZJQ2MHCB274hWpKHKqaLwsITlctICKVYK1LcorgtfLzOq/cnV+EmM9vqkRRa0IrPV9gs6mPoFn+QPPvut8yBLd1UK5WZlESq8Y9R+jbBup2HtfqiPiwkz8vFWiyTlI4xtyiSaoUhI3/J+fs+KIeuTixDV4ONkE659gHHUjuh4++iIno+V7deb7TyW+OvaPYXJHvgeG9/Dt/6YC6LI7c+/lZgdgW7X2EZmuk9vQBjOKRHQbEy+RHNaMjOei13OYe9iR7dk+AGmS4Mfje51JypeFG4j9x8Ek6NJI4RlRMc6J1rLUlKxUXlm0QICkyhpSBhTSwkEtUTdOAZcm8oIkz/GtqgKyQ2Lvi6vfoaSvFMU7SQjHOK0Rb7Crgj03ECPhf+EPo4jrcaR9uhV9wcZ6SzOjL1HlxohoRK9gyEH/kTBDtYO6PUYd1qgfHcBX6nv5ALjKu8TE9sYbkEK4ERIETDE7xCve09k2gg95+auTohNi9j8694f147TCj86qUE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

numa_emulation() copies the physical distance table before calling
fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
freed.

This only happens with numa=fake= setups that fix_pxm_node_maps() already
warns about, and leaks a single page on systems with up to 64 nodes.

Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
the errors that happen before the table is copied.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")
---
 mm/numa_emulation.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
index 55f26b22bb0be..d79b5e42b5415 100644
--- a/mm/numa_emulation.c
+++ b/mm/numa_emulation.c
@@ -546,6 +546,7 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 	return;
 
 no_emu:
+	memblock_free(phys_dist, phys_size);
 	numa_nodes_parsed = physnode_mask;
 	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
 	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


