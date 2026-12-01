Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80099606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SUos46FL
Received: by kanga.kvack.org (Postfix)
	id 883956B05B4; Mon, 30 Nov 2026 23:25:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85B146B05B5; Mon, 30 Nov 2026 23:25:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 798706B05B6; Mon, 30 Nov 2026 23:25:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F0906B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:25:58 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8283AC0D8E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:25:57 +0000 (UTC)
X-FDA: 85494126354.06.0E13FA8
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	by imf02.hostedemail.com (Postfix) with ESMTP id 59DBC80007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:25:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SUos46FL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.12 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796099155;
	b=lqpSRfigLWyv4+va4YpMN70uc3hiIQlz/TfCeXDTESlnLvtNcYGmLybX6Tsd+mh67C3pEN
	/VZIcLG6FWbFn+XHRT3897q+ah5+9k3TcBQRsfpVi9gdj7jOQY3+seVyjFp+BM1oT6fxrd
	yhja+TZZQQsfRKmKWrJxwoXcn00Of0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796099155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5XGqedcQaD/bVY6ZUTd5yE+42wQRbV5rtNvX6UkC+4U=;
	b=1uM6ml6Mbh8gZcEoypRl5lQGc4zJx/oxZwA+Pb3Ijn4Sb8sVpCIfxPXLWV2WDITIrM8KHv
	N9NyNQuRM5FWfTB82puygYOJntV7KDCTeT2eIap0zK+6gYFkULjJw3ith57n7LX0V6Lntg
	gOa5gvKDHQSOnxmC7ShjRj2taov9V/8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SUos46FL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.12 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZR4BJWDbOzf290o9pXo3DAmFb/QXpGRD3h1hu/4YgIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796099153; v=1; x=1796703953;
 b=SUos46FLXI2nWVuppHb/zm0qe+lp4Br+khftJAY/20EMawmz9VqsAwx0OBMQ0prLbJN9KTzm
 54ocUQERzm0T/dJ2nJhXQkPMkVlCyTx860gK9aocuRzH67I6k/GoRzPIXtzPzHPNGkZ8c8IGIo9
 ggSbqXX5+oR/M4WmjpqLedKU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 129a6e0df998b636;
	Tue, 01 Dec 2026 04:25:53 +0000
