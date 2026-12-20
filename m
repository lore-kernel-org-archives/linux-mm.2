Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC130606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=nHAvwmkB
Received: by kanga.kvack.org (Postfix)
	id 884A76B05B7; Sun, 20 Dec 2026 16:41:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85BB06B05B8; Sun, 20 Dec 2026 16:41:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FCD06B05B9; Sun, 20 Dec 2026 16:41:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 354EB6B05B7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:40 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 99B6DA11EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:39 +0000 (UTC)
X-FDA: 85565683518.16.9930649
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf01.hostedemail.com (Postfix) with ESMTP id A82EC4000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nHAvwmkB;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802897;
	b=THTHkY2UQbhJxo5ZiSwZ8uhcpharyXIAyPZrNHd16bpAKRSBZdhWpdQqmshFqH2aumx+ie
	PP+TL7uUBlUIHnRKuTqqeMTfRNlR3I4YU5BjgRzl85Lx+S2g/cbIngJ7h+5vdNCa1eSLfq
	clvMoQU3wAm4ne1ZGwBuURKaY3kZfKQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
	b=qJ8gYS0sPMPVfe3bePf7cvH0uzzk1yjxomE1RGzC+jv0T89XB0y+ho2IZGGw/B/kKH2ecQ
	6FaGbsY1R5+PA/zocPXdr6px4qnvg8JuqkNoh1g1AzKLlm6CQV7rbFLWjD6/Zv7lWvz8De
	pUC9fzwBdsyiX9ZPgtL61AaF8PdIUJE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=nHAvwmkB;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso257008f8f.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802896; x=1798407696; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=nHAvwmkB+m9EBew4xiVpY9roQOFlTN8rSXcvJ7USn9vYc+OALKmtXEYK1uNoKF45h6
         6hJ/emIREzoPlgSrIkVGu0/iVvVFU/NPF5ZdaDeFd21HNe7nRWJGkbZXPuqo4R5drHjx
         9Pmly3kDvJNiIJedhqsD+GpuIK3m7voj7f1nY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802896; x=1798407696;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=McCzl5hQQ3yKWpAcqSPmJoSXdCmwThBNiO9gSnUt1uv5xdZ3urbMOwGbdb7QWHX6FR
         ddEtoOlaVvjw62ROEaw/M//7rAzqP/1m4/qyubS8mt+jYHSh083SKh3XcarPi8Mv9/Zf
         TmnUBkrn5XKR9j9pEJ99NA9xX38zet1BJlv5/jRA57GtBH0mqeWG6YkPTMRb3xAiLP4m
         fFX1RcIKDhtNje9+gxKiKJw7xEXVDC3DFb1Tg/B6CzIkdhukLmR/qZieJh+8NkG8f+hj
         c2pbmEdUPKhLA9ObjZFSn0VsEnXs+4l1QlR8PzAVNPwbXgQIYu/dl4yFMFMvHZp620p4
         XTnQ==
X-Forwarded-Encrypted: i=1; AL+hErHcUPV3iyKf2WdAgGWUoiPh6+a7Ugmml1wza9mjfrwM2J5lQ2Cv1sFA/eucNoM15ds6EHuXwH24yA==@kvack.org
X-Gm-Message-State: AB4q+uGKu9DE/3W7UWE1m3l/RMly0b5wmKaqUNXuTadeZ6Hea00OAugk
	qRhsEB+PxwEQfwsYGVpde2iwwpPCbiPs85dYkRUeDoZ52umxRssZE6/Fp9WYmy4lXBU=
X-Gm-Gg: AZFdTZedWrz+PYzvYujPkblrDGRHjt7qvAGbPcaldp3Rc8R4twqsavY8D5mLCMKWZ0f
	VtHzLdD1WqIlg5OlNLCA1FDvracTErM8fxkXrdzdCltIhPidg8hUUbv2vxrKCQqzcsLqPZbcPta
	kQpV4QyZO7d9h++YzYK0bGIEeUzM50LFr3D2u8cySCYhrIgW2l85E9E71kYMbUhBtfv2xTO/3e2
	/7oVFA6I6NxkoIF+UOy2MAzk1M9Cs8MtA8+qrYmqyAt3kxa8A+Ypz9I4uz4KNaSDbl1H4U0YxC8
	hBdl8RqU5aNMidFJnFLMVPfp76XwSgEZIEvicI4tpedrJOC2CXa9S5GZL/rl5eTesGFTYhFxp63
	ZGkCMGWPjqN7lRjBNAK6qdH9rtVOIYpV9fdQIPzOFlbGAetp2YdVu/m0WmQf6k5gXb+VtXb0zbQ
	PkZlSwBsvic4JhLeg/3NI5Un5JKMkNxYuL+iZ6DiX9SoaKYaGcg9+QMoj8uVj9zaemOhrACuVpx
	9PbpTuZ0j45kKtWEwf8Th2XV4X5ZvdCluO14sOzJF6UKfJ0bU86wXf2e+G+O8vaxR9gAkLeeIZ8
	uaHhvM95yvR11WEhfQFJ6zKYg6Ng8bjmBvZF91kzghabHpATe6Il1vkHQd5Oyg3kpdcvIJFedTT
	6cTN/AcAu+e7N5NtIsc7RtJcO+bbKHguvixAJsLT2xMzHS1SYO9qQzZuWmGXKujMnP2mZ3/iOYg
	ww08y5yq+k2WBtrZpvn30FysOXMSHYb8htHlwkFqVHczO3Tu3JMIQ9+kKj1tb/UxqmhQHyp6ijZ
	HLf4aEaJIcbEfTwElCVzMAiPGrjOZvgcTVf4vVTCLg=
