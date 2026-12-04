Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DF88606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=G6fzuQDo;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=EKzkPpnH
Received: by kanga.kvack.org (Postfix)
	id 6DF7A6B05B2; Fri,  4 Dec 2026 06:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B7E66B05B9; Fri,  4 Dec 2026 06:43:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A65B6B05BA; Fri,  4 Dec 2026 06:43:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 40A6E6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:43:34 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CBBC21602D1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:43:33 +0000 (UTC)
X-FDA: 85506115506.17.0912733
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2B784C0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:43:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=G6fzuQDo;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=EKzkPpnH;
	dmarc=none;
	spf=none (imf22.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384612;
	b=6Bo5B0/hob9Ujg1cNORIzx6Z7VLlVAXPpXRTOHvB0oGkU+27huOJw0HOM6OXtx+aotHlKb
	703Yljii86uZVMxf036Q9OdUplHmFr2tj6WTXBZSaeZ7j82TclPPzg7axU0IyyjWfX3w/T
	cHUGPaUVsMiEalyVDssoEEsbVBCAEjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=mXKEQe33Lx0dw2KSSA2y3cHPm8r2vk4BQqaftqfgslW3iZ78hnhXEwD+/WRI+P+5xhh7Mt
	yXBvdZUkTeq3sQHvuMTYMXWZ4diiBOi19NkxCqOda9bHSQVU4GChXNT32FQGeCo2d7DX7q
	StRGFDMLhBvOCTDlOkLkxd4aagVOL2E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=G6fzuQDo;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=EKzkPpnH;
	dmarc=none;
	spf=none (imf22.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384609; x=1796989409;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=G6fzuQDoejRAsZpa7FVksAizQY06bluuXDrT6BRxo8bhE9msB8NqCY6ZZrIeI3aGIKTGq6lbvxNAp
	 d0MiZeUuQZo8RewYLT7E8bqIhJ+pGt+tF/2VyJxlz+O3beNUAvg+MkFFD+kolIJqZ2AKwlC5iyf/7/
	 LAcnZpToEeGXv8fmQ6IoqzO+psg7RVgwZ8RfGRJiwe860tz+Ez2dgDXmCKdfvRXpbW36NjO9Nm3Yb/
	 rJDQKxdJz0gwSZmugjTpdGBxDtSI9rTCUpot8+AwtADdr5fxphOk1/ZRL6ifO2fSKxyvrPgqM/Rsrh
	 QjQaxSGmbcRxJ1c4CKtxPaFHu7mt9wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384609; x=1796989409;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=KuPJMo5WowgnzHg9f1KTbSLfhvA30Wx1nqkejEaeESc=;
	b=EKzkPpnHeanES/hYYjwvlx9hLz4dEjm6xhPtG212Byr6/CxUE4f9h/i7zBPQyRPJBMceAB3jlrLvD
	 +jjns5OCA==
X-HalOne-ID: e87a2d6e-efd7-11f1-bc51-0f431d14daeb
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay4.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
	id e87a2d6e-efd7-11f1-bc51-0f431d14daeb;
	Fri, 04 Dec 2026 11:43:28 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Jens Axboe <axboe@kernel.dk>,
	Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Igor Belousov <igor.b@beldev.am>,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 2/3] block: rust: add `discard_granularity` option to `GenDiskBuilder`
Date: Fri,  4 Dec 2026 12:43:22 +0100
Message-ID: <20261204114322.243697-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2B784C0008
X-Stat-Signature: scsp6i17kr66zxfgzo5i735deih98e9g
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796384612-491576
X-HE-Meta: U2FsdGVkX180u1q+ZvDQBVAWvV5sK9RNyMKkBBNh4Alvc1I8Wir78NgfkGoPr2sJp8cYG8AlSx60kUeN6CCZAqCr0gWzpnIw/xgebiJ1OMCt7D2L8Dy1o1VLeT+o1ojdpV9MjP60nSKJ/zLRwLkd8QMqUs2kCqVyf9ur4RqejkmH13Eaf8qof7JaTRJtFHTXU1E4MLGwWlT0IarUd0tuSjqbQ2JLCVXNzTMYjbCbeWPjmZIqcwJnG+o6jU6XFS4a/bceTfAS/a7NWe5NHdz2EQZQFaXwbIWoe1iXPa+JzShhK9RkTTvldLSVzMKZiuc+SGOQ0UlvxPit/UkR7wzGbeB5ZtnsFIuk8s+TEByNB5oSyzTRml1IUpOM9dLti6WzXaifZ0QTafDRJiRdoFt5W0ugAD16ttP32F2n8jyiBTgwQkLJTNersa9B9EHZLsuHz01zGRh7yoA3Oo1HLxIlIKlqdCvfyALEvTxeMSqztUzxS7EvSFo3GRtmYqFCxpDwNnJJ5BW1UQaCFnleiCI9CpM/J+IeBp1bnyumEZzgQAKIl8HWURAW8xPksj7vymTLLX4F4zKRDr4Gu4z9WbaePOUkhiPukmfYNYBRgiUeS2KrvaGFSfa+ODV77k/YfmRzvzgfEb/AI7aNoKt0KBZRiYY1wyDM65/KhY1l60Z0Ix+Y2DStDQNMIFBIrvoUGG+UQ9aVmjjLGsmhQ5ko8RIgEmN0O6aPZTAXdy1XDbdA4oQ07cwAQTYJdBqCl7XEt8l6gTbyBuZIzcDAzCOm6FihxbZoAMS/aMuJ9gtqTEVLCL08EtpFBvFFLoslbybc8ZMO8MsTZHpfTRowfgEFmsc4L2NxGzFuBHvXPOGqzPvsiquiAtvUtX7bN0V1y2/Fld/1n+gnsb02DGNN7TR2kDDFiZggzXe2vF4iv7DH+0EcEyuQLd1yfLWv8dnTj6lcndhVAx6XN4dkAoHN4pit1bg
 03EH24Wc
 rnPvNmcdXE3orIsV9ROeWNwuTjlOtxJ1sVmC7CwSjKOfTDAGzFulNZ60XC6JxqS/NuCWfBSpO/rt5E5CiYTrMTtGREHixXRjYXmvJ/nPiacQlXIfjFN7TV7XcY4hdTIoCvk8CsPBSTUJHO2WQfLbI/pVwbss4PjbP+e0J3ePskGGcO/e7Hpwvel/Yqajz5W+cGRfVi/LCOw6c3qVVHbefeciSvX4zp/yMjbWbvC0f4Zf5oL4GY3v6QNKVtRSWLbXuqGc5ATmQI4HMGrH4ouU1ujuwIQ9wecDd006hp98jMmR9jzYLgbzx5zAUeR7RPjqk5sk4+3pbLxXn91YDWngjmGfCUlWbjSMT7xuANNDO/btAENgRxIUMmOG8Tbrn15MugTo7f++eVZGH87hlkywRH9U4CdnrpA6uWf3x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Belousov <igor.b@beldev.am>

Allow Rust block drivers to set the discard granularity of their disks.
It defaults to the physical block size, which is too small for drivers
that can only deallocate larger units: the block layer splits discards
larger than the maximum discard size at multiples of the granularity,
so with a granularity smaller than the driver's unit, a split can fall
in the middle of a unit that neither part then covers in full.

Signed-off-by: Igor Belousov <igor.b@beldev.am>
Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
---
 rust/kernel/block/mq/gen_disk.rs | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 6c25b86558f4..a6480dbf603e 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -50,6 +50,7 @@ pub struct GenDiskBuilder<T> {
     physical_block_size: u32,
     capacity_sectors: u64,
     max_hw_discard_sectors: u32,
+    discard_granularity: u32,
     #[cfg(CONFIG_BLK_DEV_ZONED)]
     zoned: bool,
     #[cfg(CONFIG_BLK_DEV_ZONED)]
@@ -72,6 +73,7 @@ fn default() -> Self {
             physical_block_size: bindings::PAGE_SIZE as u32,
             capacity_sectors: 0,
             max_hw_discard_sectors: 0,
+            discard_granularity: 0,
             #[cfg(CONFIG_BLK_DEV_ZONED)]
             zoned: false,
             #[cfg(CONFIG_BLK_DEV_ZONED)]
@@ -154,6 +156,16 @@ pub fn max_hw_discard_sectors(mut self, max_hw_discard_sectors: u32) -> Self {
         self
     }
 
+    /// Set the discard granularity of the device to be built, in bytes: the
+    /// smallest unit the device can deallocate. The block layer splits large
+    /// discards at multiples of it.
+    ///
+    /// Setting 0 (default) here makes it the physical block size.
+    pub fn discard_granularity(mut self, granularity: u32) -> Self {
+        self.discard_granularity = granularity;
+        self
+    }
+
     /// Mark this device as a zoned block device.
     #[cfg(CONFIG_BLK_DEV_ZONED)]
     pub fn zoned(mut self, enable: bool) -> Self {
@@ -226,6 +238,7 @@ pub fn build(
         lim.logical_block_size = self.logical_block_size;
         lim.physical_block_size = self.physical_block_size;
         lim.max_hw_discard_sectors = self.max_hw_discard_sectors;
+        lim.discard_granularity = self.discard_granularity;
         lim.max_sectors = self.max_sectors;
         lim.virt_boundary_mask = self.virt_boundary_mask;
         lim.dma_alignment = self.dma_alignment;
-- 
2.39.5


