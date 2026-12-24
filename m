Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CBFD606A322
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzdEojwS
Received: by kanga.kvack.org (Postfix)
	id 21FFF6B05B8; Thu, 24 Dec 2026 15:28:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F7A36B05B9; Thu, 24 Dec 2026 15:28:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BFBF6B05BA; Thu, 24 Dec 2026 15:28:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 76A0D6B05B8
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D815D1A0803
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:56 +0000 (UTC)
X-FDA: 85580015472.06.412886E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 527B7160004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:55 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzdEojwS;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144135;
	b=esVOPkJ3NX/k4LX42nX/s510n4JGM2CHwn6eRQlRLEz9+N/iohxfqfasrmpp/aR3MeTCs0
	F8nG5P5JOxfZR324WiTdsdvj0bvaWjGQKR74fXA18B1eP+JaZ0y+2D6+opGn7lfzBh40DS
	ZJ1YbFR5PvDXxb4H3iROhYYbMJzkkVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z8OLTVwpHweLMcjS7RaqRh9GehCG790EDpbMRAxFa88=;
	b=5cXGdKExS05QJVselSyzCKYYezSXUvBKnrUGyduMzhJSkRaOMV2MPUtGH0kQUiAZlBlScv
	7jHaQ4X72G9Dten0OTaJGwFaWVy80mRZUqziH35Dsx//VJ42knuQUD5tzOYpqfjvN4VrkY
	Cwmnpos4p9O8DCkvMuY9zfZGO0y9V8I=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzdEojwS;
	spf=pass (imf08.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB37A615AA;
	Thu, 24 Dec 2026 20:28:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282C51F000D9;
	Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144134;
	bh=z8OLTVwpHweLMcjS7RaqRh9GehCG790EDpbMRAxFa88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VzdEojwSWzuHfAwT1VZNuzolu+kUSx8TE1jAXnm+JfxlLf74BXzNNIU9DVQTJDWha
	 j9nfxTZXgMS9nyqydkqWqk+lgvnvIojBpUlXLI/CmERyF0PkWebG0PfQB2FxJP35Tn
	 3huzIB9ThLBwI6MZVhR6TwL5ALJ7gQldCRah5aQzK4xzk8O8uK1Ugd1NsN57itH6+B
	 fzwvUbPR7t0X6FOgqFso2bEtVadFDB3hpeJp8+4K43zEaCrNr7lwQfxmqddZdG2zuf
	 X/Dh9V3IgAHI/XQOeUCtDwuyMa0Rk0bsfZKXjk1/0t/YaJO8uMVhS9z+w5jJpAf+KO
	 dMU/c6HQyj1TQ==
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
Subject: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions before KASLR alignment
Date: Thu, 24 Dec 2026 15:28:39 -0500
Message-ID: <20261224202839.438231-8-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 527B7160004
X-Rspam-User:
X-Stat-Signature: a633jch3kacmgax6je7i7fuk4khremt8
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798144135-20496
X-HE-Meta: U2FsdGVkX18hqvNgMPDjaVU1jJrIkPC+SZox1wQGOkjVfwt99PKZY1w8Czb9ZmFVHJfYzLrPC23cPv9oIOJ3lilVmerGfut5oLrCyJXNNcySg0ICSn34R2dTAeiQd+SdT4lTT0megrgfBqqgrQTUH8cQN5gZs16JhN78UwN82esQcKRDoYl2E/T7tijvGinSaC//zU9U1tN0udpVXJKqdWkylBiBd3KXHVA86+yrV9GICkeMtttJKbx9ibDWWYthydF6c+hB+icG1qshCfFeFUg6PWmaRI0zYpFSi5LtjDOXJqYXV3QGdewlCLBz8fk5AVV5nZXThZic8GlnxQPGHuz5DeQ07cGVdBGInhmB+8qm1i/GfszI7mUZt1BRUiVbx4TUVZjqh/HqTGAM7HUbCJTyM5kKi33vZkOrgBcmOSidzLy8htyKOnSdcEA0Vnv2vDwHyJDL7qE7A7vKUxmJBDQCNuRPQopfnHPlmmGfy7iNv9P/CtvnOKhE4Got5Lt2cogQqesDjhvMUvv1A7L/shDygpYRo7BH0Ef9SdiqNSxsRchtIcjD9CruEPyYFojsXW1bgj6NMMf1s990PPDflSDVxwJYPV6li04HWDw94X+6GWZfMr19Fy+OB3tDrK8Km07yKXWIF8q0UKjjNndJ2kcTnipFX3ZoKLHTQLrh8K6hJ1mC5ajz2ioeHHiZYOn0kb65wx7/Mah3OQwQd/PQ2K4e/7JkB/tnASoFovxSmsx8935Ulx1lwQCFO+LyaY9AGiWUhLcMAIDqw2u7RxPOVDkzNdbE4HyFNqtXRtKmvcMwCJp/Qssv9LPRzzzgWXUg13RT3effMsK0c+KSeN0HSlyMddEjGHl7JMZL2IBWndo/X3dtpPf9nnWTKMJK/TFdrhqzsprK16Qrv7tOcrQzhfCTI3KcTJahAkgI6hrFXEYpiv6K2nxQvM1vfzYCGwqR7OZ7N2coUH+Q1wTh0Xf
 IJ3u+lRR
 1kUsYBgnolsFgU0RRPDfm8ovPvXLAth/gpNK/7R2/zfrvvj8P2hdLfPzEu5giLOKTrb+RX2zysxqnBhRfSbcx5t86hWs75QhzZ0ckDNr8aOhrYeFJTgb8iG9qyInp31+KVbzxKWl9zUxFjH+GtfPu42YTPgwWKqiS2KR0WPotg75DjtsBnv6o60GYZw6JKbHbKugfTM0MXknLl6eEb1dih+LzNBGR8xbx/q2aPLcfJw3E0Y+FOm+kOI/RnyAjXulugsUs3QzRKnHlQ2zwImXPE7u1PjK2bFFRjVjkxtM46+oZPSS7ilRKUUUHyp3Tmx1RIYIZ+uKtAPjedaPyfDrotj/gC1Vu1SMY/Rh4jG36SXp309zPvhXeUCfX3iUnUectbVrhUYYGqzzSoPrsXBDqy/kLbm6qVeex3QHW6o768sEKPALuTAoLPzo5KOfOTny5CPIy/KzazyOAxksJ39RPa0FP68dLz5GQSZuwQI/8/EdA1a+gtYYiw2JjLw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The x86 decompressor clips the end of each memory region to mem_limit
but aligns the start before checking whether the region is empty. If
the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
KASLR can then select a slot outside the supplied region and overwrite
memory that was never available for kernel placement.

Reject an empty range before rounding up the start. Check on every
iteration because skipping an overlap can also advance the start past
the clipped end. Keep the check after alignment as rounding up can
still move an otherwise valid start past the end.

Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 32179980b308..75c1145fcb55 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -564,6 +564,10 @@ static void __process_mem_region(struct mem_vector *entry,
 
 	/* Give up if slot area array is full. */
 	while (slot_area_index < MAX_SLOT_AREA) {
+		/* ALIGN() can wrap an out-of-range start to zero. */
+		if (region.start >= region_end)
+			return;
+
 		/* Potentially raise address to meet alignment needs. */
 		region.start = ALIGN(region.start, CONFIG_PHYSICAL_ALIGN);
 

