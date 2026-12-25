Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AA40606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 16:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymWP2hg7
Received: by kanga.kvack.org (Postfix)
	id 7D9166B05B2; Fri, 25 Dec 2026 11:48:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B01A6B05B3; Fri, 25 Dec 2026 11:48:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C74C6B05B4; Fri, 25 Dec 2026 11:48:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 321136B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:48:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 939731C1F7F
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 16:48:46 +0000 (UTC)
X-FDA: 85583089452.08.9D4B202
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf06.hostedemail.com (Postfix) with ESMTP id BD5AF180006
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 16:48:44 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ymWP2hg7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798217324;
	b=LnQBjAg620nVxySL9zJX0UNiFefpB0usVfyJt/GGJeW0tcEVkwBu9QNF+No3g7o5aTaejU
	nCPaPRV1neJJoR8iJZ2m+2mrwg3lO8NX5SEL/8HVUT44QAO3Au2UDIZ1h1Nm8MgekLAja3
	blVOZq0QpOw5xmwTtgyvkJj+L2lEZdU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798217324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
	b=WD2COZTyvZKqtZ3nSgxqSIiTyE6EJ82SNWstwh/RqnB6Fba6lrfK5IFzBGCVJ4lnX8IS4C
	UgIGDXRjNaJH6bLo3yKX5NqZBebPkm9PznuhBs2/LWyZABA7oz5obWKFpRfUBcAokklDrp
	U2fY08FshMSiwNo5VD/PvK3RNznEEis=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ymWP2hg7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 74.125.82.178 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2358019eec.0
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:48:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217323; cv=none;
        d=google.com; s=arc-20260327;
        b=sEJ33bGfOpjF+VxpLqtnajynj12qi2PLcSXH5kKX6o8gPWJBr2688jif+VmxI9paLF
         sNsKn45Mf+ZdL/hlFtoHxDJrxBWJBALB8MQ6MAt4ue2NZz5YrGv9U77gJ9Bq+IF4ePAo
         0r8XsCedVQO9/itPdCJyGr8S4ns9FntjKrWz0+TrhVSycOxLekDSWzMy4Zp2kt1/wKvz
         BKYle2ARyZ9ONkMJrNVV9gZLF6/OKtue1aMST4I2m8xL882tlxqzV66BdJM5KNjvJJT+
         H6Gt/epxAwC0IRsZuFSFiHU7gsxBCzPT8tWrJYuna0mCyt4XgBKavIgI9yIlLD/F3dqg
         fSPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
        fh=HIcSHU/f6bS9E56DfwZuREHH+4df4hao0owpFXLIBUc=;
        b=gRwQ6YBDN6xIaUvOzaeaZ9cJxbqGVN4Ud1kP9KMi1ElVGub79FInkGpGiYJ7XenW8J
         2lBjLpoHpbRwzMezrQ1fPst5AOtJcoq2z1RlvTEq0KYue9oWoDAW4SR1LMeA9c2FGtwz
         n0dNG4ErCg+UrqSP8oDGIR63J/1GqGlqId+uMu1G0KQYoyne9pcDNywmXwi6nBpdQnxc
         Ew3WQpgKYXcAZ1aTfpiPC5WRCNA350Z3G5/tTaNFR5hFZz/2dhSXCzf5ieXQsZGnJFcB
         9wHJQIQq3HGtdgyWhqkeRC91SMncBlZ4+iWNpwQI1poNu72DfC1yRfOJO73Kbaa5aWDi
         0LYg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217323; x=1798822123; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
        b=ymWP2hg73QMXnISrNmDTPi0iU2Z6T9ftYMsJHPjzN9RNqUd3ij0+PnhVc2rDZwSa6K
         23EVuHXxloo5xlYXXqnOOeX6LqJALigHN7ngPlCvfP9inYDcLTXbC2wFJKpHny1wqqSY
         ZEjYcAzGnUFERjD/VWxDvD0/AUBsnDF5GXyzd8OH1wRWX+qf0JS020zxEGAsu0t7l5nr
         KMeDs/Gsi0673YXGE0t0uxvcdIkentcYD20d2ZoUlQMeJPjO72qFIZ0SKJcQpMnADQR2
         dApCur6xqO1piFd6spy1hfhhlrsnALCSZgKhroG7XV448s3oJnA7F5hpb8mD9s1iG/mQ
         LEwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217323; x=1798822123;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
        b=ZBuJW1MHwyhNQ+04I3wiVyQ/PgahyoySBRyZ7enpNpdnSR/QvUumwnGEDZvO0S0ith
         xcGbWaLzjc5plO2Iym4Y1gdjiA/ndxj1yH9u3oNAb7yNBF2LIFyWOZtOqShTORcNX1th
         ROgRJVqRo0K/6iwHkRj7rYX1842egWwpZ/7qvxEpPYxhoYgiRXSkBiiEl7ccSkM4lFqU
         UDnPMEjX0GqsNJdOb8t7/gI4kHoOw0m++MktS4Dm7JO5E2Zhd1JZfkQjR9CFtS7l5qFD
         hDcnpCkL4RQOl7QvQWitWidU2B+JQtN2HW1fmyORz5Qet0DX4RwM0I9Rb8j/WUx9stAD
         OOfw==
