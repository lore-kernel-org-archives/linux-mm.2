Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC0B2606A68B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EGKCDIk0
Received: by kanga.kvack.org (Postfix)
	id 6247E6B05E8; Mon,  7 Dec 2026 10:36:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FB356B05E9; Mon,  7 Dec 2026 10:36:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 510F46B05EA; Mon,  7 Dec 2026 10:36:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CC656B05E8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:36:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 960E3140910
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:20 +0000 (UTC)
X-FDA: 85517588520.18.F206366
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8CC1340012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:18 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=EGKCDIk0;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657778;
	b=HYBPymR3ngR5URLeq1BAERnVC9RTs9FnqcAXgKTmUTd4uH26MCfysx7hhGtisMSR5JYcEt
	jcMVa/baxJdAkm1k40JVXuNQqVDIRB5jDtixYHH7odHdCz94QscBM2tyLDTED/YzrXq0xY
	yl3oDYJnHi7+pP23ihzVcTXrPwstaWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
	b=dY1favInYwIb+BbzNFhyRcbUd8zFbiCYgoz5Nz+8o/CAakX3UqDCJ5i0j6rja/XQAVEzOl
	E519z64K6h+o7jya1zHF1zxn//VRdUfu+daxfUbI7y6OR/Hvdvo7VZWZpC3hHO3F1+suv8
	PIIsyjNE7SD4F9vdGuk81l9qzXLJ8Hk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=EGKCDIk0;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so24103725e9.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657777; x=1797262577; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=EGKCDIk0zS7f26l2S+J/E3fxEnGTs/7192m+ubfTDtSSpYPp0uIchO8hsds3XLduOs
         R7nCjheexE4ivNyyyptLv9YZyT6a+ektBBJ2g0JGParPpL6XLi555lCwRWR/456e0097
         FyRcKbZoW8yuUq6ZMjizyEOlz4QdQ1ZHXvYBhGSVqhYrUqh3+o/JbBtvGB2CgVNVYqt2
         mX80aFknqcJFmz+h0fYpevwgoy2jOznPo8ux63ieA7Z13DNmRcyj07t9Ae2ToSUaIqU6
         g1xoPYoLeDs6nynNNw3JDexWmBF272tiAIMXvN18jC1GnNrbkVWmIQ46T0anpu6JLLdO
         Qw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657777; x=1797262577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=BaLO28TiSQ6UaCAqSdwXt1UcIa8ML+CZmZ5paf8F5ejM+IlGXA8oEILSDfIZks0TCa
         zJb56Kqdse4vyuJcYPRkHhu3eviptIa59KJGlHk0WyjYyDd1DJ++ux5Kk38DTDOS7rLR
         KytatHYPX9G2ct7CbfHF0LW3EK2eZflVqgOoTJgUN/BTYWmV+/97rTx7NykHIZAOkU+6
         nWldNpsrfBDk/vh8vbgv7xwmJgK5wBt8lPND13uWk+ez7pk+AViqxBE6y8FAKa8QJEsf
         XLfoiXl50Z5tAC1rM23PQLl/YrQTltKbmN3h0Sribd1kYNzSPe1GQWwm0bCO8W9+sibC
         FIZA==
X-Gm-Message-State: APuU4Z9tABiR64QHM0hnUnYWb9D6TOucB4khKEXtH8juRfLz2Imd0xfy
	VOyP071iaP8WAtX7py18LCoxuVdfow01RlBawpFUgRjix4koP1J0727XhoRMlS+mapQ=
