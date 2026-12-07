Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED7CF606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=HnpktOtx
Received: by kanga.kvack.org (Postfix)
	id 027476B00EF; Mon,  7 Dec 2026 12:15:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F19D06B05B1; Mon,  7 Dec 2026 12:15:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E09046B05B4; Mon,  7 Dec 2026 12:15:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A6A346B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:15:33 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 31F97C09DE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:15:33 +0000 (UTC)
X-FDA: 85517838546.11.7C3321A
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf22.hostedemail.com (Postfix) with ESMTP id 61D80C0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:15:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=cs.unc.edu header.s=google header.b=HnpktOtx;
	spf=pass (imf22.hostedemail.com: domain of hengyul@cs.unc.edu designates 209.85.222.177 as permitted sender) smtp.mailfrom=hengyul@cs.unc.edu;
	dmarc=pass (policy=quarantine) header.from=cs.unc.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663731;
	b=gP4JTnIFpGlhBmAUfQQRSLl7TDCVVcICZef+Na9OlWE+Zi1c6e/bPoR7Y8y8K5DZAtiymh
	z1FFwLpykavf4VmtKDovFN857vvG/I0qtAWtNxOMjRaxK3wq19zK8CycGY/W37vWL/wAB1
	5uAr7VakFisRretG/z5YPXSzC1t7ZD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663731;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
	b=L57G9bY5a/1rjusudEDaTMBQ/H//jMEfjHys5FZau8lT6AxM8LWu/Ztu9ZzwPN80rB26Sd
	xhM/7nBWkVFo7qEctJ7WxzXbOB+nv1baQhVjiBXfYa2ihNeu+QaIFXERWk2uohbu6N3pbp
	GWRh1wQxEjR1jf+MQFz3nWUmYpc/Luo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=cs.unc.edu header.s=google header.b=HnpktOtx;
	spf=pass (imf22.hostedemail.com: domain of hengyul@cs.unc.edu designates 209.85.222.177 as permitted sender) smtp.mailfrom=hengyul@cs.unc.edu;
	dmarc=pass (policy=quarantine) header.from=cs.unc.edu
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961b68685so319925285a.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796663730; x=1797268530; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
        b=HnpktOtxvpmEzltOcD1GqBKmxb1cPFYd4oQJz3wP2LgsUcoQYT8TxKez3duS6hJQxD
         J0UnMWh/o09I/vIwzIphX7aGtPzzHqQoR9wF3aPjfCdn++9KZ/J92JUxQ2oI3e9Swaf7
         jETXnyFBTwmnkL9AeJC1J1qT0jfbeIu7vM82Ah58KEBY6g82k27ID+UL0ZRMcnTkjExF
         QociZAPl/CZQOfGXIVSYSSzy3wXaxW5iiq1QW6NDra+pDQsWDyU0LpPsBZX0FNYbyTlH
         GUr65tDcl66gBO1Raml8bJZ78eyA+Lqb6dnEA/kiT04ZgrfRjic8uYdMRkWMy7f0hEBs
         HLTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663730; x=1797268530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
        b=ewBrfGsBVLebbJrSAck/mdwe1BLS08tHWLhmzh/1QNqqXbqUmWpA6sQDoLaVdBWGu+
         /Ed5IzgQkIPmlaOaUPtRCibkxo/iubBoxZKW9q4F3rAneWLv3EPkQG9af9EhPB3MnvPh
         66DKubjn+IBebkvGF+9iHV2leEi+bY/ssqHdQ1z2344uY2gk0zqRIgQkV5R9bFf0L4f3
         TthOumfzl+N/rfaKD0CrvYKCx4WC/VV4EeL4znc1vvXyz5C2uELO1/bbeEImcmg3in/O
         77y5c6zawyE5WuoWhx8sPgwnaaQzEAwwghn1dMFtFnFLl0k/iM/KNJsSchOSh2HvLeKa
         LF+A==
X-Forwarded-Encrypted: i=1; AL+hErH2fX8RK7Y3sL0dNy7/0IzkXdKrR8TomokDL1vSeQ7LdfUqzNf6gaTyqFcXlBC+TuUZRSLI+TpEQw==@kvack.org
X-Gm-Message-State: APuU4Z+l41qUH4lrI17RWSb6brEV/rgQXKJeqEL8ZNQpwimfJtMDT0Gw
	v+1KAMVz49zLmpbIUJqktpdNcikXB2FQlcAg0a4V3uWf27I7AxXaLu2qs43t2e+jMg==
