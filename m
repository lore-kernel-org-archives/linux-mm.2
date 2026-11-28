Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D370A606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cQIUEDjV
Received: by kanga.kvack.org (Postfix)
	id 2894B6B05B9; Sat, 28 Nov 2026 13:27:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23AAE6B05BA; Sat, 28 Nov 2026 13:27:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B3BC6B05BB; Sat, 28 Nov 2026 13:27:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D599A6B05B9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 65AACA0725
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:45 +0000 (UTC)
X-FDA: 85485361290.13.B26733A
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf03.hostedemail.com (Postfix) with ESMTP id 86E622000F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cQIUEDjV;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890463;
	b=UiIpYmIU+LZEcTxQSa+3Wbi0FNv5qcOTswvyAn7DUxEiHelIVMC7p2ivwV2zdpzXtrkhO8
	TX4yK29spQf4QMZX1JH/p1swvsO0S5xdqLsI5n5+zICvt4qhOg0RO+u8DosalzEogqmrf+
	K7RYmDTbEJ+IXEnZRjNG7U/5gmDkeL8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=;
	b=ExOOyPn2H50CbTmE35/15egPaNs2YTNl8jxeNd6pDe51HMrx/wcaJFj9t93A+o3xnIIJpJ
	AUf8lo9tCOaGrf9BT4rqlkAZuJ7umFrxM/oJwS3zSmibb/MZXoYVpAuG2WMgpAF0wJeIcK
	9Lq+p5Ih1dqaVw1BFqgZuyckRhEY24w=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cQIUEDjV;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.180 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4cc793704so71967527b3.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890463; x=1796495263; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=;
        b=cQIUEDjVfxp859vxmUl1QGzFCq/ZblkfpHg4J22fTF/+/ElNGRpvjLCx11iYMnAf0h
         nkaHdTIWEviiMojwIPLBKmy8LTgBrW3b2jKJ/dZ5qiZKnJ+3PP/xyG24mHIgcc9loICl
         Frp6yANdLSCZCF+GfATs45/26ExFhT5Ce1GQc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890463; x=1796495263;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=;
        b=U9yrf5wpt6dQyRgrIS9VZZqwzvcDs0BnNDz1DskE2jFKBElUzmvdWA/AkNeoTXie6E
         IcSdzB3kpM6+FzeGCTl1MMPm3qwUKu8XB+1v9kudQzIvAxQkwHrpD00EifefBSjnzBJV
         uMsGZ5hIEZyQ1plogAo+e49YGvmN5bZKu5B564FygMr/DKf+s8LIvoCuf6vu0D/dBriz
         HpfWjY6IeY8poWEplprddeIj5NQYKvFGS+cMwT+ftxr4POfSwq2Hn5Kq+mAzbOyeI2Br
         mPWVgfwj46nqvtW9BYFSZdnOIjNvur/0TBam4hOhX0QjPdVfExpTnMVHHzpmIRsU6WIT
         k96w==
X-Forwarded-Encrypted: i=1; AL+hErHp27iSdftgrtR1MjzM5j0cSYbRzMBZWtEiPVKrX4HQkqZ764k+nu/RQA1kIQEwi8rRlB0KSV7Bxw==@kvack.org
X-Gm-Message-State: APuU4Z8W4ys50hU6/iDLPXxLLQsgLnlQSLV1dQNu7I96rhjQsb41oeML
	Shu3kp5eHG2XBwFguXUiCpMFl2VAgJH9XSppddcOiYSZNxgndS7BSFnq3MJPLsd7vq0=