X-Gm-Gg: AZFdTZfUWnOSkHrrimRptYOVx4Wp0jwJcCXSD9xA1wv1L0B0meV1Ifm5zH4SBm5yNhp
	Bj0jjiEgzpRr3Gz9y609C3iL67gDd/D1s5CQgC9q97Wo4FkRvylcwlPsXz8EXF+lKnzCkgpKAGb
	46llmpFhBkDfi37qRx5CJzWJh/IifIKaiBMiuiNwxPjeEMap1s6CqQtX2esYjA7IcJlwPJoW6CP
	WC30R2O4++YWVSKdwSb6ATT5Z3uXyUqXB0JigXO89WyuoIsIkI6BlA9ZOyMN/1hXTXUmPfbx/0j
	dRgHfQjccW/mybU7U/y/l7g87qKaHhHssH4sq6A/MZT1G4GXnB3S3qvpr0Q20HeX4EdW2DEbE4i
	2xgUDAEcyij/gKLkVkMnjNIV5aFP61/qpWE4vMd4obXVDX7/8JefCi+MNkWo+hvGpEGPGooc8h+
	jeoZNHa/kNtMnZ7GD24lKoYkSpTSti90C+keXs0lXB4kWqRA4+a2y0gRaGBtxlXr3b1Ans8fdyu
	xT1Hk4q++QsBzm+o2QdrNIlVO7Wsisl0jW4d3gAbH6nmGtMB/lUBSGATxlC4UJGpUDvq8lQQY6G
	LYTqAUSfnMF/HGF9QoQzeXbDeGUDJO8W8msFSGTsXNH4G2QdSxboE4uprwk0QKcTD+oh1XVR+lL
	kl5Gqr5C1
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbeb8cafc3mr235244135e9.12.1796657777112;
        Mon, 07 Dec 2026 07:36:17 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:16 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:52 +0200
Subject: [PATCH v2 2/2] kho: allow disabling KHO at runtime
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=10732;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=LIj1UmW1BrmpS2toanAUlaApxoC9gffVxJ7jOpb2lDA=;
 b=bZO91i13bkO165s3uuV3OoVWXc7mDGoPYou0LZVut8CBUUM+zZ2qpivoPfPRkAbjhU2J20++e
 5ZJeJFaQ+CwDTcrkVp8i0HuR6zQynJyKLs3M0O/dOp9Tvqw8vMiM/O9
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Rspamd-Queue-Id: 8CC1340012
X-Stat-Signature: frpqctwgzqb3otjot5npaqpapbcztjzg
X-Rspam-User:
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796657778-638472
X-HE-Meta: U2FsdGVkX1/TJ8XX+HBtoCrfZUdwaWj00e/N8nocR75DLsogtMeZqpYlFZY9CdnmO9DJQZ+uJHTGiVVUsxsJDHEgnpFj+Cau835wzTHVvSLBchQo0+83Hx38x7VBoiVBi9T1vrB5PFS2xHHPE5H8BghqSo9xmAUpAdafr1LwYOZsikAOsobK8gpOq43nycgCz1C2wCSN6YoU/zuMV3PE1uCNHouB5suFAvYtX/eO5hWx79DPcXZugT8w4bkv3DxWGF9VY3r/fwpxmd0xcOFAQD8hbvU2kkFn091xPFJPeu3LsrckhZQ4ILlxrTXEA8mLcK9spN2ZILYPvo+1mHSqxYuZnrQOH3opTp44zGOnY7nMYwz9Pp5jDq0sG4iFWK6GBc/yXClzszEdOCoAOKBw1kyB8XIsCReVJJYF/M0qSZ/wStSOnqS6gWHog4qWlCmNApgUnADce9m/f1u4KEFkmniPbUWSwXESyc+yutx8LPX2xQ6vC0li/i5t748N4AgZt1/jb717J5Z4iQ5aCR6qDFwRHs7ce1q+ZW6xM9yujl/vo3R8XbHnd/NpZjbpTmsue5Hc5FXdjXz/SSIzVlbewOuTsXWdEuGrVqyCiOpW+lnJQyb9H3O5/16tbgsnSmzb5+gC61i9JkDJZ9NbwL6K7821HjwPx/KBzHMvhsy80lFsmLiIE5Fq4+7JKb6fj2qg+1YZGKf3yijyLTQxEL0GPx9jAZiAdgCwiWZkHUtwTzXuV22HyatAeI6hETjKDHNFCjvMKnsSr1IEn4PivEkrEIe41KmB5vu2ulUEXW3CpDZi/wu8z8Lr+/0uE+B7d3FT14tK7zyCNFQhXtpKxe4J95cFbxv0zi2qtB50j7QQSP6eorhz57JqdFkd3DzCmbZHhlQeNZd/0/ndJwyHUHKkHrl9S2KUzaM4oCC7bG9AoYpKOWIyysjCKDHlm0nE1Sslo4ee32H4Y/abSkIRDYk
 KdKRlmTZ
 sHGofZfXx07/1aOGGfF48RMcLjd4TRc+AcvRG1ir4oOdrL/9Eg9bMXtGFs9f6xZbxLU9k8zQTMj6HH+emgu51o1jgPZbRoF9ZTP6UWZ9LK/sZAbwt79P+UX46y/Px8XENc960Vt5c48QlZGCAt2HAKW2gORnibcmTUqFP0a+nufyCGQgOnqtLcQzTUVk6ohpb5bmvRvPYI53VqWNxLTaWq7/i2IV/TbGh5q5juoXPwmsfZetMbSMV8XU08wt8Mc/DbCj8NRGl/rw9j5zHW/Rsb26VZyr+NVlZH27NLq+NQsCHyQxOlSLPS6uzOQhqWfE+0leiTDkXDgIsBy5bDK8DZILXnme83s5N5D5keyoiIdCJK3Q1RNd7BwOAkkY8rWpK8ysREpj76Cm5jc39mFnF9Z0dsllbEftGUlkD8MwfQl7OU9OhqT3gLKW0NYLX0+Y+unRBMs6Bz/j7pw2ecr/g+Yq3PGlVhF4J1yqnI39JUtlfW3KG8dkkJVgM5zHH5S1A+HetnWEn255lulNkzXDiqdl3qlr45jZRrFhfUWpWUA7x3OmySuTBwHmZeVHdtrs9dgO2yfWYiNnXeDUFQbkNH13SDiq3yeRtJpp0euolGHJjiRiblmfAEA3G45TRWQ7vFm2a/INFQXBJejHLPSuyLY/sYSgL5qqwoWzUSKi38Xb6ZwxFXJ7JvcF4l299MLgkliW3L5xN5JnfO1qJJQwKltPd0/8WMEh+l4ftbirSMuNcluNATdLAzA2apg4yUfSR9d0+4BeDyInVIgqHbVCsJHKfaJ5Aka43IfYZ27UQMQVoLqNyAIvuKQUIWx5k2diDCVviEB/dJ+0ryJI29V7X8bLQplRvU9L6HHNFdbjcMWyeXHQnWT4GLWWN/AQxEi+m6xpxASea/+S/iMEQvGyPkYcHWA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

