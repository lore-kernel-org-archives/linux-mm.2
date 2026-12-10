Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A71C606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyEUvBcy
Received: by kanga.kvack.org (Postfix)
	id F1B8F6B088B; Thu, 10 Dec 2026 10:32:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECAA46B088D; Thu, 10 Dec 2026 10:32:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB9BA6B088E; Thu, 10 Dec 2026 10:32:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 621526B088B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:32:23 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D527F14075C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:32:22 +0000 (UTC)
X-FDA: 85528464924.13.407AC10
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id EB50FC000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:32:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XyEUvBcy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916741;
	b=cHvqH4xoEiRSEUtYwN18rmHQmI7nxYRMGGBoAuiMKVrKzFrxRxglt7QZHeySVoLJIhYWwS
	TtIous/Lnw0m6ofZlYMuVlfSHOjiytDvpTaN24DLhFAr+xGNud5HRYdaeqnuURZKbHiqU0
	bYzG+R5Y4AvzoAhoUZmk30KU2cPIctY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916741;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yqcAD+r5aolo1WUrCMk9fWTBSC7c93EDjBkPgxLSVFY=;
	b=kTRwXS+xCRWEuuRolQVaacClMbbGE4LU+nTtXY+R2fnPBirgrmGdBxGGAbTdW2U1eodVgI
	7s9f2/ppgpuuujEXU0HXokD8vqQzhGb4Roo9sZ2Iv/aV0LP4ZoDga5yD4wf7q/h3RrBRZ3
	f6/iQaRnN1uHm09HFzwuK1N21HYZTD8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XyEUvBcy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D796740F15;
	Thu, 10 Dec 2026 15:32:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358521F0092B;
	Thu, 10 Dec 2026 15:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916739;
	bh=yqcAD+r5aolo1WUrCMk9fWTBSC7c93EDjBkPgxLSVFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XyEUvBcyYohcA21KZZaCd6lbPVPOLayS/s797jgVOltxSm11nESbq/u6lnYiWt7mJ
	 beStcpum9yY5h7YLN5koKxi/vi/CwG4Dzo126AnBTXHzmw/OR/0slmWFFvwDJ3GkXm
	 8UmqybayXX/+wABC2/3S5fouHlexXhWqMB37JifdlyBrq4xdwHjEKCxvqy6wWn51np
	 /Vy/0a3pgWwC5eQWO8I56e7Ze8LzjoWnqAnts0QmRMmRD8CAglP7shVTthw9RfahZo
	 awKqK+arbpfUzdQ9y68vPUk3eHRplkw+VQYduw3DEkLX6dGNt/xXxtH9BZfWu/ppQX
	 PrqiMcsxUqhZg==
Message-ID: <sashiko-outbox-261461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 2/5] rust: types: Add Ownable/Owned types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Lyude Paul" <lyude@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Christian Brauner" <brauner@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>, "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, "Michal Wilczynski" <m.wilczynski@samsung.com>, "Ira
 Weiny" <iweiny@kernel.org>, "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Johan
 Hovold" <johan@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Saeed
 Mahameed" <saeedm@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Jonathan
 Cameron" <jic23@kernel.org>, "Markus Probst" <markus.probst@posteo.de>
Cc: "Philipp Stanner" <phasta@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Asahi
 Lina" <lina+kernel@asahilina.net>, "Oliver Mangold" <oliver.mangold@pm.me>, media-ci@linuxtv.org
