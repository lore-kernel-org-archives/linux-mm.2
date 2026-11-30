Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDF4F606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gb7APW44
Received: by kanga.kvack.org (Postfix)
	id C04B66B05B1; Sun, 29 Nov 2026 20:24:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDC606B05B2; Sun, 29 Nov 2026 20:24:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A54F36B05B3; Sun, 29 Nov 2026 20:24:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65B386B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:24:01 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 955F8C095D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:00 +0000 (UTC)
X-FDA: 85490039040.13.B3C4E4F
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by imf17.hostedemail.com (Postfix) with ESMTP id D9E044000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:23:58 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gb7APW44;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3LdAMawsKCGAQMSP8TN8LB8EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--souravpanda.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3LdAMawsKCGAQMSP8TN8LB8EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796001839;
	b=UPna+iiCRoqYuSmbzNz5cn0ajXvtSsPmuvA2R9R3UhV0TGz7lPyAyE8RNin5g9ux27+aZp
	fX8QL+wMNFehElM+ai568nPUTQOxCy56h+loBMYJ7dTjGuS8BYXaR+uhgSzydzr8WSOjQY
	dX33neLjEfJLXJpLnR8AG1KbG5k5KSw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
	b=uIo3yJIv7HlMjWblQW9TR0Shz3XaiX+74Iu7B6374tbxn7gNRo8ECKZzTNh0RGqK7egrhr
	ilm1vHjGQrH8QHNnI0B/QKYGkTwZUAdO+An8PbukNDN5kdyZS7w8qB1tQUDuJbfQ+48zpd
	3y9br/ZuekHr8HdENpIA/2/DtJty3b4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gb7APW44;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3LdAMawsKCGAQMSP8TN8LB8EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--souravpanda.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=3LdAMawsKCGAQMSP8TN8LB8EMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--souravpanda.bounces.google.com
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso9052174a12.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001837; x=1796606637; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=gb7APW44TPCe3QxYdqcQgvT7KtHI4l1XebowVE0NN4CcU0t6g43r3Dp6aizmfGzeue
         pstmBKnV3GC3aQPOiv+GWp6eCaRVVI70sV5r9T+6wv4rD5Q+NCoZ0u/djqrt0OiL7c+J
         lzqyeAxWGL4K9d6XephkNBN6fXSbs7FA1owVUtUgMQYnhG4yLSqDt+Se/Qsl//VQ5Yaa
         AwKMeymgGHN/OFMJ70IF0VyJgx7tBB0gdl3NUJbmD8gda2UN4gBU8fHsDXjl9fW9SaVk
         Wa/nBzhf4tvfgAo52NgH5Hma9rf7x9Nv/mfszum6K0Qwts+j1LXNuF4a3vEaxPZRELgs
         +OqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001837; x=1796606637;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=X7P0hVuWCijZjwfQbNrLpDq/gy0MvTNED6ndzYay64CSC56mqlXNWIJixGscce0kt6
         C8442BLKqFMSnN8sDOBcQ08AiXGqZAm9TWxi0jyyOyiuMvIe1Q72/CJQIpzOSZzZhbvy
         h09/citjWut8Xw0Tva3JbZS/n+EjCUkCpx73nZ9PYJy37kA5vkBD6eWPVb3f29p9EBiK
         MSdBEKd4Nx7dUSOPp21uZlAuTadiG6F+pWMoygnnU6kJWP1MsfZHQNEiJv7ZdVDb1rku
         1xrpPwFyPyAwWY3Ci7Bi6LKJbtCuN8eurDmbkkUWW6E7ywNYJ37LfbLds2XkNatSsE2h
         KVSQ==
X-Forwarded-Encrypted: i=1; AL+hErGgPQeEWsFtwljAChlN/9kykheHbMXrUYiR8sdqJsEfaI79LDXH2g+M7el4po/Nh+gsd1PhPkCRTA==@kvack.org
X-Gm-Message-State: APuU4Z/OIILo7tCgm0SWnkTzfcVHimGO51CBQuWHqSiQA8hGkemCLnwa
	YLX+jyLALPYFREAHUU4EpI5DSwEPIBBi3K6GS+XW9AhZO8PFjCd3RDw8lWGv1+3V1H48nAbVhqM
	bANkQXbbsnf6NjjlQmtQYX75XlA==
