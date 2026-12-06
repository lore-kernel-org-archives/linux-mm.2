Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 547D2606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=AvgsaB9c
Received: by kanga.kvack.org (Postfix)
	id 3AE3E6B05B3; Sun,  6 Dec 2026 09:03:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 385D76B05B4; Sun,  6 Dec 2026 09:03:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24D5A6B05B5; Sun,  6 Dec 2026 09:03:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F3F7D6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:03:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6F483A8473
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:51 +0000 (UTC)
X-FDA: 85513726662.01.1623CD3
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf04.hostedemail.com (Postfix) with ESMTP id A116740012
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:49 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=AvgsaB9c;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf04.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796565829;
	b=hIOMHkIz9vQK6M1elpZUwoMmPxZGd5OGpNDqLjgPPdUe8T1t3HpSGO5L2U2Z9d81X7R9pB
	7tVhSGK8jrRH8KXunobdWmiZS+Hc46XAEU6NS6q24IXz0p6KBy9e6gseOeX2PJWoBup0zj
	ralhsAehtxSOZIxgpvaB7qwnQslliTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796565829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=;
	b=BfZSwal+mJUqmgsCtd9Fni2Mk+ojfmcTtXfg/CfH/wUXHx1T4AOm10YSZsCzuBQGUSm6aX
	mvormQE3E4dEQK3u7H1eg2Clb6fBHxBbr3W/M05dPBjrpzpVmDA7wNbTYG01n7E22CmhAH
	4G9HIua/+Yh2z/8XVTs3I6pPucfVavc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=AvgsaB9c;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf04.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso22610335e9.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565828; x=1797170628; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=;
        b=AvgsaB9cHh2VZkEcy/56ToXWRHVB9HRmEwZpJraVY8pDrd50BqWMhqat0vL5GBBQOd
         B4rMTWdQkYrugiqzOT03nBU1FXa+Wj4HtO4ljZE9IiID8g0VSEaZ7qF+nPWyNLqspkFK
         ZIzcNqPz7g+4siD/0Ulz076FQV3TU1QuWNYkTscSjk4b2uGOvab0mpyggrYHRfgIgg+E
         0WHKqSZ9tFyn/iUTmLxKyi8H35TeU9xdkPy19X2UkH96k+y7Ly55xbeX5T7/2+nvY2Gi
         +buIs8JhiltwOCY64NrLYkCkj4xTJwvM/qhjPMAb0DN65yGlhTQFBtilDGTbisncDWOh
         rSiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565828; x=1797170628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=;
        b=2dlLHGFam8jJaXmNObOikzrDdBrJJ5MThKXyY11KCt1jFg0vpNBgo8kc9kgQFWSKQ1
         0kl1dveWb3p+VApC0WCCdYt7IU+DHqSlh8gdWIFWk2/reraIUa0NRrAZkUvxiC/nsQwi
         aURqFmQV0eHhPeZIHSytizS6lZydD7377SBGF6vzY7RulG64E0yX5e86sMrBGO0TnLQx
         1AE5ynkjGPYVVgXsX3x867pJIH1e5sRjdbpawka7KRIAYVuH2kK67zjeqMlgO2ZtuLxd
         GLe+Fn+ZZPYrV0XAuXoQ2QMfdRXlzKeZa2uphMEe6UBHCNlueO18z2ixvSdYB3jJiM9w
         X+Rw==
X-Gm-Message-State: APuU4Z+fplX8AaDyn7TcVVdIUE3Ae6NRXnIGB9x6fNQuL3ok1n/lmC97
	J4wZEIROxHmi0AgkTE+SqyzFCB3wCKXM5C7qJ2f0tOVn/XIIAgv8ctmJS48lUXu3WYA4IxT7B0h
	6uskk
X-Gm-Gg: AZFdTZdwY176Em6P6xcaHmeIdxuR/ciuq7VP7NDNVjMvIKo5LMxG67rYWUy4jYgAyhe
	/9zZQYadZOQRcpigwSbrnxUJ9VZ4XkmmxoOWQ6XOwPiz9h6Z3jqgdkg+9nF8WZQuqWWbNEwXTGE
	/Im4aF331+KL1WEKaMbfuOzO7JEG5Lh9vR+PumZTdh4NEKgA87BAjvJ6R93rspjKjQourXfl/SL
	8K47p3dvgsl4UBTEzfLIWwAI9Qzfa+6nqK7DuobCY3/oCVb63EJ6MvIyyMBH8SImsbzk1F3Z5yB
	OZbD4LxOOglbPYYoJRYKwwpEh8gjOZdquxzTS7D7Z9SURhOftWGjNZRRJjkCN6sQHubAolK75w9
	hR2MNytRkyiF/p0WVV7Rwv+ZjDis2ozvhlAX+lymjw1SsLXZuq71alqsENkooFP7IYmdCGSB1QL
	CRSRhVB+8yuRnJCEwnGHnQkaiPYJB0+W+rtwVzvPv+ZYb4zJcXLcGVYuy2+v4tuLsoBDxNqomeR
	UW/R5S+EUbETh24txvQ/d+TZrk3hSl1LCUdNYVbOv05582uNygXG06x5/WXydGxp0d4UkbRBFyo
	z8fMUUR42oFbej/B7tPJEvJ+NoiDSutmLPwdDTlF1gFJGpBWMrn+KCn/
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbeb8d48dcmr150398495e9.18.1796565828279;
        Sun, 06 Dec 2026 06:03:48 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:47 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 2/2] kho: allow disabling KHO at runtime
