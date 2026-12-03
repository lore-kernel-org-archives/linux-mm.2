Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACC46606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 07:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7oGDa3c
Received: by kanga.kvack.org (Postfix)
	id D6C7A6B05B1; Thu,  3 Dec 2026 02:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D44156B05B2; Thu,  3 Dec 2026 02:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C81166B05B3; Thu,  3 Dec 2026 02:18:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A468B6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:18:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 99356A7FD1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:17:59 +0000 (UTC)
X-FDA: 85501817478.04.4AE26F9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 087308000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:17:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n7oGDa3c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796282278;
	b=7x2ho9OlAy6o21rRR2HbAl413nzi0+izz7JNB8FRJwsTtZChWhBBuQcse/7N2w4N/3EX5J
	lWt0YqQfuyOT4Jn29LJ6zt8iU6s38YCkZpnk3HbsZUr3NXKprxiOg3AXDFiwuMVjZ6y/RF
	byX33WbXELx8kxS8badVBkzsJ0Tzgww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796282278;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uW55JyN6Z4BWUe0tRBPkbmpH3spWe16dyFWdtP3ufvU=;
	b=KAvj3VmNYBfwxYFp3LeKo0yNSX9/nj4UhLwiKbplNuFRFWK6UH/hXbXgZzR2k29RXEG2fQ
	ENAuaLBQTQI44GeJx0mQ11NCOnt4AApMp+f7gsaE/JuCjvsdNzRag3LK7JVRddMVkv5pBw
	XfokymjRsiX/X0W+ofGPVwSqQZaIbPY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n7oGDa3c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 770E861E14;
	Thu,  3 Dec 2026 07:17:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9691F00898;
	Thu,  3 Dec 2026 07:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282277;
	bh=uW55JyN6Z4BWUe0tRBPkbmpH3spWe16dyFWdtP3ufvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n7oGDa3ciWdmgPilII98O/mIlwVFqzWWZPt1SUZEhWaj9lO6T5ihiGvSkjQxrmgoU
	 O3b/vViJOpmUMh2U+ZALEf+rMokcXrjh6ecSKNJCNwmiJWjKLGBf5kjO5M1luydENe
	 J18w5hp8Eyg4tv+jdVl+HjcKd7Vkx+5EIPf2n8H7PEMLAJlj57BxaOlm+wH6RLkfEm
	 idHadAeMeGZKPGkhw30JFO4U75pfHalodIkxktNJGApZrmLIX7O5mog+NjhItYZDkB
	 j4AUvCm7bR/k7Yh9pAryYdsIc0DOs8CN84Q6E1rUQWbykK1NSCicoiOGZrhXm6092m
	 xeyUd5TOUjxgg==
Message-ID: <sashiko-outbox-247279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] rust: block: add rbrd, a RAM backed block driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Wool" <vitaly.wool@konsulko.se>, "Jens Axboe" <axboe@kernel.dk>, "Andreas
 Hindborg" <a.hindborg@kernel.org>
Cc: "Boqun Feng" <boqun@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org
In-Reply-To: <20261202071723.120957-3-vitaly.wool@konsulko.se>
References: <20261202071723.120957-1-vitaly.wool@konsulko.se>
 <20261202071723.120957-3-vitaly.wool@konsulko.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:17:56 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 087308000C