X-Forwarded-Encrypted: i=1; AL+hErGyS2/9sTUI/j7Oh6+bMZwMrKdBWm0F20NrA1q7AtKSW4jb6BLwkbLp2f5dDnCgBpWMNwQLy0+2VA==@kvack.org
X-Gm-Message-State: AB4q+uEaJE7DRxyoCJFoSEpW/GqMnLqiVk27OzLL8kOMB7D+RJ7jN2FA
	fYYrDEknpVLog+Lf8UVU46X4dMEGvsdL7DiQ8o9SrNZN8Wg1O2tmhROA9L1G41ugSzop6NnIKqW
	5BQ9lyub4AtlO8CsDqXi3ZpDEFCNssqU=
X-Gm-Gg: AZFdTZd6BpOpo3vW7nAk2e7Mr+4PBPCC0TwRXff6VJfaxwpAZ/Foa0agzhODfAKezcS
	E/3TOSVRUITT2DClCBqphumF3jyqvSB3ROEsU6YafKOTKrJzimAiIuhSPvCf58jP5X4foNb9d2T
	S4kFtcv28UZFlZmK3B3KeUhEtCIghGqxS41V2Z6usE77L1UypS4n+/Ih4sX0RDMn0NwPXAddGqa
	ZNxAt9h0pgqsdD+Lv72sdulXTCGtrf2tnAOFFwb6c1YzMBwTVG/ApjHCGD+u7450fSXQ7222pnU
	M1bp294//lDyeamSWBluXNSxNukP4bqEhP3PKJTlDJXmw1FnlI0ODiZmTwrq4n53JvCNetIj/C0
	zLqWrEv15mkvajb59PBdv4x77QiBrTm5llt5lHZCG1ipUkn+e5R2LT5CKrHcXrE5NWxdp5cTUZM
	//dVN5u6My4ew=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id
 5a478bee46e88-38b27a7cd2dmr18938817eec.12.1798217323473; Fri, 25 Dec 2026
 08:48:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Date: Fri, 25 Dec 2026 21:48:30 +0500
X-Gm-Features: Aa3M54qp9QLIIZcEf7UnQwFSw7ZsxukbEcf1qa0RxvjaXHnaRq-UGZ4sebB72D4
Message-ID: <CACU=E9zjJa-6XoPV+pP9J+ZeeHJ===Jg6L-yYbCGEA-zewHUOg@mail.gmail.com>
Subject: [PATCH 2/2] rust: docs: pluralize rustdoc section headers
To: ojeda@kernel.org
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	gregkh@linuxfoundation.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, lyude.paul@maintainer.cc, abdiel.janulgue@gmail.com, 
	christian.koenig@amd.com, igor.korotin@linux.dev, johan@kernel.org, 
	liam@infradead.org, phasta@kernel.org, rafael@kernel.org, 
	robin.murphy@arm.com, sumits@kernel.org, dri-devel@lists.freedesktop.org, 
	driver-core@lists.linux.dev, linaro-mm-sig@lists.linaro.org, 
	linux-block@vger.kernel.org, linux-media@vger.kernel.org, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000cb6e6506637818e8"
