Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9D61606C958
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tr9aYDcc
Received: by kanga.kvack.org (Postfix)
	id E282C6B05BA; Tue, 29 Dec 2026 11:21:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAAFC6B05BB; Tue, 29 Dec 2026 11:21:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFCE86B05BC; Tue, 29 Dec 2026 11:21:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 999356B05BA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:21:01 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3102C1C43F3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:21:01 +0000 (UTC)
X-FDA: 85597534722.21.700BD96
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4D8F918001A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tr9aYDcc;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561259;
	b=dyiYv2D49i04os2lvSgdBWZu+vciyNVPqAh4T3ZFgohFbFp1arT4saBnJOX/PLMOvrOFDd
	NDKBewBvryNHQXkfXbkQ9n8MoDRsMxj2ozmkfRlGo8BU5HRqRAlgP7012YZJhfGAPAxGtZ
	/71S7qp1xpd+4vdmIiQsMke6IKI12ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
	b=5WWgZvZ6RHK9y3QO9k9SzkZwR4NzmlzdaKgPOiOPwQJG0q4FHd2Tz5JKUyaT7P26hLk8f4
	7YKAucCS1nVN5hZpa5tYivt7SFUwpVpc9EVxA7UybV8i6hr07szjZbTeLV5cqWc4m0fhqe
	76bZE674Om0ggdwgv15PkICU2AgrU6Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tr9aYDcc;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso39816475e9.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561258; x=1799166058; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
        b=tr9aYDccIISnBalY9kCvVYJ6wQKtuP/RCZ6HUQm4lSLeWCUiRoA5PbASc9/bFCjRUs
         BNYwIrhOWXli4lp3038UC2TatP2+3YDjA1uBdHYRakE6os/RekGQXAaZOuLDMy/ehcEz
         TgjP3vS2EuWPIiiNh3ZG1/BvrymhRJPCyvNx4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561258; x=1799166058;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6MEMRAIH8M1eoZZxZ7AOXo9bzH5m50G3nYTgwAId3U=;
        b=L/ZIHrlu3yWQfGgzXW9j9qGm8UdwyKmR0S6duEdFsXVB+plI3qHKU7sVQNuYSVrIGG
         0SiFT//SjUDnnvEehEF4cGoOxLNcld0nj+CG+TooLwkr0gP23M6zrhTTeeY/5x6zjVjV
         Z3G/VfF8PJqIq7UrDBVdqOH4s4+bGa/qvdVXZ6jaMq0cP3SAXyTLO3F2fauPKqGZj8ng
         1LWp1tqlGoVnNqw+3+v5nIT163C2gixvxieXkBmnfwnXzNUiDVvU52zs0oiF5HeAMeW+
         2OS3KkP4yrRc5bS2jFjKnQGBJzM8RS57bJ66hxe/48Gidz4xnqGBq7NBKzrebJR2G6hA
         G+Lg==
X-Forwarded-Encrypted: i=1; AL+hErEHbnvIhpx0SXHsTdkeqeJvdGo8+GcHlr1K9HhHj6M6aS0a+5P5LOvkP0E4BB8ke7jEWiSbcNtlYA==@kvack.org
X-Gm-Message-State: AB4q+uHS8gBlAZh1O2ntvBdf8/C8rCOhvtQ/9gUh7uHTq33m026HaHJB
	wtfDDAyIP+6AVmpZBO02QapNUCwMCI5PEfAYpXxjGiRxDayBCYe2Xi9ACGGkfMq1kQg=
