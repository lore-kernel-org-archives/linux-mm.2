Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14A52606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFrQPQoY
Received: by kanga.kvack.org (Postfix)
	id BC5936B05B1; Mon,  7 Dec 2026 18:08:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B76846B05B2; Mon,  7 Dec 2026 18:08:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D4D6B05B3; Mon,  7 Dec 2026 18:08:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7F8856B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:08:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 02D19120B21
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:08:14 +0000 (UTC)
X-FDA: 85518727350.19.3EE8806
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 104A8120007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:08:12 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CFrQPQoY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796684893;
	b=GoQ2wYajvCs5RcbhFUR38nVcgepa8hA6uCI47RIptC230rwbyUrrk7MStiwEA8mOAs83xW
	dpPwhx9QYEtQT0/TOHLepkU6+pc6xUftUDXeEW7QAmS6kt6bN8fQIwix0pVCduEpil/1+i
	dXNJh1mgQcR3eA2WiZ7a6vIa5+cio+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796684893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=mfLHSC178tW+vHoqJ9zjzoBxOMuZeq55CHzt2+FBMLU=;
	b=C5ihjxsLqkvD7wwLdgFim6sfBzRvdVBMF5CgurS+jnJmdANGuszn9Zq8G+0r4j6QTIClpe
	aLYyZN4ZCcMfVSKfolNEoX7BJWjZxWDttFuDgWhuTbHj18sb4cUY0W3ad5c17SmIdEvGDa
	0hOljzlollRqWpL3pH+TZQfrZHmCPgQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CFrQPQoY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DB30439A5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:08:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7A71F0093B;
	Mon,  7 Dec 2026 23:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684892;
	bh=mfLHSC178tW+vHoqJ9zjzoBxOMuZeq55CHzt2+FBMLU=;
	h=From:To:Cc:Subject:Date;
	b=CFrQPQoYgLKrXh4X987zHrh00gLjSM8BzVVSFINobQb50o36pe9T/t4mxQcZDtoPV
	 NnijBfWCoKJUTKnewGhqc45fSOxh6YB8R+KfBRY83Ad3XWzk2rtC2L5HqUHdWCdKyL
	 UF+ub/wibZDzy4+wKQf+ovv6HotMLYfJzjrGpQi02b4apoooGHnc8yz3XWEksaO3wI
	 mq85fGm3BmfFmDRI2LBnUzKI9D/8Zxa0w/aIcSohU8xdxQ9on2jRxvEw1cnCtqchHS
	 sahs4iy4qtaoUDdxgpPLVxZE5ML9ZjQifVw8T5tB8vvZUP8NRvdPQQjQHL7j6ulkMG
	 LWxdpwITv9d3Q==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id DA2BC198003A;
	Mon,  7 Dec 2026 18:08:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 07 Dec 2026 18:08:09 -0500
X-ME-Sender: <xms:WDwXa__9lD1edWMdyu2aUqs1_POV1VO5fGuMzUZL5mjZLGHekE1K9Q>
    <xme:WDwXaz0Rtog2QUvpUr4IYjG4RZzhnNeiieVmWGdPIU6LzXbwydPrqyFWZa6RLk5jS
    VIJNtFWHx_YD6iPPduXPyi6UAMKyYFYQlyNDeWAxJNjRnQLduipinFzCw>
X-ME-Received: <xmr:WDwXa8gy11zjxozLSqdgwHX9wrOO3hn2-MxTiPMDHCdD5jNxYQehKnKpm_k>
X-ME-Proxy-Cause: dmFkZTErSar30ttgj6UGe/DiuRfU5+k9DHStkkLZXkYCxR47JX4vmzLmpau7/S0LKf9gtf
    EeSU/X0X7gVMq4G0q7EaSmIjFUxeqTBjjvnhpsl3Vq4DOesc30AEO1oCpKYv9JChDrurlQ
    yJwD99Xs4ctYOyCSm2+whTrxCIwoua9GgbLM3qrAUQW4pU5lQBJGgXy3HdF3nSbTcnICDC
    wt41SzjG0scak4ye+uL3dt7bI+xDw7lFoV75LXsT/Oy27LAmMy8nc839icSIA9OBxl93Y9
    eZBhWk3u+K9uy6qAm47TSxZ4Ua0Hs4vF+V2tkST7qvuPU5F3gR7wSyh5lOt+h9iSOFRCfM
    fD9POS71bSAa/zv1PyytViTMWcZ9TTLSNiASz8Mt6G9VTSSA7PJSK+7Vk030V4zWIoJJdN
    MzSMiTEz7Wwz4zxktTFcann/phV0FrKJSjxLwsmEw5uhVJb0RAGnhuW+1F24IG2fn3VMdz
    WU2yRsdP6Vy3eHUAoesnBIgFJKDV49I25MYgyqunKxM2O+zjkbD9+9dGdRYBcETxas+uvN
    9ue29JHxe6gahu1ELqTU8ONxifHG3gIh4aHMutnfgLqm2dCMDWQwtSRAHGTrnfeyiioBhd
    KO8uBfYwa7X3cbaFwTiMZP6Uh1VuuUlFS5zt/p4fHcJbUEc4OOvlSC7mZZFA
