Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 214C6606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asikUSKh
Received: by kanga.kvack.org (Postfix)
	id D573E6B05C7; Mon, 21 Dec 2026 21:52:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2E726B05C8; Mon, 21 Dec 2026 21:52:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C44BF6B05C9; Mon, 21 Dec 2026 21:52:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 91CE66B05C7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:52:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0E60FA9B47
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:10 +0000 (UTC)
X-FDA: 85570094820.17.E03578F
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id 31042180010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:52:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=asikUSKh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907928;
	b=fXdQENS3T+A4/e+YC/YMw5qwK2C7hUKt/Mm9UbxWKSB5+w5D0td1NvUI1IiHWC1O2Gxpco
	+W3ldlwSOCfDxm+77dwMq9JKu48R9fGBOtNzeHjnOvLThlDWIgyPLjOjazkFLryc4FpLuO
	0UajmylHHHTSKDEwrJ5Q6lhsrSzL4Ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
	b=sY9VN2Yhy8YsZ6qvPereH1T0icY7NeM5ZpesW0bk/j1L9j9BIzLSsx8fl6mpjtDyMUSpsY
	mZZcJbCfkUbLrACP/bq82fGSJj28JFv0ovS6V8yN5VCYm5cKCdFwD0j4xWti1jGRgm0Bi8
	zQYe1sIDGseEQIT8ATGziNGTFiX+F2M=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=asikUSKh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso222088b3a.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907927; x=1798512727; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=asikUSKhufybQGESyUJPVuOBrxFSYURZCRcOjwNC74N3sSQy+mffU7mt32rwRQ/oYW
         4WbHFSPj+AFAIV58o+aRh91mPmWkk9NC3XbtX25TR6yVCiWp95Q9U+AFYWVnK8dUdX5i
         l8TmmEiwW9h9dNyhe7V+s6h8/04JLHrUa9nUkrUuwzvu5Lf7chexGs13NQaII9UtN2Dk
         9tzz1Pp3AgWq1hVM/Za6U85wMACEzQorvA7Crj9p4fcbzTTG/naJ98rJSrxJNOkHYQFt
         PjGOfuunbyRk7HjYhS0TbhgL3AODAZbRrKeWRarzr2rNvL9DPNTPtF/tFWHzB3sOZQNu
         IBSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907927; x=1798512727;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=WQjYBD8RL+OhLsA0C28TFLz6iKyQSGcxapScryT+gC4L5wcQci2AxdJVjwq2SaIWJA
         nikKxDpDCOgeJ3leFvROIqf3pPGZ6oaH5zlRfc7lyefFr0Yvuf/xm189IZKlSBSg5N9D
         pOL44RJ09GgoTsBdU89p4CxYPRTlxbec9eLc1a7Mv70tdv9l8HjFZkVSAcvPhGyo66Ca
         S9dXCOF9454KaWsIG9Oebjf1CnY2vBJUngQny7p+fcVQLzhnUzUxvwiw2Okm2ZXnt2aJ
         0fMcCUemK3fU0hiyJIUVF/dfYdfJhFY+wQkdaem9YcXuHZ9tdPdMe30Hhw+WkXiGUqiH
         ZGIw==
X-Gm-Message-State: AB4q+uHipZQK8haskWfJlzno1NCyFCPRCtfiEgr+5maa9JFY8aUBNGqZ
	ZzQSwlN4e0+F+HHFdi85ab+a+78HUW8wdy5vfLbJ4NkOhP2dUoBMD3XfGdMRLvILzjU=
