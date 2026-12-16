Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4721606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVyXIRsz
Received: by kanga.kvack.org (Postfix)
	id A52456B05C2; Wed, 16 Dec 2026 13:12:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A03F96B05C4; Wed, 16 Dec 2026 13:12:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F11D6B05C6; Wed, 16 Dec 2026 13:12:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 640EC6B05C2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:12:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9FCCE140A7C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:11:59 +0000 (UTC)
X-FDA: 85550639958.02.019FC96
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf14.hostedemail.com (Postfix) with ESMTP id D40B710001B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PVyXIRsz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797444718;
	b=CyyHpQQVlZV6Mn+K9bXevEZtxl7zKq88YkVC4Us7Gb/CX6ktzBSlZqK3ROhuphXoB8Mkt4
	Qo+okuUyUFqN1sH5yomvbSTLWqE3lVVgSAi+MgSO7ogPuLCpGfA8WOHdNc8wXAUwH9nLNl
	qzVX7qVlOK3g4QQcxFHcB/VKrDD3m8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797444718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
	b=QC5IB9QEOO6tNODUY37LIWnORjahgzcI8OKW5hhdPDOzEwB9yW4W11wljDBGaLNkpG4INQ
	KRLRkEFQCG/gcbzGNw4EFk0YInIkX5BuuCh15MXNKzkNi6qUcWQSiUalEhsxbsBFRnWTOJ
	s9TwCuckZ+HtHxFvImVzQrgDSYOiT/w=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PVyXIRsz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd69954c755so1659587a12.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444717; x=1798049517; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=PVyXIRszWmhYACyTRDlFXJQNu6SYf1ZSfyRhgOZnQvy49P+y0k0WtTVrUi552AanFX
         7uqKQwmv/lEwoSY/YebGH2mT6cXFZL1s/wfbUrsf0VrBMGNTngn9pT7Zg3tAEBmvpNzV
         5qQUsYucdA6PNrwKHASvt15w6YVhKt9vYuJd3RrUtiC0hvY7Ez/2e+DLeLwv7NqUzq59
         fNpjM8S0rHCWGWcMMXJt7T+/q7rt3ajoYgY5hhrCV4iLbkA8hw27wCoDPORYG4dfdCvk
         mXzQ6NiyEIQYpOEIHGWPjcGPvppn1bZki70vQKHojQB24d9uatbtKbzLaS0U06tKka5+
         cMqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444717; x=1798049517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=xiJ/WYwu3EhgVPanfpu8VFF+A+3cQkRbYz8HZxqPEaf/AaBkznWytS8Pd2acl0I7JS
         LQlC8830nmLbjCgp7LjPsjBQ+L/NVEHs+DrviEz63smlYsZmqOh1LZUqoDjxM4rkA+Lj
         d2gc0x5hF8mi5z2N0xJDSDsYESuWE3ana0JRF3TFpIB07KI8fGlUSZlcEApHccm30Y49
         fbE+y9icHAvx3dOmP/C2Dg3w3hysIV66yQUSvBnomjYqHlcC/ML3mYDp21aZ2D9uZFqv
         elA+fkfd8ELh2YP8BNex7sCnEvwY3TTnsE7ulUVSnbWbEiLA2vN6gxRnhiVwrqzGsx+D
         6aaw==
X-Forwarded-Encrypted: i=1; AL+hErG3scV+2wgt3DkiZSEXP3WW2z2Ea6P+veZj4IK7+/sQl90xR+HAPb7C6V3h4Y60PPRGgC0DF5kSFA==@kvack.org
X-Gm-Message-State: AB4q+uHDduII52Q+wd0p5HFYswF1VztGS6VqMsFkN+mSANgTghhXq5RH
	6qy2JUNAtdv8tFCGCvzU1gBD7ILdsEchSNLKTOExjedAF4V9jz9u7Ce2