X-Stat-Signature: zx6fmqom1isdd4aebjhwxt94967i4r1o
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BD5AF180006
X-Rspamd-Server: rspam01
X-HE-Tag: 1798217324-186755
X-HE-Meta: U2FsdGVkX1/cVF+UtsNiW2Z+sxEAg9x/T+gimwVN2hmN/zgJKMysxiGPcr4cADACnSVIqE07S6++p7bv+eQ2rv6mzZeNVEFFGGb6/CPDXcLNzVFqBx5S46FAsqughYbpydOxDRD6k9Zuk1U3USAM4ufEhg1frBwqpuFY7vv6bmvBlJ5QrmVS0I1wpcuE/Z/rfvxqGilbvIrx2bfo50bN3u+uOqp9jSyCFPk0XOrOttTxGHN6gcBuiqRGTUrb8Kn92CIyFWjltRx39A5GZl38dKptUjUjp9Wg2qPy0rZ0jlkW/e/Pi8/I6mD+1ISw4U7yQGWZTV2sPiDLNOjouTspNzsNYrjEoOhSXr99liJll2URW47StPnIo4iytht+8Ywe1wtGMnlTDx9TnS5Lh2Dv2wkFnlbFttjwBKQzgn0xWx7NCtlr8WQGzeOFKgih/p2aSJ9+qxyu8gIZFVNvwoCsdQ561lr3MK+RQui5y9UliRTVWGD+oBtTlOQZ8jAkOdrHRIaqpS68P0x+KEch/wM8d1HtOu/aYuGTo9sAvWMBuK/FVs8VDDfXik7P1UxotEG2bRXO8LoUXwMj7sbnZlarPKMPC+XXboBRONDic3DlKKfdLFigGcD0ZI3Ze8oxM61bCNtMNh3wPlQUELLsKnSbk1EgJzvLc1iw6ZjwvpZdEQVgYp+Y7qa1q0T6Bjb6GP3zvCI1YkXdv2Bbxa+aQFEn4erwFcbJ1KWIKZPbvTykK1qoY0CfiuAYGJw+OlZyesczrvQakh5jqq8nEfxZg1sPIqMJvULt8qxjqHoy+VjqEIUmI7XVb5JO99wp3cBQRe01APruM58IxZmdOsNOJhUif+RtN5nrPcQOvbzPY5En4WRnKPBEYJIPjJ3N2VDTyysS0U0hg2lOYJwCC8zw/i3INHN6iYlpQqcNlHRkXEHEN0Z3MlAdmfCB4ds6L91XTzPRJ6NRxsHatnKPJpNQNC/
 hOBg5IOX
 uJ4ie2RuLwvRTOKOPiE8SmN1Gnu9WDfUCvrW7zqK5CFN4z0PIptNj/DenKflZzrNf3fb1SW4oSm+6QKDRtWkzeia9gboujXwST1PxRH6DE2erGhe/zODo4QCMO2KAptkTU+z2vzkcGFZlbBRJKI0oqkyktpSgZAuPY8Oh2mX9s6bhWFSY+iEP//qfvLGU1xKVYUAzdLdCjxSOPQkprueJofiJKi+1Anuk5BYS9SS78QHemscckB0zZcRXZArrreiJvp7ZBY1EiFNC0/TkeSovLNlMKV8Reli9455+8IOfSJ31HZuOkiqty50FznRFbq3BZ6Hod8x1BjdzltwRVkiT+dCGZjMrT3s5/Z0d1udkqKvUVdgC1h36+Soo5DcJLrV8LK0xVSwbkueVTOU7+8XWuEDLPtaOm9GDVT0WPvyJsIlxjIwCaoOA/CxLSHYqS08eD2QF4IZ+EByUkPMb7yVBNsADJQoZ0V+XhFLAvkKQ01XoIBjGFVCaeNyU+oouqUu+mdAQTLjdlKV7VH2zcsaUYkxRvtDNajIPm+VmJDKIKfZkXjE8Au5q7o600eaICHzJdtNgleekZ9ZTpa16BKM7HfzFzAupwwnIN0NcacQAnrQVPdUTXPkh23nHiNVV6ik8RYJsDA5kmVq2DaM93gba09V3C48g92k9hfHDwdPkkdPEIO2DEiJQIJt6zV7Yyu0z72VqVW2KPNWLlpKcdkREIGdhqs3c8M8e0CYLm1qy0DdhVDt1YKb6bSIwRwxa1dGMVuLvMOLtcgSVrN+Z4VFU0wK/pc3aTFlfS0iCQTemLbC565Az7JoMbSFREjiPdVnY5zbf2TVLbs26GvU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cb6e6506637818e8