X-Gm-Gg: AZFdTZcCK9ny/lPciaOjVMohCkrCAtAnzJQz/UXDQz/BCzWIVQWAuiQJeMMfaPZSjAi
	CqstzEi1x2iz+7ImAVNkKMrkKW4ZHgIOokBA0gpIZ6eXq2Tjbi0qEninsf3lbMOb4jjawKR1Qi9
	5P3Yed+YMcqHMAemqmGy2uOBzyknom/fQ4FGQ1YfuK5AHtDJVeLffWZ21oq5JmP35ASSMm13q8o
	H6t8KFm38DnnNKiqgajIGxyLxAZDjY81VTmMtHnQ8oFpP3xWBURZliloc8Al8jV9oAUEC4q192r
	aQCu1w2kcWLbuuOe3CfEttVMBsAq0fARQd1f48Y0Dg+BPuvRroRG0WLbx6tQxQgjqjcbVRbkl68
	dDojn54qSF9DjuxIp18QPhp0ugAKlKy19lXhJngFIrJBGm8aSKb5ZF7fZ3EIwPPU5INRyz4IQUY
	wxTngaWt+A48nDgAyAD4finSPyDOKRDNfhRnHKF/ODyoN7fJJhNoCxezeAhl11K9QzeOeuU09xU
	5GD8oeoerJX2ViM67zG5K7bd4/l56KAycJJL8ZGBXCRi0NkqSsigs2uxiIu4PNmQtt8O2qoD2X/
	6RrfbxIvLz7TWXDaoCTOsPJp97wwD+O9W/WXdLxAVSPAo477HCz1nHfGEzsywK2EI8z0r9V+FQ=
	=
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr1532042785a.60.1796663730446;
        Mon, 07 Dec 2026 09:15:30 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38b794sm970028985a.6.2026.12.07.09.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:15:30 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/gup: fault in ranges that start at address 0
Date: Mon,  7 Dec 2026 12:15:26 -0500
Message-ID: <20261207171526.1621748-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 61D80C0009
X-Stat-Signature: 75kz1xjy3gm337g3cyw5nqpe6ydpmk4y
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796663731-266262
X-HE-Meta: U2FsdGVkX1/eiUyC9RGN+FJR3/VVHDIxo5QxXaZivxebc7/ZNqQkW03LVDiol1GxuOxFNyraNBhdvDylsDEpGtUrd3dU4NUxQtSVxG/69UEvxgoj0f1Zc1J+jL526iIFean5QGC9LCg2QrCgFUllTEofBlEGJ1/T1EFnS4H0MTDmbAsgW7zcWkZQF8tLS1chRGHjpuwm3QIu3kY68eapD5Fb3G4IEtOan6+x1ZZcAB6T62/Aj1bBbs8G9nvTAPALj9VPn/SSMJLcRKK295XED2FMrRiPaE60avBSmmuXw6yQM+3z61CNXtJ+koiviC9RgjLmnixRpiyCDMwK+qioFzLT/Cf0mlL+tfVULlyWg6wRAgKsU6lcw31qORGsqbMO5+duC5aegpBXFKc6s6wkhWt5rbR2w90c7ctRwugJISO5D0abuyycJKYqhai/z4aOZlzeBzKOTnzUs7DuCMuEKiZnBaMZPfcY1ML02Od6Mm4Kp3Vw/uKKUYdUibamiQzn8m8vRRsRn5DWIGoRLSJVMGHBBh7dY9lyB3QPv93KAMJVKpshF8p8z26ZVAEuy18tEPLPSavwzQ9jQeoVJpuDP5q4Suqggg1q8rPmOWvolqEExMBwXrHu2uW/a7vnVnxSrDk5dDJsAeIbIwpe2I/M5eJGD6zn5qP2Djv0iMZU1uM6n9jVZDRt/1vrM48iT5c/2TDhvh93n33bB6ROP1Mk0cmvf2ZStjxmUpumEL87IYfSVo0GVHBUAwg+hJKvCGPzegc+nH4JNPxTgmn6LPI6efjNQ11TjIN/3oGSA43tjipUlSoz/xSijHBTsF2t/ooYETZZFhdNsqS97G8rq5benvqWYmbTHcLe1+YMgpm8A3h61qWXVnwaMzxV9uMgTZ3gfTpT3GaSJoi18hl4UYohcm9e2THGXaeVrkRgqc7OeA33/jPfm2XhHVvtHIFyGWDlrSi33H2bnMifd5q9sDY
 b/hB6O15
 AjKpy0TRZqubUGRK1PMFdCIPRYWJ9CPu7OrYAwzWvZ38sVnX75TwD6Hv+14ENqZ7dtOJCrIPRvNMprgd5OBNIv5HJbT7tl4/Hcl/LvDtVjZ7KsrOeYV7Zzmc4GoHR4vnL0+BBnEedAVrc9GMGoeF2xpXb9CyEmXvrd/GD5CSPauGtRmfP7RcrsfrQgWtErlYtX9I2TAORS+pbBNgXDn08dnlnr+zokXL9fFq7AMayIsVWcVq6/vf7uP7Q1PIZb1Q5AStjGYoPK4+r8GXomEupvT7xX1C4/rhJ7ki39ghARudwSM/ovD5irxV3RoDuHEKTQQfSOE0MsPFnkRUeTIoldvP8ahGrjteIkqY9yiekoPcPtg7PaXrogxHWzBcejxAtvZNkImO9fQx8UXCvh14hXT89QQnQdTTZmmrwlEKMdVfwmW2xneSoQYj2GxRRB10GIikYnQRYFlwvnjXJFKEjSBNLXSzxx+9UTnu2NODZIHH9GkhjQPF4tFWLf3pPxynLHNJqDakPiWu+6U4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
