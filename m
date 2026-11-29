Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 257E3606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZTjvcDX
Received: by kanga.kvack.org (Postfix)
	id 340466B05B1; Sun, 29 Nov 2026 04:05:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C9106B05B2; Sun, 29 Nov 2026 04:05:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B81C6B05B3; Sun, 29 Nov 2026 04:05:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E893A6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:05:27 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4DB2C1C2FAE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:27 +0000 (UTC)
X-FDA: 85487573094.15.293CF9B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 80D3E2000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:25 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IZTjvcDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795943125;
	b=d2bKGun9NgufJKydmwEk2pikPKSlryiOm3hi27C7Bbg38Ec3gnKkoEfIb+BNmyJqWrZlNW
	oUEum+tQ6+KtX151Qsq2NKW1OLBM3nhrolxQSqgzalr64TQmvXaR3/f6WAjFqbVgc8clfz
	snGIOe3kC4G7QPnsxU013m0lJ1KgPDQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795943125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1ZZMp7x58TBMSv3MPvXYfbJ+jiK1BkwGc7zY3/tHGUU=;
	b=rq5wS/5a0gGTgmZTd+qG4ZndPsPeuEmJ8hDnDAYRS3Wz28iLzy/Jx4HshsdxxDsXAbXd+I
	BVTcGc31F7DFpqA2IRTw6u3TcXjRxSJK9PFHzweohXoTS52ra7Vpa9L5AhITcBq5bSND6q
	4prp/hhMMb5+JHaXKe1wow71K0yMoR0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IZTjvcDX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C29AF436F7;
	Sun, 29 Nov 2026 09:05:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A041F0092F;
	Sun, 29 Nov 2026 09:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943124;
	bh=1ZZMp7x58TBMSv3MPvXYfbJ+jiK1BkwGc7zY3/tHGUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IZTjvcDXSwygfUsbKIWyF7MgQgNPzncyYas5dCLBXrcIV+gBTAt0I9CdMYwgIKR6Q
	 2yesi6bDpoEXJoxEDwxVH9aYXSb5fL4I9W2J6zt2v1FnorDrCloJhZr+wpLI9AmnVx
	 tXSI4x7EOP75IGTUkYmN4x/BQq3jAbjjmV5v7QKsv+rod9iEmGfzEznZXhR8MeD77v
	 wfB6PwS6tXJq54GOJEqDRCZMYS2Mg8z5W/tQIWhk1qdJZSaCoDNrjXFRTtx2Clnt5k
	 rDc4zLeilzh1RQNuPWg9nVxe3ml3kxvJZwRPl9QBASumxqahJLi2H4kHx32fUVAaOD
	 /gw1mNfP4O9kA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 10:05:09 +0100
Subject: [PATCH 1/2] mm/filemap: avoid retrying faults on uffd-wp markers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-filemap_fixes-v1-1-1546675e3c97@kernel.org>
References: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
In-Reply-To: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Ying Huang <huang.ying.caritas@gmail.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
 Christian Brauner <brauner@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, John Garry <john.garry@linux.dev>, 
 Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2566; i=david@kernel.org;
 h=from:subject:message-id; bh=vDUvn+7XCLhNMJLm4eCkOiJtLxgJvz+v5Eb2QV8X2t8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5X516kxh3g4tJNSD+/S/hbxfdzCYIcFvkFCZdf3np0
 Pnjyff1O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIHWeG/0nX/3jYLhWW+DRr
 hvTbtTx1RlnOkt7h8QKlqSvispZWtzD8L74+Z//nze0zczTck+ey6z04WiA48+KF1sjcbnVL358
 GbAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 80D3E2000E
