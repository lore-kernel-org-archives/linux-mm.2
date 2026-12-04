Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8701F606A683
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=HY9QAS1i
Received: by kanga.kvack.org (Postfix)
	id 93EFB6B05B2; Fri,  4 Dec 2026 08:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8EFDF6B05B4; Fri,  4 Dec 2026 08:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806996B05B7; Fri,  4 Dec 2026 08:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5000E6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:19:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CDF85A7EFE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:19:24 +0000 (UTC)
X-FDA: 85506357048.22.D5E339A
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0FC3F80011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:19:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=HY9QAS1i;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf02.hostedemail.com: domain of fm-456497-2026120413191889fb367c9e00020703-tQ87fy@rts-flowmailer.siemens.com designates 185.136.64.226 as permitted sender) smtp.mailfrom=fm-456497-2026120413191889fb367c9e00020703-tQ87fy@rts-flowmailer.siemens.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390363;
	b=LrnbKnkJ/5jSykOf4aYqRNjtsSw6wTBFBDRqsr59B2SQk6rDGaGKXUUwVS8B1n4/wvz/4w
	MCHR03LCR4f6GwP+y5R7XN1eQSnwi4Vv94PpC8VSxSWr7CxdM0x6SbKRJReTK5BuN+FRw6
	txxbGBjUVHKWQvJfs9JVoueSkE8Bc7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=WziirEfr0yiy5L1h9KYJSO1TYieoX36/mQO7qmwA+I0=;
	b=sVp0sp0zFGWN3Qfo1axmvbvX/RhXF+PcWFi+y1pSXB+h1iDWNRQkvIxZOmJ8Xs8DsbY/I9
	yWPIn+5TnLe5E//30Bfwat5A4akFWzmmQRONZ42sM6POaBYfo9Qa43N7qloGWZyNhJowJW
	TFMUnC0fU3chv3PtVOAII9DqT2g9Yi8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=siemens.com header.s=fm1 header.b=HY9QAS1i;
	dmarc=pass (policy=reject) header.from=siemens.com;
	spf=pass (imf02.hostedemail.com: domain of fm-456497-2026120413191889fb367c9e00020703-tQ87fy@rts-flowmailer.siemens.com designates 185.136.64.226 as permitted sender) smtp.mailfrom=fm-456497-2026120413191889fb367c9e00020703-tQ87fy@rts-flowmailer.siemens.com
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 2026120413191889fb367c9e00020703
        for <linux-mm@kvack.org>;
        Fri, 04 Dec 2026 14:19:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=WziirEfr0yiy5L1h9KYJSO1TYieoX36/mQO7qmwA+I0=;
 b=HY9QAS1iYJcaFyG+SzUoZSnXQEVhxaM18aaBh4uKH9Yz77FmGLGKQrLa+fPffz5fzNJvyT
 3ooV7H2M3k4vkho6P6e9LC5CBZrCVMN88GU0CVAHieoiTLSDOJg4TXCOqrp74UtrYp+s3Bcp
 KHRGZl+IMfdgH6lp1XPxPWeK8CoN0E7RZq+HhQXLrNdvy20ZZnodvXWsmhfU+RzSmGbCatpu
 c2g0scIj6DrUvTpr9Rmkr2JbiqaIQGNG+q7QVd2tTrxf2VzMeb8ruA5aTl7Mg9qRpPGWnaI4
 xjz9Nrn0jN7lhcXRHFVBJlqdeQovbGBKSYfZCmUE4rVKOlqJF5HNoEGg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Li Zhe <lizhe.67@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [PATCH 6.1.y] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Fri,  4 Dec 2026 14:19:06 +0100
