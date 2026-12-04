Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDF99606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvW1LWZF
Received: by kanga.kvack.org (Postfix)
	id 006836B05C6; Fri,  4 Dec 2026 07:53:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F203D6B05C7; Fri,  4 Dec 2026 07:53:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E36EF6B05C8; Fri,  4 Dec 2026 07:53:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B5BDF6B05C6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:53:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5036AA7EA8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:32 +0000 (UTC)
X-FDA: 85506291864.09.E1E1640
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7FC3D20007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kvW1LWZF;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388810;
	b=DnzlHdcSnKv8eO30lvkvk7s9NOZlD1DvuYJfhudFM4UbXHRiRlFg5PkphQT8BDzCQdkLWO
	d+mc7E5nXOMqFH4bpepfeXZXyNZCU0V7MVLEjyKartNV5Nz9fNTrxEiqurUb2hQijSEO+2
	il0RwY0xQ5SVXSzkmAbcf3nloOYZkrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sIsTS3wSSSG+s2og7yKelBBEPzh7yD1TvuEQZrdRfyo=;
	b=NeyKR+9ZSfaTYG7WoSAcXSqt0YtjmT5tsXOynT3Eo32y0wWVIqEXTF7HhPNMlEQsaPG7DH
	EIsMm7eJday+f0K+KofNHeyD3ug28kdnw0uN1o+rKGhlzshNzVbl/WF/b9wPGyxf0BUl/W
	bbK2qxcpKbDQTFbXE9pis/4IWDVGq04=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kvW1LWZF;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5D7B4342B;
	Fri,  4 Dec 2026 12:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473251F00939;
	Fri,  4 Dec 2026 12:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388809;
	bh=sIsTS3wSSSG+s2og7yKelBBEPzh7yD1TvuEQZrdRfyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kvW1LWZF8HFIFVhvHFVk2jyE3Nlj5Y/32qv0tMYp1Pi7rgTZ8dL8M8jfNQ1sDW/I3
	 ZDf7iS7ldg37FzKGByDMi5M4eWgCOF5HYxZ7RBiMP6NPnrbfraDee0rEbqhkl/ainx
	 YjdlcZfZZOFCb0JdoJW/xudIOKhizbhNXID3NBJHJ2BmuWOCmA+EA7gOKBLKWWn62X
	 AgwfSuzNDLfPyD18r3kDzykCljyT7R8U3PLiIWoAz5gdBozytxVv2zu9moikv91WJw
	 k7HxMMmWzTwthbqRwJYGmPNVrUHZiqFH7syZRjdADY6QkPUF3RPQl0R4gXFARyG8YX
	 XFmBhfw+srGPg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:01 +0100
