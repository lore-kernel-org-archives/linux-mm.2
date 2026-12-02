Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA50A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=HMWCaLLh;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=nGYn+knj
Received: by kanga.kvack.org (Postfix)
	id 0475E6B0619; Wed,  2 Dec 2026 02:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01FB26B061B; Wed,  2 Dec 2026 02:17:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E77E06B061D; Wed,  2 Dec 2026 02:17:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C476A6B0619
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:17:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 44C93401E1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:17:36 +0000 (UTC)
X-FDA: 85498187712.01.08AB9D7
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1BAF84000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:17:33 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=HMWCaLLh;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=nGYn+knj;
	spf=none (imf12.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796195854;
	b=uFeqRLRxHZwsID3Vwop12qKqhVVehRlNh+Dg6WlhOdu7f+75bxK78bfaOVSaYoN3zWdBxb
	zT6Gdc3Q87MDNaNAWSrnqpWFzcolwHM0rZ9GdSepBpErJIhHWf8nRdO3oQeXw2UCfOZ0p9
	9TTjHhjplUHwRzwDgDa8nqOIzx4bnBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796195854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=l4/SJJToyK8mH9U5zNFn1tUyl07h72W/L6OOBG9j5+xW0xb0w/wWKyO28UenX4lfEjTDqt
	CRGkTmj+IEHniVPbO9IDbJ8aR8ymkiTHIsk51hhOyxXLWG1gMWghARDPcYkJsFK4Rc/+xA
	4U+QhcYA+US3yt84v6bnmTr9Y+SVIHE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=konsulko.se header.s=rsa2 header.b=HMWCaLLh;
	dkim=pass header.d=konsulko.se header.s=ed2 header.b=nGYn+knj;
	spf=none (imf12.hostedemail.com: domain of vitaly.wool@konsulko.se has no SPF policy when checking 46.30.211.244) smtp.mailfrom=vitaly.wool@konsulko.se;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796195850; x=1796800650;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=HMWCaLLhfCUJO9fSO4N9pRubJIpsBFeTc4UCCK2FZP2kbjA1yM5N29tzKG9PHPi6TvgyLoVQKBekk
	 Oue5WwXmLPRTHd80mAbidHNFFIpw/YCJePE7RclK5S1nxJtbAwZ2gnwSWS2uQ6UHgbkgIoSYGPNwup
	 pIM8WqlmHQK1qCsPorEfKhaAqffAtp5rWs8tI/z3TIKycv311NuJJQUzwWb4bMr/aHaJkl0GoEm9Rd
	 LkWbJvBSsfObFgXamcmf47tsNewYKpAyNcI/zdEcLIOoDll9ctw/Z0eSr0u5cbqnZw7An+uemNWXlm
	 sFAkUap3MBodPORDf2Y0LwR/+A0jAKQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796195850; x=1796800650;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=NqXMhnZ0NuY2LLhBduGmkc6X0/KhR/d6RyEzTwzki7k=;
	b=nGYn+knjutv5KUQoyZdpZH+GzHc1sjk3ogBP7c1STyNSMxISVPZf6qb4SKymclRxDMQ0ZnVQFrQZH
	 F04CeutDw==
X-HalOne-ID: 6c01c2e8-ee20-11f1-9975-23805aedcc77
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-215.cust.tele2.se [90.129.126.215])
	by mailrelay4.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id 6c01c2e8-ee20-11f1-9975-23805aedcc77;
	Wed, 02 Dec 2026 07:17:29 +0000 (UTC)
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
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH v2 0/2] rust: block: add rbrd, a RAM backed block driver
Date: Wed,  2 Dec 2026 08:17:21 +0100
Message-ID: <20261202071723.120957-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1BAF84000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: axsxgo7u3uaomtmh3mwdiqwfyyuy97hf
X-HE-Tag: 1796195853-452669
X-HE-Meta: U2FsdGVkX18YGodYyPNN2fszZrIYMMHzLH6grdgHzPwisKdcIEfDCAKLjXdtGNKjoy/0TaOuspAdD1O8kPJIAzlXjHUQinsT69tfsrn2SKD98gP5WX6dxO99GH9BybQw6HlSnrAk6IVuii33BVaKDUGeXgPu19EHNHPcv4XfChGpsw6XkJ4doCvljt3qPWbXPfpGBCUs4IHOX5OSInn8A8FbUoSkJejhyGT/P6yX5UM5ZGFUZ+nZqaRJ8c6Tdy9YYo42p5beTB+m/bvZyPzfglHGzC2KMqtU71Pid5XZ/Mr1jvWIMYWhr2zpyPC/ibPEQSAaqB/xrfdwkCqVvcLli19FkSrhitQee/PytSteGi5rfYSuB38iO3TctnzGKvGd/oDta29V+K5ugvUf0clkiqNmeeVatXp3vaFJZHTcIJaSfdbgDYaYmxTY0uQKIXZhkWMfGPIcKWEI7LLW/h68l5pQdghu28LxDTmWSeVitU6TJ72mwsoPddmU1hctEgVOCFlhfBYyjkXe0N9ykvsSIPXRIGLdEmwUjQk2wFm/dCLh5bjO17Tv6cv9O9OqCLDqxLNLl0DqDexdyxVsDjSVkQ2p0dGdroVgOw5T2aoDZlYRyGDydK2HBo/HcNQP/mysUanCbxSIybiub6AJ6ZjHNiYKd0tlIa6ZxogTcjglgVF6gJ2gn1WHGjcIpPOStveUvQ63+lF0FVu2YKHrINFsuKN2i4GIk155eg04gJ46MIOtnbefdLlnJGDWH5RGsokozOz7MbivX66K77JgAwaSBdk4rTgG4tSLbzkoMwnKKuMVRFj+pN6ppkk8oJyGW3U7EBZOsh+ZGQZVlPDT1I1gDrOOLQip5CpxlrmZte+7GtdhbLbm0pNtCtDxKj95Fjck95JbIi351ZtiRuZOuuXNJwzR1Vms2haFfX882s8qohYLo5vTO4eT6a9qjURuGAsVBp3q4UnBtwZ/UEl9BSQ
 hGHWBgog
 +aroSZNySFiMHwBIOSCF3Uryd06VJSBe8ITT29EG4hvbi45eBNO+NKs15ZHbAxdQhk1X9/4mYePfry9xjHQ3edlc/VtRoX5v7pOL+O3b7N8Y/bnq2VuAIF5jkI2HJohHSerjlfZsWgaw9PdRuwVWrcbUYOpvzYZybIoqLxDHAH75PhDczW6TQ6ogRQlx8wWhi0QrhcuRM+wBYDUH1/fcgp7yrztegbihd7wNNryXd4sk5MD2ZK64GR5jYXULkTgJovB34tPBDpm1SkqYmmHJ5ro1GF/IOu2FGjBj3HOBWjzx50YtpIbUIKbuybVe2qVIZGE5QK5F2E9KwXLijA4W7h/e3OcJMBqsW8p/hshSNxi/3yo7fB3bIPguiDAIXrgy7q7a4gWWwJNgD/0g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds rbrd, a RAM backed block driver written in Rust that