X-Gm-Gg: AZFdTZfYdbvAUk/ljLw4b0rryX8ECZ6fRwijxW+RLL+gjlEZ9CE7YtDsulftRh9L9tz
	0MOsvRlpfJd4/tQXAvGK4//Y80dk9iXePzPs+qagKMZ4pZLxofEhsmMh6GXguSH8lRmnCT6RnE4
	QvpEm3SG93ZJh/3D5dWJjbh2FZUOlNuoI5Spv2qogm9N+vC4RjL/Hr7iCUR72x2hn+g5IyYDBk/
	OcEcfPOlf+B+mSgI6zg3p3Gog9O0g6kr1GUq6WRdxDV64Qm+GfuoGu9kKjg28th0GAwBYnqOodk
	5Px1x4xEm1sH1MTj2QS6Tf5pjI1HlqVvQXDazpHaND8bJA+/tjWjc6gBrJwTB9KrBeNCvZqpjHO
	HdkXfpY9gRpKxD10152rxkmUDhQvUV+nZ4L5aefA6J1g1vr61E/oIExk0dIQeV4HPpvc2ViHP7a
	Cjamnthg2tq5OdT1pFiRNspu0ylYuqOrvixcrp4gQa+aoBAl13vI5CvPHuwZ38vRq/webZqdQE0
	kDksI6UnjXfFkpwphJqqbZKMyNpQDbWpANnAuyjpyoMt98HGWms4gYroW54YX77melLIWv2L+t6
	gy498k6KsOO9SQRSTOVSQC+b4yMLELQMqJ5yvmI/sPNSFdjTLzOM3VdwuNQvqDN5J5VsJkmJHbB
	DjIuP8HrqPVTJWZG2quMfdXjwN2CQZ3P5+Zyk6Zi/3jS6crID0VwbH//H0+lLSyzAz2Nl1yb0De
	bqKIicrFTdqCEyhpS0jeZVAE01HjLCi9nFDnndMTdNobmDa+/i/svVAaX31QOztyb1LAD2Eg+if
	z+6ZrXCTtIb5qZRVsRI9W9ySs7kBm7clr4=
X-Received: by 2002:a05:600c:1993:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdcf8beba1mr385550185e9.6.1798561257665;
        Tue, 29 Dec 2026 08:20:57 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm742395925e9.15.2026.12.29.08.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:57 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:48 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 6/8] kho: report how much handover memory is preserved and
 restored
Message-ID: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: r6nix847s8uex5hsr9xworrucmbeniez
X-Rspam-User:
X-Rspamd-Queue-Id: 4D8F918001A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798561259-568617
X-HE-Meta: U2FsdGVkX18p9W0vWzEZ0gxqCAzSoH5J7EES1fW6pRjaui6qb8F2BFe6UwHC7JdjGIysGlS36xApHAuxM7LcVUkM2F4bqwePXNKIclxilOXBZPQvdkhd7LiE6L0oPVDiYkqbDh2Xyzr+VnFOG2VWpRr/wDOzmTZT2kB194jyXAOCQ3lW5CI8LDHJXERquDbEPS/Tj5gLP419yek6iG970ad68xhKNkL25O59Pw0JwPxyXFaNtSwxw0nrJC6Zm2WRBLBMidpLkdaidAEyiz6mdWUeMv/nr+9YUN3baksusKMB2MM07EnF72XtjIDiTg9d/qzQwAPza/WtrDcNZILlFs93OS2uAmVkcBH0eP03bqQgF1zWEE8TxbFVsxfnxgyBOu45sgzxEaN88tDcR1V8I3gIhj8cO1ePFi2NTsOx27U3srGuqI+sIRZqVQ2a/4ohZOot4QMvoE45oEjkW4slMoIKQrDN9HaseT/Rn3shHgkzM20WoXmjKj9jKh/QwpFkLTk7XdOP0VbCZgNhLEdnVonEBeSpTcn089Rf3ZPna3T1Cq3WyBkf3iRlIUTq4fNOnX3jhXKHk9qFHCw5HwU7xV4Ko2tUzB5ItdN5xRavuFmyxvFiKV1OUzKyLsmu/98h92mfHZgXNg9G8WEVlrFLmf9erh9/yBbCFpDVadSr6aQI9RLTP89ZOulkEF7DlJox3K2Up2X7FIik8ErJqNHCzrKbK49xJYu0JSV825QHYgHAol/Bu1aMwxPMt2zLiW3/ZooaUmzxHSy+PWq2xuEOAdSp7GEQjWSGD9pGtASWwOoWdaDsd6xnvAWpzX57HbpFSMJ/+owmKjtWhWcIypsTb1cydet9E4La8l/2GcEn3YW4pDMvIXGsLxJPaUrFsrHoui8r2PmSrMslMvW84z9718zhSkyZfI3ORabz1aj9A+GCU/2CReWQXV1xF5+qco7013upIc2tOhJBTu1F7No
 WHpScWiP
 SAEMLRB5iRZ+0FOyO216SbttLkTYyAM9VVVKiTtuoNIghqqCrwpZEmPRqHyl1vbReBfD98TnnYehNND5H0YpMOcmV2pzpGd6y/4Rd91MV0P/StV3tlOsrNHLAfM2LlIaf2IxkGXraRm6Mg/AIsnp4cVUxoOXunVHxIw6sxV4Mzz/o91NMkspeA7AyqdC5nT+JKt7IWi+JXHWaevYYoNldlBJaZLYHCWohMqDSvou6Bbor3hsf5acTmPT5jeSrJYQ5m7CcgkssXu8s1QTmdeE30r50mdTzsQz0+F+HDm9WsZ7A2s4LivTVukRXNvB+6utSIz13+c9X6FaGVSYdyHgI2Wa8/1C4sz4zoGye2J9qHPJGidmOM1CApfMwxBAa6SSGTTtb2U4QkWFAgPWQuUiC4sUUtb8D/052SGfrDsQBmVghWKNcsRm1M2E+2ihXpi9BId6pftu/MsMI4TXbPGAb/nPYqM6WJPqtZI/kVgbB186q9jjLeO/M8j9y8lF3zyCFDwawD16ePqLRa5/zKLaQjUhCefZXrj7zbET41B6LNpgAHkDVYBGfFpcbqH0lEOzJMkFgjwFVvDp38HMl7gD+1uOfgX8Zw/gHHx3agbUyhOeXD9oadWr3deaE/Raa+yhEWJYiV3aRgiyZALME1yMWXWRy/p85NnNWc5bmjygO8Ojhm8ifkWOnxElNTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most memory the previous kernel preserved stays reserved until its user