X-Gm-Gg: AZFdTZcyb7Vi2VWU1ys2Otx9CREKQMfNhqOsY4q/v81aC712qaKqFPfghs3Pymj4XzR
	x77NDnv8RA63dmmQ9KpvFFTkttmAdoJEyqdQfCrzTGYaYUVI47s6Rr3ZAzGtYvwqx5aSn6/LgyS
	IVnhU4fQ6iwOeXLVZTzOD7lL9T8dS+FaO4UEx9U1vRgCFesL8209J3qo7IE+TWspzeNOhqRN+sd
	sZdZW86ARXJegXZjRKJHy4ehUSbrjomvJinlHcASx8P57k1Ionvig3ZRdAh68M4cudjOvACvaI8
	FJGcGZjbEpJw3q7q64O/e8iphQ7yPAfbmp/NpdDT0BqyCr5Naxs4DX0brS7ejQ17TWytMPM24rq
	ikmcwoMVIld1jnI0Ho0GiMx/KBkeSJpzq9Ce4FgfkrHL8S8XYbjyptC5oF2/gGaoB71uWHuCj26
	3vijINCm6/+BxsVDk9ILhqLfuxuOMNI5O9VD/EYx8iyEnZnmfV9eSR9c2GqchPKNhUY0Rw5GxIi
	4Pdh/EO/Iz5nVMOqhpXmjuWmNtsGyEuIV8OOmApdpqTtVexBH80myCTJfTwKv1CuKEHQJcuCpFv
	MYYQ/4nhI5xn7xXOsxhxzTbQY2XVuCcy1E53fBq0BpwTTc5LMmwyKXgLHucJNBqmJrsyB6hVHUM
	u8vRFe9R2XbsOECJK2qvvdaUJU112kfKEg0F8x5DPvRHXJVEujoD8g9+abm/JtKkDYqivRF7uCI
	T3BAsoLwLCOIdiB+Upm3vguwQTN3SOJIv6/vfkpPNce+0HteNauzc+HY9RVe12noShtMSMbckPu
	cu0lqNqkFcFAxOOUtQ/7/xta/hXiThp2Rwr6wghCZFV
X-Received: by 2002:a05:690c:6a12:b0:8b0:c673:993c with SMTP id 00721157ae682-8b52042d88amr87827227b3.21.1795890462742;
        Sat, 28 Nov 2026 10:27:42 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm107728577b3.22.2026.11.28.10.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:41 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:40 -0800