X-ME-Proxy: <xmx:WDwXa7bNCnKMRoC9td_gBtKgxuXbZPRA-HcyNO0gv9fJegeRWFvBhA>
    <xmx:WDwXawU8Izg4nPmUXgQRe7Wva3jFIn7Z0WMMwdJaGtKv40_xa3Yf2Q>
    <xmx:WDwXa7Gr9p74hn0YnDC479kZd1j2U4epPxSR8aTfl1BblihT6Zhq2A>
    <xmx:WDwXayYrXqsP5GUOMDcOeQG0sztAjZ8GphfW0XcBTDXPUWspJNsl2A>
    <xmx:WDwXayHPjlqCHmIsWb1KQ5jasC1kYZCTfbsB3bfGjsVeDNWR4b7UF_oW>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:08:07 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Chris Mason <mason@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: [PATCH] mm/shmem: skip fault-around during hole punch
Date: Mon,  7 Dec 2026 15:08:03 -0800
Message-ID: <20261207230805.3005925-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3x1aort3y9d6p641i7us7wawnmbf6zpp
X-Rspamd-Queue-Id: 104A8120007
X-HE-Tag: 1796684892-461843
X-HE-Meta: U2FsdGVkX1/LvVIjBB/YgEDSglAFj6R257lyHJw093etxpMOhGJ7WrgQNP+bZH5uHcVHX0bsTpZgq0lfEYAXfop1q/ExvSdwM4BGqa2xccC4TJghLNWcSHf79GKYNiekRZJhhPOt2jSDp8l85irLwoGCYc/ubAmO8E0VSUTtaZgIgFGnouXcfZqM40oDwf9W59DNpzCNZzPHMOAGNQg/QbvE0vI8VRb+Sq8NXZeesVVrHfxK030ryTz1sddr3dFwDO37gJ8Hg3KhEvjkKQwt6BvE/GftNg1M1fc64oenVVcWXT44uN1isijxryq59ObxKU64gDDuiCNzPmW8SUovPA8LCTgEi4FX+g2zbZi7fTVeos7aC1/XIc9oF0mGr9GeYmWu5wbq3m7WIW34fIXpJv2a04OJpD8tbJ8+ezQ48FMVpemB7quYWhxaTTIDdYB25/JkTiyCEZeXmxPLDIyjPCzZm+fQZxn4Xop4goAmiRrXl5WNC4OmZKX+W6fvO0s+EoOLguH717cv+V7dax+zRJCnkJJHVFDXuGDCgTZtU13AN87r0PR0R4XA4I55nqtKz6/hq0pnGpv320WmnygsGTo3IIhbbH2pf87j0B9xevzmzaxE+oFEi3ClVKSfJpcXblXJPmEmzD8PtaI16wnW3kQAHUe/1zTwWDKAMFEsBrorRrLPw8VrOEiHB8rxLjnMSiRVfv5xyjMLhxQXOemMzZ2rJPWQhoazbaLsIJ5055mcQOXmR7XQs/m/RC34lRLVA/cDCASxWqtNBRub0JhKURKi3W6TM2WGjXcYXag1qiDv6eNdCCSF57yop5xRqbBOagURxAUC2hrellcqhcAdTqtB904iAxj5fD7Gi+tqkHcF88dvbdSRfFjBegs4h8wkjOclGIPNhXPd2U5Ggt3mICODUD4L9H+1neRNETg4PDT+t5KtQd+HQuRt4ckX1adSxKy9EpMgcHDUG9OvD4f
 9hDduDwF
 SInAEPEu9WnwneV3jnsamEgSvh+btXw+b2xWdEqPK6Kq/QL87FYWLFkhZblE4JfD6zC3UzChLF2DP/4T9o3y6gTzRB98wYjZuZAVdTe7/2ZfY2dLw8O2fmN6uoU208TALBzag5PXLxIjZ33Gu6R9aqih4DFZ5E9e//3Oz8P4bkC0+NsBP2gQXPYbFT+DE256cZrAwHZ8EEtcFjSQy4b12p9wYSzGMF6H3IWXBlTZHq/fIYZl+2IoE22R0jbH5srodfNCpbsZSwUZQgBXf29MvSKX11zorjefbD+T7kvdMLHmf//WBPiTnmn4j4j6eWlKVPEs3v6VynMqjsiygjdnuDr5+ut2iZzYo8YTjEc7YyDQN3rrToNcq5baUI+AkZmx/V0msRaDmNYO+gksgofHlNSLiL2N6o6c/q1ZZh5rjK8LUdbWDrvhuJMj7paMBuL0diaRezpCpOpGhrX+BGUJIcLQU3prMdcpbU3ca4fzeRVFHuR6JG0Phy08tgCWtpkOkzedixO/a04IE1OoQHBHQ2zGihdD/+/BdKmgrSctwO3v+U4WhH6m3egqIhXpTocMfdjNAYyTUMghIHAWPVR9hqPDEnSBZDTAp9TkOXcKsiA+m7Ns=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While punching a shmem/tmpfs hole, page faults in the range wait in