works like brd, together with the Rust page abstraction it needs:

1) a `Guarded` page kind: a reference counted page whose data is only
   accessed under a bit spinlock in `page->private`. A guard gives
   access to the page data as a byte slice while the lock is held, and
   `try_get_raw()` takes a speculative reference for lock-free lookups;
2) the driver itself, configured through configfs like rnull. Its pages
   are kept in a flat array of atomic page pointers, so finding, adding
   or removing a page takes no lock.

Unlike brd, rbrd never lets a read and a write copy the same page at
the same time: each copy holds the page's bit spinlock. brd allows
this race, so a read that overlaps a write can return a torn mix of
old and new data. In Rust the race would also be undefined behaviour.

This guarantee costs very littlei now. Under parallel load rbrd matches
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

Changes since v1:
- Rebased onto rnull-v7.4-rc2, which provides bio segment iteration
  and request accessors.
- The per-page locking is replaced by a new `Guarded` page kind:
  a reference counted page whose data is only accessed under a bit
  spinlock in `page->private`. A `Page<Guarded>` only dereferences to
  `Page<Base>`, so safe code cannot reach its data in other ways.
  The lock guard exposes the page data as `&[u8]` / `&mut [u8]`.
- rbrd copies with the `Segment` read/write API, reads unwritten
  sectors from a zeroed page and allocates zeroed pages with
  `Page::alloc_guarded()`.

The series is based on rnull-v7.4-rc2 from Andreas' tree [1].

Igor Belousov (1):
  rust: page: add guarded pages

Vitaly Wool (1):
  rust: block: add rbrd, a RAM backed block driver

 MAINTAINERS                    |   1 +
 drivers/block/Kconfig          |   1 +
 drivers/block/Makefile         |   1 +
 drivers/block/rbrd/Kconfig     |  17 ++
 drivers/block/rbrd/Makefile    |   2 +
 drivers/block/rbrd/configfs.rs | 192 +++++++++++++
 drivers/block/rbrd/rbrd.rs     | 473 +++++++++++++++++++++++++++++++++
 rust/helpers/bit_spinlock.c    |  13 +
 rust/helpers/helpers.c         |   1 +
 rust/helpers/page.c            |   5 +
 rust/kernel/page.rs            | 235 ++++++++++++++++
 11 files changed, 941 insertions(+)
 create mode 100644 drivers/block/rbrd/Kconfig
 create mode 100644 drivers/block/rbrd/Makefile
 create mode 100644 drivers/block/rbrd/configfs.rs
 create mode 100644 drivers/block/rbrd/rbrd.rs
 create mode 100644 rust/helpers/bit_spinlock.c


base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
--
2.39.5
[1] https://github.com/metaspace/linux


