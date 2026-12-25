Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04C78606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 17:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZs77wVU
Received: by kanga.kvack.org (Postfix)
	id 00CC16B00EF; Fri, 25 Dec 2026 12:04:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F004C6B05B0; Fri, 25 Dec 2026 12:04:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEF0F6B05B2; Fri, 25 Dec 2026 12:04:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B81856B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 12:04:54 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 81A2F120172
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:04:53 +0000 (UTC)
X-FDA: 85583130066.02.EB017CE
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf13.hostedemail.com (Postfix) with ESMTP id C928F20010
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tZs77wVU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798218291;
	b=XWtsKEe8HC3wR2P+VfP7K34qagAxcYe05TSxeZAagjbuMWGqua4JwoyO3lI4VHIEB7DiHC
	0G3N6J2lh9EZxMz+MAneBqGgYrWQyB3QnMyQcFZ484i6x7iFFkza0nXTNCX+V2CCX+jenO
	z4akouJwaQD21D8acOxuYxnbF14wruY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798218291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
	b=fFjefb6w7zyvBdL91Qt4F42DshBiopj5fO5aJsL/99HTQufM4tmMjZwUQmOTfN8KAUE9ME
	Cm/LSoOc/0aNRifC+OGF7yK9Ok/koOb20N/KJO8+ic/xWezRDk31qlu84szry3Hu7uy++R
	Ighyc2F/ca8VAnbyxtXTjA/BI2x28i4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tZs77wVU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of mubashirrindbaloch@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=mubashirrindbaloch@gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2186288a12.2
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=tZs77wVUP0OadBd+InSJu7xd75LQfuacuD7GMY3Yxg6xC5mpt568I2rZbB7BDpBdil
         sUfpZ4G3hiwbm/bxshGZKehwC+ZcUabEwniug+RttthVQyG8+0iAYuxWkUnm5NDqlDtO
         KTaHQw33EX3pfHl6LVzoZ0JfIjVQz6EYhYrB+DwuQjE7tP9z2Wc9mfo8MUpWbvmUv5Uy
         fIErhXJdfHsiEbhAiVjjGTdrO7NbVJ4DgpkgTyeOcoy6ssn8NA7tVDJv7l0XzkcYpJGt
         wLa1u3Ogxhb8kGbKQCjDCP5HQmoqgbDD+c5O7T4Bbb0RZWuUL2+SxT7fUPR20eEdqAQF
         dwPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218290; x=1798823090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=eh/bkHD30TmbRibp2VRI+3Wty2LJz7iZiYKtRJC1/qAXLjoWW6hsw+PP9/9EblVWXb
         0Q3FMI3MmooJWiazanItEhuKhS2nByNSRXLBkk9SyOVe0Il2fi2j6j8OY43MX3caH8di
         bmS2pWCaPdD/jFjtBN7VY8vcvg59F+mKZ6txCGZSGBr/nwyjlrU8hjfdyYXOfDi7UVyQ
         zo+KRMbrYCSrsQf23LbZXKkXm+hIYqOiDtebupn+6q/hKIpcbcjPBlIQ+dHJ754e3rNd
         y3uO5Lk/c5t0aZqxjBB4ZtVq4ulbgZb5w2lBLlXkqty6ueUz24mwOC+P5MQW0Z5ytyZK
         WCHQ==
X-Forwarded-Encrypted: i=1; AL+hErEhQufCYB9pky/ac2fwSN/FJBtiTyfjBcVBFNbHRgyRI8UYiLcO6p6BqLIPlS7sRnOhfdysgFMJPQ==@kvack.org
X-Gm-Message-State: AB4q+uFd4mZ+OU3n0C0zXwAAseEkAJQK1k6lxXYF7n2EAAtefprfzYHj
	toTuH0tloj1pKmNkXc03vIQ0lr6D6kGVxI+a8Ov5my6F7/YLUAEc9eCY/2RPX/ddQrfCcOrD