X-Gm-Gg: AZFdTZeC4xxkX69XLiPzZw+YMZ6DrAJCvpgzooD38s8PSWfBUokXYuI2KIW1FIwdH0E
	Cuan66UNYGRx2EX6nKeq4nharkNIhGEMDYx5reObM9bTRSgu/057A//7vZqCxcHpWdOzMsrXdKH
	bw5NyhAQPLTBN0rJjb/fe0pVluKo8UQL7vUHh3P+1a3ugGwJERyBqkK3cjMomVkQhWoklcRftXM
	Y42OTskj7HbVfCjWuHs9pGaYL99HbzEtKX+TZRziw+Z0nySOQt+Aq67xcw+4aQ99HpZGWtL8msO
	S7chrsPoH8Fx8jIT/Rij3VbsFoZpLyDvpVAUWfphORGI+a+JlQEJrK4P26lwazEubpYn6/v+YOj
	zNFrOBOiJFg2OMLb7cA3aVCQ8qythCVRsbsaQsoX40xmZvJaqgqI+EfYEq9JL4UbG0BC5mzHv/x
	eVEztZC5IzGCqDLyrdZFcBT7+TLcueFy0Yu3wtlXZegxiZqmrBI60CadwzePYC6PKpBiKMF2LfF
	JM/JCcPzFMBEvPLqxu2QaxVZILWHqMBgzDVfXc0Uau5s3xK7iADcT2OEkCKnapp6T1Z8VeEwVrR
	SzpHigyoVWrRXZy/IO4TR3D082WKyjM0TRisFvt47Mqf+G/I
X-Received: by 2002:a17:90b:1c07:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b94c96d77bmr2798874a91.21.1797444716492;
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25cd::3c4:16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm11611360a91.13.2026.12.16.10.11.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Date: Thu, 17 Dec 2026 02:11:36 +0800
Message-ID: <20261216181137.9736-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D40B710001B
X-Stat-Signature: jhgm839izkcot4z5igni3y1uyaa7yarz
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797444717-350932
X-HE-Meta: U2FsdGVkX19CTDeYaS141xqo83xQ/uz2tWTBVeOrPVjAWiTIO9egWCQftIi2enYH04qhhox3c6fFshOgahkgz69UmMzE3H1GLqZJdpQsg3BoQ5KC+PVBkp/lVHBhLrZEg66qUIkoA7raJnqTDynCHremxKEUxfi/eCGyByW3xKeD7Or2WKBJ/Ta1PmZFbh6mHd+8TM74fum4jQ7GGMISTu2fSQwCtYqdZIyDlbeqHa9Q2/EfAxhXUG4o47DX4XTfiikSWj7F5meutxFCloIf/ZDekYV9cJ4w1jJiSu3qXj19xgMXqtl5i0MBjrb67L01PFuoqR0TrExbjNz2JGrTdAz+JRHkPayh0y92lgHIC0O/dPpwk49WQqwRwMb3bewf87qhkwBs4aCYbbeH/BjW1SDm7p6KY7Z69NxNfOad5W+QN6Peae0OdyD0pLTK6eGoX8A5zXKgkxhEBTz6z4SAFO+MSIXdhcdzpUTEWbrI9nLaGE7QCoo32nAl+CYGBo/JSKstHLwUdNfdXBNZsj88MYTPDUK8a2hiRDkX7dV1BZ9bewrvncai5Rnjw7wdjc3RVrEg9sDAAneJMNkmBGdixG38l6T6WKEZ0jcUMDRExjnuOdiDIkgdBN4DNPiKA3HWJp4lqR8E/+Mb/k0oubGPUMdslwwQedgXTHa5HwewTC6yqa+gjFFgzlC+FylPYIlrKrMeK2OFbMnu6OzRKWe4Cd0oG7wXizkAgxmBQNXlfTMGGC7umWNLsnYRlRDN4yCTiuLf6MK1Yp5mu4R1Pz7MMYjRCnClYlyhve/8FCbwaSXgljWhy9EcBo6gOQ801OiY37U+vW/2Ar1lmweBBE9VZ1SyhqCUF+90i2s5tR7wXswz6DKvJGWwS5S+ORPon7YAU896ONJhIK9ro6EYvnjZ4KKq6JHd7Mtql8bcjAMXkAkbFfS5JaUfRoQovgCQk/weDu3SvEWbwMGLQHh+rID
 nZKYxhe7
 YoygRJ6r+99XUw63IWgcwDxHroylRI77QVBJA9euGihT7YdUwtNiNwfUJjecqRiQrE4Lj9uNZzVNDP62M4q9bbQzESqPd0HTzmpV0yG6Zu4TIIZpvRsfnYv4mwQNDFAk4MMdT2VP/5b/8XJvCDwkda0i2kFT8laB5KQWSSNck5RGNxJ1jLo0Jp8Nx5pIuzFz06ObzjrP9UUnIAe26dUhOhQRaUUipZJbewR+MblnOP1XRAtOnd3x8PZ8OqZ864vX8lVPFgKxdzypIG1Un7CdsPrkkJr/03hT04lXeB16+S48U7QBHRKE2IPqF2RWEMNTDyNzb05fgMeXTwsVDE1UVkjkS07Pl1t8+tBnN8BMQEeMQiM2DWj/AbVe4MSp5N6b+mYsa9WxxO6AfrdDzc+4UUTuICmGaUXZOs/qFai0C8sWMsHlin4FbbIWzDJ9cXpo5mO0vOOBUbFFQmI1XHX3NHf3gAXjqlsFrAlZ9HrKru67PYjOQkyHQIzLkP8Quz6Tqwa7hHJANFbAbZtpjFfFR81XC4nr2uCa4nigr2zReLNPp7pSo+78Dktk60YUifQbnpgD9p6YuGm2srwV1GQxrPhFdBqp9yIMez0dQdrcZPzcovWVtgnco1ZqzITew5Xjud5PAjRDkYNQB8NOOtaSGcAoBojn+p0PwYwHqSBcBFJRj87CICS7GGiKYg8XItN8IZqQSyB296GKSSjMU4/xPEXuAPoEnvN0V/YT9jiuCaCXAarJSBCd/QuDyFOGL+IPDN1BERqly6nsbclYd6+IQ3qP3RWrz98wmkbfOgoUjzQ0hDuWnIPn9PJRTHhFZNJKyEJHxPDPWIcxnXS44JghlH0gyLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