Message-ID: <1b0354d4bd39765d151632c0d7ab38bbae96dffa.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 5/7] kho: Report how much handover memory is preserved and
 restored
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 86E622000F
X-Rspam-User:
X-Stat-Signature: nxfi3mfakok49hs8des5gr4agb7nuzrr
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795890463-627136
X-HE-Meta: U2FsdGVkX19+uu4g83Zliqyei44jCqRtW2Kd+k05DPQp7DCNuxATkGx4Ga1YCRxjot3ptTQQgl98ecixSvN1Y7ufsYEU7QVaS8EcvajK93zh43LkW7GiKy3nGx2prZWhY6ZT7WOfiEWBvJQj95/YFlHXQasfCMggCvchAjyLb3MmYC7+ScG+l5Yu1ljSlS+btl9E5/A31s7hyi7VrcqKOU2GvcabUD/9qiJcTYa1b2f8oGz/h499h79jMbQllywSMELE1QSuJCxEvG3amLB7a+w4r6+xrRoB/CMkhhbbj3cJWKsqDt4W7aHmkuSEDUUkOJffYuHNKy/B8au4/FJ3Io0gO705uSTY4bZU45z9qB3J2KRiV7gfxcplfWR5kjxbyZ6J/oM2g48MMGUkVpG7JnlXSP0r8+6GZm5weB1Beov3UZ5Vy9kDfYtLGGokOjqAFrY/kI2iomNVJN52zDBHZrIEt9Iz/YpCPgdn9LPWSXnjX9TjTBLsyTctvWP+3ICs8MimWQ1RQSSbKM33IP66PzLQ/m/mNUdBBE8aEeT+gkMQAgBvRJGjUHSqYPeHLwCBr/51rCCR25/ft7KyVjDE0KP1WScTOQyr5aTg16JFOaIo3z0clezsLb4NCSEo59+ScyzfZKmUHBuMBQ/uFbJa3NKj2QsVZikwkX0Jj17qC+ITI5MhwsxR2NxSd5OkKUAjuBirZ3NIzkBseAR4sT622HqHPLVcFCaVjYUMBG/WF9LUYwdrKm80y+PskN/oXh43PL+gbljnV6JnMR0z8a8IDl7eIFm4gZsTSnnbvuTl1n0PGqpTaPU7XcYYTtX49LF45gogJyVjARLwD9FYBE/ib1OXYLnsoCSxqXwhyfR4JN7zKEOM7vs2YIvOhdBm8M9jGMzwCOFq8RFo3qnwjtQfJA4DhFjdGKA0fPasg3d95cEsPJjwdm0BbAGYfcGeuKNFgzV+lepWzTLeBIpKCqc
 aocidMWX
 yGabfgyy2dNnpYiSZZMlvMitnpcA6r7kVDdo/J+23AjWy1KlYhuxI/3Z3JTBrXZilnN7NXxklOeFJVFuP3oY5Zal+UROZgQ3IgW7iafJuIZuXqdoHPuGMzenXqd/ttXFAwAS856XXw81LGPddhb8cKHS7PTbHaVgxC45By7Yk+0oDbqNTZ81dQ3n3vvnqEVsHT96x8ZPK6k5ARBEvx1gCoTW4a1MJm4LgcOZa7lZ7JP+FFRsHNUIa/BOueLcftVSvOLKe17UHLhMRKg4kMJU2SLnonI1JEHRMVIrx3ALaOSSHkbQAzlsAtQpcoQMFxNzP9ZyfK89BFdo/nNSPXomzJtdikGLw6PhoTGhi8Qj8qpynoOCyibpyUWhVOtdlWp4b910GZl1xd/gTsnYXd0aT9juL8oY11yqQobJGfAUT+f0SwPbOzyEhw4I9QFc34KONO4tBgNA+C0vfiqyKF2pHv9IbxmqfrdnrIpzAH4IABS50ElAJGanDnv4sfwCmHEmVDBvBmrcUeVMchcYJEzaHB4qMPi403tfLrPnQxsJu40Lfp4oyVsEvuNLiWD5IW4C2+yV1hcvXb3tDhfsUz62b2VLaogv1kuwKwiNfaD8yrnTcmyg1fCGs2CccemxNAAIdSmmBbWUaO3CGl3rp1UeEopMTele6TZvRHjyQRxNVIYvKpNAgG15gS0Ps9+nLVDs5mkj+B7lx+29Yqz8=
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
can count both easily. Let's add preserved_size and restored_size, in
bytes, to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho  | 10 ++++++++++
 Documentation/admin-guide/mm/kho.rst        |  3 +++
 kernel/liveupdate/kexec_handover.c          | 15 +++++++++++++++
 kernel/liveupdate/kexec_handover_internal.h |  2 ++
 kernel/liveupdate/kho_sysfs.c               | 16 ++++++++++++++++
 5 files changed, 46 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index 21488e35d1f3..a8251d663ce6 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,13 @@ Description:	read only
 		           the walk of its preserved memory map.
 		"failed"   The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. Both are 0 unless the incoming
+		state is "revived".
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 8810813a5d0a..a12c1398eff2 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -87,6 +87,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index aff96aa401f8..5d9b724ab754 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -103,6 +103,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -545,6 +547,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -636,6 +639,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
+	kho_in.preserved_pages += 1UL << order;
 
 	return 0;
 }
@@ -1746,6 +1750,7 @@ err:
 	kho_in.fdt_phys = 0;
 	kho_in.radix_tree.root = NULL;
 	kho_in.state = KHO_INCOMING_FAILED;
+	kho_in.preserved_pages = 0;
 }
 
 static __init int kho_out_fdt_setup(void)
@@ -1777,6 +1782,16 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+u64 kho_in_preserved_size(void)
+{
+	return (u64)kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+u64 kho_in_restored_size(void)
+{
+	return (u64)atomic_long_read(&kho_in.restored_pages) << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kexec_handover_internal.h b/kernel/liveupdate/kexec_handover_internal.h
index b559f5d43116..9e2d1b0ef753 100644
--- a/kernel/liveupdate/kexec_handover_internal.h
+++ b/kernel/liveupdate/kexec_handover_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+u64 kho_in_preserved_size(void);
+u64 kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 int kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index eb2e4ce72f20..e87a417d9254 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -21,8 +21,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", kho_in_restored_size());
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


