Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83BAA606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIl3YjEg
Received: by kanga.kvack.org (Postfix)
	id 9F1446B05B7; Sun, 13 Dec 2026 04:40:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C9756B05B8; Sun, 13 Dec 2026 04:40:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 906AD6B05B9; Sun, 13 Dec 2026 04:40:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 71B846B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:40:01 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DB2231C3E88
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:40:00 +0000 (UTC)
X-FDA: 85538463360.06.F95D20D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 46E7E8000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:39:59 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JIl3YjEg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797154799;
	b=6Cy5/8QRb5w3zEjxAcUvdHkiK314SyU6Xqo7rAg73VwFkYOPycveCjX0OkhioTIICZJ6t6
	YyGPq5qbp0srQHcPrBDrS4S8bpTVwlv4Be+P7tJYdFO/uwo/HUVKTJw0mpcgcyE7RNl0aa
	QeyFqZnuZIGIiM6mYl+xBv1EqUkWo8E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797154799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X30M6XtIb+Xzym/YYHNZ5T1sh1sQ9Fc+9fSgO/CoBCI=;
	b=vCcP5HdVkJ3bcwYLGrjPmFaIkU9sZArlh+Q9XR2XtgTtsgdjWsh7x/ElnDYHfgAZvMoA3z
	MAAfirFtdLW4cM6YMEZ3/QLgVW6S1pbeDR7johRYTsgyVRAltIWaHl6FXq/Q1BthiIkU30
	W353Im6JuljazdEM1G/lJzecN0YhMUA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JIl3YjEg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0101A60120;
	Sun, 13 Dec 2026 09:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D951F01569;
	Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154797;
	bh=X30M6XtIb+Xzym/YYHNZ5T1sh1sQ9Fc+9fSgO/CoBCI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JIl3YjEgMa/yGgOLoXgfdd/Al6nU9TtYLnfBk70/GEjumOoAaJbTutbVxrTQwXWQa
	 JI7jHHpi+009h+dKdUEI9pg9zlPEq6ieh+5Z254QWQN/iZYVNftdJDJ7DkvKdk1jVw
	 L141Lo2VJia7rpl8otNY1qsXmSK31xuWZZDW/95xg+mbwteZPPooa0TnmoA3EqoHhO
	 DKpBkcpv1FdQBmuTB7nazWy/4E/XYsC2Q5dwyTgAty+DAMDAKMMbDa9JyMafjrdIvR
	 SOP8LImis+ma7mGqG8wIjQFLmvl0rxwTesqY2mLciL2+/sj3jZ89SMBJYPa9NW6fP7
	 ANLB8Y0X3hgzg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 11:39:49 +0200