In-Reply-To: <20261209-unique-ref-v23-2-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-2-e0aaf7edc1b5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:32:16 +0000
X-Rspamd-Queue-Id: EB50FC000F
X-Stat-Signature: rtz3to79fz6htqsomnorej8si77578ub
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796916740-93256
X-HE-Meta: U2FsdGVkX19zpZE8Vu6C1mYx9TvyPZi9jt5ehe8DEtsUx8y9n1wbua9er/gJjz3w2Mu9FjlDbT+CpXmyI68K1MYbxkSf+doUmPfJzWbeED/Puz5XAkwXBl/FPJ2+TLY0o2/vjQPOEKWDcqJcp53vDgMBHJ8ska8yr/eAdK0lUP0mySzjOew+Mfhv5sgJ2pX/oH8/7C6oKGwgRNywsilQlTWTlI1iMLUIKaGLvNL7Y8YXw6PWRsIKwCewAF+v/3AD1lZv1xDjB1U2gJ2kwIszev9TmAwJahRoJWD6wpI4AGQHLjA4LPcQRA4xcrTUfACTgVQSmQbzdE4k6S10pM7L1NTp7dg7soJ3DnQ99mhjsEf42AxyxXH4vOTcMj4hBLQV1VqpjtOu4ms31AKIUnjt3AgnGqrBtRdl55rw7Qo35V+m5eRe297SrjM/aHBrEEsXy/3tn7J4UaL6Kn9pjnT40HuC7JuqPZyrOVW9sdfM2Sg7f2erm1D40kJ5/rksUm1I1aE7rguLr/WjXkLCJuk8VZWUUhrZubFZeZGcVW9YQAiKit6wJTImqThiRZPV6JRlY4gN54rO8CqoNzsP9sxlGKxj7ix5z2q8B7R3XZ6oNzGsf4NtO5ZRYetsFnYvthRQ0e14mYu/2QRYkoiZjz0s5fey4+xxolpdjW8WiV9NibP2GajYjQowA0V2wetYXw1/OcBIreBqBvcdKtj+td9s1Y9PqCiepiXOKpJhcAQN5NvdWx4fY/sU4dSmGUjOZCIP3QRruOVvp8r+W/pIEpXGxurL+mQpHnuLPI1SFQtbjZz+q1A/P+YX6R3df1OKIO/u3V6Yl4lCTbVNLLqrFY2CMC9AvPTVa4R5Wz9gDr7g/RNLvAX85CGj3o9tAAI4FxZq1EpAiw70A1bCGjHwS/g8ayycr/aPQhXjWYO0xdFzJhYGz5FnAGEJVqo3rLkHyOkkxf33Ojjd8HVO9+jbp5V
 qn0b7d0t
 ig4Nt2lVMVJULlE7g1QD7SMbxsdl+TYA4z2PTCc/+ZNDWq3DSIqtiVAg0MeJqR5OdN3CnplwwJGJ/qqt7NqnO358ORUeqAZl0qdAvJP3jmwHCHeQ771ivlfMm9tMHRitv0fBT75qnDhQDNASJpu/jZ4oA8BuV80XE3SPIw1aKZGCTiPAWpuwrkg4PW6sadYfhM+onW3svZEDIRBsydVTCeBX32a8/IDiMJZtvO3jNnR/8HvJ3POKF+MDxYjnSDNtUajKbVnbgRkATTz5Pr5GRTnZHLC23f23djlAwG3m5U3evgIwfHoo/XaesX7DTR9aN1zXc2+F38gbBCOEwv6gCPR816ydQhRgjAB/2y3WTFXvofQ9Rd+I/WN18t+/Cb+3xXqpP5HjAE2xSoLY+F7YnZIaV0MVc9NC19bV8sAr+D2U0EEc8VKiD9lza6prsLkhjFT9x8tLPr5AVdSnOi3jyr4BWn8hCCNCFxY7+1fAJXvw0I1vQH7Ts/Cba425uDCM56aB7lUGUIujjgLRe9i6enl07gWnBi1znboOjm6cfVtfoU+80ISm4YbSjqyElSwyLDln1YEw1QkLbYufWhzBkjBkEQ2Uu1SJA7XXdzrT3ZFrSHtUHpQJkQ689lpvXFcjR8L0yPFgaZhSlC3EIhRzWmYD+/EE/ZIWsoZ7TUGRqqCsiB836saVWLdqcdXkzMHmZFXti1KyFTFyRr0ozlYXynVdvrKmwOSKk9DOw9s+Dbw2v0K7mar7qdLgY4mvX/HkWA8lnMB3TBCpZx+EaT+vP8WhtAqv9ReOvKRcM61YOkl4ZYHBO+hAaY5ggpw6nuM9gII/yGWtOSUCyK0LyfVseYtwYNNGJVwXTlwCCmOReK5PmsXruTuK6sgCVgbYjppwo9G5E1z8OWH0u+Hmgi/5MkFAtHSQsofk1n3Bdy0sb+vKwnAbXdU1eQRM2/Ivcut7NSQU9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: owned: doctest re-initializes static GlobalLock on KUnit
  re-runs
--

commit 69e9fdd2ba9d238c14b887cbbbd45db077c15a70
Author: Asahi Lina <lina+kernel@asahilina.net>

rust: types: Add Ownable/Owned types

This commit adds the Ownable trait and Owned<T> smart pointer type for uniq=
ue
ownership of objects with custom drop logic, and re-exports them from
kernel::types.

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asah=
ilina.net/

> diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
> new file mode 100644
> index 0000000000000..51da9bc7e1f4a
> --- /dev/null
> +++ b/rust/kernel/owned.rs
> @@ -0,0 +1,274 @@

[ ... ]

> +/// // Let's count the allocations to see if freeing works.
> +/// kernel::sync::global_lock! {
> +///     // SAFETY: we call `init()` right below, before doing anything e=
lse.
> +///     unsafe(uninit) static FOO_ALLOC_COUNT: Mutex<usize> =3D 0;
> +/// }
> +/// // SAFETY: We call `init()` only once, here.
> +/// unsafe { FOO_ALLOC_COUNT.init() };

[Severity: Low]
Can this doctest call FOO_ALLOC_COUNT.init() more than once?

Kernel doctests run as part of the rust_doctests_kernel KUnit suite,
which can be re-run via /sys/kernel/debug/kunit/rust_doctests_kernel/run.
Because FOO_ALLOC_COUNT is static, a re-run calls GlobalLock::init() on
an already-initialized mutex, violating its safety contract.

Using a const-initialized static kernel::sync::atomic::Atomic<usize>
instead of global_lock! avoids unsafe runtime initialization and stays
sound across repeated KUnit runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-unique-ref=
-v23-0-e0aaf7edc1b5@kernel.org?part=3D2