Subject: [PATCH v2 10/31] mm/khugepaged: don't wait for userfaultfd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1549; i=david@kernel.org;
 h=from:subject:message-id; bh=PSZSMzuyIDKA55xtNsfn/CqOJvdtd82MsvqjLD2jaVg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1fe1VnrotbTHbhspP9h26XaZXLhH01C6j/xnJkB
 vuWehXGjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACZiMoWRYc2FnTZ3Pyydtyb7
 gMMD9st/c15d8Yy85qCu8000fMmhnfMYGabWTFykHm/UfL9LIp1Xc645V33ICU+OB7wBMnFsgmH
 rOQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 7y919zxuqw5esadp3x197tgjned18eks
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7FC3D20007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796388810-571622
X-HE-Meta: U2FsdGVkX186nqrqRCnvI9pJWhy5VVnI4+UpzX6sdB3nv6gxKXMZikA/sh2Chqmvyejt0izYaw0LVyXDl3PrEYnQOn/Q/J//FWyaCtdqz525E5y3xHDU6wFuBPrgZvDSThC/B0OinjA7mopXZldlUoDCzZTpE5c+EK4vO4Bwg7TVHzGlu9nzxg2+uXdfcIFn4f+BflAVawOV+tSaGBsV0cvIYHUWRnxIPrx8AKO+raEYPAO3PVj/fkVveqzg5C+j2FwBb4O4xLupLP5MaygbnQ+w7j4QTjY5C/hcVGPib1vU/zJ06bg1YwL1sxQh0syKwAPs8ZcS6/dKcnxJR1qgdGXInWyB7QxNtKVZxp7D32CwaR6DkxUq7DNjwMHVE8dTdXOuri2vhV+5uFR52tcLUWFtZDx0vYvMr893AXWWz2LNMUcvxjPHDPxlkVQsUZfkEu7Smm+JuZbz7vxbiWrLpNPf90MieKzs/AJHcqLPKMAGdyNUjbHQPyybxSkaqMZQJymQJBXadvcHk85uBt3lSuC2j8xSPpFAj9fajrSDqKjjJZBd09Dlxj+ehne48Rz8T8tce9dxrgmNDaSeUeiw88tGlFhfHKfHagu2L2nk7ctik6epo47pdD/ACKh02e/fkUEcLWWxG46vlEgDBxieYncalclDprGQZ2CL+yJN7LaLmUlDIjEa2+qO5fkn3z/v/z6xQV+kj2lUe5nrFTvo65hKQLz4WXzdI7SmxhJ+Ne1rVbMCUjqup/nrFm/lty6yHmhf7/onmuqVOyWbM9SupxcVoZtcyz7epgvokfXzxWNu3GoxZE11aNOxFyVhzMmC3aYNMxXDA/2mRWadMmAIfRdvDZ9Y2DhF6ELQgRVHWjxPUh3amMhF0x740nwQUb+T0v3MvLCAWEphtrJzpdjFcrEXGG6JmnuCLjGYe3fEKzW8PVzdXxukMcn3NaGYZ0ggg+iBNXWb8OY9hWbzb2W
 YfL35hvz
 uI1h5FdXOEOYCvBLs6Tuj9UzU+/u08DS1QlydlcIvZW0PDjyIhGVd7IeZtgqf8KipH9eXQ2vE15QgjZhkZYDnruyYRjZWTtPYbyCXiXaME4jkUlKBWKWuw0TvJRRPhtE+mR35N75+mnM6p28qEbaUo/3moXUMzNnpvX4FPl69m1mCr6B13aiDxZ4vPTS+TW1toF/Kx2Ny8nSgUHRXUTcjOw3yVJMv9rPWhYKoWLWi6BAAN85zFa8FcAPkQ4PVy2cREdzwKKSBGq4CwJY3pNrZhCGmJhFIX/aPcza3q649fArvmyTtJ9l8c64mDBRaaPu9aUGWwoSOq/ds7iO1U2o4tB5uFx+qSdxSjmO3NCfuKuuMeE6n29Pxn6UV2p31dvftSHjA/kq84TZp9+CH+3i0u909sHXyYWaqEtQeYPmasrPl5LR2xhyECmWFInFdvMTL+WJENAiYWtTsUrL1QTWqWHu+6Rj157TGGsLHuXahYYqlB7AIhddnZmjYooVM+rf49nnzc+5LD6SIel/Z0pVI0UwpgVNO3RshtcATWhG8ooH/6XC2cK/ZjPms1yLY/HSELs8Q+iSTcUr5bmBxWDPLaGrbqsBiTh3ZtYqp0lHxzunV+LaeGNgaTGTQOYQ4L8O6LNcr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse on a VMA
registered for both MISSING and WP mode. The fault flags are
FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
TASK_UNINTERRUPTIBLE.

Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
if user space never resolves the fault.

Let's fix it by rejecting anything non-present that is uffd related by
checking pte_swp_uffd_any(), just like in collapse_scan_anon().

This has medium urgency, as unprivileged users can make khugepaged sleep
forever.

Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 1c439b88879d3..2e8e5b94ce8fc 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1185,6 +1185,13 @@ static enum scan_result __collapse_huge_page_swapin(struct mm_struct *mm,
 			goto out;
 		}
 
+		if (pte_swp_uffd_any(vmf.orig_pte)) {
+			pte_unmap(pte);
+			mmap_read_unlock(mm);
+			result = SCAN_PTE_UFFD;
+			goto out;
+		}
+
 		vmf.pte = pte;
 		vmf.ptl = ptl;
 		ret = do_swap_page(&vmf);

-- 
2.56.1