Date: Sun,  6 Dec 2026 16:00:41 +0200
Message-ID: <20261206140340.169986-3-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206140340.169986-1-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o5wcic6n4hawfg76x15aynjwhuqfuopj
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A116740012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796565829-51730
X-HE-Meta: U2FsdGVkX1+4nuBvrL/Yt+CV5rofBdusM0BTew5/PNqw2n3hY5K8snQlUWfAhnhvArnk2GL8s9NOaol7Tk9btGAV6CM5T3A9ZZQgn7IvRZZOF1IdTr3w7vtcs59efu621+BWp8BuhXvcmDDnbDcgBoMxoK2HFBgPnroOplARU5DipkQO7iqc6AuONYLa78wIXJmUm1u5w5JMjtBqmjXiJ9L+tVG8jKNDW4LxH8IWJ30g6pfg/wIdf7QoO9Ib8sZY+p71w5NMcOvKoAITbjZI86AsmR9sCkx2Oa0BVYAc/rmUTrUHLjKiDnXSt3J6f0g+5sODzJf5g8PSqPAlhU6Omuuayzx4HYiTShqW4o1g/XDHyqSLlebzmaqdYvt3h0FL+71BTdHUimh7Ai9Rw1cn/c9vl28qhNDWd6J7upsSQabET3YUJaxvI1HehOf1hdi+q/T1OMtX/9Q+uoT2ka/XjyxRDGTqrUVxFYA3EwCnZllqyupwf9dwq1zE1fGSa6+R4UGH+bCIlRswR04IT57F9vPC61CjZ2Yl+7xQkIvUgO64CKLHHJydejRCnc7cg1g/GYEc8cy/aXyWCplzul4wQdduLjdtHgXY6IK9plB9uhbtlurPM3tjPvawptLximPthUh313SQ/OsXTpn9cC3CcT2iETb1b/iSixXWtuQ0Nr4//DB+UUG7GrkVkJLVHOWQ/6UzynDZSegPiudTqryiiS/dSI+hAs+i5I55dcjRXfqjqwxiTW1H4QCj2vBb4sbG4TDaPXKDF5GxTvzdRFGZJFuGn3SmcCYow2kkm0SAiVEpEngc4iQYgFAqLIHTnGxF9Jo2rKNEfSFhpwX6c2i5r2gdqpThv51Wz9CXGyqwRYzs+zmy2EjfcBw4D38vesZluoPxMJ9urwm8uEXGNHCGADjFNQigBuWpkDQK5xXUKaIT/BxjXFJRNJ1NZfHX9Qjn3pzsY/Co/3nG1H23Vl0
 kzwPN4yK
 HaVxowFrAXLyYXrNVzGQxp6HWt4siA/Rxr1YZTbDaRW10kIJ91ILWQIimJJ7QOIUyIizEWR+pZ27618/a+Q/R0mdEzv31orSAXJ1rlU2TdeSWwGUKL7twfnaOzPrAdLE4FgHXkbhdhqtTjzxKhNqMAaNHMmWkO9uU3er7D5bVDsApJbmCfD8F4Be06kwI/M3qHAAHgOXV2nZFkd9QrhJwyh5y+JYIZ57TMirPiHWZxEi4YWwQWg5iRmbuEad3gotV9JclwjVRme/MqkDtPgcqbDpVbHXszSXEJsQriYS+KXdFRmEiJ8uNoa54Fy0U8twK4BNPKg5T9Skn40dCFTJf0aH6VHbp5NwusSH2DrphAfd4iurfHOLMEksZSA1OyjuhI+VVMEVaDrtR70FkqbQyNW2RHSsm9yW4ib8wM/TP+Al6dyPdRG8vQpX0OPoMsX7+ATjoItm7V2uZBOkB1qzTrqNQhqSZ4sCmGK9MhUQfHKWhgH2GwiJurLnWztDUFNDvo7jR4zA5C2g+fdRXI5xCprEzD4Y8lAHAZn6RIeOnMxthk4QEYLn2Ot/aleRkTR+7/hQq6K2BBFdViWdeok3Pf0/SeEnwsckIsgJQXIc6nvVDmaIaq2s0HCBm9hbCEbBDMfiwdttrcllKvkTe9xi16BN12ChwvjRAwPUZusayxtFRJR5T8wufBhN0M/zYm3X5+OcdY8psGfEZMWBKqdnAKpFiXfxo3mEWieIxLGNITFAbshuBqsvi9u2d6047CbM4fgDmxRBzH5QLtxP5SW+zbqePBdw6jA7ryvcb2O5jqPsBHD+qyxhTI1CS04DT59ai6BcIUfYiswwBdLEff9tXRINeBqB8mFVBrBJW7BPAMz1SQ+qmE6mrJ2aI+ew+S+pztZa1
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
that
mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while disabling to serialize against kexec_file_load(),
which consults kho_is_enabled() when placing segments and deciding whether
to verify checksums.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. kho_enable is no longer __ro_after_init and
is accessed with READ_ONCE()/WRITE_ONCE().

Assisted-by: Claude:claude-opus-5-5
---
 Documentation/ABI/testing/sysfs-kernel-kho    |  12 ++
 .../admin-guide/kernel-parameters.txt         |   2 +
 MAINTAINERS                                   |   1 +
 kernel/liveupdate/kexec_handover.c            | 125 +++++++++++++++++-
 4 files changed, 136 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..3342b6e2ee126
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,12 @@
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
+		live update is enabled. Once disabled, KHO cannot be enabled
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
index 42c6609a1766a..0c215e29376d5 100644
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
@@ -2112,5 +2115,119 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 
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
+ * enabled.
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
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+
+		release_cma_pageblocks(start, end);
+	}
+
+	pr_info("disabled, released %u bootmem areas\n", cnt);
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
-- 
2.56.1