functions") made the loops of fault_in_readable(), fault_in_writeable()
and fault_in_safe_writeable() stop when the current address is 0, to
detect an overflow.

However, the loops then do not run at all for a range that starts at
address 0, and the functions report that nothing was faulted in. As of
now, a write() from a buffer at address 0 fails with EFAULT when the
page is mapped but not present yet. Mapping address 0 is uncommon today,
and usually only root can do it, because of vm.mmap_min_addr.

The issue can be reproduced with this program, run as root:

    #include <fcntl.h>
    #include <stdio.h>
    #include <sys/mman.h>
    #include <unistd.h>

    int main(void)
    {
            int fd = open("file", O_WRONLY | O_CREAT, 0644);

            mmap(NULL, 4096, PROT_READ | PROT_WRITE,
                 MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
            printf("%zd\n", write(fd, NULL, 7));
            return 0;
    }

Before commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
functions"), the result is:

    7

After that commit, the result is:

    -1

With this patch, the result is the same as before that commit.

This patch computes the page-aligned end of the range first, 0 if the
range reaches the top of the address space, and runs the loops until the
current address reaches it, like before that commit.

Fixes: a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx() functions")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
v2:
- Compute the end of the range before the loops instead of stopping at
  address 0, and drop the old comments (David Hildenbrand).
- Say that mapping address 0 is uncommon and usually needs root
  (David Hildenbrand).
- Drop Cc stable.

v1: https://lore.kernel.org/all/20261125173202.3636133-1-hengyul@cs.unc.edu/

 mm/gup.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8..f9af6034248f 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2075,16 +2075,20 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 size_t fault_in_writeable(char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 
 	if (unlikely(size == 0))
 		return 0;
 	if (!user_write_access_begin(uaddr, size))
 		return size;
 
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		unsafe_put_user(0, (char __user *)cur, out);
 out:
 	user_write_access_end();
@@ -2144,17 +2148,21 @@ EXPORT_SYMBOL(fault_in_subpage_writeable);
 size_t fault_in_safe_writeable(const char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 	struct mm_struct *mm = current->mm;
 	bool unlocked = false;
 
 	if (unlikely(size == 0))
 		return 0;
 
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
 	mmap_read_lock(mm);
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		if (fixup_user_fault(mm, cur, FAULT_FLAG_WRITE, &unlocked))
 			break;
 	mmap_read_unlock(mm);
@@ -2176,8 +2184,7 @@ EXPORT_SYMBOL(fault_in_safe_writeable);
 size_t fault_in_readable(const char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 	volatile char c;
 
 	if (unlikely(size == 0))
@@ -2185,8 +2192,13 @@ size_t fault_in_readable(const char __user *uaddr, size_t size)
 	if (!user_read_access_begin(uaddr, size))
 		return size;
 
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		unsafe_get_user(c, (const char __user *)cur, out);
 out:
 	user_read_access_end();

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0