X-Rspamd-Server: rspam12
X-Stat-Signature: s48pu9r9ajjqhsonziyugge94nemedfb
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796282277-784896
X-HE-Meta: U2FsdGVkX18rpek2VmClI7C7ZlAzFttvXDHJbW5LFJDgXUDLYZ15PXTKzGW6wWCUc1B2xyDXnj7MNG1sxrAhM//PpdqbY2BKzoHs8P3FEM2pv33SRWnsHvVZ1iBfuoI9FbuYfMbHCpN7tz5k/pkBnGK7YBO812DEE01IOfN4IIR2lRDciUFqetAJqy8Ck5Pkza7mEsIvp6ACLSxhQ5HEf/2CUq7h20WdAHaQsmMOFIWm6xextNmrxR6OgK7OlDO4rSlWItMKQ3CEcZmFVsRkYHr0CezMWhi2A3HX2GVtzzQbpgfnIHp7fr3BFvEpQDJTQxFiw5QtslEUpOsE1W0mb1OK1+guzNoch6KRL77MGCFwnazy4ukOz5hVQ6FGr2TaGp2N46GG7q/N8DOB5qLOct+Grs0fmv5F9pNoAzf44KtaAD4z+NHw/bY0rDTxPelwwXzkWeyczWt3EzE9rTWzKDEstwdU5WfDaTq4Ir8CYu6ILpo/x+QeZ/2IzjE27gS1HWHtfyIKnSmx3qMZce9RFfNHDoU+FY0zNR4WDfQih4xnGqbyYWToVYwpPdujSPkyjcvIvGPkD5K/a5Xz8TqQB4SLE15ck8QJZYGP9oGDESToJNseNXNGR+2m5jtC3lfRsvW71prdnpz89GUhLqdiHISvPRVVqVphPJXFQUYi9TNmqQvlMxd/wMb5I12DZZR4+t2DR1W7aWVObJpJw+O/KXR54zN6zloLFiRofjyMqIcrmJZEBlPu5i8cnHG2SIpBmx1f3jBsiU6dMauRmhcfnorV1Ijh+jx82fsbFDZIOpaNtnXqi3YY7d/23ejcCkEoiYGNLxPWTEiXMR0iBKe6eQ5/6eFc/srKE/CMEMRZD5fQwOmayJWtWUUjYYB5GmhLKi0sw/07T0Hnr41Bs0qe2rbl7I3ASclKqt1VNdqiMmjCmCow4CAPLHnYeAZSEYZsWcRAoLbAl10yP3lIdqn
 i4rkvx1R
 tZLxWAEuhoZ2pHUQ6on+WgpAzZX11ebTqD6h06TlXGvuh25zTIx7sKj9NyE9uub31GRcMu3W30I2neRrkAq9VjGWP/2LwvLBZCi3c/f6mMijIxNbyn31szYxCdRe/YMTVmj+Z0ZDHsYq7QAzukQxbwV/vEzJbwPJ+fyEqN8O/5H7vshcGZOXLFNjU41s65ZpzzQpBhouM+9NH9xwxYGb4RzaTVf9XC8TmtUsWAn5a3Mp27LQ5kZTGVfrnqKgFZg4XQhg6vajNPOvXbx5oVaDK+4jn+zK1lXHfVqAVv34HTkYHAhJAfb5k9hqt8rCi/sm8NLb6mC1J2aD2nMcWcTdXBD1yqtpXzPO35sJTzolyS8/7fIn+76A6UVUsSiB6xwJz+n9O1Zkff64l5SDuSdDh08IweWrv3EQF4juZP8a/9U4/Gy+naCJbp5vgbxc2SYSaVlkJ6MQbbzzTpLaoOlWWydGDy2L3fqaVeFCYuQQdrthJRDjVNqMLyUkzuQE4FGWngmlbRAxJlSKrnTINtRjLUDgETtPg6uBhu8z43louEaph63fDi1xdIpydmqPjiPjX7viuDYMoF4n5w0+qrg85L2kMpqY4j4zREvDvJxR83ZWRfdIZgxnn5S4nz6I3y0g08SBeEd1U9zvQNq10UAk5tj9YS9Ewur23gVkiwL4QAIk6CFZAjMgmC/bkyyD9ph+q6h8VAJEInQTwUimXV/hMC5E/qVt1/os9pb3MjgixApqEl3hSmM5Kfc0HepbZxoOaUF+km+mqwMkKoi9X+aPMyHgCk8URHHxFKEaY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rbrd: sub-page discard_granularity set in RamDisk::new()
- [Medium] rbrd: lookup_page() returns None instead of retrying on
  try_get_raw() failure
- [Low] rbrd: module name mismatch between Makefile and module! macro
--

commit 20afca209b17f98938d8414e73dc19da06a3330f
Author: Vitaly Wool <vitaly.wool@konsulko.se>

rust: block: add rbrd, a RAM backed block driver

This commit adds a RAM-backed block device driver written in Rust and
configured via configfs.

> diff --git a/drivers/block/rbrd/Makefile b/drivers/block/rbrd/Makefile
> new file mode 100644
> index 0000000000000..b5e0c10b4beaf
> --- /dev/null
> +++ b/drivers/block/rbrd/Makefile
> @@ -0,0 +1,2 @@
> +obj-$(CONFIG_BLK_DEV_RUST_RAM) +=3D rbrd_mod.o
> +rbrd_mod-y :=3D rbrd.o