Disabling is refused with -EOPNOTSUPP after a KHO boot: the bootmem
pageblocks are then made MIGRATE_CMA without being accounted in
zone->cma_pages, and early CMA areas managed by mm/cma.c may have been
placed inside bootmem, so they cannot be released blindly.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 5 files changed, 162 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..994333c284d76
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,13 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled, and with -EOPNOTSUPP if the kernel
+		was booted via KHO. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae980..587e926d5ca27 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,10 +3021,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..713a4b7693fe3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14788,10 +14788,11 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
 F:	include/linux/kho/
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766a..c972c764aa8b3 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -17,10 +17,13 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho_radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
@@ -65,15 +68,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -804,14 +807,14 @@ static phys_addr_t __init bootmem_size_node(int nid)
 	return round_up(size, BOOTMEM_ALIGNMENT_BYTES);
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -2112,5 +2115,138 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 
 	ret = kho_walk_bootmem(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled, -EOPNOTSUPP if the kernel was booted via KHO.
+ */
+static int kho_disable(void)
+{
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	if (!kho_enable)
+		goto out_unlock;
+
+	/*
+	 * After a KHO boot, the bootmem pageblocks were made MIGRATE_CMA
+	 * without being accounted in zone->cma_pages, and early boot CMA
+	 * areas managed by mm/cma.c may have been placed inside bootmem.
+	 */
+	if (is_kho_boot()) {
+		err = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+
+		release_cma_pageblocks(start, end);
+	}
+
+	pr_info("disabled, released %u bootmem areas\n", cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kexec_handover_debugfs.c b/kernel/liveupdate/kexec_handover_debugfs.c
index 3a91c47ad7a6d..4d2c04aaae04d 100644
--- a/kernel/liveupdate/kexec_handover_debugfs.c
+++ b/kernel/liveupdate/kexec_handover_debugfs.c
@@ -76,20 +76,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1