X-Gm-Gg: AZFdTZfRvq9T9vTBBFSJ2mKZM+vF2ojIzYIAo+modT0QsHgjuQGmFczEFeDYY7RR4ww
	Jwk5H3AU3RQh79VpBskSwnzRd3t1WIvywo5L44jeKCZUbYSlH4VjrdlBl+imbN6P7xAZqbaE2AV
	fiSPzGxIwuKAcFUMDTAea8SktOM+pHvxhsIV1yIhqnU1RdQbpfOyK1ddSmk0u+wApe9x+MTgp9k
	4A9eyjYt7mI7dGSCyC0wJ7VlwBUNFEy1PyzRnHr2Ds0PP8EP8Y5VkjVshloTqxpBPe0JUOd63JX
	fPDZzXxycTp2Z8sgC28TzVynurQt+MRn3t0hoFx8ajS2VTSrwjppQAMzQSPfvoc/voMlOK8Iu+z
	65hRPwI5g2mVmZmQzhI3LdajX3uq5kcO0uH5X8oA47lu9QDpoXvTM1l7kxnVkz1lQ5iJ0V31+02
	KQOD00clw78DVNwXkrSO2KliAyWFlJg/rupCu4h1ccPV570d8kLciJiUnwidGI3AMdyAZeN/WGh
	b5aKgktr+H6pDSL3lYu3ycGya7YfZ7x8JeDaqCLSnRtIRwB3jJiakn53/k4Ha28uBvA+eDPrqpI
	p7zK0sJXoSDUo71lm9Ss9xA8vei8An1IiXZQRxT3TtmFl4rVzsk7AVKEnljyKjJNT8f3LT1Vut0
	7VYs96cM=
X-Received: by 2002:a05:6a00:2303:b0:8e2:80ca:5334 with SMTP id d2e1a72fcca58-8f274e1e1e6mr417797b3a.26.1797907926914;
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 10/15] mm/swap: avoid direct reclaim when populating swap cluster metadata
Date: Tue, 22 Dec 2026 10:50:50 +0800
Message-ID: <20261222102026.16f384397572-11-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 31042180010
X-Stat-Signature: fmqebxqniij348xa7fzek4439x13nosm
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797907928-282634
X-HE-Meta: U2FsdGVkX1/6a9Lj5z8XTm9dOsXldoNaTZ81SaTE5dLmluARMuzD0Fpbb7U4wNaVqcml/ambYiJKqMS+JIDq2Wb6nuOmZ6sFxvym5RA+9mVCCMIiwBRv2LHteF7CPDzOsnBj2uWoDNh0jFwQwDGqUBh41PKDnD13yi+Tqhct8YbfAbOjUod7LVMDl/6swtT8aoq2+qZWfcECQmGQnwTNzA1D8mRL4nbbfYzwBe0YtPJCbez0MWkeA/NHQSx/+y8XJkA4QIqX9cLNCcsM3srR7whDKJv6o9qykMI414r1egX1uxvJ3VFjb2e5osVu5iXrbacE/nttM0JzS+1OUQYCMPO1ARCi1DM93aRsxjFpiXm/dwbI+Pb+qRb35T2pFAvN0ghd+GtSjgPDQgp/SeNDM2RHwdReAFT3kXXKVHXjiMaiJyUgcTngKNpPZBFU65MHedSFhaaGXcpiU2MZ3b1NdSsU4ckyBXn3KnC6kdwHc4i9b1GRSBnQxP2+7lKSU2oYT3mosbnQIYldZMPXLbpBR+0HLza7pZawLs2Icn0I3hfiGYbzdrvs/UIswWRxR4pgNVhMB9wZQPAEw1uMa0FwWA2YezFuvuyE57VTJYoPX7zIa+Z8GvYdY2lXrwPyAMHJ18HY67MpcdnEKxvHRxkRM28F3jaPOYdzie8yemCnEfXNLynfrpWYIKIQmg3UdDuoFlwPsjgvHdR4NsP44HDhLGJwz3Ljw2ACTMYp4PNtASUVlC0B8e4aIB6sjkw4bxwgFCkQAcWjeHoH521eTDwNZySjKXgUU0nNIVoJhcW3D7GjyEB2FPkK2WXlH2oyparn1xP9iXTS1P6F67JnDSExWCXL+OmtGD9WhW2LN9mWQqHhFgOCaiveYJJ/BO5ius6BquBnkBQpxY1NEjcRgUleD+nrx9+SYNK4o1p/pyx/+wwy1Uot90eFwyMU2nj248qTihyO/yVUbx4W0pf6MIx
 iVL2sT8k
 yBrKef8bu/OPnm8RuRT2BDxyV1dBRp3Lo3vmiO4kjDptMfzVhpnY4lDZSV6yo2nvbZfTcTXdJJ0rcf9H5SFkJzRS+oMxaCZzNhofbGBWylxT5cGqLbn+gpFx0CLRCk5SId3/rplzrkp2W/eker2oQD1nu6miTzlRtBDpFR3CLtOu5Lqv4DXVwuTU8iiXG5+6N18nr8RzUKdBkaJryfYjDRkjF7Af9k9xXpdniXfmxYJg+DvyvtwnFv0x3TWVCEBxDKotETc6EiLC9+65GpWm6TjmJd6MffQyndJQsskc/Q8TQ8pcPmTcJMgio05kb+S9CG8Qrm4PcV6VH3G3kAg7sAeln8+Q5m/ibV84Ij6jBnLHx+GiWfRmuVvdda33Mnlqg+WS2oywgh2KINfCCeCzfooTYy7uS6lrtu886VSMi+DUQbGa/TgBLgD6r09xlCdaUAFANKQ0VkNLkZUHED6f/3H211GWh0xyM0iCWPSvqG6w5uEZev6Lc4GkukFiUh2LgoXqYq4xgENMX+qFBH36Gwh5wl0nJqhb7uFZ7Q+/B5nA9/RJl2UdEsuKmsxMUIKVe4Ku/xtfK6uuisug3zB9Ao4HTjxJj8VQiEGJQNz32V7lAlO4FaWevHigB6cEHK8FBtpoewrwm2+oNoaR3JEbOr8H9XKyfmWqrGUR2ZFIFeOOUhgRSqdIhKsh9kIsAkgVBb2ICJpWNa93TJCBjrsBrh15c71IvraH5HNeKyZipVQoCKmE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Swap cluster population is entered from swap allocation and may itself