shmem_fault() for the hole punch to finish. Read faults try fault-around
first, though: filemap_map_pages() maps the faulting page and the pages
around it while they are still in the page cache, and shmem_fault() is
never called.

A reader that keeps faulting ahead of the hole punch remaps the pages
before shmem_undo_range() gets to them. The hole punch must then walk the
file's VMAs to unmap each of these pages, while holding i_rwsem.

Consequently, any user that can read the file can make a hole punch, and
writers of the file, stall. Many mappings of the file make each walk
slow: with 20000 of them and such a reader, punching a 64 MiB hole takes
16 seconds instead of 10 milliseconds.

Give shmem its own ->map_pages() that leaves the fault to shmem_fault()
when the fault-around range overlaps the hole being punched. shmem_fault()
then waits if the faulting page is in the hole, and maps only that page
otherwise.

Like the check in shmem_fault(), the new one can race with a hole punch
that is just starting. That is fine: racing faults only need to be rare.

Fixes: f00cdc6df7d7 ("shmem: fix faulting into a hole while it's punched")
Cc: stable@vger.kernel.org
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
On top of mm/core.git shmem-7.5.misc: it needs the helpers from commit
72b51473e18a ("mm/shmem: reject userfaultfd fills during hole punch").

Discussion: https://lore.kernel.org/r/axcgU_-Fxl0pmi6y@shutemov.name

 mm/shmem.c | 54 ++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 34 insertions(+), 20 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 72f5dd2986a3..5717e0c2180a 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2983,13 +2983,28 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
-static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				   pgoff_t end)
 {
 	struct shmem_falloc *falloc = inode->i_private;
 
 	lockdep_assert_held(&inode->i_lock);
 	return falloc && falloc->waitq &&
-	       pgoff >= falloc->start && pgoff < falloc->next;
+	       end >= falloc->start && start < falloc->next;
+}
+
+static bool shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				 pgoff_t end)
+{
+	bool blocked;
+
+	if (likely(!READ_ONCE(inode->i_private)))
+		return false;
+
+	spin_lock(&inode->i_lock);
+	blocked = __shmem_faults_blocked(inode, start, end);
+	spin_unlock(&inode->i_lock);
+	return blocked;
 }
 
 /*
@@ -3017,7 +3032,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3077,6 +3092,18 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
 	return ret;
 }
 
+static vm_fault_t shmem_map_pages(struct vm_fault *vmf, pgoff_t start_pgoff,
+				  pgoff_t end_pgoff)
+{
+	struct inode *inode = file_inode(vmf->vma->vm_file);
+
+	/* Leave the hole being punched to shmem_fault(), which waits */
+	if (shmem_faults_blocked(inode, start_pgoff, end_pgoff))
+		return 0;
+
+	return filemap_map_pages(vmf, start_pgoff, end_pgoff);
+}
+
 unsigned long shmem_get_unmapped_area(struct file *file,
 				      unsigned long uaddr, unsigned long len,
 				      unsigned long pgoff, unsigned long flags)
@@ -3508,19 +3535,6 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
 	return folio;
 }
 
-static bool shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
-{
-	bool blocked;
-
-	if (likely(!READ_ONCE(inode->i_private)))
-		return false;
-
-	spin_lock(&inode->i_lock);
-	blocked = __shmem_faults_blocked(inode, pgoff);
-	spin_unlock(&inode->i_lock);
-	return blocked;
-}
-
 static int shmem_mfill_filemap_add(struct folio *folio,
 				   struct vm_area_struct *vma,
 				   unsigned long addr)
@@ -3531,7 +3545,7 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return -EAGAIN;
 
 	__folio_set_locked(folio);
@@ -3573,7 +3587,7 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return ERR_PTR(-EAGAIN);
 
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
@@ -5656,7 +5670,7 @@ static const struct super_operations shmem_ops = {
 
 static const struct vm_operations_struct shmem_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,
@@ -5668,7 +5682,7 @@ static const struct vm_operations_struct shmem_vm_ops = {
 
 static const struct vm_operations_struct shmem_anon_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,

base-commit: ec05e6db931d4aee714ef0fc23b8a42543df648c
-- 
2.54.0


