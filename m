Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 166A0606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Mgg9k9ET
Received: by kanga.kvack.org (Postfix)
	id 17F116B05B5; Mon,  7 Dec 2026 05:34:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 155996B05B7; Mon,  7 Dec 2026 05:34:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 092BF6B05B8; Mon,  7 Dec 2026 05:34:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DCE126B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:34:09 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CA7D61A089F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:34:08 +0000 (UTC)
X-FDA: 85516826976.26.61EECCF
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf18.hostedemail.com (Postfix) with ESMTP id E49831C0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:34:06 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Mgg9k9ET;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf18.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639647;
	b=d5bLn7qvqqa7KSE1tD5snWAvpNhUkWt+uY0+TU6/CYQJ/0UWF8Sj2srXw26nN3Sl1jvDbw
	ZOzMKh9i3Hs0iPnkt/jcVwineouMCqNyOY6fevgbQbvCREivMht7qvUq40ulWMwKMbzRka
	d2tzXmLW+6rmEnaZpwmlW31JaYe7+eY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=17Qj6NLx6A9iF8HJgEFdcBxADsains88pp5/ZvYWtA4=;
	b=laaczBKWGnlkBnXx2BjEhKW0UKvkD6KT0WtvKcGCm1g10pCNKcIwKBdWje7yNrn2bj1uCq
	bCWDO6E9LhJ0NzxDbDKo+3fVlPdUeEATap+T7GIcQTKG6iCK2k7ZRbyVKOeg2Ge3qfXlDb
	uDG9+a/QB6hc29AAlntmbIdLyVrIr9Q=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Mgg9k9ET;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf18.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=17Qj6NLx6A9iF8HJgEFdcBxADsains88pp5/ZvYWtA4=; t=1796639646; x=2111999646; 
	b=Mgg9k9ET9Fg0TOIGQ/nyBl+qKgnFX+rtDfdkFU4DN9UlEGKx6zohCDDRdaCvPKcoytMwISRDZn0
	TIKumfAtf/zqaDsdHcKzKXD53LT9q2AW/9R+7Y4epdmG0oFEtf9pkd2LDp3fm0Dmvn8mpW4ZzRsZ6
	ZZzyHVdsxTY8mbVrDzDhWfpoICwuTu6DaqEnfMFJe7xwR/wgf7ypJrfIVoY/XI9nxgGAZJLH1wT/y
	7ml595Xdp984yDGu/gVV+GucvtvA88tbwpA21i28EyOt4q8LWDMIwhushzcRz9ln8XQmBTFkkZ2tk
	ciMPgWgwu08acZeHd5OUVTfcTNl7rTWJ39wg==;
