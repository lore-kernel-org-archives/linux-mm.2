Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CC7A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 17:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LF3jQ9+l
Received: by kanga.kvack.org (Postfix)
	id 2A61F6B05B2; Fri, 25 Dec 2026 12:05:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27EBD6B05B3; Fri, 25 Dec 2026 12:05:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 145C46B05B4; Fri, 25 Dec 2026 12:05:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D20B96B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 12:05:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 47CEC16015F
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:05:19 +0000 (UTC)
X-FDA: 85583131158.27.33D8B70
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf24.hostedemail.com (Postfix) with ESMTP id 79020180012
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:05:17 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LF3jQ9+l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798218317;
	b=wWbibDLdAgqTIABd2vmsgfhR9zeRLZgxdTNb+yZkXLh2kjvukNtMcpc89muIszM7wFNYFe
	AiyQwvFiNDN5NHhNdXaHK5P21lC6TXhxnUapUS/sH13jyenHTXR+YfkaF1r9IQV5gtMHGu
	WmmWW5y6No7pfH2sBUS1O6gGENFGcho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798218317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
	b=ml6lK9CTMoJih6dw7y1P+Fj3ANUDpvgHzf0mNGSRxqw6inEqai7i/zxhH+w4M2DOVcKnlc
	tBcjIZzj2+AfYG6+Mtzqq+yVsnASYZAKbq5G+CmD2S0NyVkMMXobNv6SDNDRS6Y5ElSD0p
	LBdpRAo6acDg8qwQrHEmHFxU8ZqKOiU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LF3jQ9+l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f723cd65f8so17117325ad.0
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218316; x=1798823116; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=LF3jQ9+laFCZlv8WH2UvBlmQQuWotTocSsP+5GS0r8lrDw8SByD1vJv5gQh+aixwXw
         nFKa3OwSluoeKb2HZ6QcvzpzbF/dTctkH5eoVfvnqgVvTOoEsp7ByVMLsVLJCCT6yL3W
         W1t748oFQYtum/Kuyzx9mzXlpQzjgbF5vHSnHHhtBrtmNDNUd++Q1VNs9kSjGiEKwtR3
         1OIk3d6YzPNk+7gK4pYrArm7/5E0WRN17cMCNLEiAAwLWz5sTvvCQPNDKrRxBPVCgbhv
         y5LIgdF+0rDpjkQz5lw1kRkNLwjE7OGTeVOFP/i7rhv0zfxasqlwN0bZte9BMkv3KVBw
         ncfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218316; x=1798823116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=2l3dFbIgfWpnpEympiryi6j5IZboImISXrj3GP+txgiJt3fEy3KADNV3etKNPmQssh
         bjQW1tWFS4tfVCqD/rQcV9jdtEq1YpRu6qexCsG76nMHd09lS9gpNTI9xqSfnfU1yKzB
         CQOpXPWbgOXSj6E8igZeVwocUfXcR+3aQUCJZHVnlr7fWkEz9tcKcMz8UgR8wlP9nw0S
         xfcURbLAnXLA487lPA06773c7v5krO7g9g8OdUJDW2Y9Mi4wQvdvj3HGewnMPHl8NgrL
         RE0gUHPtiT2fW4Bj92EsoIZJV0uvbzlU41p72oK47CkK6fO9nloMP4mf9Jk4dmP6IOij
         xdRw==
X-Forwarded-Encrypted: i=1; AL+hErGQ/cTM1NxpXJL62kN4IDZ6I7DgUo3PlqoLJZuXeMG2FKopnpA7/kFZl3n625waZsaRu4lLR23+eg==@kvack.org
X-Gm-Message-State: AB4q+uHBGvRV7Dj1c9tJ34U3bth0YWOWw/DnsJRosVD0xyVOYSK8hcbL
	E/9QKkY4egTrE2sgjS5i445f4W8I6mNqW7iKiNV3kSqfSWKzcQJfLbDz
X-Gm-Gg: AZFdTZfdimX7u4UJBv9oPhj84oC90RoiaIHKNnS8gYvxl2SEc0GjRB0yg1d3CsUow+0
	MH9bDE7prH6MRqvEfKt0MsbH5WM2uIa/7rsbb+O7eGtqXns2JDIhdMqmmb/pzMW4mWlRScvQC9l
	MdQBqicVxChggAOApMrkgqwSNH+2PXzLLv0SDYU0+9m+eg4UQUcfpvEheB5+w1JcxJzWLv1jdjM
	mK2ok7BtmucF+94Tldj8Cth7OnEkKn+bCIxm2w313CfvVniHA5Crbz58NxmB0ti9SeZWIuLWkqg
	popLSCYLNNJmpX2KGuSpIy3LgmgZ7DJatbdP7ABYReeavtq8Dt/7yP5dRsDrwtfHAh0H1tywKvG
	ukp5l2836+NzoCp7A64widCtR0e84Nsl0aDrTe31Eg8+qzN3a/GWFww0isoXLuPqyl51awonFwY
	lPIQERwO3JqlhYAlUcEf5rxvj9FlzPJ1c79bNbnP0hjSGNVm99mtnXdu5VIT/5mDYeoOOC9ioOL
	P9qH5kGjzme2T4u0A2ZqQ066fpy8FuffJ0DXYXnxltEdIIvUFg9fG85xe54djTUabJizbFzhcJc
	PLFihD41GU3WH8FdGOnxIro6NHjxPZCMVNk+PWbO6nuq8665b8gaNRucJEnf7wTfRCq6Qk9vw6W
	Wa2ac
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id d9443c01a7336-2f76588b4a2mr91109865ad.11.1798218316192;
        Fri, 25 Dec 2026 09:05:16 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm113069465ad.36.2026.12.25.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:05:15 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 2/2] rust: docs: pluralize rustdoc section headers
