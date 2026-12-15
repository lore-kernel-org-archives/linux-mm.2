Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32CDF606A32C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AI7pZ1k1
Received: by kanga.kvack.org (Postfix)
	id 391F96B05B8; Tue, 15 Dec 2026 06:48:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3693C6B05B9; Tue, 15 Dec 2026 06:48:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 258166B05BA; Tue, 15 Dec 2026 06:48:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 010286B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:48:55 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 791F31C3C98
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:54 +0000 (UTC)
X-FDA: 85546045788.21.4F03EDC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 960AA1C0016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:48:52 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AI7pZ1k1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797335332;
	b=KLgCNm6yxK1+aUhFH1hH0uoBG1PgnlzLPFGiG2FyrBamtZnn6fYzSEIxpmtinvCRkkBY1w
	/CYNyfkv4Z57NLsHPDgXSnjn/kYuLJNZrE7KUXvWldCEyN3Oxx4Id76VEtFEF3RZFskO5r
	IFncfSrSxIRsSKfq/wz/OlV544T932w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797335332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	b=URd2haokPC6OsfJoO4DeZdRqs3fTLW7YyyAP+BNKZNSdmg6Shab4JEniFIvyCsxAHMrRaT
	WHM5h4lpxhGMkXUjzzfAbgQ0zOxiNzHMySnsEMsXF5Ze6c1esr7I3Spb8YNMIVW852rqej
	SFz+MismCZS2VmzvD813NbnHq4Aty+k=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AI7pZ1k1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9186641712;
	Tue, 15 Dec 2026 11:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9009C1F01565;
	Tue, 15 Dec 2026 11:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335331;
	bh=9998Op+ciK4KzNkfg/cHkmiaE6KVNwv+CiIQ7yuk35I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AI7pZ1k1PCCMfFaSRi1aabbisEht445WKEbJI0Om0tekJIihKI0S8L6Z+FAm81S0u
	 j5N8rk86kevKLisLzbWqt/uNmWzfVmW55aYt6z00m1B99fWA7idtWCPTfz7dAw98Xq
	 ojui3r0zr0yDS0f/Jj9Eye4o9iQ4xMQyIFGgU2nmosQ2uDzIgL9ipUVIhjqobIHX+F
	 T6wyfIeDlNgm0PmkiqFo8+ggvW0iLZT1RspoOgywiS7N2cNbabCS+thLf+DCcqKCB5
	 w86BVxKg8AwTWVGmyGOvDXCFfaq4fC1kcdGwwsecaU98IuK4gMi6O7QuUIIoNzB69A
	 JoC8LYt6sUGkA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Tue, 15 Dec 2026 12:22:05 +0100
Subject: [PATCH v24 1/5] rust: alloc: add `KBox::into_non_null`
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-unique-ref-v24-1-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
In-Reply-To: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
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
Cc: Philipp Stanner <phasta@kernel.org>, 
 Oliver Mangold <oliver.mangold@pm.me>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 =?utf-8?q?Beno=C3=AEt_du_Garreau?= <benoit@dugarreau.fr>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, driver-core@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-security-module@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1214; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=nnq/EApvqpnDipb7ZMMGHyUc30IDlzBw/XCY2d2nR2I=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrISLq3j7pXw4olR+9J0c4zW90XlsKRcPG7Ub/c
 kgMq7sxALeJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayEi6gAKCRD6UCkIqsW9
 0OoXD/9m8eIJw0xarg8IRxmo10fwheQpXXQKfUnTWkhBTlDhXRvL5QWGSTWNzRyJsKu4mMsWFpM
 GuPeocyF1H9YWfpInVBAnXv1RmOYaUeUbm8ti88JUoMV2UFhKrTqonat6/zLgjnsco+Jk/Z1sZd
 agg6GDl4H3PtEyUZkC0zWK2qbHeZRZeFcIvkqC/Q8QCMshGP9t/u9nDzIgtEcM4FSvo5h9fXXIZ
 /9+ZliR0DKuBPLLdZhAxyd8KkdePO61CEt/n/T2CBq1wCJTxL5CAnGVCCyuFP8k689gmkeoiOyH
 umCw/KB+1a/W5vbZqCmbRJsmyPceb6I1G2r3LpUzJWn6fEJLntuAMoMQh8C50eyn9UVoRw2ofml
 oC9JAU2eMvzGKxK3wsyRquUvZAL81N5AcJe4O2O6K1ZQyZ59mQn7lCgXkqR4RSMgzjJ1zkfALZX
 X9mkJcy5N4XNW6Gx/Ii5YXbXhanYsWh52TS4cjguOebbW5bH5L+I+wPBtSzdceOgGUYflXBuqZW
 1nusn9oqT0LNdUSATifE8YjbhKsaTH1XQmwwWDW+zqkuQFMUjlalT8rwX8nPZkfLGVkH1RZ1515
 3rX7uYaG2cEqiye00cCZ0NoHFYBksIDejGj5GU73ElYpoWM7tTqTMnHd109M6Gxo2NdQGPY02I+
 DcPFD1DZQUOVZaw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 960AA1C0016
