Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A42606A6BA
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF9Cz9vh
Received: by kanga.kvack.org (Postfix)
	id 3809F6B05BB; Wed,  9 Dec 2026 10:31:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 357446B05BC; Wed,  9 Dec 2026 10:31:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 247876B05BD; Wed,  9 Dec 2026 10:31:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B4F156B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:31:37 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3A2F840443
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:31:37 +0000 (UTC)
X-FDA: 85524834234.15.6401A31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 00E6BC001C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HF9Cz9vh;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830295;
	b=vGlddr5nEyHWcuTTSmkdix4TIR9aC+j+YH2o3+obzyfy9Exl8z6LVeL0c8KTgKE7oDXlxC
	4ZgzF7F0XbrDjG5f2jCCyqN9wmZgOk2eiqYcOkDr0b8uLJ3tUOxT7wlwGgsAbIH46f9x5D
	uZYg8W2UJ6L9Jd+xrctKNYVg9qtpLbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Fso2VpajZ46Ba4D+ZM4L5YMkbDn950bP9hSNgTE73MM=;
	b=qDQw/yUzWJta07QuQA3lAPEANnqhNIGm/fvaj9IyoKR2++pKZAcPdDe5IWvQiiEe0GDw3g
	eYg/cbZjBeIT38dbPkPj9aYi4goQPVbAhxqrFbCqXVpqvBvDBUhSOUxBV1Xa11ZvIpiwCv
	Upteh90IvuXZj1GAtt0BAp7+fF6zE0Q=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HF9Cz9vh;
	spf=pass (imf10.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4627438A1;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EFB1F00A07;
	Wed,  9 Dec 2026 15:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830293;
	bh=Fso2VpajZ46Ba4D+ZM4L5YMkbDn950bP9hSNgTE73MM=;
	h=From:Subject:Date:To:Cc;
	b=HF9Cz9vhjLpcyrk5b+J/dxuicwjtiabGwWcRgThhycY7DQL0Q9yfht0W9fvPtvl3A
	 AprEYUaQHG7jHgkl0ivJ2biBY0rZeRDDfsHUYA6Ydo+390t8uVoKEF2jEfZgdTWIX2
	 JL6uZSuiMdLVhF330hgKSQnbhu+8+v5C+pQ8B0NYQqzsKWeG8lvFUWFMh2sRxefrEg
	 mElsG07rDd0BkHAdwQJl5HQMhxfCtVmRNmyw1lN3En6f0nKXDmXQYA2+CusIXvo76V
	 7K1flXVh1PNKzzuVmaZQ3jIHuP/RArA6HPWnS+rtrWkGts3NGM+dqlMmrCW2zRwPJW
	 RXtyWUw+9EteQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
Subject: [PATCH v23 0/5] rust: add `Ownable` trait and `Owned` type
Date: Wed, 09 Dec 2026 16:29:56 +0100
Message-Id: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPRzGWsC/2XRzU7DMAwH8FeZcqYodpoPc+I9EIcmcbcI1I6WT
 aBp7467A2uXYxz9/naci5p5Kjyrl91FTXwucxkHOaB52ql06IY9NyVLQaFGq422zWkoXyduJu4
 bpD5l521PTErAUYrl55b29i7nQ5m/x+n3Fn6GdikvOU6jbtc5ctfoBnyKSBy7FOPrB08Dfz6P0
 14tSWewK416q63oQIZzcFG7lGrt1vqhtxOdELo+RYCQTa39XbvHyb1oH9tkMpLRkWodVhrtVgf
 RLWsXbSCXW19rWmu31SRa6j51IeQ+95VGfdfh4d2yROlN2hvrPEKoeyPcNcF25wiiORi03ngjo
 9Ua/zUAbCdHXP5brshIhHZ5o6/X6x9x3IqqmAIAAA==
X-Change-ID: 20250305-unique-ref-29fcd675f9e9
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
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, 
 Asahi Lina <lina+kernel@asahilina.net>, 
 Oliver Mangold <oliver.mangold@pm.me>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Igor Korotin <igor.korotin@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13816;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=4VitAMEIyuLtn3Ag6MzPDQec6KH5CUBgqn/JOlpVXl4=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGXQP35MEUR/0tZ2QkgKBVtYmrR3XKvvIa5y3z
 PBf9LI7h0aJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxl0DwAKCRD6UCkIqsW9
 0Ae5D/4vUtf4/XWT0Y8sPFX80GGJlxZZLWp5XLRsHtxjiYBZfbnwRa6PDIdUXMk/sznZtkZGLVR
 HKmNTh4l2r/xbZdkHnNdIKECtgXi8HDR5dDYivzHGrC2O4zwNyFjFZOJjoJ84RMY7SM04myv51p
 YCP3dv6bfLmK+yo7PkYFTVPqEZcqSDE9MrXAUwcJZQ13kF72CaE+OxZ9TpUYmb18nBd0kbPg9G7
 kN5EKUGzFZobdJIoVCZfRMpfpnYzLDZlQujaMmYkpFBYa01w6pZ/OYQiHqVJ755/mt3jXjNcIUi
 5khhfLIUUqhMtzRVyddLjnu/2cDwQldytAB4I32XVNFa8YEVoJ0EP/yggEAp3khHoK6W43HRaEQ
 u8VEm0ypazHvZAW14ikCtYfemoOb9zupdnVjlxtMaRYzN7eingKoB2ykY5AtTtIRBOAMJUUBWNP
 fqnCmECjG8/ea9BLN3z/tPpxo9dGJLPRBHYSZ3Gijs1SAiB5lqdrhkcEcOKwVFWqhM9caYCM2g8
 qhSlpJbRhTXbnaaljzPLdPJplYpZZ/aZPYbarwjxwy9OD3JlDGTcdgnfdfMNcx9m8Y0Y9Sd4Mxm
 bro3sBJoWMuYcyFXAz3xo5LI4N2js7RDQZHL5o9xbFw4DgBitJJ+CZDslexk96V/4icVW3nBD3P
 W+Tl901zHOZZhuw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 00E6BC001C
X-Stat-Signature: apcno9cay79cbexmj3bkhh3fs7g7oe3o
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796830294-35329
X-HE-Meta: U2FsdGVkX1/FZjQViN9zdyeTpOredCtYZ8ddobU/6o6O0Yf0Ie7tgoRuvXh6PEmcRDmzIp/YgnPbU2AbKZXYBCOc0EpFZBJduv9p3gsCTuiQe1ZpVxY6yXUuaNYmiVsyu42wLH8d5J+VG2mpNInso74sQoQ5FiqIsDMypUTQyr2/b/dLDXt8xLot8/8JtMlmpUQ1LZntaohouvvW9qBrUfEFMuHIia+Wd8J8PIfI5cXc01g5CC/mxMMM+tJlme7lTF0yE8y+Fwhm8dk1PEtzCI6dk48TxdLcU8GBQRt3kR4ZXsdlWIea32AlZAACsoIf+nM6iskbfTr9o2qXHixx763zMH4zf77C4sDLQxBTJwY5MrHwIX3dIWyuYtSjRxznK8tVKTIHsTLKXjhQ2JeBWuaJVN8ME/xiGSCx5P7s1VBEXqIhuhPHog4DK4oZoimgqPM78snw2HLG387Y2N+LkOfhRLrhjUyJd8ImCzIdMjVoUpqKvWFM/SUf0IEL7fulBJZJqJmePIHCMjq0nRKPzMGaITMO5aHgJ1tf0SlqPBfY3OQLAuSxpex0Qg3E0ul0aFRLryoOg7NbX2PDTFG6rWHQehiWWA5FdrMlfL7QJ9usQCGLAEwWfwfkApZdc/JSepxryAY1EK8eiSbvNNFg40QZQyjdhnNyhIRcK2Yqj5HOSVj3aUHqt5HfZMfPBuortZEYh+9lhVVyiqhI3xt+4NQTVQRl9yW4VM72NSunVbzdUQOxdg535GBmn7+t/5JVMGM1eGUkOo7wlzHFP4I7I4jVwjBgSMHY8TmLMLps7xzGoNfPiiSgGbFkxDldHL4JhEnrQrBNyA9fy03VFocUPx+vLuY72ix0EcAJp7ioF1SivpSPrqBOkhvtdo54vUdONex2TBemqOFqdiEAeVL2lUv9a/b/O7G/rqjPEYSrnYbKIkZ5SbDco6MUdysN6kNnB9InOWRfP1/LYLz01zc
 7j/6Jc9l
 oFAhUYCMplad8xzrumH4ARer02HmBy/vZPUAs7+AlkQVawFIeqciEX5avC1YzpFmCU/4JLWf/eI2IWM+s4bK9L6tpVxPucxkpA6dEG+Mhje2Jkr/BuXW6O2/fqUjULu1pwRVVbYy6hgVc/QIf5iFsI5EoVr9PGwmXAloeCtk2CJBFlMXTK3QfuugV/dIY8w1pdoEcybdtkmnrXRpnhjf0sQYYmZUWDidygDDhxOX1DbNtV6M1cx8lCi2P7UxfphAeHUx/YKo/1ho/dHoGaXKSMH8SnJM2p3ql0EPW5r+p8+OgTmR5gRTnF2wbuuO8G3NlX/92ZUzwi0PMi1SNGyfBqDTFtWgd1CFHc2Yc+0UPNHqswTigI9fELTYNexO8/4s9HmUKVdQBM3vkqYJ1D+0tEcUempR8o1LVcngZablgsom2dP8EYvY9clCQ+kaDmAYF3SCO9gEW5RlnnjhjRF/uarHPsEW6r8FR4fQ4wR/7QVwjH94nw01JzkNRpL9QNcMgLazy26SpbwM/nURDU3kimLhUY6MAm4V5GneDR+mSi15pALajXkGWQQ0pMzf0h/FEHjX7x36PEJkDFi8rz838qoMKri0R7CQW3e0mal2Yig0lCrLprabVWlSov0cW/ZFHBirfzDTT/ZfydhYxyHNGP1b2l2cYQdST/YhQGAbJk7Ey+iWZHj4kXafXXD6CBPxuZ30C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new trait `Ownable` and type `Owned` for types that specify their
own way of performing allocation and destruction. This is useful for
types from the C side.

At most one `Owned<T>` exists for an object at any time. The type `T`
decides whether other references to the object, such as an `ARef<T>`,
may exist together with the `Owned<T>`.

Implement `ForeignOwnable` for `Owned`.

Split the `RefCounted` trait out of `AlwaysRefCounted`, so that a type
can be used with `ARef` without allowing the `&T` -> `ARef<T>`
conversion.

Add the traits `OwnableIntoShared` and `OwnableTryFromShared` that allow
conversion between `Owned` and `ARef`. This is analogous to conversion
between `UniqueArc` and `Arc`. The two conversions are provided by
separate traits, as some types cannot become unique again after having
been shared.

Patches 1-3 implement `Ownable` and can be merged on their own.

Patch 4 splits the `RefCounted` trait out of `AlwaysRefCounted`.

Patch 5 adds `Owned` <-> `ARef` interop via `OwnableIntoShared` and
`OwnableTryFromShared`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
Changes in v23:
- Merge the imports added by the `OwnableIntoShared` patch into the
  existing import blocks (Sashiko).
- Reword the commit message of the `RefCounted` rename patch.
- Link to v22: https://msgid.link/20261116-unique-ref-v22-0-12029383206d@kernel.org

Changes in v22:
- Rebase on v7.4-rc2.
- Split `OwnableRefCounted` into `OwnableIntoShared` and
  `OwnableTryFromShared`, so that a type can provide one conversion
  without the other (Alice).
- Rework the safety requirements of `Ownable` and `Owned`. An `Owned<T>`
  is now unique among `Owned<T>` handles, and `T` decides whether other
  references may exist together with it. Document this in a new "Access
  model" section on `Ownable` (Alice).
- Allow `AlwaysRefCounted` to be implemented together with `Ownable` for
  types that allow an `ARef<T>` to exist together with an `Owned<T>`
  (Alice).
- Justify `AlwaysRefCounted` implementations by all instances of the type
  being reference counted, rather than by the type not implementing
  `Ownable` (Alice, Gary).
- Update the safety comments of the `ForeignOwnable` implementation for
  `Owned` and the conversion trait documentation for the reworked
  invariants.
- Split `RefCounted` out of `AlwaysRefCounted` for the fwctl and serdev
  `Device` types (Sashiko).
- Split `RefCounted` out of `AlwaysRefCounted` for `Fence`, which is new
  in v7.4-rc1.
- Relax the `ForeignOwnable` implementation for `ARef<T>` to require
  `T: RefCounted` rather than `T: AlwaysRefCounted` (Sashiko).
- Move the documentation updates for `Ownable` and `Owned` from the
  `OwnableRefCounted` patch to the patch that adds the types (Alice).
- Remove the empty line after the hidden imports in the examples (Alice).
- Document the type invariant of `Foo` in the `Ownable` example.
- Drop Reviewed-by tags from the patches adding `Ownable`/`Owned` and
  `ForeignOwnable` for `Owned`, and from the `RefCounted` rename patch,
  as their safety requirements changed.
- Move `Page` changes to their own series to be submitted separately.
- Drop the patch adding SAFETY documentation for the `ARef` example, it
  will be submitted separately.
- Link to v21: https://msgid.link/20260910-unique-ref-v21-0-e83257373062@kernel.org

Changes in v21:
- Require callers of `Owned::from_raw()` to treat the pointee as
  pinned (Sashiko).
- Import `Page` directly in `allocator.rs` instead of using the
  `page::Page` path (Danilo).
- Update DRM GPUVM for the `RefCounted`/`AlwaysRefCounted` split
  (Sashiko).
- Rework the SAFETY comments in the `ARef::into_raw` doctest to
  justify the correct obligations (Sashiko).
- Use `sync::Refcount` in the `OwnableRefCounted` example (Gary,
  Danilo).
- Add a link to the SAFETY TODO tracking issue to the `ARef` example
  patch (Miguel).
- Convert `Page` to `AlwaysRefCounted` backed by `get_page()` and
  `put_page()` instead of `Ownable`, and return `ARef<Page>` from
  `Page::alloc_page()` (Alice).
- Update Rust Binder to store `ARef<Page>` instead of `Owned<Page>`
  (Alice).
- Add `ExclusivePage` as the in-tree `Owned` user, without
  `Deref<Target = Page>` as that would break its aliasing invariant.
  The type was previously posted as `SafePage` and is renamed here
  (Alice).
- Reorder the series to keep the `Page` patches together at the end.
- Link to v20: https://msgid.link/20260824-unique-ref-v20-0-490735672187@kernel.org

Changes in v20:
- Fix a few copy/paste errors in safety comments (Sashiko).
- Use `self.page.get()` rather than `Opaque::cast_into` (Alice).
- Add a space between generics in a comment (Sashiko).
- Change a safety comment to reference Box rather than KBox (Sashiko).
- Link to v19: https://msgid.link/20260626-unique-ref-v19-0-2607ca88dfdf@kernel.org

Changes in v19:
- Update `workqueue.rs` and the `aref` module docs to use `RefCounted` instead of `AlwaysRefCounted` (Sashiko).
- Remove the default `OwnableRefCounted::into_shared` implementation to keep the trait safe (Sashiko).
- Fix the `ARef<Self>` rustdoc link (Sashiko).
- Reuse `Owned::into_raw`/`from_raw` in the `ForeignOwnable` implementation (Gary).
- Link to v18: https://msgid.link/20260625-unique-ref-v18-0-4e06b5896d47@kernel.org

Changes in v18:
- Rebase on `rust-next` (2026-06-24).
- Drop the `'static` bound on `ForeignOwnable for Owned` (Gary).
- Make `Ownable::release` take a raw pointer instead of `&mut self` (Alice, Sashiko).
- Drop `types::ARef` re-export (Alice).
- Drop unneeded `#[repr(transparent)]` on `Owned` (Gary).
- Fix `FOREIGN_ALIGN` for `Owned` to report the pointee alignment (Sashiko).
- Remove `BorrowedPage`; use `&Page` directly (Alice).
- Update Rust Binder for the `Owned<Page>` conversion (Alice).
- Update `pwm.rs` for the `RefCounted`/`AlwaysRefCounted` split (Sashiko).
- Fix documentation nits: missing `// INVARIANT:` comments, stale `Page` docs, and a stray `mut` (Sashiko).
- Expand the `use` statements touched by the rename patch to the multi-line style (Onur).
- Link to v17: https://msgid.link/20260604-unique-ref-v17-0-7b4c3d2930b9@kernel.org

Changes in v17:
- Rebase on v7.1-rc2.
- Reorder patches so that `Ownable` can merge without `OwnableRefCounted` (Alice).
- Add `#[inline]` directives to short functions added by the series (Gary).
- Link to v16: https://msgid.link/20260224-unique-ref-v16-0-c21afcb118d3@kernel.org

Changes in v16:
- Simplify pointer to reference cast in `Page::from_raw`.
- Use `NonNull<Page>` rather than `Owned<Page>` for `BorrowedPage` internals.
- Use "convertible to reference" wording when converting pointers to references.
- Fix formatting for `Page::from_raw` docs.
- Leave imports alone when adding safety comment to aref example.
- Use `KBox::into_nonnull` for examples.
- Add patch for `KBox::into_nonnull`.
- Change invariants and safety comments of `Ownable` and make the trait safe.
- Make `Ownable::release` take a mutable reference.
- Fix error handling in example for `Ownable`
- Link to v15: https://msgid.link/20260220-unique-ref-v15-0-893ed86b06cc@kernel.org

Changes in v15:
- Update series with original SoB's.
- Rename `AlwaysRefCounted` in `kernel::usb`.
- Rename `Owned::get_pin_mut` to `Owned::as_pin_mut`.
- Link to v14: https://msgid.link/20260204-unique-ref-v14-0-17cb29ebacbb@kernel.org

Changes in v14:
- Rebase on v6.19-rc7.
- Rewrite cover letter.
- Update documentation and safety comments based on v13 feedback.
- Update commit messages.
- Reorder implementation blocks in owned.rs.
- Update example in owned.rs to use try operator rather than `expect`.
- Reformat use statements.
- Add patch: rust: page: convert to `Ownable`.
- Add patch: rust: implement `ForeignOwnable` for `Owned`.
- Add patch: rust: page: add `from_raw()`.
- Link to v13: https://lore.kernel.org/r/20251117-unique-ref-v13-0-b5b243df1250@pm.me

Changes in v13:
- Rebase onto v6.18-rc1 (Andreas's work).
- Documentation and style fixes contributed by Andreas
- Link to v12: https://lore.kernel.org/r/20251001-unique-ref-v12-0-fa5c31f0c0c4@pm.me

Changes in v12:
-
- Rebase onto v6.17-rc1 (Andreas's work).
- moved kernel/types/ownable.rs to kernel/owned.rs
- Drop OwnableMut, make DerefMut depend on Unpin instead. I understood
  ML discussion as that being okay, but probably needs further scrunity.
- Lots of more documentation changes suggested by reviewers.
- Usage example for Ownable/Owned.
- Link to v11: https://lore.kernel.org/r/20250618-unique-ref-v11-0-49eadcdc0aa6@pm.me

Changes in v11:
- Rework of documentation. I tried to honor all requests for changes "in
  spirit" plus some clearifications and corrections of my own.
- Dropping `SimpleOwnedRefCounted` by request from Alice, as it creates a
  potentially problematic blanket implementation (which a derive macro that
  could be created later would not have).
- Dropping Miguel's "kbuild: provide `RUSTC_HAS_DO_NOT_RECOMMEND` symbol"
  patch, as it is not needed anymore after dropping `SimpleOwnedRefCounted`.
  (I can add it again, if it is considered useful anyway).
- Link to v10: https://lore.kernel.org/r/20250502-unique-ref-v10-0-25de64c0307f@pm.me

Changes in v10:
- Moved kernel/ownable.rs to kernel/types/ownable.rs
- Fixes in documentation / comments as suggested by Andreas Hindborg
- Added Reviewed-by comment for Andreas Hindborg
- Fix rustfmt of pid_namespace.rs
- Link to v9: https://lore.kernel.org/r/20250325-unique-ref-v9-0-e91618c1de26@pm.me

Changes in v9:
- Rebase onto v6.14-rc7
- Move Ownable/OwnedRefCounted/Ownable, etc., into separate module
- Documentation fixes to Ownable/OwnableMut/OwnableRefCounted
- Add missing SAFETY documentation to ARef example
- Link to v8: https://lore.kernel.org/r/20250313-unique-ref-v8-0-3082ffc67a31@pm.me

Changes in v8:
- Fix Co-developed-by and Suggested-by tags as suggested by Miguel and Boqun
- Some small documentation fixes in Owned/Ownable patch
- removing redundant trait constraint on DerefMut for Owned as suggested by Boqun Feng
- make SimpleOwnedRefCounted no longer implement RefCounted as suggested by Boqun Feng
- documentation for RefCounted as suggested by Boqun Feng
- Link to v7: https://lore.kernel.org/r/20250310-unique-ref-v7-0-4caddb78aa05@pm.me

Changes in v7:
- Squash patch to make Owned::from_raw/into_raw public into parent
- Added Signed-off-by to other people's commits
- Link to v6: https://lore.kernel.org/r/20250310-unique-ref-v6-0-1ff53558617e@pm.me

Changes in v6:
- Changed comments/formatting as suggested by Miguel Ojeda
- Included and used new config flag RUSTC_HAS_DO_NOT_RECOMMEND,
  thus no changes to types.rs will be needed when the attribute
  becomes available.
- Fixed commit message for Owned patch.
- Link to v5: https://lore.kernel.org/r/20250307-unique-ref-v5-0-bffeb633277e@pm.me

Changes in v5:
- Rebase the whole thing on top of the Ownable/Owned traits by Asahi Lina.
- Rename AlwaysRefCounted to RefCounted and make AlwaysRefCounted a
  marker trait instead to allow to obtain an ARef<T> from an &T,
  which (as Alice pointed out) is unsound when combined with UniqueRef/Owned.
- Change the Trait design and naming to implement this feature,
  UniqueRef/UniqueRefCounted is dropped in favor of Ownable/Owned and
  OwnableRefCounted is used to provide the functions to convert
  between Owned and ARef.
- Link to v4: https://lore.kernel.org/r/20250305-unique-ref-v4-1-a8fdef7b1c2c@pm.me

Changes in v4:
- Just a minor change in naming by request from Andreas Hindborg,
  try_shared_to_unique() -> try_from_shared(),
  unique_to_shared() -> into_shared(),
  which is more in line with standard Rust naming conventions.
- Link to v3: https://lore.kernel.org/r/Z8Wuud2UQX6Yukyr@mango

---
Andreas Hindborg (2):
      rust: alloc: add `KBox::into_non_null`
      rust: implement `ForeignOwnable` for `Owned`

Asahi Lina (1):
      rust: types: Add Ownable/Owned types

Oliver Mangold (2):
      rust: rename `AlwaysRefCounted` to `RefCounted`
      rust: Add `OwnableIntoShared` and `OwnableTryFromShared`

 rust/kernel/alloc/kbox.rs        |   9 +
 rust/kernel/auxiliary.rs         |  10 +-
 rust/kernel/block/mq/request.rs  |  17 +-
 rust/kernel/cred.rs              |  16 +-
 rust/kernel/device.rs            |  12 +-
 rust/kernel/device/property.rs   |  11 +-
 rust/kernel/dma_buf/dma_fence.rs |   9 +-
 rust/kernel/drm/device.rs        |   9 +-
 rust/kernel/drm/gem/mod.rs       |  16 +-
 rust/kernel/drm/gpuvm/mod.rs     |   9 +-
 rust/kernel/drm/gpuvm/vm_bo.rs   |   6 +-
 rust/kernel/fs/file.rs           |  23 +-
 rust/kernel/fwctl.rs             |   9 +-
 rust/kernel/i2c.rs               |  13 +-
 rust/kernel/lib.rs               |   1 +
 rust/kernel/mm.rs                |  23 +-
 rust/kernel/mm/mmput_async.rs    |  12 +-
 rust/kernel/opp.rs               |  16 +-
 rust/kernel/owned.rs             | 496 +++++++++++++++++++++++++++++++++++++++
 rust/kernel/pci.rs               |  10 +-
 rust/kernel/pid_namespace.rs     |  15 +-
 rust/kernel/platform.rs          |  10 +-
 rust/kernel/pwm.rs               |  12 +-
 rust/kernel/serdev.rs            |  11 +-
 rust/kernel/sync/aref.rs         |  84 +++++--
 rust/kernel/task.rs              |  13 +-
 rust/kernel/types.rs             |  13 +
 rust/kernel/usb.rs               |  17 +-
 rust/kernel/workqueue.rs         |   8 +-
 29 files changed, 826 insertions(+), 84 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20250305-unique-ref-29fcd675f9e9

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>