Content-Type: text/plain; charset="UTF-8"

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

diff --git a/rust/kernel/debugfs/file_ops.rs
b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{

 use core::marker::PhantomData;

-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use
for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is
safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs
b/rust/kernel/dma_buf/dma_fence.rs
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
 /// Drivers must implement this trait in order to get a i2c driver
registered.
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
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the
duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by
some other entity, e.g. a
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
 /// - `init == 2` if and only if `value` is initialized and valid for
shared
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
     /// Note: The memory may be concurrently modified by hardware (e.g.,
DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause
undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a
userspace buffer:
     ///
-- 
2.98.0

--000000000000cb6e6506637818e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Use the preferred plural section names `# Examples` and `#=
 Invariants` in<br>Rust kernel documentation.<br><br>Suggested-by: Miguel O=
jeda &lt;<a href=3D"mailto:ojeda@kernel.org">ojeda@kernel.org</a>&gt;<br>Li=
nk: <a href=3D"https://github.com/Rust-for-Linux/linux/issues/1110">https:/=
/github.com/Rust-for-Linux/linux/issues/1110</a><br>Signed-off-by: Mubashir=
 Ahmed &lt;<a href=3D"mailto:mubashirrindbaloch@gmail.com">mubashirrindbalo=
ch@gmail.com</a>&gt;<br>---<br>=C2=A0rust/kernel/debugfs/file_ops.rs =C2=A0=
| 2 +-<br>=C2=A0rust/kernel/dma_buf/dma_fence.rs | 2 +-<br>=C2=A0rust/kerne=
l/i2c.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br>=C2=A0r=
ust/kernel/io.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 2=
 +-<br>=C2=A0rust/kernel/page.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0| 2 +-<br>=C2=A0rust/kernel/sync/set_once.rs =C2=A0 =C2=A0 | 2 +-<br>=
=C2=A0rust/kernel/uaccess.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br>=
=C2=A07 files changed, 7 insertions(+), 7 deletions(-)<br><br>diff --git a/=
rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs<br>index =
47acc48..7a863aa 100644<br>--- a/rust/kernel/debugfs/file_ops.rs<br>+++ b/r=
ust/kernel/debugfs/file_ops.rs<br>@@ -20,7 +20,7 @@ use crate::{<br>=C2=A0<=
br>=C2=A0use core::marker::PhantomData;<br>=C2=A0<br>-/// # Invariant<br>+/=
// # Invariants<br>=C2=A0///<br>=C2=A0/// `FileOps&lt;T&gt;` will always co=
ntain an `operations` which is safe to use for a file backed<br>=C2=A0/// o=
ff an inode which has a pointer to a `T` in its private data that is safe t=
o convert<br>diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dm=
a_buf/dma_fence.rs<br>index d396355..9c1b6b2 100644<br>--- a/rust/kernel/dm=
a_buf/dma_fence.rs<br>+++ b/rust/kernel/dma_buf/dma_fence.rs<br>@@ -275,7 +=
275,7 @@ impl&lt;T&gt; From&lt;AllocError&gt; for CallbackError&lt;T&gt; {<=
br>=C2=A0///<br>=C2=A0/// When the fence signals, the callback will be invo=
ked.<br>=C2=A0///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=
=A0/// ```rust<br>=C2=A0/// use kernel::dma_buf::FenceCallback;<br>diff --g=
it a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs<br>index b15e73b..047a98b 1006=
44<br>--- a/rust/kernel/i2c.rs<br>+++ b/rust/kernel/i2c.rs<br>@@ -237,7 +23=
7,7 @@ macro_rules! module_i2c_driver {<br>=C2=A0///<br>=C2=A0/// Drivers m=
ust implement this trait in order to get a i2c driver registered.<br>=C2=A0=
///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=A0///```<br>=
=C2=A0/// # use kernel::{acpi, bindings, device::Core, i2c, of};<br>diff --=
git a/rust/kernel/io.rs b/rust/kernel/io.rs<br>index 1dae2dc..fbf17e8 10064=
4<br>--- a/rust/kernel/io.rs<br>+++ b/rust/kernel/io.rs<br>@@ -1232,7 +1232=
,7 @@ impl&lt;&#39;a, T: IoBase&lt;&#39;a&gt;&gt; Io&lt;&#39;a&gt; for T {}=
<br>=C2=A0<br>=C2=A0/// A view of memory-mapped I/O region.<br>=C2=A0///<br=
>-/// # Invariant<br>+/// # Invariants<br>=C2=A0///<br>=C2=A0/// `ptr` poin=
ts to a valid and aligned memory-mapped I/O region for the duration lifetim=
e `&#39;a`.<br>=C2=A0pub struct Mmio&lt;&#39;a, T: ?Sized&gt; {<br>diff --g=
it a/rust/kernel/page.rs b/rust/kernel/page.rs<br>index 1c0796e..ab1562c 10=
0644<br>--- a/rust/kernel/page.rs<br>+++ b/rust/kernel/page.rs<br>@@ -70,7 =
+70,7 @@ pub const fn page_align(addr: usize) -&gt; Option&lt;usize&gt; {<b=
r>=C2=A0/// This type provides a borrowed version of a [`Page`] that is own=
ed by some other entity, e.g. a<br>=C2=A0/// [`Vmalloc`] allocation such as=
 [`VBox`].<br>=C2=A0///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<b=
r>=C2=A0/// ```<br>=C2=A0/// # use kernel::{bindings, prelude::*};<br>diff =
--git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs<br>inde=
x 139cef0..7bb6796 100644<br>--- a/rust/kernel/sync/set_once.rs<br>+++ b/ru=
st/kernel/sync/set_once.rs<br>@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell=
, mem::MaybeUninit};<br>=C2=A0/// - `init =3D=3D 2` if and only if `value` =
is initialized and valid for shared<br>=C2=A0/// =C2=A0 access.<br>=C2=A0//=
/<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=A0/// ```<br>=C2=
=A0/// # use kernel::sync::SetOnce;<br>diff --git a/rust/kernel/uaccess.rs =
b/rust/kernel/uaccess.rs<br>index 9c79309..e4b8267 100644<br>--- a/rust/ker=
nel/uaccess.rs<br>+++ b/rust/kernel/uaccess.rs<br>@@ -559,7 +559,7 @@ impl =
UserSliceWriter {<br>=C2=A0 =C2=A0 =C2=A0/// Note: The memory may be concur=
rently modified by hardware (e.g., DMA). In such cases,<br>=C2=A0 =C2=A0 =
=C2=A0/// the copied data may be inconsistent, but this does not cause unde=
fined behavior.<br>=C2=A0 =C2=A0 =C2=A0///<br>- =C2=A0 =C2=A0/// # Example<=
br>+ =C2=A0 =C2=A0/// # Examples<br>=C2=A0 =C2=A0 =C2=A0///<br>=C2=A0 =C2=
=A0 =C2=A0/// Copy the first 256 bytes of a DMA coherent allocation into a =
userspace buffer:<br>=C2=A0 =C2=A0 =C2=A0///<br>-- <br>2.98.0<br><br></div>

--000000000000cb6e6506637818e8--