X-Gm-Gg: AZFdTZcLGWybYLMwUhINByNMqdYxvin4OQx9jEI95JZ1ZcyAizC94wy/axa0zl19gSS
	RB1ECtjd1x+nAFoaBiGhCS2RbGukY25OuPEideSf/X/eE/52IRb7rhzULPETb9q9/WSDMRhxdqg
	dzBvMZq9INtiI6AhS+75qVHq5S/wvP22LgvIDpGoOB8l1BPIsZ+yWdvgmHMJtmQxPMrPsc6AAK0
	gx99kb6OsJheaQJgL619yiJwpH8cPjs824QsFI30MC/dbn++FirEnbGPmAtkqeduMDh/xGybv7G
	UfvsxFAeCXdjP27e42wS64fujljFEaS/wYYHxwDkIA6WDt3YVP4Jr7rsyUwmMP4aLUK+6MDpKK5
	kr+Kf2iJ9784c/G8jW7IuORCCmXf7xTurfKK1JOyx35O4V+zdOaVnUzF3nwuWBiH0lbek75UpHA
	uEhCY91Ud8dcGfcKEisx4SWt9JzKs2RbH6Lx9h++G+768V9i5UEcc15JDcIOUf9aOKYcAWw28i2
	vaiX/Mu9w9lqh3Uoin54LGJI5E+FzMYGbecVkTyZVz667H6a+wEeen5M+IEm8LK+7WAcXic4W1n
	gimLUEIH/4qSLUzkHNcCFOTFIBJdT9SNx2yh/zfSqVLIDQORoQB5ea2x0jfn0drIh9nRiTxe0+8
	4r55q
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591;
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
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
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8ghkgtc5wqxx7yg3jcq11a18togd6nj1
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C928F20010
X-HE-Tag: 1798218291-641251
X-HE-Meta: U2FsdGVkX18e0wHviEMlcrA08DvqDY6SjcoFN5fWN1ulTXffgQvqoJtwFNw6wTbFeRFWCLCyJYndkw9pvyF9aBDKuIXYFMe/ofkNhdGYzYHJsPfSRRY1ym2XTpWe+XWN5XtlCAC9v1SmM/rjbrsJxForXmtDa+ms+lextWiMwix8I1H/wgjeINvQSZJx7AVNYTNNXxObyjIG9JwXWVfd3EV9mtczFLHm4aaX+8F9KQCvm3Xwtwkc6rNyRZ1r7jZRRbI269fwg5kggF4xvZxDru4g9zFJNz2PyvmURkWGhbfXqohTgSAmUq0V+Ameep+S0dBejMYr1acldsbX8CCwYqrfCkZmU/TTh0dYIoVVRmJDZllAh5nMzmIToNtEWHXFm5/+e3cXyPv7rh5d+P9330hB6cbwKr20el8qc/Cl49Gt7vCqWg8P2n5/yF7scRO2ehvglzs82saR5A2WvpVy+VyzL6ABKvgAlPxJORhRSMHQRt9yA8Yc6STPWzZ1ZqTFqeWkCyWU1Jt0PB8QooOBuWFjH5dYJBWLSjb3nOmcr877B57CG1KSuiDS/ouJRWczmWUOCAfxIXuUIcjvGWC4F+4+GNVuunDekqWGdgVn6gNDqKZISqMbQEWtYdIzaNq9XvadpWzhZ4C1fhVDcmRurG5+3hJ6oEUl6jKvmIHv9nbr5vNFfEYCGYhowRN0bzFPVUwvhmtQKjZF3wlQyyvS0bYZ3ZLlpZijdR5FVg7y2K1YhV+edpLIkTERfHT10rnN09514F6PdX8875GRFkmURZHxICsssyJJpb9x36fDoscDb99FB4c1QHoKJSCRlAoTTazhmeZ84DHxgl7Mkw2TDIDzvbUt0ig9CaBYh7g/CxPw4WpDUVFADvapGrkCt3BSryIF1Nz9FMoDesTIM4N4izjusu9XMFtvg+bzZbBaHg5Lio74vjjJxH/rXF65X1A0nBFF/2peVFy2XbPXjcN
 tW6hVPSA
 RYongCw6jAPAKudZSC+YYjH46bt1PI1nQiMGhyyuxYRwPzd0FyEEJFMDqchb1oTnfCBgvmqJqqjAgNHXhGN3DpfXR6B8bqJEe1kvlwmJypsJOeWDPZ/tv4nKnN1FiIKjgtGgpXSGwI/l0mV26wgks+vJKzeYfOeWXC6z1W1peiSqlMOwdYx/zypMAJie6SzHZByJ7h7N36rifWDFVKRvo0pcyMJDJ51hcxVeC64SysWf5YgneiUZ/eWkLPiv7b2rIfP52Rdw8v9jRFN8dWSTUH7nl2SKsuEQ3+elPG6rCV4JKE02kjEV1p72eMGtfaPLOCwq9cLAG/Qg44MWbxnvx72xHzeMA4yl1SrAiUMqLd1GU/OMo06AUBStZlQi1RPFL+k+xbqrIJExnNIaQQeYQ32S4+m7639a1rojm6go8f7j75/6skQsWiAbX1aHXAxD0hWJrgjq8vizm7/OLzAee1/AYj/PHxKpDTgaAxH2sg+wOI2spLKsm1sNo8Qsh1TiHVquZ6xTak3OrpYYIXlb7nQYhzfkt03MCiQ8AT+A7Qbaq6bGi6XFewtC8gDmkb1qCe3UoNQPvpXXCwBTgSkwMx7gcZDIa8vKE+KZ1Gpeife2KAUSRCBzmD0+1PviML7YX2ve3E8DOQOH6K9T/Z0J8g/J2R/uEwDbNqfu+H0uiSVJ0QsVa1MOmtoTe+4gNlJ5u89Bwo1bNzNuNsZcRnHkxGoXz6tpFpOIedSkcKiDFgHvfygMmhABvv+fcb86p41DZ8XCRGYJFk4kAY34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0