restores it through KHO, either to use it again or to free it. If
nothing does, it stays reserved for as long as the kernel runs. On a
hypervisor host that can be gigabytes, but amusingly nothing really
shows it reliably. The host simply has less memory than it should, which
is not exactly obvious.

All preserved memory is reserved in kho_preserved_memory_reserve(), and
everything restored through KHO goes through kho_restore_page(), so KHO
can count both easily. Add preserved_size and restored_size, in bytes,
to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
reserve_mem regions are also used in place, so only count them in
preserved_size.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho | 20 ++++++++++++++++++++
 Documentation/admin-guide/mm/kho.rst       |  3 +++
 kernel/liveupdate/kho_core.c               | 17 +++++++++++++++++
 kernel/liveupdate/kho_internal.h           |  2 ++
 kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
 5 files changed, 58 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index a535a394ef44..c2123859d3f8 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,23 @@ Description:	read only
 		  the preserved memory.
 		- "failed": The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. restored_size includes memory
+		that was freed after it was restored.
+
+		Both are 0 if no handover was passed or it failed before
+		any memory was reserved. If the handover failed while the
+		preserved memory map was being walked, preserved_size
+		counts the memory reserved before the failure, which stays
+		reserved.
+
+		Memory that is used in place rather than restored, such
+		as a reserve_mem region, is counted in preserved_size but
+		never in restored_size.
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 51ecf29599b8..d278d1372ed4 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -100,6 +100,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 4031d6fd523a..75d03302908c 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -103,6 +104,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -546,6 +549,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -636,6 +640,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	err = memblock_reserve(phys, sz);
 	if (err)
 		return err;
+	kho_in.preserved_pages += 1UL << order;
 
 	err = memblock_reserved_mark_noinit(phys, sz);
 	if (err)
@@ -1789,6 +1794,18 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+unsigned long kho_in_preserved_size(void)
+{
+	return kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+unsigned long kho_in_restored_size(void)
+{
+	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
+
+	return pages << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 7ca0338cce4a..3502b76ff8ff 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+unsigned long kho_in_preserved_size(void);
+unsigned long kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index ca6d17233117..3d41f87e9ff4 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -22,8 +22,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
+}
+static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&preserved_size_attr.attr,
+	&restored_size_attr.attr,
 	NULL
 };
 
-- 
2.98.0


