Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5ED3C606A682
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=CR7Kllfl;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=+jXWcera
Received: by kanga.kvack.org (Postfix)
	id 380C36B05B4; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 331346B05B7; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26E0F6B05B8; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 084996B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:41:59 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F98440387
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:58 +0000 (UTC)
X-FDA: 85506111516.07.BD96D39
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	by imf23.hostedemail.com (Postfix) with ESMTP id 686F3140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:41:56 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=CR7Kllfl;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=+jXWcera;
	spf=none (imf23.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384517;
	b=3dYysXozgAZzFXAnM0EdFxlGEa9NHLiuSfCL8rd4AoVXNROPn1U5QAaqxRAtWdvBoizmVX
	NCRTO0TNWEHq1JJPFfAvYEh4U/Uh2dkKm6h4wfjK0CXUQfoWW8Zu/1Wmi8Kx9z5f4+narM
	Ao1lKOGlUOYkIUHIwqDBOxeIBcWvMq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=Xz/6okqO/Ay9LuhsCpNcJBB5y34pKtEMcXaoO83suX4PZtViaFeHKX7YTp52iWvWQTtSsY
	NBi0R6iVYd6JpMUd6U/NJp3/xXORsJt0nUrEVdoeoOstUDmVbKDMyVRDy/nHMIVqp205j0
	BC1GQLWC6d/Puhz52JMQ5YMjZTnq6Kk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=CR7Kllfl;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=+jXWcera;
	spf=none (imf23.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796384513; x=1796989313;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=CR7KllflhqvX/+qYVGtrol/cx6Ka2xUlXeMH2O8/QB2ZfPnbbhQB+5lyvh7aOixPC2gi2ZJJ0bYm4
	 nIJX9GaX/BgkHieoDCvNeU4SEPnh6mYGka81j0k+gS9WNcvZpSodz/g5HiCE9Uh0BCDY18h0AxgKTv
	 uUcxmydUQhzT3fLaOwCOGYAMF9D/IVH4nfTPZRu1DyUSogI6/g9ehbOzXM5jTGsPyJpF8YjLvgA7FT
	 nmdDBFaBulYnRPoMyOvOCCMuozd1r6AMqlVnY87n9nYgvUfiVPTwGxwWkgx+ok6beKobNO28tcMO3D
	 R86x3Dw76ZRgZx4Sq2FidJs0CN9RbFQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796384513; x=1796989313;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=4KL74VQZIxdN0Cb5H8PBY20zyUb9SYC0i3PPEg0WSZM=;
	b=+jXWceraZAEicPoY8xHrJd54JdDSxgP7fxkBC0WdjJRsiAsEnRLEHibZ4UDoTzEk/2dYYRIGk4C6r
	 BjtQKUxDg==
X-HalOne-ID: af3776b6-efd7-11f1-9281-816d8bbe17ea
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay6.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id af3776b6-efd7-11f1-9281-816d8bbe17ea;
	Fri, 04 Dec 2026 11:41:52 +0000 (UTC)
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
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v3 0/3] rust: block: add rbrd, a RAM backed block driver
Date: Fri,  4 Dec 2026 12:41:44 +0100
Message-ID: <20261204114147.243508-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 686F3140007
X-Rspam-User:
X-Stat-Signature: nwx9ikhfj1mgs4zpr5fi9kicukzhiuwc
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796384516-633397
X-HE-Meta: U2FsdGVkX19fUbiEAEb+xGNhn2ysCWzE4UN0D92p/GLYDATs5dHYjBQ8aeFJXZAymF71StiaHYMEZtbQLFds1wG4imJMnXx3+vfNPx3AUe0aBLvT5rpdt+q7fqmAqF4tp1kHXnP7hsB9STeMqlJDYx+LyfC+ANK0IYN8laOnMA8WZCQnVN5G9PJqxlKkK6fMwNDD2MatIoAbKPoJHBfk7iNkp1M7/hU6+S15x7o3GDHGd5PDLqkqH6xZYa04Ztnf+2CBHQ7iRh1PTzZxipDjCQlC68UCf6ONj0vGvPgpaJGJIBAKF6hm/0u5G63a/4eSRoIAXmUfc2ZlK+wR8HfGa5RHi2/dFf+MgsGzoWjuQUFB/FxT5KBC9pzX9VNUwL6fNja2fPfs2SfX4sl6dfZCrKvRyo1KoS+7c4pf6n0dGjgHVvPhyL/1MaIgbkW4k21lhdWPLzH+yS0qrCLQAZxHU89PnJZPR4x6gFbmm1/hbXORmmHYIpwn5APScmJXWSz/Vdxi213Vc5OlKH5xcdn2lK5xZ6GQL3oesQtCnpwTPsHKKU7Nl5sup6JahU1/JKJe7cmO/bA2Z53unGRvkqTlAWXBaQHmHcNKYe/7cMBhGvF4geS8AMurQIS1lcX5yf/Cb2H9PvorqV4maDYWlQADPFrrsVxhCp9kDxRGd1EOlPSsVLHH3oiRpxYiRURVHBGG0vHgiTePd1rOG9xCRnVsUdFenUqaGpKDOe+kL8EUmR+kE8byv9LAXKnk+5Pwlm0ZFBjAueaQPglKQCHF0HNPSq27bmpqIXXjBYaC3KI72Pl2KAFOwvROtfv3KH0Sn3LKUuUxOlbRemde7qOHtXcKBibdUgbbrF8Em6sAXqxALph7DOIS1pB/W/tu/H7uFD9b54zYQ//YNbh9zd52JFWZB5ovmnHKknECy2ihzBOcVESjlwWKz1UnocwlveTZUxNPvtJvPDyx8U02P2uLCkc
 129huaoD
 iRcvSkx5IHb9o7uiisoRgrAPTg8h9qKU23gowWPhffc76h4aV+D9dLZrcJQDvI3k5AQpOM7yDHyQaH0Q45+ckimJp/Ou3ANHNn43v6z5pHTfAk5Kl7yhGrgrsJUOWY7bzQP5YrRibqnuYUUViSDL2d9qPxU3uwlOWxYJosS+9L2QBtasyaaNDbxpEHoQUUdQbkiiZH+AJZ3V6x1Z3ZgfEEiM/zf38ZPKLgM3Je8f9HMG5WGFYWUsSz2+9QUaHB2IWAEsX6EUH4k+GTD4beM5SNS65pEec7CDRggVE9gQhFjmtslzO3HlKmPUXPeNVL4Oxiau/Q31ItxRhiM7nwGfM6FAJ06jF8tt6KLtKh5y87w0jj4CNybV39zNGEueJz463lZLtnZaXh1JaxoY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds rbrd, a RAM backed block driver written in Rust that
works like brd, together with the Rust abstractions it needs:

1) a `Guarded` page kind: a reference counted page whose data is only
   accessed under a bit spinlock in `page->private`. A guard gives
   access to the page data as a byte slice while the lock is held, and
   `try_get_raw()` takes a speculative reference for lock-free lookups;