Message-ID: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bm6dn7yzamjpikbnit7rcgocoiggengq
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FC3F80011
X-HE-Tag: 1796390362-885694
X-HE-Meta: U2FsdGVkX1+pKw0edFGFH5NuGLU6yP6KbWKhqgk7dTxQ4KStGh2ETcdUMZg/JoqDMWQygKFJB6FpqYXPB8dO/N6ZNcXJvA/DzAuidmxOzYhtQJvBr0m3RyGkvO5cWSD+0gKihSxZqB2xzDrqOO83788PmaJdKKrmTic5K6KFaYLwtFlwwss7uK7z0/J0EvO8S0rWXn6ozUgdFCgSh2zKHkGkkt51yn0A880adkm6pTWGB6r5DGS0Q7Aiv+q2OW267PTq8hY+D3o3QErtpWAJJLbv0DSlh2Rxn24rMTQ2X+E9jXFFyUUEv2jWIE7O13VgsNdwTYwI5t/M7Q3dFFD9fNDp+PU3fW9aTbLlj1xx7qpC+6DKaLUqzvdWAEmJnjnCsZe6wK9i0lgWBurIZk9N1d9KnHM4IO5pVYf26qWcA0cdvCOjukX09JrkgAa8c53WMKmnhWcrJJEG7iN8tW6cSYiE59robkAo1u9lGfagA317oPCm5e1KiHca8bjvcIVHqkH2v2T5AyzchVI15OSW+bCW82V5xPSSy1AJRRVV2fJC2OPLhZWObJ5okw8X2wVZykVK3qJWUmV+BMlfE1Obnq/+wnkJhlReVu50VedMf2m1ofxEzGbeGy0RFMPOIwd40skhk5jCf8M41ThYN1WX91kNUVuc5p4tU1SOffEyqLA6/GRK0AiZOx8kueHQUUqhh3Pc1tEWz5FN43RHSn1opQ6Cc7mL4E52d3FTUvP8UIo9AaEWnOAp/xb8whSJxFR89eXaj+C9cw6mwvmpEOz3ltwP6jSOaV/tckKL31mYDjd+xdfe0lc2rHNCw3gcNRGltbu8IRfOqlxBQYGJ805S7Y117zAuJngovmiJk0vXpmJjug0YV5V6y42gBmWrMzJNv1ZCxxCZ/1NtiSg6YaxkbrLFnKAe6h4gkMQ9Ea+VrCBsROkq/NM44tSBiJdPyw7OdnCL3zQ5WULJHImEGat
 gaHlVSxN
 pTs4hKzWQ3D3EQWut1MhfHx73jo+OmUXnkythhnAwOZW4zVU2ExSvrNh6LWPCDvHe1a79PbjGrLURnK8Hg5oE7/4zCns38hSThFbnvvp3UN1WvAl2JwpQo2GXb6zFcrXXF0l78THPMwdDxn/ioZlZ2FjF17rR0Vb+nZZ7IAAf5L599HU27XecZYF/GLkTlJatYX9dgq4lcSzZxC5SOAW3pT2Pe1HiseJcLlrthni9oHE95NTaFxRR3O+TIKVUkQ0A8qday/SNekZVVphDCJfi3vY6E5tuVFSeaX7vDZjQ1XKPSOfuKUH+r3TFFg4YCqIa1JePEz5B1L22+zTnhXANuBN1i/yFvI8PdYC57/aZafw3dUQRcxCwEpoWvS4oe75q2PHO8OEz+46KI/nF53iG5cUYdjM0+6lMzwacTGDGpnKm2Ajeb8Uogd8L1P5kN/GK0zZCaZKcLoaprW7BOW41rCC6tGR78J6hPxT5M4rx2y18L9rMkVH8RNhTsZ0kDzpEBrU2kqjLMsZZ6u917Xgx3f1SUMZoYBC2fgKWHu2j4dZL9KPOgkYYvSDOD49DqH1T0N0RbtlOmgurfEBgbFS8Mg8KGuJEUrCPCZ+MXvhJcds/KuzkNVyfVPdHF4PvVGT8aD/DG/3KR5jqiAYkM35I9tmtUNQ62fJFydxWLWQ43A3xjx3NcjYUUJkMtbamNfm1TSEtcvGPhSIoPqG4CbIevTk71dla7SG37NsaxD5yoapxcaV3M3KTPyzCfeSRA7gljVz1QPl9XNPZP8JAtfTHIGg47g+QwGhrgZs4dfQRPPJpZXtsTKc9ryn8c9vkQwwQmfF3v7CmQJUvwMJMwtYg+10yq3K21BYkfGMA0J4wcGOHM/3gN3Lnx3Cdgk9qLvlluDE15teksCnzPUFSH7SxuXk51noCRYhPgFulNYGSBdDxTeWgTa+qaOLyt87YDwIhNxRjsqBht0lvgLnXS84bTENKCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

This is a stable-only fix for a 6.1.y build failure, mainline is not
affected.

When backporting upstream commit 92daa8652f88 ("mm/hugetlb: fix mremap
deadlock when PMD sharing is possible") to 6.1.y as 02e932981359, the
MMU notifier calls were moved into the __unmap_hugepage_range() wrapper.
The wrapper's local 'mm' is only passed to mmu_notifier_range_init(),
which without CONFIG_MMU_NOTIFIER is a macro discarding all arguments
except range, start and end. This breaks -Werror builds:

  mm/hugetlb.c: In function '__unmap_hugepage_range':
  mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
         struct mm_struct *mm = vma->vm_mm;
                           ^~

Turn the !CONFIG_MMU_NOTIFIER mmu_notifier_range_init() and
mmu_notifier_range_init_owner() into static inline functions with the
same prototypes as in the CONFIG_MMU_NOTIFIER=y case, so that all
arguments are consumed and type-checked. No change in generated code.

Fixes: 02e932981359 ("mm/hugetlb: fix mremap deadlock when PMD sharing is possible")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

Upstream 92daa8652f88 has no such variable, so there is nothing to
backport; the same conversion has been proposed for mainline as a
cleanup [1]. As mainline builds are not affected, it will carry neither
Fixes: nor Cc: stable there [2], and it would not apply to 6.1.y anyway,
because 6.1.y still has the vma argument removed upstream by commit
7d4a8be0c4b2 ("mm/mmu_notifier: remove unused
mmu_notifier_range_update_to_read_only export").

Build-tested on top of v6.1.193 with x86_64 defconfig,
CONFIG_MMU_NOTIFIER=n and -Werror, compiling all callers of
mmu_notifier_range_init{,_owner}(); the disassembly of these objects is
identical to v6.1.193. Build-tested for aarch64 as well.

[1] https://lore.kernel.org/all/20261203154538.1660381-1-alexander.sverdlin@siemens.com/
[2] https://lore.kernel.org/all/e088d36a-c052-4c8b-8070-8e7d938c3e79@kernel.org/

 include/linux/mmu_notifier.h | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index e4ca5dd63bdd0..5e939b293b359 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -667,11 +667,21 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,vma,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, vma, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct vm_area_struct *vma, struct mm_struct *mm,
+		unsigned long start, unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct vm_area_struct *vma, struct mm_struct *mm,
+		unsigned long start, unsigned long end, void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1