X-Stat-Signature: x5wi6g4k1a4eq8m1jpa51bbwmhnyyu9r
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797335332-171309
X-HE-Meta: U2FsdGVkX19wm7E3gFtYfhazay8XzvHtIdUuS4s5soP4CsBwF6kt1S6qxZDlgJWT/Hf511hYY4I2nUqIjoIcMc7UWGxSg2m/kiYiIby44sqcKnWRyZuqIuX2dB6LIAaObmiNjp/hmsCQDR48k1ucYbxVk0jOJYLgs/a86ERhnseaRii96IThLSHLlWSxIUhnbqHL5AQ66aY9qlUlTWKEM7f0J8GhPENiblstIF9OvNOAyVYEgw2b+xAdyIjf0FGvQoeBPJUADn79JkkoA9Kcil922OfkJIBZWgcn6In5Bo1EUPT39AFR0s2u1LbguqF9xKvgLDF0SsWw6FG4zTWe9OZl9wacvOYVtTxlhO/GZxZ5SykMVXRYp2LTtqSLZl4dC69NPHWBl2v+LFqjapwyDGKdGte/n6KN6aScHHezyvFuAjQryy9+ugH/72HYYRGNgHjd/sixubbNncmKUwAVneQiE2gC+emtdpkXqLoE/GLUqthzm+lN/dVYJq+Zog8fOb6Hjn+9ISUK48yxmJEOBtJyJwlg05k/Rfd9bxxnvlPqXE94ddUR5tNlVRrhr95FXeWh/JynN7UhDymCQ69Jdx2oGJuI2hzIzVraWp8hA9lvfRauTfsx0jc210qOmANFygd6/s5uiljJo8fmT9aFpjzEoLS3ZmUa6S7ph8b2TjLXo4e+eaFLDI/eL1UkNygOM93Vojmw7UeJal/iJVavPRBo9WwWYB1GDOBZ8DhX5iCBMnjfnS17jqikPAfOHVH2dvdp2KrLHAnowHYxKtUDLlU+KiChq41FjNCKHIHoqtd67JGekxJ501FPs1+rXbfAodKnJhOc2KwOjZznSNoMvyk3oYOxc/u7FN1RYYmff2adGNlL2XbYoEV+Cif5V4L0Qy6xYUUmHfMUtotVcdlwa5//uRqPuw2h/fEtQQWkMofH9GSuS0tpVLKFfTeF6BN04m3RdW6kuHswUyvckgI
 ooHCA7JL
 nvwfjRsMvjiTgZPHO7CNm/Qpx5+xHS13fJCI3UuJ3Hn7xgxD/Ytu2exIZjBG59HGsxz1LwDTAGrRfisMqAgLpz8NiLpzjKm+Id/eNWSW4cBvfrpgSPnNEnLbVhF4puXyaNjk5H4Wf5HnpIgyft8QiR5C7uYAaARy0Vkov5dRhGp6A4jtczKDcd42ExJ90f72pTeazOb/qSPfhQD9hudDWXNHH57iX/btFMw+xTMiK0GU5JkIuBQCdug1c/E53v+C0uq/baD0wPqpEtSrJ5j5Ejcyv8Gc055yQPE9xsP++XgrFrIpX6Q00RxSEyRY+23hCmI4whaRY20EmCD8QX0xPElQJRCGgLNBgAgJiM2qWhJ6sUr5xv8/KjXR11pBx9WdT+n1P/H1p+IPiZpRGvR6TI6cCWyoGuua3kAjf+n+JkbtAnfScSXR53qWwoZX1IN6hen6CeSU08SLz0j47FvITnnObYE5hLvg+yFydMdZWUoQNa8vOFyB0fCe5/GLbxud9AI8pckXVOAOxFVcsmlCEDKp1xrbIpThwXXSPQxgO2746oU6j31cm29rNk5pK/zFQUgBDUhZ6xiOStoXxbUAE0iZT7gN+6Dmjs/2hWGTMPNm5ZAqZ6bcEgqVuylbchOUhkSVExlByBVzOeHY=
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