X-Received: by 2002:a05:6000:3103:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4ef920d4e71mr5150774f8f.32.1797802896392;
        Sun, 20 Dec 2026 13:41:36 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm12679302f8f.29.2026.12.20.13.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:34 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:33 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 6/8] kho: report how much handover memory is preserved and
 restored
Message-ID: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A82EC4000B
X-Stat-Signature: zqdo1hszsrzjkkury33m8kxhjdnbyotn
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797802897-707713
X-HE-Meta: U2FsdGVkX18EN6Mq0wgTQQDeY4lubd2Se0TJcCdEPc2hzNqtvyrmJm9jgEBfR/NTFmFrhBYebZU4GlBCPMYeXNfPRo0KJc7Jw8wZMfCvtCT/I4j5PUhT5TAutDbyiFeP5r8IlkxScCkIS6MpPTl3LPVIEPgmrqiNg2eayVNO6JZjP+4ojQHWpLVe3/AZaCMcKeiqn38T5jMASZOmdXIJvligiqIzYkM+muSELa/dY99Mi44xvWrENKxJzZLJvqFDEF+1hanK5Xupsk6zF+6X/0meHGq6x5Do3qk+s+zSdbOzSz+qMVt9qTAuEOKZGaib0l8Q0aCat0IhBGiw9gMNiSEjHNAUUqfhcVsulewlrslz4zqlkDCXThyAKUifTUb0RGHj+LBTlij4MJn0kDA5Y6ssm5ZhEQQmQ/cEj19D5zgKAjEWFDueiX4KCvfZ8vVOFaK8Ls69UP6oXloWrQvIpfLljVS4MTX7ua+U9+1Hb9dRG2sBJfVfoJUUOhTD2aSWXKpLu8A2vPl44sxzQ0zUWDxy2L6nZMoLZQBbLo49ElAeDaoM4m1AyQ1xt1knkYx+0peoPYzV5NCThIbHddlQC0YIkGQwc9AMua4j8sSum7tg4g3w+N1TIWuhXtnOmdPlH9pizB2CYUb/M/DxP0BM4y35gvmB006/bBO7dkEQrYXh7enyw0fv/C8NbtZDM2Gdn+z7D4uPLxHrAXgyWay6acCJMJSuJjLOIsg73zhrAA0dOD/xp5pOl/kLj5n8ebbYD3QE+gnBCQeYqCboYnOvo+6QfWlfboALgL3sLnOj11o3DO7TEdze8ZBXQEgPTL/kElKsz4Sb11CKm2car1Qhmqe8lZkApcyhiDxGtB+3RVzIfFQvSXFUs/YKS3H6LIqhcLxBvPCSgrdxpsa+O/7/NFFWgDnNJL5KI2bUZ2ZitdkdXkbM6L/jQU3X7TSZd0+H5+CoOMwi4GD/gflZoZV
 LbVrtcN/
 1cQuqfAmI/80eFnS56u6Ki5Smp48XwKaCknhhjeoc5i7j1Xx8g1f8F8Lg2/PsXLaBgZMU/eNw2DDeX2HtBy6+PdvbFlnB0iL0WWVuLfagHUpQh/TZBvMjOb4iDLIoEkgGeq9rSqUsI9JXMPhv1cKLwjEsWrYzAqGt5f4dk6D84yCzUndVK79uFxazIp1ZPvCJXQrmUP8jX5irw9vp5wvUS78ZvX4EYzkKHXsA2o51mKZ7QutlX8o1ydj6XftNwl9/hPeRvw417+KRbidu4+szJ7DBRfQZlkES0OFlo5ZOjMR/66K2jp+Tp2moA3V0omPnJmqiBFzC00yfX+rJkaYqkTTZigd7SvlLgvESySp4XN5kmhGJ7jiBnwm7qVLV2Fxu2Acm0F4eCaq8KnYvbXGa1OvD2MUJ73uJQq9269kWwo+zoh73xFdo/MIkzw+pCebMz5qCtaio0rz4umLahCpHqVxHZJYRbjIaWA3ezkrOPO/feQ/rI7hvPH/BTTSvrdi1aVHP1HWvUG/ox3+c8+qr7HMGWJj88Octp267fzkz23eaY2mulcEgJ1ZdIjjM0L1jlB+hrBwoLc3wOmbj0scTIaJ8dBayqQVagaYTd6U07yR4TgHD2r6Tdby2CPxVOIFsMlA4w+z2vvq2wS0=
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
 Documentation/ABI/testing/sysfs-kernel-kho | 16 ++++++++++++++++
 Documentation/admin-guide/mm/kho.rst       |  3 +++
 kernel/liveupdate/kho_core.c               | 16 ++++++++++++++++
 kernel/liveupdate/kho_internal.h           |  2 ++
 kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
 5 files changed, 53 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index f485c8fd994a..d78f25907efa 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,19 @@ Description:	read only
 		           the walk of its preserved memory map.
 		"failed"   The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. Both are 0 if no handover was
+		passed. If the handover failed while the preserved memory
+		map was being walked, preserved_size counts the memory
+		reserved before the failure, which stays reserved.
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
index 064ad54c8e91..edcaa108e7d3 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -103,6 +103,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -546,6 +548,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
+	kho_in.preserved_pages += 1UL << order;
 
 	return 0;
 }
@@ -1789,6 +1793,18 @@ enum kho_incoming_state kho_in_state(void)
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
index e0eec4260d4d..d3688819e204 100644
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
index 8b9a70f171af..a252b4866c97 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -21,8 +21,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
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
2.56.1