2) a `discard_granularity` option for `GenDiskBuilder`;
3) the driver itself, configured through configfs like rnull. Its pages
   are kept in a flat array of atomic page pointers, so finding, adding
   or removing a page takes no lock.

Unlike brd, rbrd never lets a read and a write copy the same page at
the same time: each copy holds the page's bit spinlock. brd allows
this race, so a read that overlaps a write can return a torn mix of
old and new data. In Rust the race would also be undefined behaviour.

This guarantee costs very little now. Under parallel load rbrd matches
brd: with 16 or more threads, writes run at 98-100% of brd's rate, and
64k I/O runs at 99-103% (O_DIRECT, 1 GiB device, 24 vCPU KVM guest on
a Xeon host pinned to one NUMA node, both drivers on the same kernel,
median of 3 boots, kIOPS):

  test                   brd    rbrd   rbrd/brd
  write 4k, 16 threads  5572    5468     98%
  write 4k, 48 threads  5444    5333     98%
  randwrite 4k, 24 thr  5797    5789    100%
  randwrite 4k, 48 thr  5727    5735    100%
  read 64k, 24 threads   264     270    102%
  read 64k, 48 threads   262     266    102%
  write 64k, 24 threads  258     259    101%
  randwrite 64k, 24 thr  263     270    103%