need memory for slot metadata. Its fallback drops the device and cluster
locks before allocating with GFP_KERNEL, which can reenter swap
allocation through direct reclaim.

Make this allocation boundary explicitly non-reclaiming so callers can
retain outer synchronization without a recursive swap allocation.
Clear __GFP_DIRECT_RECLAIM from the fallback request while retaining
__GFP_HIGH and __GFP_NOMEMALLOC. The retry can still wake kswapd, but
fails without direct reclaim when memory is unavailable.

This can make metadata allocation fail earlier under memory pressure.
Keep the existing isolated-cluster rollback and restrict this request
without adding a task-wide PF_MEMALLOC scope.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4eb0adc6522e..ea378222cc11 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -589,13 +589,15 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 }
 
 /*
- * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * Allocate swap table for one cluster. Attempt allocation under the locks
+ * first, then retry with the locks dropped without entering direct reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
 			 struct swap_cluster_info *ci)
 {
+	const gfp_t gfp = (GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALLOC) &
+		~__GFP_DIRECT_RECLAIM;
 	int ret;
 
 	/*
@@ -613,9 +615,11 @@ swap_cluster_populate(struct swap_info_struct *si,
 		return ci;
 
 	/*
-	 * Try a sleep allocation. Each isolated free cluster may cause
-	 * a sleep allocation, but there is a limited number of them, so
-	 * the potential recursive allocation is limited.
+	 * Drop the device and cluster locks before retrying. Metadata allocation
+	 * must not recurse into swap allocation through direct reclaim: callers
+	 * can retain outer synchronization across cluster population. Restrict
+	 * this request instead of granting the task PF_MEMALLOC, which could
+	 * give allocator hooks and failure cleanup reserve access.
 	 */
 	spin_unlock(&ci->lock);
 	if (si->flags & SWP_SOLIDSTATE)
@@ -623,8 +627,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 	else
 		spin_unlock(&si->global_cluster->lock);
 
-	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
-					     GFP_KERNEL, false);
+	ret = swap_cluster_alloc_table(si, ci, gfp, false);
 
 	/*
 	 * Back to atomic context. We might have migrated to a new CPU with a
@@ -3159,9 +3162,8 @@ static int swap_device_disable(struct address_space *mapping,
 		return err;
 
 	/*
-	 * The swap allocator doesn't take swapon_rwsem. Looping through every
-	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
-	 * the updated flag and that no allocation remains in flight.
+	 * Drain cluster-lock users after clearing SWP_WRITEOK, so swapoff
+	 * does not race with operations that started before the transition.
 	 */
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);