Subject: [PATCH 2/2] userfaultfd: move write-protected holes like holes in
 UFFDIO_MOVE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: ppk6rmbbancd6sotypxpcc7sf9iqhroi
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 46E7E8000F
X-HE-Tag: 1797154799-968223
X-HE-Meta: U2FsdGVkX18NUvPH06jd3A6WyZGUqqZalbAoIlDaI6lrX48GdgEf/XDLKXGX+UtlZziXO0KIWBE97DchTvcnLh5r2AIHR9ah0A4mRz5Vjv84xa9YqLHdnv5Pnm27iNKZ0Z3Bz/bn7v63eZLKNt8Fww8t8hHsguTPG79fHHF1/xHHUfQfHGxTydkqZizauTVJ4QEc4S3xrIAhB+QPiIrePxiBnjpPHnKmOK1kiKcFxvxVDb/Da3g+TRs5x53nPs7W3NlznyphSocwB5raUpqvqEog9zbDP716Asy/QNVZKSgdqdHjq6tgKEzdUPH4ezlhx4cChGTCTm6202rzVCJ67FCjmuvKjajKn7gvG7rbWZs5o9M9nAiee1O8Ioh1qp0gw2IJKHiv9ide2oup7wf2gSx7SigjCzncHYW6V2fkWaStIq/gceqy0lLcpc0KGv9pmSMuEm86wjGZXTrdTbaseL4XJteaYKtptVZXE0Ch7rxE09PaHSldjX10Wy0m5tcui61i3FIRkvYLappi8DGQ7bgnvgDkFjbFiX8LZIYFyspWghqeGtBt9QooXrsFgYGVhwyXRtTiawciwGLsJ/kwY44n7yZqLDhPQrnXpQ85Cn52ZwQQMRWj+bPdNdNnCffKOJoEvg+HgnHLHPLRYv2Lk1Ryq1GXit0u9Gf+ewsp/Og7WhkgKdk2n8ph5ZNLHN7Fx1pMczus1eF+cIlSIaHVLgEU4Pm0DfSky7QiK7fx0788h3yd8F4WCXvVQ/vLaK8P8wrLLcjyUPezyCXdBOI6oYiKiLHtEyCx0thKN8+9NFMYiAA/6Xmvmaf9vfBjXWqlhM/gVuRAuAw1aVNeyBFXdeNJ8YRZPNntGwshjoYDHPSso2lofcmxgXYfOG5iD/I8amUIWGC+j+STQyuq219PFhDD0lW3SYOAdpGNktf52mAo0ZH0MjfjixK/EddC0RWnEN1IQlN4NmAo6XYoj8o
 AhBdpmf5
 hIWimwSv4u9VdlLJTFV4IoBVir20iSSfRAtA/D9YmZ2tBZ8DyVOmbICewkpOhUQ1kTea+6sepyWZAbxrUPq64lD6FB8GzsCWr64IDcs95+EJjc21h6Ae5AjO8m/o94eSALsaPCoV9Qy6qgTFBezz/oOatoWRjHXd7dhBOcWab6FCEkw0eIgSFTksyXiHYJ8VLjEcUAqwdgRDIAt4uW6slWXdMGmqw5nm1kkFUq9XxGMPxqgtLXYmMPk0AeFiAclFc5bS9jeop+998CbCPofCayG0ycfO5K/XuC6n7w3swLmPEsV5GqI50tdvBWmJBtt7x7PRKbcvvpHEdI095VQ/eu3OjKjNn4RdIjTZR87n0CjJsfP9QcmCAx8SdZYfPvQzH9y+fj2A3aLR8hY5+rtYviSYLEFP+T3jGTfvaP3iFb2hgR6CfU+E8D4VTHwmBYbraB+xWFrvp5wuceJyOgj8ffY8kWJ25K4QjF18ZiNq4AWUhI83FQJ6XVFcqPw/iw1TX/p1eO/9vZXg12qvgmCGNI3sCp9dKUpwFTaAuGAIGIRx8OwpBCtHrrWcaFgCGMTR0G3ba
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With UFFD_FEATURE_WP_UNPOPULATED, UFFDIO_WRITEPROTECT puts uffd-wp markers
into empty PTEs, and so does PAGEMAP_SCAN with WP_ASYNC.

move_pages_ptes() treats only pte_none() as a hole and fails on any other
non-present entry that is not swap with -EFAULT.

For example, moving a range that was write-protected while partly
unpopulated fails with -EFAULT at the first unpopulated page, even with
UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES.

A uffd-wp marker in an empty PTE has no data to move. Treat it like an
empty PTE: skip it with UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES and fail with
-ENOENT without it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5f33b673-0c7c-4b59-b85e-71d45e428896
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index d445749f97430..2a43d03371d09 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1522,7 +1522,7 @@ static long move_pages_ptes(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd
 	spin_lock(src_ptl);
 	orig_src_pte = ptep_get(src_pte);
 	spin_unlock(src_ptl);
-	if (pte_none(orig_src_pte)) {
+	if (pte_none(orig_src_pte) || pte_is_uffd_wp_marker(orig_src_pte)) {
 		if (!(mode & UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES))
 			ret = -ENOENT;
 		else /* nothing to do to move a hole */

-- 
2.53.0


