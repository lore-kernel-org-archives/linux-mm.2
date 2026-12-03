Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA3A6606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qWhYk1VD
Received: by kanga.kvack.org (Postfix)
	id F0DC76B05D6; Thu,  3 Dec 2026 10:17:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE5956B05D8; Thu,  3 Dec 2026 10:17:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAC2C6B05D7; Thu,  3 Dec 2026 10:17:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 724946B05D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:36 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 52C5240742
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:35 +0000 (UTC)
X-FDA: 85503026070.12.97DC475
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5707512000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=qWhYk1VD;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311053;
	b=sF85IzR/MstgQE/eaX1eo0csIYbY+pqIjhEDVR43u8JKoNky+jukIu0zFNJ9A3zHGp5Tsu
	UmOKG9TxjmNbvHvjpPB1tjUjcQYbIdYdMouvYBTwBTNvvhkEHDSSK+mfcWWZJe/IIiKvZx
	wFo6MX8ZtlafnWTjK9PRWpTN+fPtKVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JQdxYHJU3lRKsjqt3SrF2L6CjAmdWXzxKlP5g6//Nho=;
	b=Fm0v9ApmMij/72qPu71acc9ibpKfXiOTekh4SR1pyN3qcZ98WAij8QbdEkJPyOmXQ+/yza
	coC+xz9aBl9fyHzRnsK3qw/AwCMmtZFEbx2Nq+7SG0MVAA1zCJwPzep78/hRw2dmC4Tb2f
	rIqc2aAlCU0SzDjmKwnWELElE2Uwl0U=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=qWhYk1VD;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1472152B;
	Thu,  3 Dec 2026 07:17:29 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1B1733F7D8;
	Thu,  3 Dec 2026 07:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311052; bh=lxByEXEgIUq6Oco6GulmplpOsUfF9oHtr9fDnZd6+wU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qWhYk1VD1oYT5LE46udot3Ky+qS7noKTzCRuTl3FLLbL5RCenTRlMumEVQ+5TC9Mf
	 8429lMpkT/kzNHD6HthKbDJrRo28yKhvXOaSvYQTM0bb72Pn1te93m9BZ3ub63r2ed
	 0ojS+iuPtT0kda+l+p/F3M89iXfFbdIrdWJHdonw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 03 Dec 2026 15:17:19 +0000
Subject: [PATCH 3/3] mm: gup: make mmap_lock acquisition in __mm_populate()
 killable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-infinite_mm_populate-v1-3-da5f1bccb3a2@arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
In-Reply-To: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=869; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=lxByEXEgIUq6Oco6GulmplpOsUfF9oHtr9fDnZd6+wU=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrEYgATIEFyLneLn7bvjyn6kddX+Ngiqu+1sDFE
 mbC9uWqFB2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxGIAAAKCRBt1cPRWsUx
 M5lUDACXf5SE3hl8XBAV5TDtiBtr3y4wckzcif+v0RVzugEo4UratNkVLX3bAzIGAFOISHntdR+
 DX9c/TDSzZRLuVD3CbDvKyNj0EyFDHt4zoCcscU8LHJCKKrUHJeQyXPRFi304wSgpc09jvg27pv
 d3jkz2cJlMATEvP3kU2lm6l9iKCocrpx23HDWLAm+bG8DID6idG1DyOfFQBmlzaFNnRB2o4EHEQ
 z/KJPPsk4z0i1bb4XtNnF3mHwe1+Hk/wrju016AmP9G1Rl4RSrq18gIz0bqrVKUv3STcq+gYZR0
 TKfg3L3IotT0yWeYfWmbdAIDKidNUC4njCbCgnTRsbkcLDPY/KgPAV8Sdoxvl5NRx2smhryJyYu
 4aFipMnCM5+MAXORGaxYdUn+VTCE/tsOsy7y+hk1LvcBUbR4TLNZYDvvmWS3HwNxgYjbM/+DB2n
 ZymwwLc70+2YNitxMedlFJOKxyBhkRqdXuzt6+4YxzXo6VD2BeNPW2ERPzjn+Rp0aaXL0=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: x9fkfsjgfy8mjxjhqnjz4pjnjd7pjqmg