rbrd was stress tested with data verification on 4k and 512-byte
block devices while a third device was created, used and removed in a
loop, on a normal kernel and on a KASAN, lockdep and kmemleak build:
no errors, no leaks and a clean dmesg. The Rust doctests, including
the new `alloc_guarded()` example, pass.

Changes since v2:
- The module is built from rbrd.o, so that its name is rbrd, as in
  module!. v2 built rbrd_mod.o: when built in, modules.builtin listed
  rbrd_mod.ko while the modinfo strings were prefixed with "rbrd.", so
  modinfo could not show the module's information under either name. The
  Makefile also gets its SPDX line.
- New patch 2 adds GenDiskBuilder::discard_granularity(), and rbrd sets
  the granularity to PAGE_SIZE, like brd. It defaulted to the physical
  block size, so a device with 512-byte blocks advertised a 512-byte
  granularity although rbrd only frees whole pages, and the block layer
  split discards larger than the maximum discard size at 512-byte
  boundaries, leaving the page across the split allocated.
- lookup_page() retries, like brd_lookup_page(), when try_get_raw()
  finds the page's reference count at zero. A discard has emptied the
  slot by then, but a writer may have refilled it, and returning None
  reported that slot as empty: reads returned zeroes, and writes made a
  needless GFP_NOWAIT allocation, which could fail the write.
- The size is a usize rather than a u64: core formats a u64 by dividing
  it, which 32-bit kernels do not provide (on 32-bit ARM,
  __aeabi_uldivmod is a stub that BUG()s), so reading back a size of
  1000 MiB or more oopsed, with the device's configuration mutex held.
  The number of pages of a device has to fit in a usize anyway.

Changes since v1:
- Rebased onto rnull-v7.4-rc2, which provides bio segment iteration
  and request accessors, so the v1 patch adding them is dropped.
- The per-page locking of v1 is replaced by a new `Guarded` page kind:
  a reference counted page whose data is only accessed under a bit
  spinlock in `page->private`. A `Page<Guarded>` only dereferences to
  `Page<Base>`, so safe code cannot reach its data in other ways, such
  as `with_page_as_sysmem_local()` or mapping it with
  `vm_insert_page()`, and `lock_data()` is safe. The lock guard
  exposes the page data as `&[u8]` / `&mut [u8]`.
- rbrd copies with the `Segment` read/write API, reads unwritten
  sectors from a zeroed page and allocates zeroed pages with
  `Page::alloc_guarded()`.

The series is based on rnull-v7.4-rc2 from
https://github.com/metaspace/linux. The patches were written with the
Claude Code AI coding assistant, which also did the testing.

Igor Belousov (2):
  rust: page: add guarded pages
  block: rust: add `discard_granularity` option to `GenDiskBuilder`

Vitaly Wool (2):
  rust: block: add rbrd, a RAM backed block driver

 MAINTAINERS                      |   1 +
 drivers/block/Kconfig            |   1 +
 drivers/block/Makefile           |   1 +
 drivers/block/rbrd/Kconfig       |  17 ++
 drivers/block/rbrd/Makefile      |   3 +
 drivers/block/rbrd/configfs.rs   | 195 +++++++++++++
 drivers/block/rbrd/rbrd.rs       | 483 +++++++++++++++++++++++++++++++
 rust/helpers/bit_spinlock.c      |  13 +
 rust/helpers/helpers.c           |   1 +
 rust/helpers/page.c              |   5 +
 rust/kernel/block/mq/gen_disk.rs |  13 +
 rust/kernel/page.rs              | 235 +++++++++++++++
 12 files changed, 968 insertions(+)
 create mode 100644 drivers/block/rbrd/Kconfig
 create mode 100644 drivers/block/rbrd/Makefile
 create mode 100644 drivers/block/rbrd/configfs.rs
 create mode 100644 drivers/block/rbrd/rbrd.rs
 create mode 100644 rust/helpers/bit_spinlock.c


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
-- 
2.39.5


