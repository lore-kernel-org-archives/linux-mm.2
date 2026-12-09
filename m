Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39E85606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPtE5iBy
Received: by kanga.kvack.org (Postfix)
	id 6B2C36B05B2; Wed,  9 Dec 2026 10:30:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68B486B05B5; Wed,  9 Dec 2026 10:30:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A2266B05BB; Wed,  9 Dec 2026 10:30:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3400E6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:30:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B2C77A0441
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:30:56 +0000 (UTC)
X-FDA: 85524832512.06.D6AEE21
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C2493C001D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:30:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hPtE5iBy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830254;
	b=oS361+CVKIqmoPtl5ms1biCP/FyBM5N+cY1YkthMeM1TqJ7zswYhAqEWX3NaZiVbiOCt9D
	H52cZ2DPoptorTtQDoBUQjZ4FCUxxwNy1550FYyqa3B6RrJpRa+MjfxzBzmzVoY9A/79wm
	/9LVza3LBGLVXs1cgiMNsmWPOdJHaPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	b=n7+4WFs6OBLK0/8ozXC4daLYcGhjeZ7gzEJZot2tNVdF4/pJnNqen4XmKPNC3Evgl017P8
	vF1mNRrmb4d7b2jqSPGgi0m6wn+A4zWXeyJ4wJM+iIU463Tv+rqkqsGqY4JfzRaPhpAm2V
	oPYsbcp7T652Ejygdx/zN78tgzHmNZc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hPtE5iBy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3864562517;
	Wed,  9 Dec 2026 15:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4EB1F0092B;
	Wed,  9 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830253;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hPtE5iBy4lNiNiNlAdaUlcA/0KT6hpUTwD+uXhWsncxXBuBQzzkY4QDxGm7qSWA6A
	 0fjw8A3Z8JP3MitkF2TZ/5naRySmNyHMWZvwlQgrk4gzO6pKxx7Nsm1RrSQc/SAZ+4
	 gHNxqc/Mul4QbgmrWFeppL7iwITLc78OCuhFh5/F+6Sz3c7tQPsJqmVL+jobzXVLrq
	 eC5TU/dNV1lICZ2LU+CgLWyyODxZjoyULmZWG2SxORJLpVF7NpfKfx7TJe2ltrGwZ4
	 2kWMCaHnTgVzHpsq6NZV4OgETNzO/LkeBfcR+nhQz1gerLhxRhWB0j0OjP5sZZW3u/
	 7/qXfJYirJXCw==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Wed, 09 Dec 2026 16:29:57 +0100