X-Mizu-Trace-ID: 129a6e0df998b636
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 3/6] mm/hugetlb_vmemmap: drop the redundant hstate argument
Date: Tue,  1 Dec 2026 12:25:46 +0800
Message-ID: <20261201042546.20746-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-4-songmuchun@bytedance.com>
References: <20261124110530.3004071-4-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 59DBC80007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jitop8bgyg4qnc66bcsqr6qdrurs6c84
X-HE-Tag: 1796099155-110752
X-HE-Meta: U2FsdGVkX1/mafMfGzMXHDQe+N4bi4Q0uZCwUN7xg1qipY8VjGnKJcfKRG9RI86+HIToCyOovSZe2VarHgNqpFrq2LCWZIKs7c9nKOdHBBRey2A95sLY6FdBAm3SZjwyzwoDEfDG2CaGniWPwtPcLjvrj3v7w4nD/a8S3giCNI4gw7OEt5chG/XTt5OVOXepTKJP8Iju2cmbG5ejUd31/elRknnBfwhlb5pZWsj6htWC8K+a65+SvUjHrO8yoXpbTqO8KeZX7KkqAQ/Nst8gjXxscVKRo7wrf6q2cGe6dhq4rglRsJ9JcT+2kDxzZVcrzGlJhLiGVpZxYJmLkU1xboXYqaCaoCPYWmPqEtXWFKWJK+IHJsy48MUqcw19o97HYfXS9e8Un10HeRZbu6NomRDpxP4P45+KS6uY/ktraS6U4ZGcMkEXCBKZFsj6HhRgjB/Be3gXcC88J1xbWNfZeZZb9G0kykHGhZc9tvb/u8TOBL6iITS57GIab2FdO7ITMfKJjtx40pz9ZBT138To3a1eRA6Ly49n3UTTAnXKE26IWQJnNdWy9jLj6TmrPmrLDQD6xG6J3lXMQsS+ExDu4w8v+q5FVqshxNBSaAz4ZV2gONgdIIeledkL04MGdCA9bYqUexH+EbeUmuRc+HKtHowaQOHrfHnx2oGPWZzdLv3vCXP00CDOwgbqTAoChG69KYWQbMJPgZNY7LQzY59kZUoBdRp5orYzpnAA8PkR/izw8O0vgUkyFJIWnNOCzLf062RBY/fpDalWz3yx6Y2qPaIeTD83inAM++m/dX71WqUVj8Nd6VwElC4DhRC8nR4bXxlXVnjw5OC4L3e0rXpGf78oh+GzkTqW54LPL1bspq1Gk2Y8Cyqxli4DaowwSBmNH+D5d2uV3xikj2vvKfQ/prtN3g2lwNvthCPcYp4dqYEBFs5sLm3cqq5pcE5eXQHUEbufhbqxlXK9B1F4e64
 x7LsA6qf
 aAcQJA3eJAUtbfh+0VtB7fbkd8srAR2K9x6QhAQfiQFi3Z991dki1OzrQbU5HeubbUgv3hu3nwEbTi6vEQBSgcNV+mo7QJSd4wpvWvgmy0/fhA/wryBvnfJ8h5ewaKi+PjfDboVcizG2k98HX8SBuf37atGp+eY/3V3lPZot83VVHdGR8iJe6+rzdE7SoVi+D75PMDFOloYwpoNSoQ1P8vkXaqeBMeSo6dJ2ZXvgYvAoW4zLzUi/zH4nZTNcF/UIrmBS5YSntceXVAxSZT0DLiLXYZxVw/NYDpD9WILuFm6mz8EuDJwnIljgzHSvAxmRofABoggagM8F3nKYRtwJBT00BCQCSiZKhD2mZ2susa/0jaGyUB0wHvAU6nnpbUhTJwMb/vrl769TUAdsr7PIoFuBx5+rBSy9IKV0F+dGOL1Pq5Pz7NKIDcRkRNTC0RvN4/T7P2MShEa91kZjiW5E+439KfvVnTez9Kh/pKvuUDTpPlbHyxgeEGkKmQf1NnEhm6vbVdkucKsYaApA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:27PM +0800, Muchun Song wrote:
>The single-folio optimize path and the single- and multi-folio restore
>paths derive the vmemmap range, order, and NUMA node directly from each
>folio. Their hstate argument is therefore no longer used.
>
>Remove it from those paths and their internal helpers. Update the
>callers accordingly.
>
>Keep the hstate argument in the bulk optimize path so an ineligible
>hstate can be rejected before iterating and pteifying the folio list.
>
>No functional change intended.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/hugetlb.c         | 12 ++++++------
> mm/hugetlb_vmemmap.c | 28 +++++++++++-----------------
> mm/hugetlb_vmemmap.h | 18 ++++++++----------
> 3 files changed, 25 insertions(+), 33 deletions(-)
>
>diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>index 0eddb8cee1eb..0475ee595406 100644
>--- a/mm/hugetlb.c
>+++ b/mm/hugetlb.c
>@@ -1519,7 +1519,7 @@ static void __update_and_free_hugetlb_folio(struct hstate *h,
> 	 * is no longer identified as a hugetlb page.  hugetlb_vmemmap_restore_folio
> 	 * can only be passed hugetlb pages and will BUG otherwise.
> 	 */
>-	if (clear_flag && hugetlb_vmemmap_restore_folio(h, folio)) {
>+	if (clear_flag && hugetlb_vmemmap_restore_folio(folio)) {
> 		spin_lock_irq(&hugetlb_lock);
> 		/*
> 		 * If we cannot allocate vmemmap pages, just refuse to free the
>@@ -1671,7 +1671,7 @@ static void bulk_vmemmap_restore_error(struct hstate *h,
> 			 * be freed without restoring vmemmap.
> 			 */
> 			if (folio_test_hugetlb(folio)) {
>-				if (hugetlb_vmemmap_restore_folio(h, folio)) {
>+				if (hugetlb_vmemmap_restore_folio(folio)) {
> 					spin_lock_irq(&hugetlb_lock);
> 					add_hugetlb_folio(h, folio, true);

Wondered if we'd still need h when restore fails, but the caller already
has it for add_hugetlb_folio() :)

Nothing else jumped out at me, so:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

