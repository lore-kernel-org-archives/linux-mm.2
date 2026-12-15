Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6C91606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSPRKiWt
Received: by kanga.kvack.org (Postfix)
	id CBE116B05BF; Tue, 15 Dec 2026 09:24:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C96AD6B05C0; Tue, 15 Dec 2026 09:24:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BABC96B05C1; Tue, 15 Dec 2026 09:24:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D09A6B05BF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:24:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C49D6A8598
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:06 +0000 (UTC)
X-FDA: 85546436892.05.E68E348
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id EC2D7C001C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:04 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JSPRKiWt;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344645;
	b=FEfoO1ZJd28cddo0vgQ55DMbnPWwEv8gt5UjRt+cSAFFQTdpEwJD2uS4sS5K+MC+vA0Jdd
	P0nRiTJHXFR5LUIUW/Nl751xXt42NGD+fEzPtdBdnOFD9Hxku3Y+qHDzi8pdPNYRpeJX3D
	Xkt0MzNDFFYTvpPAWTh1SzVsrFMtODE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O3i1+71/hVoKWeFiD3MBodRoOBG3cptGwH9QbkREu/M=;
	b=l1g9Lv9TbxJ+h46ae6AXnZllOx4kyNbto7KJwOoEwLddE7qhdhBjvotTEMKWgpw2aXBILq
	scsISlOcze5O7aZYnsL2OZzeoPSLdAqdyT8/0oMxC6nsKxvV5yHJJRxmXsnQtiVSLclBG0
	El1CuVggzqGGgjg7W3/DoqC7efyu7KI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JSPRKiWt;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27BDC458D3;
	Tue, 15 Dec 2026 14:24:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6451F01564;
	Tue, 15 Dec 2026 14:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344644;
	bh=O3i1+71/hVoKWeFiD3MBodRoOBG3cptGwH9QbkREu/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JSPRKiWtaizxpHeXbUMsVPm59/ZZwWjK7rGAxyelP+22QoR/ACChxGX3wCaRuCwfq
	 IUzSi3WFzZle+L4YSul9mdXEG5p+G8gEpjwweOD+91TymgGeZDK6MmLEZzz7xyvhDn
	 ctYXE0+YG6+UlrZ+ioTcvcetfAmiR7tAviff0XeghDXKdAkIy6o8nU8ACOEh0q8lA8
	 YWmB23OTTVtT5xnlIYs9LCEQt8S9Sr8GJAk/pPgAdNEkPLL0nA+njcpGNPRwl8wWnU
	 AkyMSmYZ0MLfiOPwCxM4gVPzZqD8qkGuonEU/tOqF8MeFjvgT5lVal77D1J9riwCXI
	 TjHhcaA5aXV0A==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:47 +0000
Subject: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2226; i=ljs@kernel.org;
 h=from:subject:message-id; bh=fhanKn23CLDvbS1b+cWg03W5Q8V8UUov/wIXuOCesVI=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUtzYgwLfmmZBXDzsjXumCb61dptSbjEVWbBnoepd
 +Z1Jb3sKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwESOtzP8FWE69Oj3+RvaNXWR
 0h9fX2iMcFX5V8Qn+cfky2+B1JWsYYwMV3ZYurz7UrOqrbgn5emXileGhRrbX5robFzOtfaW/I5
 cfgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EC2D7C001C
