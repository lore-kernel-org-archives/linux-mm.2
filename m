Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CB7A606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:40:48 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9C81A6B05B0; Thu, 31 Dec 2026 05:40:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 978C06B05B1; Thu, 31 Dec 2026 05:40:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88E106B05B2; Thu, 31 Dec 2026 05:40:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5181D6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:40:47 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 82A7EA025F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:40:46 +0000 (UTC)
X-FDA: 85603934892.11.366996F
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by imf02.hostedemail.com (Postfix) with ESMTP id B54DA8000B
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:40:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com;
	spf=pass (imf02.hostedemail.com: domain of zhaochunyang1@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=zhaochunyang1@xiaomi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798713645;
	b=P1/9wNZ+yvLhixWDnFVmH9UqCNhJe4ozbxJ9RFn2D1CxtsCuRWutusJ0JpAEOJVd2KkvZV
	ldRAk2ffnnbgEbm1T9YHECCPhK6XMJ1QhCtsubjElkxdkN2eNI8Hkw7seRGWJV/uE9RWiB
	m5ySN+VqijQbs0l7uJCVFYaUzIIUKAA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798713645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=pUhWShF9jIihmjgYeTmLjmUfKVBRhvGi4eHHiGFOBbw=;
	b=Ac8/FR9Yf1gMFau+b8VJaLOZ4JIRKQ/I2/d3VXhjrZjsNuWO2VhrD9D383lXYDAMenTKlv
	BSbN7CqBs+Yb2/W32s1Spg6BIhhy+4o3ELOzEFB/Nq923NqSBJ31ynesJghtTaYClhNrtG
	uTRlgc4PkQHk07wFmIC+N7nw+usqdpU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com;
	spf=pass (imf02.hostedemail.com: domain of zhaochunyang1@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=zhaochunyang1@xiaomi.com
X-CSE-ConnectionGUID: DdknvnFATRqH1S97KVgpjg==
X-CSE-MsgGUID: sgzkanLJQkeWm++7OxX75w==
X-IronPort-AV: E=Sophos;i="6.29,138,1794844800"; 
   d="scan'208";a="201096034"
From: zhaochunyang <zhaochunyang1@xiaomi.com>
To: <baohua@kernel.org>, <stable@vger.kernel.org>
CC: <akpm@linux-foundation.org>, <david@kernel.org>,
	<lorenzo.stoakes@oracle.com>, <Liam.Howlett@oracle.com>, <vbabka@suse.cz>,
	<rppt@kernel.org>, <surenb@google.com>, <mhocko@suse.com>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, zhaochunyang
	<zhaochunyang1@xiaomi.com>
Subject: [PATCH 6.18.y] mm: recheck swap zeromap after swapcache claim
Date: Thu, 31 Dec 2026 18:40:22 +0800
Message-ID: <20261231104022.165067-1-zhaochunyang1@xiaomi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: BJ-MBX15.mioffice.cn (10.237.8.135) To YZ-MBX06.mioffice.cn
 (10.237.88.126)
X-Stat-Signature: qrhzayjeqk8btmdsf6mow6z1dj3j7qzg
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B54DA8000B
X-HE-Tag: 1798713643-843820
X-HE-Meta: U2FsdGVkX1/OseXUm10nJQzVLrWGZgbUFmXMazHx6/emHb3QtbYyK0Q8V2G/7787aQFPIw9I0vCTYjPdyl7Q4gzSzzPdceYE4QHHuoQgK6EfbuSbT0goLGOG+KhtVgUBHuTNFaEwwPc3XrvxUjXLCVBHNc4HKp62fOgIQHCCrUqc0fhUpcvTFlv2cd6Exqqy04jgHF+yXxYiU/V96DBUWIbYrZ2zHDXg/cNp7fHxD7DDNqhye6AdHf5QKpReGF8HDGWkiU5GYTA2wYra2tyFTFbPCpoZFainGNJAVhOFajJsQPgnmqApV7ZbTj8R2hzEbMc2+70jJkVcGXwayoeCNb5bB3V2Xe+O+lrP/YSPLgGbPOi/+WdLlyA+isulNk0rJ5rTQnpIkbiFdyBDGzXedisV8ypeYNCAyfxKoalxlCv/Ewrt3x913GJ+UfkgHC2jsIyoUxwxoOPVLT2toFrlL4mzqzX7eMQQtk+9i+xHpvkg2jDXxsKIV4g9K9jFQQlVUjh4uI1TUfyIXAwEPswWx94AYt6lMkHBPRJ/MfWwrpTn6PjXxtrYjcsvKI4SP1mmUctR2sNhgP3q3Hlyc5nz7DElLzKu0lmPFdYxkNk/gRAc16lLFQz8IIySG6qkB7scTNFnZNzEC0+IpSdNpS6aEeO+f4dWSQRu4ciXKWL7o3sfHVBsNHBd5ZX78Ci8DkkR1yFuO6OaZg+RfKZLHh3agevkN4k1395/Bf+fPoosU9TqMnXYtrK9BRfdlGuzzI5psPnwTvon9MMRi7FbRlmzA9g4xF9l0R4svrPawQECjf4/4Nd/PNxL4xafLssJdQM6zZ6I71lZ7Wx0GEgiTpVLRpS9JHdS1BHg5FDJJby/+pogFQ7GPokz3KcLG4yFYqlVnwd3M0gBzic5dCvviP6LlPcntOvNXc6DgaUjMoBbHl3hPU0mMVve2Av1KwwF789w78i/mSyxxq5TqjvD/+r
 GOdcRS8J
 zzPy0ei0BjmozJMHObzpeaV4dT0n8168QLsqikluif+MAlkriKbK0GazYh1mte/DER3rEj+NUztWfn0QS3oa0auu5qAS5/23ZvDTWJ4rt1rgckbZXLBr/QjBHNTX+BYvkn5pJXF7oHGjmh61lCqn0p193ydqYq3Uatqz+g+ngAF7qw2QZFT4haJOguHQyIwK1i7A9Yj7QumZhiXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During swap in, one folio can cover several swap slots, but the read
path cannot mix zeromap and non-zeromap slots:
swap_read_folio_zeromap() evaluates the whole folio at once, so when
the slots disagree swap_zeromap_batch() trips WARN_ON_ONCE() and the
swap-in fails with an I/O error.

do_swap_page() validates the slots only once, in alloc_swap_folio()
under the PTE lock.  vma_alloc_folio() may then sleep after the lock
is dropped, and a concurrent swap-in can drive the original slots to
refcount 0, free them and let another process reuse them, flipping
their zeromap state before swap_read_folio() runs.

Fix this by rechecking swap_zeromap_batch() after swapcache_prepare()
succeeds and before swap_read_folio().  Once the entries are claimed
they cannot be freed or reused, so the zeromap state is stable until
the folio is read.  On a mismatch, goto out_page: the folio is
dropped, the swapcache claim is released, waiters on swapcache_wq are
woken, and the fault retries with a smaller order or the regular
swap cache path.

The issue manifests as:

  WARNING: CPU: 2 PID: 13449 at mm/page_io.c:535 swap_read_folio+0x814/0xc8=
4
  Call trace:
   swap_read_folio+0x814/0xc84 (P)
   do_swap_page+0xec8/0x1a08
   handle_mm_fault+0x4a4/0x784
   do_page_fault+0x2e4/0x6a4
   do_translation_fault+0x40/0x114
   do_mem_abort+0x54/0xa8
   el0_da+0x4c/0xa4
   el0t_64_sync_handler+0x90/0x12c
   el0t_64_sync+0x1c4/0x1c8

Note that mainline does not have this issue: Kairui's swap table
refactoring merged zeromap into the swap table, so zeromap state is
managed atomically with the swap entry[1].

[1] https://lore.kernel.org/all/20260517-swap-table-p4-v5-0-88ae43e064c7@te=
ncent.com/

Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices"=
)
Cc: <stable@vger.kernel.org> # 6.12.x
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: zhaochunyang <zhaochunyang1@xiaomi.com>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index a1c9fbbc1..5b0aabc57 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4772,6 +4772,9 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
                                }
                                need_clear_cache =3D true;