Received: from [200.173.48.216] (helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xaW2m-00000002zw2-0H5E;
	Mon, 07 Dec 2026 11:34:04 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Mon, 07 Dec 2026 07:31:57 -0300
Subject: [PATCH] mm: drop oom label in do_anonymous_page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
X-B4-Tracking: v=1; b=H4sIACmLFmsC/yXMUQ6CMAwA0KuQfrsEFmfQqxizdFCwBlaygoEQ7
 u7Uz/fzdlBKTAq3YodEb1aWmFGdCmieGHsy3GaDLe2lsqUzrXiMErdRFvUT9uRFRj9goMGE7oz
 XUDusnYU8TIk6Xn/7/fG3LuFFzfwt4Tg+0/j/f38AAAA=
X-Change-ID: 20261205-do_anonymous_page_oom_label-bf4a9b85a852
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, kernel-dev@igalia.com, 
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
X-Mailer: b4 0.17-dev-04696
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1eijatzjdz915ekjaiunxdyhzp9kmdxb
X-Rspamd-Queue-Id: E49831C0009
X-HE-Tag: 1796639646-973601
X-HE-Meta: U2FsdGVkX18pDhCljFJzNE9Kg/XAcqjHNCDOvgJdr5++g2Pj+y08e/A69AoBDfZJYsYlzNKMyf7VB7s9BSKgw+OzdlRqJBDzOTbKTz83+8YRKmrehDy+QdkJBOA+WeytKyf6XbBBlgjaVIoL6qPDF1oZvcU0BMtA98qHfkorPScMpQeYf7vHpPatXgqeObzCByQ/ls0xyIn3ccOA6u0fnbliNRp5QFfEZPb1cZkSIf+YKzqNzD7m/o8Ksma+jVLWlRvgfBCeYhXByumqF3eICiRBEFSyS3dCLtxAF5CHeVmEuhVGrBvimdVOcN2lCX84ztto4YfE4lJX9smmYVOWQpvlrihkLEAeIu1nzNVMa1Mtbl46I67to3OO79B0sQ6UIUSve6NSGagvzdUzLjQsYyG69fzqdzHL3vsKnC/3/yoM/pCieWz4w8W3eSfGUI5hsvR7WhFWkLX6oqA07zrKwgKRdY/POR1/o3YRbcqkYtchpceqzqnMVSHXXJLFbb2qXvHnUUd6gFPy73qtAro5m/QsmddoJLTaUAzPSyhnDzIfqHGggGdAgOBEyEkrQd/JqCPx5TWmn/h3XpySiVJ8Od4VtrdjvHyzrMOkIq5kgW4T2quAebTCfoLQeID0vUSEtwhzeHmcv3WZyvlhD1PzO291qEXLTcsh853y+3StCt2CALMpDElh53Ku17Cdi5FlydJ43vsVmG/JMWFimNzDIlTO2dN/qSdKXgc3bLctY+sEfcLLI9Q3J48LpWP4wfXT5EwMWk0c/YjLUD05ezRMujpZnv6MgNt68fRt0vTNIqfdhQmDumV4esimoDdiLNzzVD+FNtutVYHgB2whA+oVYVDB0GKMeBECCPyRyX8Id2HhSEJvHzXhlKOCRPs/yw1+ksNeiQ19lxsmUL8FKT5stUx+mlgRFZSqK7MYrQF7FBYbJ51z/6fZ9MvmkDn9LbF1n6MHQtXO8pTufvrF7u4
 u/0FHNyS
 kz6hY1l+bnfo02nwzkM906RzIKW7xu0jeYM+vEV5Bdq1002GuvXhzPOE6rRzkNirHthL3i5S0inyo7pLQoh5ZktcIXhqoPSxBZTfdUueCRPnPXTEDbUqaNSVqEFU5JLmUXptT0w5hnapKGq2umtlBPs2cczFk52xgdJ21cUGcMqB+5+H827vow7w2QeiDhnzqyy/FMS53jmOJ5CGHsfHCNQNnm02zsWXJxm8QeZ/r38YJYcIs4HOa2ziVhL1V44CmLgh84gomPsm4P0K1/1ktbnjtMu/5R4oOLRV8f50FwStx4pz135TmeL9jRrzEwVXNccTcsTOh+qDt3JmejIJMuMhauivT2HDwZcvyUM379qvEfhq8NpvawzzCe/z1plMwhXzLPU/3wStLCp5CCA/bRNxWnkmICcU9w7rscVvW4ANJ7m2FSxxxOmmO1O72+N000Kqx1bQCkQRav360T4FpJmjPr7nilzpxD2qxQR/2C0BD4ImzsGrn2IjwOD6gZ28ALHdY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 085ff35e7636 ("mm: memory: move mem_cgroup_charge() into
alloc_anon_folio()") dropped the preceding oom_free_page label, so there
is nothing that continues into the oom label anymore.

Commit a373baed5a9d ("mm: delay the check for a NULL anon_vma") dropped
the other user of the oom label.

So simply return VM_FAULT_OOM directly, instead of jumping to a label to
do it.

No functional change intended, disassembled code is the same.

Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
 mm/memory.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..3aa89d9d1807 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5616,7 +5616,7 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 	if (IS_ERR(folio))
 		return 0;
 	if (!folio)
-		goto oom;
+		return VM_FAULT_OOM;
 
 	nr_pages = folio_nr_pages(folio);
 	addr = ALIGN_DOWN(vmf->address, nr_pages * PAGE_SIZE);
@@ -5658,8 +5658,6 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 release:
 	folio_put(folio);
 	goto unlock;
-oom:
-	return VM_FAULT_OOM;
 }
 
 /*

---
base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
change-id: 20261205-do_anonymous_page_oom_label-bf4a9b85a852

Best regards,
--  
Thadeu Lima de Souza Cascardo <cascardo@igalia.com>