Subject: [PATCH v23 1/5] rust: alloc: add `KBox::into_non_null`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-unique-ref-v23-1-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
In-Reply-To: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>, 
 Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
 Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, Ira Weiny <iweiny@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Markus Probst <markus.probst@posteo.de>, Ira Weiny <iweiny@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 driver-core@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1214; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=nnq/EApvqpnDipb7ZMMGHyUc30IDlzBw/XCY2d2nR2I=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGXQSH3DVk1WUoaG9kGP+6bEsz5V7tNvchXKhR
 OR2+J+pv4iJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxl0EgAKCRD6UCkIqsW9
 0BwED/9vv5x+JsZHaOPPET2lwnkXor5spuAYTcZqSLVXfZa7/JWBAef7Z8HgIysNXS/7miPOUsb
 EuEICeyoKKlRtYQJhbvdimTdD43yCleCOIN8EVjQsMTnLRXc8vDjrhD3ALySb9WLvUKCDc6Bwkd
 K9Yymx4z1eKSjBrkqtB57SFwKq09tdeFpruV9lAzocmJry5WNRj1a3sCQsUjm/lSdPJ/UHz/Q0t
 agegNd7MAraUz7S9uzFlZydWQRNs4qr56BEKmSnsyy5rUuQe1sSr7bt/G0Vz/rt2ILCgjpl5Fpe
 kC1fzD+KTAGrEnx2WuDGMBKjuaK6c6ZVtyTvgTLjQ2cttuRr/wW4jSK/jBIZUiWsGOUCuxOxasg
 O5xCk5PpIEYqdVM41R7YmGqeTv6eYUgufYRHTetZLR8oNVQMz8rhTF95VCSU+NzcE/1izD/cPPM
 apjK7AJWFQ+b9urCHX1ZrvBv7yGWKUtEb8dx+Sllh//TQtqyjIgRtRdmRsIppwnzeRW0pzcPZTh
 FePLtqbOol6ioIbOJx93ZpbcOGICxiFVWvUNHjcsSTZgr/9H+G/bD//cpPgIHDO6Aj5WKVZozNc
 s+WKv+ZtnVD/se3TqeY50P5g/7LYLQVTyAE9PVD8+LDZ/AObx+3QHmTpFHAI41lI0uT3ijiEdlS
 yPeyHVUS4sm8pyQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Stat-Signature: 7zsfnmw6h68zyohuajxn48qoyi97sokp
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C2493C001D
X-HE-Tag: 1796830254-105672
X-HE-Meta: U2FsdGVkX1+BbjW14UQpx4hql2sAddcE/Xuoh60mckCRCoY7PG1DwR7rb2aTV0lSUCDlmkbomcF0dUEFb1YuOLrjzFufUUNphKgPooYCJ67VMI5rNZnT2q7agz8ZqBFXF/xYb8sPirc3mn0QA5n6lfegAVrVL69/eUZe/eSblPdic2rtf/q2fAniekeSoF1+HL3c8Mww5vIW++L3QnN1EbQFsdIrmHY3Mb69IpJRJB0IrGDsGq+cYHxVrrnXq+AhvvKGGNl+l8yXH4vaaYys6ewuXNb3zoDMkUIe/PAe22wkw+W1Oaoa0HZZVymoj2R5ZSWDIrccZtEijcYl/CC0U5l641wvNAAoFAAmRCi8R5zHKeH59ZE88/hFbRUFYMtEle5CVRYgQTHYYafIIV3cGAYGh0OObOwsoRxmn1aBbNfTW0RCXwGFqSwt8p9A3K0xy2H1xi0nEuXq6wgtMxKKbuw086m0e+O6TzmEkfilezPuI0I3a7jNeCRw3DAVcAaLFI/PhfPfnpwuR2yprjM5exj5Aj5SUOYpLp1qXqo+q9pzHLu5NnZAh0xum3d2OhAqOcyXM3hGrrAQ9JALzyOjd0p/B3T/qWqbumW/MSADv8tWXOrozFiyn7mmtZim2ic1j+HxmHRZsDk37fI8zkLd047FRMm+KQSxVj6Fxy36u/tYayPf0CbWbrPDNEjvs6mCZAy4LPmLxGRC5/pdP2hKZeVdF+Vt84N5rgXz6DGLSZeiywoK3sQ37nu1KryeYHUCP30k4ptBZT0IfExoF+OlEH4fC6K9e+qBxr4S60CDHFpF9PuIfOECHljnGPduAvs7esMnNDdidXWf3EVBfZTRvRntl4dwPI39AvkykQpUm1EfWPmaTM6KwXB0k3nUjOOeeNyWX+h48A0WwfOVXSnaRFyHY+DqZUwp6AqpvJY50m5GATotvCpx9OSS3laoNo584zGLUxT9lWstaaY+K82
 ctw3UKPk
 3myCVKEG982FTml6qULyRAxtfqI+kduQpulUUQGY+JZavVQDf4uj+w/LXf1QdW+fIa9+tBsM8oXAEjx+UGtyMbWLyo6if4k8YBEERaQ/rFyyTw46eZV+FyChacwxngPSs2svLrNy/ia8qrvmX/1lil88JQFlUfwk9f2aGT7fb9WoyrlCX1mWYHENmBqMIDM8Z/zCU7JOlgbWCqtmRv/SUWEOqg18cjdPjE/Cu4+WovHyYq80G9m74D72eVKKnwfV7PkGwJQ9mnZlG2teUMyjurlTNrAffvR90BQMhVaZ2IOHN8ghqBZ80lbvSdyuAAnEwwkZFJ7AylF9QQE8uTk3OWkOlvwiZqsaF7eAcZz7364jAB1IfOPtGRubwlrY+p9SDBj+RjjtTNrw7+dr27OIXR+RXlksw8Z4A7G3jaUqx3sqisU5rSxPwvYB7GgaTKlJbguiHCHO3OGw0xmC6I2gMwfg4lM+10YPml0jlf/vbTLvjR81d2QzNyYhw6tQ7Ky5jZomx1X4R7BpNpTlM4RXPaR5TE2QsGWFPawECjzV3Zpt3V8dW3B0MKrvN3CUapLVVZfo9Z3w0kR2REalFnYuhlytmxcL54ILUG5fknC1AI2qEiF+LchFXfbleztuJIId4gx/T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a method to consume a `Box<T, A>` and return a `NonNull<T>`. This
is a convenience wrapper around `Self::into_raw` for callers that need
a `NonNull` pointer rather than a raw pointer.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Acked-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/alloc/kbox.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/alloc/kbox.rs b/rust/kernel/alloc/kbox.rs
index 2c929eb1c3d6..7e8ce3b36673 100644
--- a/rust/kernel/alloc/kbox.rs
+++ b/rust/kernel/alloc/kbox.rs
@@ -211,6 +211,15 @@ pub fn leak<'a>(b: Self) -> &'a mut T {
         // which points to an initialized instance of `T`.
         unsafe { &mut *Box::into_raw(b) }
     }
+
+    /// Consumes the `Box<T, A>` and returns a `NonNull<T>`.
+    ///
+    /// Like [`Self::into_raw`], but returns a `NonNull`.
+    #[inline]
+    pub fn into_non_null(b: Self) -> NonNull<T> {
+        // SAFETY: `Box::into_raw` returns a valid pointer.
+        unsafe { NonNull::new_unchecked(Self::into_raw(b)) }
+    }
 }
 
 impl<T, A> Box<MaybeUninit<T>, A>

-- 
2.54.0