X-Rspam-User:
X-Stat-Signature: nscfi1oqtykbqahiuarpt6p47mfeky6k
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795943125-237051
X-HE-Meta: U2FsdGVkX1+6lRcpdh5zZc8DxIgAcz+j1AMPxeanEpkrJuT8i3SfGqAXmvj42a/MGq9dtqNg5jb6OKZfoxd9LjuAmmzEnmK7T1jsccfGd+/7nG28roFCZBaq1a0ogMPnJdWE7ZHLfmQu3UTjKpbN9IzEWzT3S3mKSKLF0NjfLXQGgrRH3RX4XkCrhQf42swHgYEC2qokkbbk2vWaJBbbCkOC7fxdG5dmnPLVpO2dnsOFY4RaYWXmT0V2QcRLJBKdhidTf/KPrlKRCqJkowjrzOeHK3AvVwREmBH+cjFnVdPM7faHza2zrth8aSUmYOcMQPqnVnrsiN9SNcbNACT1FAaIzWu8rqUFPBRpyrrzNSRZK2bDm1SjR6thrLAaC2yYhGkFugOLNKSnhNjBcDVheHgEZ1XJ0kiir6yRM9q1ivv9DuF7ouGEpyF+SnWn0WRfzJqmuO+F5b+r7Q4WS8RPRKPz1th8QgmblxIW53HMA0HpIMu1cZsCo67mBpQIWEpccXn5rUZnreGwwqbNX0vWHlJTmmGN754mxIx7SYKLj/yfWUSJ96j/TmUotRPCaGOJL32Ey5Ay9N++OVNS9SJnOf4Hr/+QNzpSSrq0upCqTKO+ILogExTu9Fj2xgtb8m8qFJyxFjy/QlXeeBqSFFr6iGuXCXJ9DpdlxOnz/n45A3+ixlqbmqUApCQTFguXTCk65oXJ/yxMCDtoflE4akmzoVEXxP9Axtfk+67PonFhW+2Ps2yKTZGG+tRekoy9F09zn5/QBXtYQGxg6IXXStay3MPZLKS0NYKx1LKm/Ivm5rUbqhMb+40yTZbO8qZ/5KnoDA5CcPeFFlFQbFW2QozIx8o9uJOMOQXHZlHZAYYvqrpo5pPdPLbrMBGk7pmNHyVqkLuH6lMiMzlAloKOWZdYwpnAuUA5CMqGi/hxV/UNw5XR0EZEBpagVi+FMFlqKWVyhbixpXf93DnfRWzAUKK
 o321qI45
 wHmb5GlVis3V/ZW6129abhsnNBp90+mstN9W2zfuHhzyZ0TYu6WWfSFwkzCKMYaiNGrUpRcUIi9u9/1LoEOW2iH8IZK51qUBc2F8mp/0jmcG8MJq7z2IQj5WiEjmS/7sb2EIytoPbEzAFz1p1qz08uQMfU6Dm/9QNXl3aJSHdBGokJjMSUto550kipiIVP1hqVGhbvMSMn9/RpVE90Q7h6tx124GXRhtKdkQS0c6yoE4j2qgmsGE4sem2+n58bBVTJDaSkLTw5sXJnunuPta61BL8UO+nqblGj62EJl8veEaMaxp0iPcSy3qU2xznw47r3cNivphrxE7CPN6Zob+2X53j375WN7HWnI9BEdXIA3+P61TTdAz3BY7xeGPUgd+byxP8ihatKWIcHYldY93dbSnQQ/qLMzYc1W8UY4hCy89KmNDzwuwQqHnnevoDPu089Hz+S01eXuSkJeu/Fj2ZzGgmG2sOtAExjRzwfTm+R9LRk3697PPFOc7T8XAOnPBZZpWCRSf17KsoNhNlSHXwQ96Cl041dAeIKXMGYyZmX97zLKg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

filemap_fault_recheck_pte_none() avoids unnecessary major faults in
mlocked mappings by checking whether an apparently empty PTE was only
temporarily cleared. If the PTE is no longer empty, it returns
VM_FAULT_NOPAGE to retry the fault before populating the page cache.

However, filemap_fault() can also be reached with an uffd-wp marker in
vmf->orig_pte. If the page is absent from the page cache, the recheck
treats the nonempty marker as a reason to retry, but the marker remains
unchanged.

Consequently, the fault repeats indefinitely.

This can be reproduced by mapping a fresh sparse regular file, applying
mlock2(MLOCK_ONFAULT), registering for async uffd-wp and write-protecting
the unpopulated mapping. A read from the mapping then fails to complete.

Let's fix it by checking pte_present() instead, allowing marker faults to
populate the page cache while still detecting temporarily cleared
mappings, including NUMA hinting PTEs, and by renaming the helper
accordingly.

This has low urgency, as it requires the unusual combination of
MLOCK_ONFAULT and async uffd-wp.

Fixes: 58f327f2ce80 ("filemap: avoid unnecessary major faults in filemap_fault()")
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/filemap.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5f8c180d6124d..cc547063695ec 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3513,7 +3513,7 @@ static struct file *do_async_mmap_readahead(struct vm_fault *vmf,
 	return fpin;
 }
 
-static vm_fault_t filemap_fault_recheck_pte_none(struct vm_fault *vmf)
+static vm_fault_t filemap_fault_recheck_pte_present(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
 	vm_fault_t ret = 0;
@@ -3544,11 +3544,11 @@ static vm_fault_t filemap_fault_recheck_pte_none(struct vm_fault *vmf)
 	if (unlikely(!ptep))
 		return VM_FAULT_NOPAGE;
 
-	if (unlikely(!pte_none(ptep_get_lockless(ptep)))) {
+	if (unlikely(pte_present(ptep_get_lockless(ptep)))) {
 		ret = VM_FAULT_NOPAGE;
 	} else {
 		spin_lock(vmf->ptl);
-		if (unlikely(!pte_none(ptep_get(ptep))))
+		if (unlikely(pte_present(ptep_get(ptep))))
 			ret = VM_FAULT_NOPAGE;
 		spin_unlock(vmf->ptl);
 	}
@@ -3613,7 +3613,7 @@ vm_fault_t filemap_fault(struct vm_fault *vmf)
 			mapping_locked = true;
 		}
 	} else {
-		ret = filemap_fault_recheck_pte_none(vmf);
+		ret = filemap_fault_recheck_pte_present(vmf);
 		if (unlikely(ret))
 			return ret;
 

-- 
2.56.1