Date: Fri, 25 Dec 2026 22:04:25 +0500
Message-ID: <20261225170425.89314-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
References: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7kahu1xtqefnbkqm1dqr5omibufd1fjz
X-Rspamd-Queue-Id: 79020180012
X-HE-Tag: 1798218317-451308
X-HE-Meta: U2FsdGVkX1+cyTe7AYPR+bqcTgHQXrqFZ1ouYNy8Wvtc4sfVftzBCI8n21UIa5d1jijhKx/G8t9gh5SxairBqYtGbkZAyobDGtGvabfoVoiv2V3iP9VjcT8LCnCy470NpYEjNvwwQF5i/PgfK0v7i0JjjhRNpB1LIexMlNgZ1djMK+PkDY0W1gAU5nEDwwhvFtR5z/wUowLath29CpA+E6fsAk39RJRMNAj7IMtZk9HiBRf85yeKk1FcJhMFFq+GMvdcrgU7ktEMY/ZSEtobj3isgfKkiVWTU+exDkRfcGZnzMV3u5XTlVy0rTgZ4uvp+a6CmqnghVUW6cBVIr7ihmQvJOr/60oQo3wZgichIuVk0C9PX5CDbfqYAavQsgqIXq4vbtjg2QVWFzxExE3H8PHVmcmgKdiCSkaxRdrmU1zGLOWG79tcITk6MUBXBH/z47ge1rSsKrEacn+p51OjKJf7oBQJjrq5Tvlkz1Ew8vrSxcOffwMAwtSkrXY5vbTysOyRTi9CZWjfpfpSGU31rGyaiJEy1cLwZKBVe/ukjwRnuW1dv/oSXdAUINqbwaTaZmIMIdLVa9CHRCLbEIsX+Yh+ZYJfF7JznhHvUTVI9FvqbCZhaXXZZvQ9HHSG9nuIVhyIhLESLTUijpRDORuADcX7eZxqahz7Zl5rP3yID3SNoGEUJYAzvSQ+7iWLVSndQ1S5Khqpc51BFoA62h9XyNrcChoAOxHn3iogFnlEw0MxqPkWVOcYx7novY+fxwPxdZLU20WMeu1P0fNC6lScutCgV6LLMlbUxMOcIkxO/4aQD39EKqpDOpPFPUmZVAfteXjtBtfgDTM8UZR6+qH9xX5ASDYn+EvglS2aCiPLOjvKkingR2oICYv3w/dPosy9fGX0Tv4QNs7v2ezEGPIuwpRz8Q4ppj+Y1oVpmnNBwNnWND2rHiYULYoH04r1Eg0LlhbbnkU7+IgVTJhOYPF
 1/8er42u
 vSN6xAoHVl+FlwuH9qrVBp0QjdBkBj1R5W/II/qnDnseOdA+3+IkqeDBxXqeLfe59nCDX/sUnA4vpocXr1DE+ikGKKWj92C0pky7d39K65QxmX7N0HOBB94M8mnEL28dWF1MW426sOQ7/RNdADWSlPZdspCn/bevbJRbWscMpzFkJOdx8AkF6H11WYGw51MZxOxCPTEalwghdBpsantoWJ27T7AzNTCxpeDcKtqjN/YKjwQlVz0iBcsajV1YiZT/bmLUaNAGO7aYofPDEWrM5zrdIgxsmvmgC/W+o8Spm5Qj9GH5d7ktrSUezMyOQsGFsjY2ZfZtBINrPy6ob8oX5vUZGxX/878IuYrtSZzBlh53dy/MkMuLMDUia7qmRFYvTWlZRoRZZeMsKMUJqosHAUNMLTE4/gMDHEAJEgWxVRMZwqegaS3WVz1lg/4EBvwvU3LoNGmKN6qpfdGtdNPO4ZmXaGAmxajeGxCZM2Cu8EJnRN1MG7gnrgFJR7fxHtTgL3slD9HZN7WlLX5gN6RuClzQ2iK+UYpjvapLrGofbWSYoMbc/L0D61ULSPn/hx7fJuHkzabOM7sCYXchQVkkM/kItc/0WMEhv/azpNzkp0qifn0fpQISEIlbTizpUewpeXKlwmsoSNjUmk/EJCPuL/P+H9J7xk9XDQRC4VoM85ZqYsaGTnihPEO1Vwjbvk1SsurP3YrmZrEyRiJBWPLCDm9ueIjpfQaZYqjMj97gnTFJVn5++Fx5mpt4ylYjq86d/I75EFCswTuDM1Pk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{
 
 use core::marker::PhantomData;
 
-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}
 
 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g., DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a userspace buffer:
     ///
-- 
2.98.0


