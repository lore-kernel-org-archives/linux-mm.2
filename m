Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D4A560A2630
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p8SIys2F
Received: by kanga.kvack.org (Postfix)
	id 8336B6B05B9; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E6016B05E1; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 610096B05B9; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 338626B05E1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:55 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB0C540231
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:54 +0000 (UTC)
X-FDA: 85541096508.30.E6471DA
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf02.hostedemail.com (Postfix) with ESMTP id EE88980011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:52 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=p8SIys2F;
	spf=pass (imf02.hostedemail.com: domain of 301wfawsKCGoaWcZIdXIVLIOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--souravpanda.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=301wfawsKCGoaWcZIdXIVLIOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217493;
	b=WbLWu8OXSNGG0a7Xi+PbcXerL3OyR+HKB6HoN2ZfSSXPt6kFuAc18B3orpWmd9JTYyPJ53
	Fy3dI5QXdgGzJJSb49JA4YbQpV2UbKa//miqksQji5asqnp+nGhj8pzK/yg6ySXqSH9kfT
	sKGEqggxAtlTQQbOsb9G0LNRXTx3mdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
	b=35gOWNMR1FFcYuJtLo7FBZEhkjMc/4hkLxhiLeAOvvnCRmPEzDQpBO4InC5F1hXWJrMYhA
	HnRGevypsr2BIeO02EliMqPoiWPz1aCmlhoYFXoQ01WtIWgG3qFOZg+ucg05GyEv+wziXV
	TJEAuuSg8871cgycATUCcYsNPVRLGtQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=p8SIys2F;
	spf=pass (imf02.hostedemail.com: domain of 301wfawsKCGoaWcZIdXIVLIOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--souravpanda.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=301wfawsKCGoaWcZIdXIVLIOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a5ad18d0so3131804a34.3
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217492; x=1797822292; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=p8SIys2F6rFOnZqKd3vHkZ6lSZEnxTeykBWdb/kyMrdbNhirr0Gf2SIRv7ruqH5/lp
         yW5L+cs9EZ1gXB2iLYMjMXMDWbrtN6sUMlOEFMbfeo6iqic+8PD7CqDfdUj6Zb0BeOKO
         e3AOQ+y/AtWWYmDepk1pdzHaP+orlmjPm+yoFrf3DaB6K0yXEdRu5Y62nZ1NCaHtkQLw
         ua7Bqvm1DGmw8YpagsnQJIkYql2Hh7mcW5Y38cQHgLpD27m9Ee0FNDg6ITpr/ibxr5zG
         BR85av9orR7DeQGuUkF5ycElWfExF+0zcdKqKFHN3nIkA9bKWUtZmhKPBw+jVtwrtb/l
         YzNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217492; x=1797822292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=cq+mR73nl9KV1Jw+20Q6PdDCs9kuoHx7IrH34meTl0iADW0DZ3/Xs+ZZy0d6MRhwjn
         sCp4hR5rAwjiYiOZQESwlttITQz+h13CeVxe43J8bLaTVIKU6ohS4crcd+pDqr4iBKJs
         vzlyBrMJk29R7uwYKhpE0o5807zHM8bvSW8n3esUazUNY5ZJrd/f2qJ7rA1kTVS5E88K
         ehn1FasqbE7gZ3pATjqkpWW9ySmpx64ZEa+sHPEioFxGSKyPqfv27pitXa3n0crcJ0Ek
         GMN99j5GYxngjcclrbCSK1+1LKi8xMrWKwtBVLy79MnEbyJcfU9oiA/kMPDEmOasEQ/D
         /h5w==
X-Forwarded-Encrypted: i=1; AL+hErGM+0WLplqG04J985SujIYZF3w09chjujKYIIiJpxWAHKUYU/B6ltETiEAC6YxIG4kaPWvuglEHLw==@kvack.org
X-Gm-Message-State: APuU4Z8q6e523NXF2ndRVKc4b/by/cYIIQ7NmGXV9M77ZkZMgGdXYtWR
	5126hYM+yiCEU0iE19j2DuswsDTxK27YWdhuaXICTWYVwd2SrdDqOiY5tTER/lgATHLiEvukxP4
	pRDaoWMZ5Iu2LmGtufpE5SdwydQ==
X-Received: from jabgn16.prod.google.com ([2002:a05:6638:2c10:b0:620:1b60:b872])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c84:b0:70b:af3d:2b4d with SMTP id 006d021491bc7-71c5fc15ff8mr5665179eaf.22.1797217491846;
 Sun, 13 Dec 2026 19:04:51 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:42 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-2-souravpanda@google.com>
Subject: [PATCH 1/7] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EE88980011
X-Rspam-User:
X-Stat-Signature: ioh4j3ti8uwumm9jeyp1zb95hut3jss7
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217492-254180
X-HE-Meta: U2FsdGVkX18ySyEYcBuw4TdKzLVDEbgESpQ1NQvcQjl5rs3Un+tZN3gHzUPTDeT7+Fz3HKPUVrDBTOYG5/G25v1CpWZ0Cg05NvYXRtSYaPkWXoC+Y4oUclfjhg6kRe3t3trMCyotr1tws51Zzndx48G7X7GKFMfrXj9Hd+khKVrkwskm/4g3yfN/kqz9Up3Sig8/YeZT4jUSVFpHt1V3MNcFGOWDKPfhcp9lm6X/3RKTBt3mJUdiaIZydROHaYTC9Rh1jvsMAsMEsibTo0o7S7Sbru7SVXPxEBHofCQRLGYCXHB7zWDRiokheAXl/lzkUAfjCHTvNVBcGeUgAolsHKhWoFz3e1fa4M/lhdyc4dykDDLv2xwAg07nVs/+keFwn99rKcCYJBtCdKaw1TxS9/e600YRDNmUPzx9QfH6f19iCkzVdybaxK3VE1ykNmppNzwKDM1s5sPjY/KHNsIu9YmNlpWNqyEkyShhcbCBSeuCVWXcYcY5lkHtmU0vEKujQqUcwFUEjQYpcgor01z6Z58+dhgOYdmc05jyFkbPXceC6/h1Z/+dkq5hZi0LWJQCeSlWjRNRjZol3Z8bHbPFauweMtrvsQ6smC0TXUsk44ULmVGcR1N3pPmAE+LwgOTx+ow1LWReUceJA0GLBPKmUowdaTcj9fkvBCif1QcBDpTFZPC004VCzntUoPgdYsfZm59TIHRsrTuAwyAhC3Wy95+ttRi3pnECv7xqNHpeKexRur1mOGo9J1XGzjUDLdH2KhMG3MTi6pDAsX9daOspBN2VSg41zMrjZxQ0WD2O++GxpkYr8w/RDnFoZdEv3aVviBSPfyd58s4Q1Kuu+WOWsbN9SuGhhwKqUAW0e8n3tDe07DsHstbvwL/2MjdsuGyN9k9Zbg9roEvTaabypXG1xXATgAhse6LydV71dg1JDnQsQfprTVGCBElECdasShWxqf+vXmpzn/AwAyBDI8x
 JIJ7tmca
 xsYDGXRhuTMM1JKycNbn8/PYOtwuvKd3MWPjXgd9iRcanmEhzwUv3mdm+PlYrFsjCLUhpsRF3Eps11thQqYo0M2cSZTJNnDulfeSkU0C/dtkjtg1MGB7NipD3rGykfyWprRvEJ2kec8meBOTZL6LrtLQ1aY3LoTNpuEEf9gzbnIKJpN79PjmQt5WDUr4nl4Lze+0qJzSdV56AVk4aB532qoTP6/oblNr7o5I5dm/tkqOhyr73APUFSUQ06kLg9fCJhmHbx3rPJnRknlHxr0G6ZdX/ZGEKovOcAVo/UjrOIwprP2C/0PhHvgebh6tn1fGrcVvxqzTMxKSiEPAr24VA8bvh0RdfetastQuDcBSlDmH564xOjnfQnBN1m7yT5PcyVosonTcx4Fe7A3DQsiOMv9TKF/3NR1f1vPg3ewc/wxkYYxjDFfh+hAod0u6jRycsSfTtBlKGANJvTD+UAW7UqnSjahzPpubMaK/lrjsbTPMe7QovQ4FYV0a0Z9o6u5SChKXr7rxOwf7mnSg1kQ0KtjWBYQE7x55Gv6fMaw20lgnDVkLSnKNnTp+HgrtoemD11jBEJKWJtE22cGfbgAe8cuvPB+mMWYmwINYW0nsDCCX47SqLTPfuFwyN16xI5DHESXZUj/owkuiAUComlOu/koDSmkABM0IkRwhVFw4gRA8Hk5mj7aHXF5V7wjxoAVvrxmdFg+yU7ZXFPm5NasXNwKeYVuNqww9eoLZ24gcyWrsEs0B+AFJO9x8BSpAzhIdga/bNSLi3bzlA8dqy/dLmU4n9GnXXNcU3rUopkIg8ZsrbO7DkS2gORBhykkpbExoLx0s8ew+/IweGTcTqY5OMX4Jfiniuwfl3Nm0xbvIncGjgTVjkHrGfyKb0bk//Iw27ojIA6pmKf8SFUjDyPu9bGsDFzbGdQb5j60w5NGqJjrEWHhU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