X-Rspamd-Queue-Id: 5707512000C
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311053-848854
X-HE-Meta: U2FsdGVkX18DWvO2+LeZaKCCW12GkR3sdG/7wf7ZFOvRby7L2rkw3KX5HybqyWO2pZSj8cOZqKJc7EmfFiiz15tk2GrVaBauPbDUCcTPcPVi5D3CLS5XmE84P+6oaPk9PZEBgJN6H1v1Y4Tdzu1UShmunbZuO3f79vJtGj83HdS/qnyreRoQfYmEnw9IGeqgLiafpnEUd1qfFZhgeiQlgJP4pc4VpitvRXVgUAqznoVpgnOiBnkOBp5SHskrhzQEFdXFMR1rLAmW+62Q1m/e0wHX9LFzH+tiRLOCvmyoVDMTH7Zv5TG4I9htisk2RIp2DRE5YCLqHCBVqIckY68YhH+RUVIxsstoF2rcZwNs3Wd1BebFTB5IliMz5Q2MoIoaJSXR4uoPFyNPuDiUsFj3LZ2gARFkhW8Iyx2cytZtfd7RR8RGDtkocYgXyIagejfkZgkkpevfJHta+p3nI09KBGb0H1aQ0d32KyJ99mCzAnUkNxTljf0Yl+47V37VNOUxpkiZIHzX20CF6ZnhB2iXqkBv+L7lTvg47C8GrQFhLN0XFhFjL7Cse4rSYQbVbATCLq2MPOptZlwL9flFtpCZQ5jis183ytYcJtLaUlMq747v+YDkumembZBywQRNObP11+6L+jfcqtQaWJJLio83fu96D8ulv+ubXomNPstK+oa/yE0TiUBCC+JekEgZHBbKBytVPeierPSF8TxPQ0duBcoTpOFoEAor/OnTXEU1YrSgyxyCPu2ZV6I1vo17abeWByr90VTbCqyYdT61EJ3lSllDAU/2MBl7RwlEQlAoLdr48y0A1FuW5Kvr1GIr00Zms0T60jGNSU0nXcu/mrMUlOP8s+igOtZu/Gs5431MkZRT6+qK7ivTp+VbKsJeMyXJ1ag1m5io3Qx3DA1SiG7Pw4vgkjKtT7bzKzJ4GclmI3NLamccFsf+D+owYhw2LZOpgb6zIHtKoEUp84xKWZz
 hE4V+/hT
 049KKp9cdF/vGeOMxboU51zUrtXeJ6d78+cya02mIu5p12Ws5k7yvhU1EN8wzYDIliyYgW7DLVBhVKwI3gtclxW4W9eKdt2A2Z0gM91ay4wkOB4NhtsXEq3uRIJW/lsbGMVdxKCGRTZi36w+AWzieEgmo+726EviWGWiPWsq1zkMJArYm9O4da16g5zX35IePoPlEmlngZ2tN0uqAb51edJrHcqWbEV02lINgn5OEtbkUClX5pniIEOrEW3LISFy7lM1/u38aHl6taiIS/ZhCm2RAlw0CHmj8e2z6+HLtC+yg7AavnJCJt5urQsQYymlMYhUlegNDLjwbZv02k8YHFXkXVMVuEbuZF4AIvpPBLmKdRdd61TvWsqjD4CqjAoolZa/j3BbNwt7ISRxW53NDtj3zyvJ93gOsEeSnyXz+GrZjM2n7lmLESXhdbI5q+d5ApPmkoMch4gyZ0ewNMTwmblb6cva7fF1T+Z1gzk6m2OFouwInDKUQucen9mtmuAd1R+VdKtlewMyPjbwYQCF7GUexqq6r7nb+uHELxUL1Ajx0I8fPZ7UlOs5fdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mm_populate() uses mmap_read_lock() to acquire mmap_lock.
If the lock is contended, a task waiting here cannot abort
the wait on a fatal signal.

Use mmap_read_lock_killable() and exit the populate loop if lock
acquisition is interrupted.

Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index 4c0d00c37c21..65ce0c5a8e02 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2049,7 +2049,8 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 */
 		if (!locked) {
 			locked = 1;
-			mmap_read_lock(mm);
+			if (mmap_read_lock_killable(mm))
+				return -EINTR;
 			vma = find_vma_intersection(mm, nstart, end);
 		} else if (nstart >= vma->vm_end)
 			vma = find_vma_intersection(mm, vma->vm_end, end);

-- 
2.43.0