[Severity: Low]
Should the Kbuild module target name match the name declared in module! in
drivers/block/rbrd/rbrd.rs?

Building rbrd_mod.o sets KBUILD_MODNAME to "rbrd_mod" and produces
rbrd_mod.ko, while module! sets the module name to "rbrd".  When built-in
(CONFIG_BLK_DEV_RUST_RAM=3Dy), vmlinux .modinfo entries are prefixed with
"rbrd." while modules.builtin records rbrd_mod.ko, breaking modinfo
lookups.  Since rbrd.rs is in its own directory, this can just be:

  obj-$(CONFIG_BLK_DEV_RUST_RAM) +=3D rbrd.o

> diff --git a/drivers/block/rbrd/rbrd.rs b/drivers/block/rbrd/rbrd.rs
> new file mode 100644
> index 0000000000000..c2095105c6e28
> --- /dev/null
> +++ b/drivers/block/rbrd/rbrd.rs
[ ... ]
> +impl RamDisk {
> +    fn new(name: &CStr, block_size: u32, capacity_mib: u64) -> Result<Ar=
c<GenDisk<Self>>> {
[ ... ]
> +        gen_disk::GenDiskBuilder::new()
> +            .capacity_sectors(capacity_sectors)
> +            .logical_block_size(block_size)?
> +            .physical_block_size(block_size)?
> +            .max_hw_discard_sectors(MAX_DISCARD_SECTORS)
> +            .build(fmt!("{}", name.to_str()?), tagset, storage)
> +    }
> +}

[Severity: Medium]
Does leaving discard_granularity unset (with physical_block_size set to
block_size) advertise a sub-page discard_granularity when block_size <
PAGE_SIZE?

GenDiskBuilder leaves queue_limits.discard_granularity at 0, which
blk_validate_limits() defaults to physical_block_size (512 bytes by
default).  However, Storage::discard() only frees full PAGE_SIZE pages:

drivers/block/rbrd/rbrd.rs:Storage::discard() {
        let start =3D sector << block::SECTOR_SHIFT;
        let end =3D start + u64::from(bytes);
        let first =3D start.div_ceil(PAGE_SIZE as u64);
        let last =3D end >> PAGE_SHIFT;

Besides reporting a sub-page discard_granularity for which sub-page
discards are no-ops, when a discard larger than MAX_DISCARD_SECTORS (128
MiB) starts at a sector aligned to block_size but not PAGE_SIZE, the block
layer splits it at a block_size boundary rather than a PAGE_SIZE boundary,
leaving the page straddling the split boundary allocated.

[ ... ]

> +    fn lookup_page(slot: &Atomic<*mut Page<Guarded>>) -> Option<ARef<Pag=
e<Guarded>>> {
> +        loop {
> +            let ptr =3D NonNull::new(slot.load(Acquire))?;
> +
> +            // SAFETY: Every non-null pointer stored in a slot came from
> +            // `ARef::into_raw` on a `Page<Guarded>`, whether or not the=
 page is
> +            // (still) owned by this slot. The reference is only dropped=
, not
> +            // used, unless the re-check below confirms that the slot st=
ill
> +            // holds it, and thus that it is still our page.
> +            let page =3D unsafe { Page::try_get_raw(ptr) }?;

[Severity: Medium]
If Page::try_get_raw(ptr) returns None because the page's refcount just
dropped to zero, shouldn't lookup_page() continue the loop to reload the
slot rather than returning None via '?'?

CPU0                            CPU1                    CPU2
Storage::lookup_page(slot)
  ptr =3D slot.load(Acquire)
                                Storage::discard()
                                  slot.xchg(null)
                                  drop(ARef) (refcnt -> 0)
                                                        Storage::try_insert=
_page(slot)
                                                          slot.cmpxchg(null=
, new_ptr)
  Page::try_get_raw(ptr)?
    --> returns None

If a concurrent discard frees the old page and a writer installs a new
page before Page::try_get_raw(ptr) runs, lookup_page() returns None even
though the slot holds a valid page.  Storage::read_chunk() will then read
from zero_page instead of the installed page, and
Storage::get_or_insert_page() will fall through to try_insert_page() and
perform an unnecessary GFP_NOWAIT allocation (which, if it fails under
memory pressure during Storage::write_chunk(), fails the write with
BLK_STS_IOERR).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202071723.1209=
57-1-vitaly.wool@konsulko.se?part=3D2