+                               if (unlikely(swap_zeromap_batch(entry, nr_p=
ages, NULL) !=3D nr_pages))
+                                       goto out_page;
+
                                memcg1_swapin(entry, nr_pages);

                                shadow =3D swap_cache_get_shadow(entry);
--
2.43.0

#/******=B1=BE=D3=CA=BC=FE=BC=B0=C6=E4=B8=BD=BC=FE=BA=AC=D3=D0=D0=A1=C3=D7=
=B9=AB=CB=BE=B5=C4=B1=A3=C3=DC=D0=C5=CF=A2=A3=AC=BD=F6=CF=DE=D3=DA=B7=A2=CB=
=CD=B8=F8=C9=CF=C3=E6=B5=D8=D6=B7=D6=D0=C1=D0=B3=F6=B5=C4=B8=F6=C8=CB=BB=F2=
=C8=BA=D7=E9=A1=A3=BD=FB=D6=B9=C8=CE=BA=CE=C6=E4=CB=FB=C8=CB=D2=D4=C8=CE=BA=
=CE=D0=CE=CA=BD=CA=B9=D3=C3=A3=A8=B0=FC=C0=A8=B5=AB=B2=BB=CF=DE=D3=DA=C8=AB=
=B2=BF=BB=F2=B2=BF=B7=D6=B5=D8=D0=B9=C2=B6=A1=A2=B8=B4=D6=C6=A1=A2=BB=F2=C9=
=A2=B7=A2=A3=A9=B1=BE=D3=CA=BC=FE=D6=D0=B5=C4=D0=C5=CF=A2=A1=A3=C8=E7=B9=FB=
=C4=FA=B4=ED=CA=D5=C1=CB=B1=BE=D3=CA=BC=FE=A3=AC=C7=EB=C4=FA=C1=A2=BC=B4=B5=
=E7=BB=B0=BB=F2=D3=CA=BC=FE=CD=A8=D6=AA=B7=A2=BC=FE=C8=CB=B2=A2=C9=BE=B3=FD=
=B1=BE=D3=CA=BC=FE=A3=A1 This e-mail and its attachments contain confidenti=
al information from XIAOMI, which is intended only for the person or entity=
 whose address is listed above. Any use of the information contained herein=
 in any way (including, but not limited to, total or partial disclosure, re=
production, or dissemination) by persons other than the intended recipient(=
s) is prohibited. If you receive this e-mail in error, please notify the se=
nder by phone or email immediately and delete it!******/#