X-Received: from pjzt15.prod.google.com ([2002:a17:90b:58f:b0:3b4:2ee8:7fa7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr29702469a91.23.1796001837275;
 Sun, 29 Nov 2026 17:23:57 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:50 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-2-souravpanda@google.com>
Subject: [RFC PATCH 1/5] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Stat-Signature: pyjjsjrbq83cqubqu9m8prdpnxz5fhz7
X-Rspamd-Queue-Id: D9E044000D
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796001838-375994
X-HE-Meta: U2FsdGVkX19T673Uy/2OfUTYB5fHluWSf0Mf5EF0BttXfpIMVdFYLaNXbRGX6DKRb3UkBKH0LGrDgfsSUzHXhu1nv2GttY+GMuEPZ3HmJDVp7dj9tunjKff21r6wZPOjHgHNESF28VE1zS/GiGfxvIsj7G1gvh1ofjjDxfV08R80OHCKFIWjLPw7SRvzCQ0MrWliFtUXO7Pj9bBI88zG2AyororbIs5GWsD/2vuCLRMmIBk9iyzghNY8h2MTiRZEtUOYckCFA7iuhSCvDdWpu91rkZgkk+fi0LFcAdvU8FB9QPpF12ilcCjxZJALl+Zp6f9W/6831Z+l37DLpUs9lqvTZQ3RwP2vlkUhTy6JkPz3LneokP4FPNlq46eQjdnPmOM7lx0BD5sJQ/GFGVEtBvj154U7StD3CgnsdpK/VTjij/lqUKRArjnbK3TFukbKUL9GvC8OBN7XT+wg3melvTRrGDCiLYB24sFWuQc4ePNlEYB4rbfBf73JubsXSUCo7vXCbxM8SPAcNLISlOvBeJMtly8S7NhXVZCSr4I3QKb4IY5RnkAR8m1fgkifrVbxTARk/ljQ5uIVrmIZF9M3IDWngW9oM8EV23qY8JfLVBPN5fcz2LrU6rjHwVeuR3lsZTy3GeSouZjiINGUjVmVX4hqEUZAFvqknYmvJT0cczQlWUTDE1VA3QpelYzU2ekS3rmFSf8f/T19OWxBaGUNfxrMCPvA+jC9eRzKbKDMEef+GE19poxSUxUOQ91hegpuBsZ0+wD7AO5QdKxk/cBpdgkkQ/AfGP4UjtuKvIe996T+oafwk4nMm0i/SBFYYtesjCSeDt/qQ4VPnVOXxFkvrFfUfRqdKQa00iK4jtClrl8PqgmUuy2PZxDuLZJN9aUKxWgrUZcMkOR4ofINrQn9+bVMCVd5+rlMRp5BbZMKAzmkEIZaqNY8Z0pGGboTF3z57d/rphMOO326VzpDyK0
 OR2IkUmc
 gJKChUE1IRc+Mm6sNKNZYff1zbmkQmWT5ke6Kno5WbL7xy522eDSZIOfJAvHaLwz/7xI2ABZEo+lJLLJD1DqATvwpz9Q2IPo5V3OvdTqqrfIkTIf0Booiwvm0pmArJiQRvNuAPqGxsPQupWSKo/nmApuxqzVnoNNardoLfbORvJTZaV5x8lcgdbCF9a32kKzmUI1A0nhldDy2gsJsYaz/54J87BgYu7i5MFZV7DywfEI5SgV0ET9BDkCNPFhr1TkTWBEdsyqUD2mzHIsacCFLcH6/yW2c1ruPcmaEWdFJV+b15eweTTG5R5gr/jEKLZP5XSxCy0P2uRzj9iMRjeb5J1U/0vGPvClcU1hfqjgnvcgp+RMJ/5k02SxgbXZ9nzMkGGLM4cZAMFgA9a2BVs9IB5FEF/CwO6TiD4EOnItPiPVuR+HujW7GzGPQpQTQhz0nwadmpk4PtPc4ip0Tf/9meHYZOGilyzieYO71kpa6Y8PfJd0wo01Tv+HgPfFbBUgHpTv59fxl3W2rYJYoZOErHSnd6pjf5wg8zkjpFAV2UvG2bV5eWISs9gB7J+hI/jFiESEnB5+wzzO77eEWs9L5fOeDMlbwf3EaFbrIN9YDWa61wpXBr03029jskYEHn9APQMiuDVFEzhhB4HAkwUgD1sbUCbhsOnIGagDXSHXGJdTtEQzSKQQVdkab9xP6LXkA9k+h5IzhlMVu0iW0dmuw1sFzzHrQRl7egmv5byarlHnBYiR7XwblPTsmtCsIEYPR8hQkJ9iGHdoi+O8tidibNXrEM70m+j7Fh1MSeqBwZD5P/UQiY6SV8LJhXklimMF3k17VPA8nb+d0976N38YDksiOdCjVDRcpQfiae7ERyiYQqfZLCT+a2Yo12Iwi88Em5jA+pBskVKVKHMSERx7MwWaMiqyGAp5uNdjRcr6/tw9h4csNNc4IC5UvtA==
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
2.56.1.839.g22a8290db9-goog