checking that its caller may write to them. udmabuf and a writable
IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
checks that the file is open for writing, and iommufd ignores the write
seals.

Treat every pin as a write and apply the checks of a new shared writable
mapping: EACCES if the file is not open for reading and writing or is
append-only, EPERM if it is sealed against writing. i_mmap_writable
stays raised for the duration of the call, so F_SEAL_WRITE cannot be
added before the folios are pinned. After that, memfd_add_seals() sees
the pins.

udmabuf exports a dma-buf that its importers may write, and already
refuses write-sealed memfds. For iommufd, a read-only
IOMMU_IOAS_MAP_FILE of a file that is not open for writing, is
append-only or is write-sealed now fails too.

memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
its own references to hand the contents to the next kernel and never
writes through them.

Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
there, where Jason Gunthorpe asked for the check to live in
memfd_pin_folios(). David Hildenbrand and Christian König asked for
every pin to count as a write.

The udmabuf case was found with the AI coding assistant Claude, which
was also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Suggested-by: Christian König <christian.koenig@amd.com>
Cc: stable@vger.kernel.org # 6.11.x
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v3:
- no flag: every pin is checked as a write, so udmabuf, iommufd and
  include/linux/mm.h are unchanged (Christian, David)
- EACCES for an append-only file (Sashiko) and, as in do_mmap(), for a
  file not open for reading
- argument checks run first (Sashiko)
- v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Jason, this means a read-only IOMMU_IOAS_MAP_FILE fails for a file that
is not open for writing, is append-only or is write-sealed. QEMU's
iommufd backend maps every shared, fd-backed RAM block with
IOMMU_IOAS_MAP_FILE, readable only for read-only sections, so a guest
with memory-backend-file,share=on,readonly=on on tmpfs or hugetlbfs
would fail to map its devices. If that has to keep working, I'll bring
back v2's flag.

Based on next-20261211 and tested in QEMU. The udmabuf and iommufd
selftests give the same results with and without the patch: udmabuf
passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
236 tests, every file mapping test among them, and fails 5
(area_auto_iova in four variants and reserved_overflow).

I have more tests, which I can send privately. udmabuf refuses a file
not open for reading, a file not open for writing and an append-only
memfd with EACCES. iommufd refuses a read-only file with EACCES and a
file sealed with F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM, and
F_SEAL_WRITE fails with EBUSY while a mapping pins the file. All pass
with the patch. Without it, the udmabuf cases and the read-only iommufd
case fail.

The check runs at pin time, so on an IOAS without a domain
IOMMU_IOAS_MAP_FILE still succeeds for a read-only file, and the error
comes when a domain is attached. An error from the ioctl itself would
need a separate check in iommufd.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different fix there.

 mm/gup.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..6b920da 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
+/*
+ * Applies the access and seal checks of a new shared writable mapping of
+ * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot be
+ * added until the caller lowers it with mapping_unmap_writable(). After that,
+ * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
+	    IS_APPEND(file_inode(memfd)))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
@@ -3620,6 +3638,11 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * The folios are pinned for writing, so the rules of a new shared writable
+ * mapping apply: the call fails with -EACCES if @memfd is not open for reading
+ * and writing or is append-only, and with -EPERM if it is sealed against
+ * writing.
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
@@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3746,10 +3773,12 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	} while (ret == -EAGAIN);
 
 	memalloc_pin_restore(flags);
+	mapping_unmap_writable(memfd->f_mapping);
 	return ret ? ret : nr_folios;
 err:
 	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+	mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1