X-Rspam-User:
X-Stat-Signature: 6yi4siz3nuqdmqaeiq6otxt9z56ipzkz
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797344644-516861
X-HE-Meta: U2FsdGVkX1+Z4L9eLEOLx9vhV1AdMBxDvwHXqOvpSWramKeLlKu+3J/4l3TcZx45YCBIlm1t3E+S7i2nPh6Vcuqk9YejdyRt/PSw1we+CO9nPBYGmkOsNCEeUsQmD+GobyNOTZiXQvyVSG0gmtcKhJhTO4n4qTesJ1H/RLRggbSORrG3L3k/IGqTgqSlDq9H0/UAxG/tvQXPZwkOVLqg8hFjPV9kM1/+BVfclViFnqPo2diHaCo6js/opUKGci51Z79f7gaWrFcpunmqqiLochjdm8wI6aIWfPzl/OYo5rSz5k/qNJ2GS4oSlEMXkGyBvafy9RtjekEky4Lm0lx5u5hQKs6NcFhPb2U1UsF3Rfh7CSRT+lR1ZmSrgEjFemQ86ZQHFDMky7mLT6rclCM8LQ6KyqQwbamQ0hAD/1C/iruAPRGxY0lj7r81FXD+eDbP8KXeH31hPSxxmifBFwyRI16rc+6rdFvAVGhimmQWOweSXqZ5YARWFM3pL+uG0aTnbYtqvF7fW9AkvAOBs+v0AQWWQn5xSL7Mf6Hs7W+Oi18JWn3K075cmH3m0qlZAp3PW6kP/nY+OZp3IjRWmJl0GW1y7I/Tr5lL5lG3QJ0WwStByS/Y02RxvrGnOrSnODeZBnZ71o3B6s8YHFOw7HFWQBLqbsm8WRUvFfNbNpqtGyRmkGYsEAvT7Ef5xgFcBIyb09MOXESzDjzsGfjSlItoVLfcD4bwSiHEU4NEFo/lZu71NAFsV0qSPS3khJ2TiaTIZ+mVrB+8v1tVSr34zImBGh3oF0wxa4asXNc++ukCm0uIuUR3FvcMI/c9aRIyVC4FGGBdbQk17vhqR8HZ3DOi2h9NHsItp0/HtDEm0W6me6678FcImu8ax6oRNJ/DJAhqttd4RBp6sN6ACbz0Pnjus/Fxaw2f9GgM8JcRymbKuXSYr3FwEVvYu9QbjhnmPnOOSZ78jNT2N2Cw+O2WYVg
 nrwMrG8t
 AQDxM01kfzFf/Axnyq/rUWpPAXwzDXur28iDq9049T2qobI/4+uxVDUX33/41E7UJ5COvp+NCXdHgz2dCeiiJJcxRmYnrVOKJyqbumaLV1KsvZ3olUhxxVVWB2NgVUww9/UlPapqj769UkyydQR5qAgiBCPhv6eCi54UGTXY3LUuerk18UdEcuaG0WvBfT9jQrVU/t3k2ZvuxA1uv5APBTrjgm23QNwGn4yo1WE8bmCcsohf97LlKVGV3LrjSXvdIyNNpxIvm56uG3Ed1iQDsO20LP1SKGNvCUd0XreZZ46VHfCA3beo/poaEX67isgSLBXqQRWmim42lGWb5wWDACpk2XeM3AXKoXsD4v2pjqrEOWenguF85kmDjCOdplarQNYKv/czlnLVY7e16zS6cQk1wb9IKgJdJdCZbe7ozkMact/J0lcsMnSzeFH91HhxUF7ZpKqcTkwiSXXryXeL37zW7QTWHdc0pXef7b5ySlWLEeGVG83pbwvjLz6kJQIluIDJdCbV+0NC7NuQgaDky5TozRm9JssWtxhUd9K9Obxus5pE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
converted /dev/mem to specify a PFN remap mmap action rather than invoking
remap_pfn_range() directly.

However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
PFN remap actions as unsupported, issuing a warning and failing the mapping
with -EINVAL.

This is despite nommu providing remap_pfn_range(), which simply checks that
the address matches the PFN and sets the appropriate VMA flags.

As a result, mmap() of /dev/mem on nommu, which previously worked, now
fails.

Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
and io_remap_pfn_range() for these actions.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/util.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fb..f918d4f47e2e 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1600,14 +1600,14 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	return mmap_action_finish(vma, action, err, is_compat);
 }
 EXPORT_SYMBOL(mmap_action_complete);
-#else
+#else /* CONFIG_MMU */
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
 	switch (desc->action.type) {
 	case MMAP_NOTHING:
-		break;
 	case MMAP_REMAP_PFN:
 	case MMAP_IO_REMAP_PFN:
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:
@@ -1628,8 +1628,17 @@ int mmap_action_complete(struct vm_area_struct *vma,
 	switch (action->type) {
 	case MMAP_NOTHING:
 		break;
+	/* Simply use nommu helpers in these cases. */
 	case MMAP_REMAP_PFN:
+		err = remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_IO_REMAP_PFN:
+		err = io_remap_pfn_range(vma, action->remap.start,
+				action->remap.start_pfn, action->remap.size,
+				action->remap.pgprot);
+		break;
 	case MMAP_SIMPLE_IO_REMAP:
 	case MMAP_KERNEL_PAGES:
 	case MMAP_DISCONTIG_KERNEL_PAGES:

-- 
2.56.1


