Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1B8E606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bNCLrzMe
Received: by kanga.kvack.org (Postfix)
	id 4D8906B05B4; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B0EE6B05B6; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ECB56B05B7; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 13D6F6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:15:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8E9888031D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:31 +0000 (UTC)
X-FDA: 85523432862.09.9D6C9EF
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf30.hostedemail.com (Postfix) with ESMTP id D886680002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=bNCLrzMe;
	spf=pass (imf30.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796930;
	b=mGKf0cc3is7ub5jgwTJ+mR9BPKKk6jk2Lo9XUaFcST+o9guOI0LrEz5gUm414YTlB6AQ9V
	UXMHkKC6u5kECo4mXe0PUr3QPqcRAegL3k+SxSfQjqmEX1E8QItxAV32yBAY52SurUy3lr
	3e+nQioO+ohXJP21JHAw+musrAw9KJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=aTA7HpBAnfT2U8agQ3rgXZlL7nqNP8MehXKAw5gCRPQ=;
	b=Hwm95FjU6wOzqDLqv8ai7DUFECmVvUpb8HA8AxtHaTtIaUjHMovVcKmD2eEpl6Sit2HPWR
	ZT88BaiVfrEka3ZCfR/eM87sD3GU02JAdUSID3mwnOtQDrSmzV0eDojORo/7dE70VjJcWR
	Ry2lnEHfzdFM9akhUKycBY2i+BQQM0g=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=bNCLrzMe;
	spf=pass (imf30.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=aT
	A7HpBAnfT2U8agQ3rgXZlL7nqNP8MehXKAw5gCRPQ=; b=bNCLrzMeDdHJXExMdB
	MluVE6SFjRIV1GI/mDoweiq2K6og212azM3Ioxr0a5G6w4U9NvTfrZjl3RVY+Mu8
	VnAA9HSqHNqoSApNg5oS1WXBy14fq5lF9M4bxtYv7MrGXcA0y4XcQS9wgxEQbDRO
	Qy/st7DzxJU+Ms3jNjaAobF50=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wC3vxjk8RhrsvB7Mg--.15698S2;
	Wed, 09 Dec 2026 14:15:02 +0800 (CST)
From: liujinlong176@163.com
To: aliceryhl@google.com
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
Date: Wed,  9 Dec 2026 14:14:58 +0800
Message-Id: <20261209061459.361239-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3vxjk8RhrsvB7Mg--.15698S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1fJFy8GF1ftw18trW5KFg_yoW5JFW3pr
	WUGw1YqrsxZ34fAa1S9r9xA345u3s3XF48XFW7JwsY9F13JF1jkFy8Kry5uayvyr4DX3y3
	tF42vF4rC34UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jozuXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5waWqWsY8eY5jgAA3N
X-Stat-Signature: opfrgfhojogouwwb9zgy4zywcnojugrz
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D886680002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796796927-461365
X-HE-Meta: U2FsdGVkX1+tChd5oYnvUTQKchBtfmeIZhqFIdqbGyrS/xKxE25mKQaxo1/Bx8YYBCaLAjUO2nrChHrlOv7ksdtm3DtxdSV53uGZbfZme/nJHrqtZx31ro6loLNK5PwSAfTe5YUkXoSDrcfnN0GkQT/R5PKKcE2/yIBnjf/iWyhfmuQgTZDspXbnORN4BW9CYooliUHMqW2xfI83MkQJz+QnN3bJCKVlY1M81C6KH6lMyFgG5G+aoQVIAxSDHi7NvKDSeM6W4jnViA61YwARVWR/qNi5NWgorwkt+OkdzhW9VlJRT+CJy3tuRfF+xZWL1RhXiI8WpYmLaYzmZED8H7vtIKffkNrLEwfovMVkNTC6zIHXpMYtjRMi6FFVob/KUCeIzfu+1DL8XIF4I2F/VnVJ7DMgkEB+3spP6x4Tefyfdn/E+7ltzwVPrJe9/wrGewjxKMUeA9uBmzCuI4YRkMvmAvTl3IVG+Zfya++SDW65aCI5yAYUWMujrmaKzOZcAjgUu4qaZTPhQd+gDlD6JEYVQKEwGxrDhbiil01CCUWrdmFZbYn+K+qX30LHLaiMLgjIZnnK9NnRAJFnWWArg46SCz/IbH9YuoRvoKvztPY5YuF5cXxys5i2LNwXXMqSbGvhYfw3BKVQo9Uo9DueZQgQCB4vBVRhLLNpGYPXzIZiw1j1i54xRG/z7DAuRGDWzesvuy/pCBrduhJLa0O0Pa2xi6NXDhfnWALmlcXU6SWIisfvbk8/FrrJ0kLcURai0otwm7N7KA7lCZglVEY5Lm0/0B44DMVsTjpdxtlJEc6Z1iDB2Dkti3Tq6x4Hq1xkaKrqP2uvzMfFVbAaGfAJQLhrnAb/AYrXBIdmzD3vJQoZGYnLSKIN23wm3rw4DLM6gkrlUgNL6/ngFAuFQvg0Ei5whNpKAUNW3n4BuXOpsyas4cE1u/TqfM6072c2jFx2NMgSEn4BP9Ky60YlZ15
 OpA3dpFU
 tNELoc7szvySYIGLFgzQzRrGEb1bLqsu191SKX/gVPfmaD3DIHDiHLAsfCCZ2FCmWOT9exgVJ9q27Ehqh+GfptaMD5NWnJoB3QcPXx94oTYgzZ2CG4HqxST/Yu30eP9jPEbD76FfiDuWvUC3/vSpyvYh/SKTgmttc9Ew6KadXND7nfQn/+zk6iDK8OeUb5hvlKYkrm2dyLXXNVeWJJLStAy+tlJO/9eenOWXp5L773d1SElbxxw2G9JoZDreVQly7N1R7GNooSfFmu0FWnQfRZ8TtnvycmAYU83DQIdgi48VYQt7tKIzqeznX9bGS8sIIgVa0xjqE+ToGQWPeucnoVq482tff9+IjWMDh2r6o+lkxciMTFH9U971tX8L9rqfIdxfEKkqOFGcYfUs6dvcKHKLYelR9hb3puXtBRu1h9H6T/Q9q3/JqwtIu/TFNU4DItOI8CrfFWhRTEXA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Add helpers on VmaRef to query the virtual address span and test
address membership:

  range()               - returns core::ops::Range<usize> covering
                          [vm_start, vm_end), giving callers access
                          to all standard Range methods (len(),
                          contains(), iteration, etc.)
  contains_range()      - sub-range membership, returns false
                          on overflow
  is_page_aligned()     - PAGE_SIZE alignment for one address
  is_page_aligned_range() - PAGE_SIZE alignment for addr and size

is_page_aligned() and is_page_aligned_range() are associated
functions rather than methods, since they do not reference any VMA
state.  They live here instead of a separate utility module to
keep the page-alignment helpers close to the range-checking code
that often uses them.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 rust/kernel/mm/virt.rs | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
index 63eb730b0b05..c11fb4c089bd 100644
--- a/rust/kernel/mm/virt.rs
+++ b/rust/kernel/mm/virt.rs
@@ -18,7 +18,7 @@
     bindings,
     error::{code::EINVAL, to_result, Result},
     mm::MmWithUser,
-    page::Page,
+    page::{Page, PAGE_SIZE},
     types::Opaque,
 };
 
@@ -92,6 +92,36 @@ pub fn end(&self) -> usize {
         unsafe { (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.vm_end }
     }
 
+    /// Return the virtual address range `[vm_start, vm_end)` of this
+    /// VMA as a [`Range<usize>`], giving callers access to all the
+    /// standard range methods (`len()`, `contains()`, iteration, etc.).
+    #[inline]
+    pub fn range(&self) -> core::ops::Range<usize> {
+        self.start()..self.end()
+    }
+
+    /// True if `[addr, addr + size)` lies in `[vm_start, vm_end)`;
+    /// returns false on overflow.
+    #[inline]
+    pub fn contains_range(&self, addr: usize, size: usize) -> bool {
+        let Some(end) = addr.checked_add(size) else {
+            return false;
+        };
+        self.start() <= addr && end <= self.end()
+    }
+
+    /// True if `addr` is `PAGE_SIZE`-aligned.
+    #[inline]
+    pub fn is_page_aligned(addr: usize) -> bool {
+        addr % PAGE_SIZE == 0
+    }
+
+    /// True if `addr` and `size` are both page-aligned.
+    #[inline]
+    pub fn is_page_aligned_range(addr: usize, size: usize) -> bool {
+        Self::is_page_aligned(addr) && Self::is_page_aligned(size)
+    }
+
     /// Zap pages in the given page range.
     ///
     /// This clears page table mappings for the range at the leaf level, leaving all other page
-- 
2.25.1


