Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE82D606A680
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2LX8WBp7
Received: by kanga.kvack.org (Postfix)
	id F410A6B05B6; Mon, 21 Dec 2026 22:17:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F18996B05B7; Mon, 21 Dec 2026 22:17:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E56296B05B8; Mon, 21 Dec 2026 22:17:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B4F6D6B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2996F1601A4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:11 +0000 (UTC)
X-FDA: 85570157862.29.A54FF3A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8EFF940010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=2LX8WBp7;
	spf=pass (imf11.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909429;
	b=6o1Hv+3wWbKVlTjwNzwiyS/nX2GlDok6hHV7190quUaEv8tZMLs0A6+wMthVUr2QBgDfX4
	pLH6Qz3Q4qZpXua9bWClHmTtOC9CmWoZzH0pJEiL4XqVgaXRDMvDdXTqmHBR0dz8Cw/fAo
	YSU8xsWe+mF3IvK1O8i/fYBKsTTA2Uo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DyysWAUWCPvzh02egTfvM09ktYZC/rGEhnbG8M3aFdo=;
	b=vcPn1/ock5aue5DuOb7sgv3x3yeacqr1YhwXDrrgNOMrnYeHFxCSjtLXcU0ijxpYE0wiUj
	Gv8ng98ZNefFE6rvbPPUC7PAwnkaAshoyPfVkPOWsD2srUjFwaOsU9p+sCBeudvmVfZ71k
	E6SD7vD+/tsQVM7LpBkaQblqz8ECj3A=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=2LX8WBp7;
	spf=pass (imf11.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DyysWAUWCPvzh02egTfvM09ktYZC/rGEhnbG8M3aFdo=; b=2LX8WBp7RK4hD6lTHpp/NXaUI6
	oDFdXx0VcbPwuWVVmzPBxzUBQT+KV21TS9gyiGv7nu2gI13P5507HfeORMxU5p9rMwtCD6Vq0MDy1
	j5CC3LqgCsYdN1JX62Szw7fCpgjVpVTLoWvR3yV82RkzIn53hD+XELAx6b/Fr8ZFpBsE3ysnjHnB0
	Drs1lIQmbabhcdOQX0469lWFAL+4fixFZgB0Eu6w98RzUC9Z0Fom47fO+MTxfYuZRqEaOI7iKcrTn
	dQP8puAOLuaWV301oyV8Tp8LTjZWAJ7GXRXzTG/GX/3AnhpiPXrmOYDDG0OKPo9EGPzEvl2Yr3lge
	WGWtpCaw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNA-00000009YKX-20Ne;
	Tue, 22 Dec 2026 03:17:08 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 06/45] maple_tree: rescan node when mas_empty_area() resumes from low slots
Date: Mon, 21 Dec 2026 22:15:58 -0500
Message-ID: <20261222031645.121343-7-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8EFF940010
X-Rspam-User:
X-Stat-Signature: o98igp6ytz3p4gq1hb47anwegg65rfjt
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909429-382484
X-HE-Meta: U2FsdGVkX18Ric7aOG4o//7T6bVTKNbgx6nNEBj4sXvfqqVgcixJoA9vGCaaIjxTA/S7+E3i0Ec5xYKsKhYUaCbcpUjOrsPkJVQM24GyiH4kVzRd22peDpCs4nY10c6OeJzv1na/Y1UE9/2Yg0cvQ53dkmncN16H59rBdxI4YbvLJYJdDm+gHNh2vuRqhIG++S6TkE1fUKEjS5gWhsPNJFe7QJPxt9ycozXaOuzCVrNS3/99usOofRes+NQjUO6uT3ivyVcsYaC0M+EgCifgDGYqPpJ2GUDaftjL2wTBaZD7S9p44ucMZwslwwC+xk18fhRnVffJd4632ag/otCHOdWBivnLZIYJfeto7GPdOU/zMHt3nXLGX2C9MrwFg2tmw+pckpldArZlvwv9TXzsFdEUU/MQjzNvIoXsVQPrpWywqPt5MzF/V9WLTKIird4lOkiqy9UHoBam8MJCOA6hmk4/P2dhqIHNZAh+/xKrUMgEPFh8SG8HFmPWwzFGv/unusN67G+Ecs+QvRFZX4sr8Z2XM/rRw39RHCoD/AyDm0saWAkrj0HBfEgk4PMPry8h5/eFLkr5Xn0UV1iheMYcIB5/Hr1q9/MHdpG5FEzhPglB8WLsAmGk3xEReXzNrttH8XR2zM7zak+b/R8MXAZXtaA5UroMlZNftDr/bBI/W48JVtuRM4mHWRGiR/sJr3t+XFCJbTmpNj28RPadP9VQtjpgm/N4Rup7nizVw6HroWnZmt/XzU5U7SctvfmHo17JQYxLEqb6iB5CeQ55h99uTtad/Fep5bTKlORkQ9cb7OWFUUd6etL1DXDyrHD1r3dpuvo5yz8IhXl0y4qRUzRmSRH5OcpjotNT7Dhk7hj57VZiTPHb2VtDgbSZ6Vd/F2v00ncvj+7eNN8v67acQrYLdrTifBvGLqGPI7oGVoUZ5POpBlD7s+5zQlvo9Me/gn63mKVqKEdt/8y63CYSYWG
 S0zNijXR
 Oqc6/3U1lOI/lFbSd3FQraPqiW5oX3zmN4nc4LcD+EDcQHLFsRDBIZNU8glDDuuBqahErdDwoDLAajhKbik8oXCyal8u+W4aw6B70jQZkm8tLPOURszoPUY95ykoJ/hoA15efW+EENv2JHDrcmC/dEKcmtmc74yni/zL7f8iQxEFMxL5c4vOrBKUwUy41PO3JAUDs1fWjdH3p38MgeFkDw6hfoXY5meYnnx+9W3tjcI+eMjaI5ievca36/5ZEdKgmmKa042eOjgXZypFrHrJU79wuNynnMsqwY/jLyikvj2dnPjkEpn/2dpqU5TlzpT3LlCgHjpdBBiDMAzRx2SCfX4FJwZOuF79u3EgFJcHbzU99FgsKJDw+Xj+MtVvqeYkLugsSN+MGcogjnEDfo3BT2nKdXyMlNLNZJvcg/JPi00bT30jK1nh/qiCyKRbugTtAp7AEKnX/8CaKkH19G22D5snMT3Rg1UCuwvz18SmcSpx12kLjJ0vZ5mT2K5l1Nf1UtzxY/oHJAizihHJaqqZ/IR/dfhU12NGPKR2u8f2sAZJZ1kKY1nDJ/4SFhx4lnp7w3/v6Y1sw7KvUtpAoKwmfRYJ6vGS9T4OKrWQs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_empty_area() resumes from two slots before the cached offset, so
starting at slot 0 or 1 skipped the rest of the node instead of scanning
it.  Reset the offset to 0 in that case so an allocator reusing its state
does not miss the gap right after its previous allocation.

Found by maple-fuzz.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 9ef9126d18fbe..9921bd1b28e13 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4633,12 +4633,13 @@ int mas_empty_area(struct ma_state *mas, unsigned long min,
 	if (size == 0 || max - min < size - 1)
 		return -EINVAL;
 
+	/* Continue from the node of the last result, two slots back. */
 	if (mas_is_start(mas))
 		mas_start(mas);
 	else if (mas->offset >= 2)
 		mas->offset -= 2;
-	else if (!mas_skip_node(mas))
-		return -EBUSY;
+	else
+		mas->offset = 0;
 
 	/* Empty set */
 	if (mas_is_none(mas) || mas_is_ptr(mas))
-- 
2.47.3


